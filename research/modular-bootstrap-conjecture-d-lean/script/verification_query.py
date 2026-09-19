#!/usr/bin/env python3
"""Read-only, report-anchored selected declaration retrieval.

This does not replace the full artifact reader or verify the whole archive.
No cache or persisted query result is used. Run from the research unit:
  uv run python script/verification_query.py DIR \
      --module EXACT_MODULE [--name EXACT_NAME] --report-sha256 KNOWN_SHA256
"""
from __future__ import annotations

import argparse
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True  # Keep imported production modules read-only too.

from verification_artifact import (  # noqa: E402
    DECLARATION_FORMAT, contained_path, json_bytes, read_payload, sha256,
)


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def string(value: object, label: str) -> str:
    require(isinstance(value, str) and bool(value), f"{label} must be a nonempty string.")
    return value


def digest(value: object, label: str) -> str:
    require(isinstance(value, str) and re.fullmatch(r"[0-9a-f]{64}", value) is not None,
            f"{label} must be a lowercase SHA-256 digest.")
    return value


def natural(value: object, label: str, *, positive: bool = False) -> int:
    require(type(value) is int and value >= (1 if positive else 0),
            f"{label} must be a {'positive' if positive else 'nonnegative'} integer.")
    return value


def mapping(value: object, label: str) -> dict:
    require(isinstance(value, dict), f"{label} must be an object.")
    return value


def query(directory: Path, *, report_sha256: str, module: str,
          name: str | None = None) -> dict:
    """Validate the anchored index and complete selected shards; never scan others."""
    expected_report_hash = digest(report_sha256, "Known report hash")
    requested_module = string(module, "Requested module")
    if name is not None:
        string(name, "Requested name")
    directory = directory.resolve()

    report_bytes = contained_path(directory, "report.json").read_bytes()
    require(sha256(report_bytes) == expected_report_hash, "Known report hash mismatch.")
    report = mapping(json.loads(report_bytes), "Report")
    require(type(report.get("schema_version")) is int and report["schema_version"] == 2,
            "Selective retrieval requires report schema 2.")
    string(report.get("finished_at"), "Report finished_at")
    string(report.get("status"), "Report status")
    checks = mapping(report.get("checks"), "Report checks")
    export = mapping(checks.get("declaration_export"), "Report declaration export")
    integrity = mapping(checks.get("serialized_artifact_integrity"), "Report artifact integrity")
    require(export.get("status") == "passed",
            "The anchored declaration export did not pass.")
    require(integrity.get("status") == "passed",
            "The anchored full artifact integrity check did not pass.")
    require(export.get("report") == "declaration.json",
            "Unexpected report declaration-index path.")

    index_bytes = contained_path(directory, "declaration.json").read_bytes()
    index_hash = digest(export.get("index_sha256"), "Report index hash")
    require(sha256(index_bytes) == index_hash, "Report-anchored declaration index hash mismatch.")
    index = mapping(json.loads(index_bytes), "Declaration index")
    require(index.get("format") == DECLARATION_FORMAT and
            export.get("format") == DECLARATION_FORMAT, "Unsupported or conflicting index format.")
    total = natural(index.get("declaration_count"), "Index declaration count")
    require(total == natural(export.get("declaration_count"), "Report declaration count"),
            "Index/report declaration counts disagree.")
    require(total == natural(integrity.get("declaration_count"), "Integrity declaration count"),
            "Index/integrity declaration counts disagree.")
    canonical_hash = digest(index.get("reconstructed_json_sha256"), "Index reconstructed hash")
    require(canonical_hash == digest(export.get("reconstructed_json_sha256"),
                                     "Report reconstructed hash"),
            "Index/report reconstructed hashes disagree.")

    shards = index.get("shards")
    require(isinstance(shards, list), "Index shards must be an array.")
    require(len(shards) == natural(export.get("shard_count"), "Report shard count"),
            "Index/report shard counts disagree.")
    paths: set[str] = set()
    resolved_paths: set[Path] = set()
    offset = 0
    selected: list[dict] = []
    for raw_shard in shards:
        shard = mapping(raw_shard, "Shard metadata")
        relative = string(shard.get("path"), "Shard path")
        resolved = contained_path(directory, relative)
        require(relative not in paths and resolved not in resolved_paths,
                "Duplicate shard path.")
        paths.add(relative)
        resolved_paths.add(resolved)
        require(natural(shard.get("record_start"), "Shard offset") == offset,
                "Shard order or offset mismatch.")
        offset += natural(shard.get("declaration_count"), "Shard count", positive=True)
        natural(shard.get("stored_bytes"), "Stored shard size")
        natural(shard.get("decoded_bytes"), "Decoded shard size")
        digest(shard.get("sha256"), "Stored shard hash")
        digest(shard.get("decoded_sha256"), "Decoded shard hash")
        require(shard.get("encoding") in ("identity", "gzip"), "Unsupported shard encoding.")
        string(shard.get("first_name"), "Shard first name")
        string(shard.get("last_name"), "Shard last name")
        modules = shard.get("modules")
        require(isinstance(modules, list) and bool(modules) and
                all(isinstance(item, str) and item for item in modules),
                "Shard modules must be a nonempty string array.")
        require(modules == sorted(set(modules)), "Shard modules must be sorted and unique.")
        if requested_module in modules:
            selected.append(shard)
    require(offset == total, "Index shard counts do not reconstruct the declaration count.")
    require(bool(selected), "Requested module is absent from this anchored snapshot.")

    candidate_records: list[dict] = []
    seen_names: set[str] = set()
    for shard in selected:
        # Retains the production containment, stored/decoded hash/size and gzip checks.
        records = json.loads(read_payload(directory, shard))
        require(isinstance(records, list) and bool(records),
                f"Selected shard is not a nonempty record array: {shard['path']}")
        for record in records:
            mapping(record, "Selected declaration")
            record_name = string(record.get("name"), "Selected declaration name")
            string(record.get("module"), "Selected declaration module")
            require(record_name not in seen_names,
                    f"Duplicate declaration name in selected shards: {record_name}")
            seen_names.add(record_name)
        require(len(records) == shard["declaration_count"] and
                records[0]["name"] == shard["first_name"] and
                records[-1]["name"] == shard["last_name"] and
                sorted({record["module"] for record in records}) == shard["modules"],
                f"Selected shard metadata mismatch: {shard['path']}")
        candidate_records.extend(records)
    module_records = [record for record in candidate_records
                      if record["module"] == requested_module]
    result = module_records if name is None else [
        record for record in module_records if record["name"] == name]
    require(bool(result), "Requested declaration is absent from the exact requested module.")
    if name is not None:
        require(len(result) == 1, "Requested declaration is ambiguous in the selected snapshot.")

    return {
        "inspection": "report-anchored selected declaration retrieval",
        "whole_archive_revalidated": False,
        "scope": (
            "The anchored index and complete selected shards were freshly validated. "
            "Unselected shard payloads, command logs, and the whole reconstructed-array "
            "digest were not revalidated. The recorded full-check result belongs to the "
            "anchored historical report; this query neither changes acceptance nor "
            "claims that current edited sources match that report."
        ),
        "report_directory": str(directory),
        "report": {
            "sha256": expected_report_hash,
            "schema_version": report["schema_version"],
            "status": report["status"],
            "exit_status": report.get("exit_status"),
            "finished_at": report["finished_at"],
            "base_commit": report.get("base_commit"),
            "declaration_export_status": export["status"],
            "serialized_artifact_integrity_status": integrity["status"],
        },
        "index": {
            "path": "declaration.json", "sha256": index_hash,
            "format": index["format"], "declaration_count": total,
            "shard_count": len(shards), "reconstructed_json_sha256": canonical_hash,
        },
        "selection": {
            "module": requested_module, "name": name,
            "selected_shard_count": len(selected),
            "selected_shard_record_count": len(candidate_records),
            "module_record_count": len(module_records),
            "returned_record_count": len(result),
            "order": "original anchored shard and record order",
        },
        "selected_shards": selected,
        "records": result,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("--module", required=True, help="Exact exported module, not a namespace prefix.")
    parser.add_argument("--name", help="Optional exact declaration name in that module.")
    parser.add_argument("--report-sha256", required=True, help="Known external report byte hash.")
    args = parser.parse_args()
    try:
        result = query(args.directory, report_sha256=args.report_sha256,
                       module=args.module, name=args.name)
        sys.stdout.buffer.write(json_bytes(result))
    except (OSError, ValueError, KeyError, TypeError) as error:
        print(f"Selected artifact inspection failed: {error!r}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
