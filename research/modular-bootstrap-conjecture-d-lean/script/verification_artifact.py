#!/usr/bin/env python3
"""Lossless, hash-checked storage for complete Lean exports and command logs.

Use ``uv run python script/verification_artifact.py check work/verification``
or ``... export work/verification --name ConjectureD.UniformConjectureD``.
Export without --name reconstructs the former single JSON declaration array.
"""

from __future__ import annotations

import argparse
import gzip
import hashlib
import json
from pathlib import Path
import sys


DECLARATION_FORMAT = "lean-declaration-shard-v1"
SHARD_TARGET = 4 * 1024 * 1024
LOG_COMPRESSION_THRESHOLD = 1024 * 1024
STDERR_SEPARATOR = b"\n--- stderr ---\n"


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def json_bytes(value: object) -> bytes:
    return (json.dumps(value, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def canonical_json_sha256(value: object) -> str:
    """Hash exactly json_bytes(value) without assembling its full string/bytes.

    Keep these encoder options and the trailing LF identical to json_bytes.
    This bounds temporary encoding allocation by a JSON fragment, not the
    complete declaration array; callers may still hold the decoded records.
    """
    digest = hashlib.sha256()
    encoder = json.JSONEncoder(ensure_ascii=False, indent=2)
    for fragment in encoder.iterencode(value):
        digest.update(fragment.encode("utf-8"))
    digest.update(b"\n")
    return digest.hexdigest()


def contained_path(directory: Path, relative: str) -> Path:
    path = (directory / relative).resolve()
    if Path(relative).is_absolute() or not path.is_relative_to(directory.resolve()):
        raise ValueError(f"Artifact path escapes report directory: {relative}")
    return path


def write_payload(directory: Path, relative: str, payload: bytes, *, compress: bool) -> dict:
    if compress:
        relative += ".gz"
    encoded = gzip.compress(payload, mtime=0) if compress else payload
    path = contained_path(directory, relative)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(encoded)
    return {"path": relative, "encoding": "gzip" if compress else "identity",
            "stored_bytes": len(encoded), "sha256": sha256(encoded),
            "decoded_bytes": len(payload), "decoded_sha256": sha256(payload)}


def read_payload(directory: Path, metadata: dict) -> bytes:
    data = contained_path(directory, metadata["path"]).read_bytes()
    if len(data) != metadata["stored_bytes"] or sha256(data) != metadata["sha256"]:
        raise ValueError(f"Stored artifact hash or size mismatch: {metadata['path']}")
    if metadata["encoding"] == "gzip":
        try:
            data = gzip.decompress(data)
        except (OSError, EOFError) as error:
            raise ValueError(f"Invalid gzip artifact: {metadata['path']}") from error
    elif metadata["encoding"] != "identity":
        raise ValueError(f"Unknown artifact encoding: {metadata['encoding']}")
    if len(data) != metadata["decoded_bytes"] or sha256(data) != metadata["decoded_sha256"]:
        raise ValueError(f"Decoded artifact hash or size mismatch: {metadata['path']}")
    return data


def write_declarations(directory: Path, declarations: list[dict], *, target: int = SHARD_TARGET) -> dict:
    """Preserve record order and every field; never shorten a printed expression.

    Shards target four MiB. A single larger declaration stays intact in a gzip
    shard, so a large proof/type is neither truncated nor split into fragments.
    """
    if target <= 0:
        raise ValueError("Declaration shard target must be positive.")
    index = {"format": DECLARATION_FORMAT, "declaration_count": len(declarations),
             "reconstructed_json_sha256": canonical_json_sha256(declarations),
             "shard_target_bytes": target, "shards": []}
    pending: list[dict] = []
    pending_size = 3
    start = 0

    def flush() -> None:
        nonlocal pending, pending_size, start
        if not pending:
            return
        payload = json_bytes(pending)
        metadata = write_payload(directory, f"declaration/{len(index['shards']) + 1:05d}.json",
                                 payload, compress=len(payload) > target)
        metadata.update(record_start=start, declaration_count=len(pending),
                        first_name=pending[0]["name"], last_name=pending[-1]["name"],
                        modules=sorted({record["module"] for record in pending}))
        index["shards"].append(metadata)
        start += len(pending)
        pending, pending_size = [], 3

    for declaration in declarations:
        # An array indents each record by two spaces and inserts comma/newline.
        encoded = json_bytes(declaration)
        contribution = len(encoded) + 2 * encoded.count(b"\n") + 1
        if pending and pending_size + contribution > target:
            flush()
        pending.append(declaration)
        pending_size += contribution
    flush()
    (directory / "declaration.json").write_bytes(json_bytes(index))
    return index


def _load_declarations(directory: Path, index_bytes: bytes) -> tuple[list[dict], str | None]:
    """Validate one snapshot; legacy arrays have no index-level canonical digest."""
    index = json.loads(index_bytes)
    # Earlier verified reports remain readable in retained backups.
    if isinstance(index, list):
        return index, None
    if index["format"] != DECLARATION_FORMAT:
        raise ValueError(f"Unknown declaration format: {index['format']}")
    declarations: list[dict] = []
    paths: set[str] = set()
    for shard in index["shards"]:
        if shard["record_start"] != len(declarations) or shard["path"] in paths:
            raise ValueError("Declaration shard order, offset, or uniqueness mismatch.")
        paths.add(shard["path"])
        records = json.loads(read_payload(directory, shard))
        if (not isinstance(records, list) or not records or
                len(records) != shard["declaration_count"] or
                records[0]["name"] != shard["first_name"] or
                records[-1]["name"] != shard["last_name"] or
                sorted({record["module"] for record in records}) != shard["modules"]):
            raise ValueError(f"Declaration shard metadata mismatch: {shard['path']}")
        declarations.extend(records)
    if len(declarations) != index["declaration_count"]:
        raise ValueError("Reconstructed declaration count or hash mismatch.")
    canonical_digest = canonical_json_sha256(declarations)
    if canonical_digest != index["reconstructed_json_sha256"]:
        raise ValueError("Reconstructed declaration count or hash mismatch.")
    if len({record["name"] for record in declarations}) != len(declarations):
        raise ValueError("Duplicate declaration name in export.")
    return declarations, canonical_digest


def read_declarations(directory: Path) -> list[dict]:
    declarations, _ = _load_declarations(directory, (directory / "declaration.json").read_bytes())
    return declarations


def write_command_log(directory: Path, relative: str, stdout: bytes, stderr: bytes) -> dict:
    payload = stdout + STDERR_SEPARATOR + stderr
    metadata = write_payload(directory, relative, payload,
                             compress=len(payload) >= LOG_COMPRESSION_THRESHOLD)
    return {"log": metadata["path"], "log_artifact": metadata,
            "stdout_bytes": len(stdout), "stderr_bytes": len(stderr),
            "stdout_sha256": sha256(stdout), "stderr_sha256": sha256(stderr)}


def read_command_log(directory: Path, command: dict) -> tuple[bytes, bytes]:
    metadata = command["log_artifact"]
    if command["log"] != metadata["path"]:
        raise ValueError("Command log path does not match artifact metadata.")
    payload = read_payload(directory, metadata)
    boundary = command["stdout_bytes"]
    if boundary < 0 or payload[boundary:boundary + len(STDERR_SEPARATOR)] != STDERR_SEPARATOR:
        raise ValueError(f"Command log separator mismatch: {command['log']}")
    stdout, stderr = payload[:boundary], payload[boundary + len(STDERR_SEPARATOR):]
    if (len(stderr) != command["stderr_bytes"] or sha256(stdout) != command["stdout_sha256"] or
            sha256(stderr) != command["stderr_sha256"]):
        raise ValueError(f"Command stream size or hash mismatch: {command['log']}")
    return stdout, stderr


def read_report_declarations(directory: Path, export: dict) -> list[dict]:
    """Validate declarations against the verification report, not just their index."""
    if "index_sha256" not in export:
        raise ValueError("Declaration export has no report-anchored index hash.")
    index_bytes = (directory / "declaration.json").read_bytes()
    if sha256(index_bytes) != export["index_sha256"]:
        raise ValueError("Declaration index hash mismatch.")
    declarations, canonical_digest = _load_declarations(directory, index_bytes)
    if len(declarations) != export["declaration_count"]:
        raise ValueError("Declaration count or reconstructed hash disagrees with verification report.")
    if canonical_digest is None:
        canonical_digest = canonical_json_sha256(declarations)
    if canonical_digest != export["reconstructed_json_sha256"]:
        raise ValueError("Declaration count or reconstructed hash disagrees with verification report.")
    return declarations


def check_report_artifacts(directory: Path, report: dict) -> dict:
    if report["schema_version"] != 2:
        raise ValueError("Artifact integrity checking requires verification report schema 2.")
    for command in report["commands"]:
        read_command_log(directory, command)
    export = report["checks"].get("declaration_export", {})
    count = 0
    if ("index_sha256" in export or export.get("status") == "passed" or
            (directory / "declaration.json").exists() or (directory / "declaration").exists()):
        declarations = read_report_declarations(directory, export)
        count = len(declarations)
    return {"command_log_count": len(report["commands"]), "declaration_count": count}


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("operation", choices=("check", "export"))
    parser.add_argument("directory", type=Path)
    parser.add_argument("--name", help="Export exactly this declaration instead of the complete array.")
    args = parser.parse_args()
    try:
        if args.operation == "check":
            if args.name is not None:
                parser.error("--name only applies to export")
            report = json.loads((args.directory / "report.json").read_bytes())
            print(json.dumps(check_report_artifacts(args.directory, report)))
        else:
            report_path = args.directory / "report.json"
            report = json.loads(report_path.read_bytes()) if report_path.exists() else None
            if report is not None and report.get("schema_version") == 2:
                declarations = read_report_declarations(args.directory, report["checks"]["declaration_export"])
            else:
                declarations = read_declarations(args.directory)
            value = declarations if args.name is None else next(
                declaration for declaration in declarations if declaration["name"] == args.name)
            sys.stdout.buffer.write(json_bytes(value))
    except (OSError, ValueError, KeyError, TypeError, StopIteration) as error:
        print(f"Artifact inspection failed: {error!r}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
