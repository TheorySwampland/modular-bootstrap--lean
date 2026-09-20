#!/usr/bin/env python3
"""Replay the sealed 85-module plan. Default: validate and write a dry-run receipt only.

Run from the research-unit directory with:
  uv run --no-project python .lake/poincare-canonical-promotion/apply_plan.py
Only Root, after the preceding 109-module audit and push, should add --apply.
This tool does not certify that external workflow condition or run Lean.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re
import sys
import uuid

PLAN_SHA256 = "7cffaaaa7c039a8eeb1d1fd80c4f43f478996aac8081647e01c1f656ec830396"
PACKET = Path(".lake/poincare-canonical-promotion")
OPERATIONAL_KEYS = (
    "module", "dag", "normalization_rule", "frozen_snapshot",
    "existing109_plan", "normalization_counts", "base_cosmetic_edit",
)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(payload):
    return hashlib.sha256(payload).hexdigest()


def encode_json(value):
    return (json.dumps(value, indent=2, ensure_ascii=False) + "\n").encode("utf-8")


def replay(item, raw):
    text = raw.decode("utf-8", errors="strict")
    encoded = text.encode("utf-16-le", errors="strict")
    edits = []
    for change in item["token_rewrite_map"]:
        old = change["from"].encode("utf-16-le")
        new = change["to"].encode("utf-16-le")
        require(bool(old), "empty token rewrite")
        for offset in change["utf16_offsets"]:
            require(type(offset) is int and offset >= 0, "invalid UTF-16 offset")
            edits.append((offset * 2, old, new))
    right = len(encoded)
    for offset, old, new in sorted(edits, reverse=True):
        require(offset + len(old) <= right, "overlapping or out-of-range token edits")
        require(encoded[offset:offset + len(old)] == old, "original token mismatch")
        encoded = encoded[:offset] + new + encoded[offset + len(old):]
        right = offset
    rewritten = encoded.decode("utf-16-le", errors="strict")
    # The sealed plan has no diagnostic or whitespace changes. Check this fact
    # from the data and payload instead of silently performing unrecorded cleanup.
    require(item["removed_diagnostic_lines"] == [], "unexpected diagnostic edit")
    require(item["trailing_whitespace_changes"] == [], "unexpected whitespace edit")
    require(item["crlf_source_lines"] == [], "unexpected newline edit")
    require(item["terminal_newline_added"] is False, "unexpected terminal newline edit")
    require("\r" not in text and "\r" not in rewritten, "non-LF source")
    require(text.endswith("\n") and rewritten.endswith("\n"), "missing final LF")
    require(not re.search(r"[ \t]+$", rewritten, flags=re.MULTILINE), "trailing whitespace")
    require(not re.search(r"^\s*#(?:check\s+|print\s+axioms\s+)", rewritten,
                          flags=re.MULTILINE), "unexpected standalone diagnostic")
    payload = rewritten.encode("utf-8")
    require(sha(payload) == item["normalized_sha256"], "predicted normalized hash mismatch")
    imports = [name for row in re.findall(r"^import\s+([^\n]+)$", rewritten,
                                         flags=re.MULTILINE) for name in row.split()]
    require(imports == item["normalized_imports"], "normalized import list mismatch")
    return payload, len(edits)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apply", action="store_true", help="explicitly create the 85 absent targets")
    parser.add_argument("--receipt", help="new JSON filename inside the ignored packet; never overwritten")
    args = parser.parse_args()
    unit = Path.cwd().resolve()
    packet = unit / PACKET
    require(packet.is_dir(), "run from the research-unit directory")
    verified = {}
    cached = {}

    def path_for(relative, within=None):
        rel = Path(relative)
        require(not rel.is_absolute() and ".." not in rel.parts, "unsafe relative path")
        candidate = unit / rel
        resolved = candidate.resolve()
        require(resolved.is_relative_to(unit), "path escapes research unit")
        if within is not None:
            require(resolved.is_relative_to((unit / within).resolve()), "path outside allowed subtree")
        return candidate

    def checked(relative, expected, within=None):
        require(isinstance(expected, str) and re.fullmatch(r"[0-9a-f]{64}", expected), "invalid hash")
        key = str(Path(relative))
        path = path_for(relative, within)
        if key not in cached:
            cached[key] = path.read_bytes()
        payload = cached[key]
        require(sha(payload) == expected, "hash mismatch: " + key)
        if key in verified:
            require(verified[key] == expected, "conflicting input anchors: " + key)
        verified[key] = expected
        return payload

    plan = json.loads(checked(str(PACKET / "plan.json"), PLAN_SHA256, Path(".lake")))
    require(plan["unit_root"] == str(unit), "unit-root mismatch")
    require(plan["module_count"] == 85 and len(plan["module"]) == 85, "85-module boundary mismatch")
    require(plan["package_count"] == 26, "26-package boundary mismatch")
    require(plan["base_cosmetic_edit"] is None, "base edits are forbidden")
    review = plan["independent_review"]
    require(review["status"] == "passed" and review["open_findings"] == [], "review is not passed")
    operational = {key: plan[key] for key in OPERATIONAL_KEYS}
    digest = sha(json.dumps(operational, ensure_ascii=False, separators=(",", ":")).encode("utf-8"))
    require(digest == review["operational_fields_sha256"], "operational review digest mismatch")
    review_data = {}
    for name in ("token_and_dag", "namespace_and_declaration", "component_notes"):
        record = review[name]
        review_data[name] = json.loads(checked(record["path"], record["sha256"], Path(".lake")))
    require(review_data["token_and_dag"]["plan_sha256"] == review["reviewed_plan_sha256"],
            "token review plan anchor mismatch")
    require(review_data["token_and_dag"]["open_findings"] == [], "token review has findings")
    require(review_data["namespace_and_declaration"]["reviewed_plan"]["sha256"] ==
            review["reviewed_plan_sha256"], "naming review plan anchor mismatch")
    require(review_data["namespace_and_declaration"]["status"] == "passed_lexical_naming_review",
            "naming review is not passed")
    require(review_data["component_notes"]["findings"] == [], "component-note review has findings")
    checked(str(PACKET / "identifier-scanner.mjs"),
            review_data["token_and_dag"]["scanner_sha256"], Path(".lake"))

    ownership = {}
    packages = {}
    for anchor in plan["frozen_snapshot"]:
        snapshot = json.loads(checked(anchor["path"], anchor["sha256"], Path(".lake")))
        snapshot_review = snapshot["independent_review"]
        require(snapshot_review["status"] == "passed", "snapshot review is not passed")
        checked(snapshot_review["seal"], snapshot_review["seal_sha256"], Path(".lake"))
        require(len(snapshot["package"]) == anchor["packages"], "snapshot package count mismatch")
        count = 0
        for package in snapshot["package"]:
            require(package["id"] not in packages, "duplicate owned package")
            packages[package["id"]] = package
            checked(package["manifest"], package["manifest_sha256"], Path(".lake"))
            require(len(package["sources"]) == package["owned_module_count"], "package source count mismatch")
            for source in package["sources"]:
                require(source["module"] not in ownership, "duplicate owned module")
                ownership[source["module"]] = (package["id"], source)
                count += 1
        require(count == anchor["modules"], "snapshot module count mismatch")
    require(len(packages) == 26 and len(ownership) == 85, "combined ownership mismatch")

    old_anchor = plan["existing109_plan"]
    old_plan = json.loads(checked(old_anchor["path"], old_anchor["sha256"], Path(".lake")))
    require(old_plan["module_count"] == 109, "previous plan boundary mismatch")
    old_review = old_plan["independent_review"]
    require(old_review["status"] == "passed", "previous plan review is not passed")
    checked(old_review["seal"], old_review["seal_sha256"], Path(".lake"))
    old_modules = {item["source_module"]: item for item in old_plan["module"]}
    require(len(old_anchor["referenced_mapping"]) == 12, "previous dependency count mismatch")
    for record in old_anchor["referenced_mapping"]:
        original = old_modules[record["source_module"]]
        for key in ("source", "source_sha256", "target_module", "target", "normalized_sha256"):
            require(record[key] == original[key], "previous mapping mismatch: " + key)
        checked(record["source"], record["source_sha256"], Path(".lake"))
        checked(record["target"], record["normalized_sha256"], Path("ConjectureD/Analytic"))

    prepared = []
    targets = set()
    source_names = set()
    total_edits = 0
    for item in plan["module"]:
        name = item["source_module"]
        require(name not in source_names, "duplicate planned module")
        source_names.add(name)
        package, source = ownership[name]
        require((item["source_package"], item["source"], item["source_sha256"]) ==
                (package, source["path"], source["sha256"]), "plan/source ownership mismatch")
        require(item["target_module"] == "ConjectureD.Analytic." + name.replace("Scratch", ""),
                "target module name mismatch")
        require(item["target"] == item["target_module"].replace(".", "/") + ".lean", "target path mismatch")
        target = path_for(item["target"], Path("ConjectureD/Analytic"))
        require(target not in targets, "duplicate planned target")
        targets.add(target)
        require(not os.path.lexists(target), "target already exists: " + str(target))
        require(target.parent.is_dir(), "target parent must already exist")
        payload, edit_count = replay(item, checked(item["source"], item["source_sha256"], Path(".lake")))
        total_edits += edit_count
        prepared.append((target, payload))
    require(source_names == set(ownership), "plan does not cover exact owned set")
    require(total_edits == plan["normalization_counts"]["token_occurrences"] == 406,
            "token occurrence count mismatch")
    for dependency in plan["dag"]["external_resolution"]:
        location = Path(dependency["source"])
        require((location if location.is_absolute() else path_for(str(location))).is_file(),
                "external dependency path missing")

    receipt_name = args.receipt or ("applied.json" if args.apply else
        "dry-run-" + datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%SZ") + "-" + uuid.uuid4().hex[:12] + ".json")
    require(Path(receipt_name).name == receipt_name and receipt_name.endswith(".json"), "invalid receipt filename")
    receipt_path = packet / receipt_name
    require(not os.path.lexists(receipt_path), "receipt already exists; select a new filename")
    result = {
        "schema_version": 1,
        "status": "apply_started" if args.apply else "dry_run_passed_not_applied",
        "created_utc": datetime.now(timezone.utc).isoformat(),
        "unit_root": str(unit),
        "plan_sha256": PLAN_SHA256,
        "script_sha256": sha(Path(__file__).read_bytes()),
        "operational_fields_sha256": digest,
        "verified_input_sha256": verified,
        "new_modules": len(prepared),
        "package_count": len(packages),
        "token_occurrences": total_edits,
        "all_normalized_hashes_match": True,
        "all_targets_absent_at_validation": True,
        "base_source_edits": 0,
        "diagnostic_lines_removed": 0,
        "whitespace_edits": 0,
        "applied": False,
        "apply_explicitly_requested": args.apply,
        "external_audit_push_precondition": "Root must establish completion before invoking --apply; not certified by this script.",
        "validation_scope": "Pinned compact anchors, original source bytes, exact UTF-16 replay, predicted hashes and paths; not a Lean build or full archive revalidation.",
        "predicted_target_sha256": {str(target.relative_to(unit)): sha(payload) for target, payload in prepared},
        "written_source_sha256": {},
    }
    with receipt_path.open("xb") as stream:
        stream.write(encode_json(result))
        stream.flush()
        os.fsync(stream.fileno())

    def update_receipt():
        temporary = receipt_path.with_name(receipt_path.name + "." + uuid.uuid4().hex + ".tmp")
        with temporary.open("xb") as stream:
            stream.write(encode_json(result))
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(temporary, receipt_path)

    if args.apply:
        current_target = None
        try:
            for target, payload in prepared:
                current_target = str(target.relative_to(unit))
                # Exclusive creation prevents overwriting any concurrent or prior file.
                with target.open("xb") as stream:
                    stream.write(payload)
                    stream.flush()
                    os.fsync(stream.fileno())
                actual = sha(target.read_bytes())
                require(actual == sha(payload), "post-write target hash mismatch")
                result["written_source_sha256"][str(target.relative_to(unit))] = actual
                update_receipt()
            result["applied"] = True
            result["status"] = "applied_and_hash_verified"
            update_receipt()
        except BaseException as error:
            result["status"] = "apply_failed_possible_partial_targets_retained"
            result["error"] = type(error).__name__ + ": " + str(error)
            result["current_target"] = current_target
            fallback = {
                "status": result["status"],
                "original_error": result["error"],
                "receipt": str(receipt_path.relative_to(unit)),
                "current_target": current_target,
                "known_written_source_sha256": dict(result["written_source_sha256"]),
                "all_targets_hash_verified": len(result["written_source_sha256"]) == len(prepared),
                "files_retained": True,
            }
            try:
                update_receipt()
            except BaseException as receipt_error:
                fallback["receipt_update_error"] = type(receipt_error).__name__ + ": " + str(receipt_error)
            try:
                print(json.dumps(fallback, ensure_ascii=False), file=sys.stderr, flush=True)
            except BaseException:
                pass  # Even a broken stderr must not replace the original apply error.
            raise
    receipt_bytes = receipt_path.read_bytes()
    print(json.dumps({"status": result["status"], "applied": result["applied"],
                      "new_modules": len(prepared), "token_occurrences": total_edits,
                      "verified_inputs": len(verified), "plan_sha256": PLAN_SHA256,
                      "script_sha256": result["script_sha256"],
                      "receipt": str(receipt_path.relative_to(unit)),
                      "receipt_sha256": sha(receipt_bytes)}, indent=2))


if __name__ == "__main__":
    try:
        main()
    except Exception as error:
        try:
            print(type(error).__name__ + ": " + str(error), file=sys.stderr)
        except BaseException:
            pass  # Preserve the nonzero outcome even when the diagnostic stream fails.
        raise SystemExit(1)
