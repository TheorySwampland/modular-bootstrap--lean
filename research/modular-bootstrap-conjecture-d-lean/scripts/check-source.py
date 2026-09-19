#!/usr/bin/env python3
"""Check the frozen source's bytes and identity, not any mathematical claim."""
from pathlib import Path
import hashlib
import json
import sys


def main() -> int:
    root = Path(__file__).resolve().parents[1]
    try:
        manifest = json.loads((root / "input/source-manifest.json").read_text(encoding="utf-8"))
        entry = next(item for item in manifest["issue_sources"] if item["id"] == "D")
        meta = json.loads((root / entry["metadata_path"]).read_text(encoding="utf-8"))
        data = (root / entry["snapshot_path"]).read_bytes()
        data.decode("utf-8")
        digest = hashlib.sha256(data).hexdigest()
        checks = {
            "snapshot_present": entry["snapshot_in_package"] is True,
            "identity": (meta["repository"], meta["issue_number"], meta["comment_id"])
            == (entry["repository"], entry["issue_number"], entry["comment_id"]),
            "timestamp": meta["updated_at"] == entry["observed_updated_at"],
            "sha256": digest == meta["body_sha256"] == entry["body_sha256"],
            "byte_count": len(data) == meta["body_bytes"] == entry["body_bytes"],
            "newline": data.endswith(b"\n") == meta["terminal_newline"] == entry["terminal_newline"],
            "file_name": Path(entry["snapshot_path"]).name == meta["body_file"],
        }
        ok = all(checks.values())
        print(json.dumps({"status": "pass" if ok else "fail", "scope": "source_integrity_only",
                          "checks": checks, "body_sha256": digest, "body_bytes": len(data),
                          "lean_build": "not_run"}, indent=2))
        return 0 if ok else 1
    except (OSError, ValueError, KeyError, StopIteration) as exc:
        print(json.dumps({"status": "fail", "scope": "source_integrity_only", "error": str(exc)}))
        return 1


if __name__ == "__main__":
    sys.exit(main())
