"""Small-fixture regressions for report-anchored selective retrieval."""
from __future__ import annotations

import copy
import gzip
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest import mock

import verification_query as prototype
from verification_artifact import json_bytes, sha256, write_declarations


class QueryTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.directory = Path(self.temp.name)
        self.records = [
            {"name": "A.z", "module": "Module.Target", "complete_type": "∀ x : ℕ, x = x",
             "definition": "λ x => rfl", "axioms": ["propext"], "extra": {"unicode": "κ", "null": None}},
            {"name": "Unrelated.secret", "module": "Module.Other", "complete_type": "True",
             "definition": "True.intro", "axioms": []},
            {"name": "A.a.x", "module": "Module.Target", "complete_type": "ℂ → ℂ",
             "definition": "id", "axioms": []},
        ]
        self.setup_export()

    def setup_export(self, *, target=1, records=None):
        if records is not None:
            self.records = records
        self.index = write_declarations(self.directory, self.records, target=target)
        self.report = {
            "schema_version": 2, "status": "incomplete", "exit_status": 2,
            "finished_at": "2026-09-20T00:00:00+00:00", "base_commit": "fixture",
            "checks": {
                "declaration_export": {
                    "status": "passed", "report": "declaration.json",
                    "format": self.index["format"],
                    "shard_count": len(self.index["shards"]),
                    "index_sha256": sha256((self.directory / "declaration.json").read_bytes()),
                    "declaration_count": len(self.records),
                    "reconstructed_json_sha256": self.index["reconstructed_json_sha256"],
                },
                "serialized_artifact_integrity": {
                    "status": "passed", "declaration_count": len(self.records),
                },
            },
        }
        self.pin_report()

    def pin_report(self):
        data = json_bytes(self.report)
        (self.directory / "report.json").write_bytes(data)
        self.anchor = sha256(data)

    def reanchor_index(self):
        data = json_bytes(self.index)
        (self.directory / "declaration.json").write_bytes(data)
        self.report["checks"]["declaration_export"]["index_sha256"] = sha256(data)
        self.pin_report()

    def replace_payload(self, ordinal, records, *, update_endpoints=False):
        shard = self.index["shards"][ordinal]
        payload = json_bytes(records)
        encoded = gzip.compress(payload, mtime=0) if shard["encoding"] == "gzip" else payload
        (self.directory / shard["path"]).write_bytes(encoded)
        shard.update(stored_bytes=len(encoded), sha256=sha256(encoded),
                     decoded_bytes=len(payload), decoded_sha256=sha256(payload))
        if update_endpoints:
            shard.update(first_name=records[0]["name"], last_name=records[-1]["name"])
        self.reanchor_index()

    def read(self, *, module="Module.Target", name=None, anchor=None):
        return prototype.query(self.directory, report_sha256=anchor or self.anchor,
                               module=module, name=name)

    def test_module_preserves_original_nonlexical_order_and_every_field(self):
        result = self.read()
        self.assertEqual(result["records"], [self.records[0], self.records[2]])
        self.assertEqual(result["selection"]["selected_shard_count"], 2)
        self.assertEqual(result["report"]["sha256"], self.anchor)
        self.assertEqual(result["report"]["status"], "incomplete")
        self.assertEqual(result["report"]["exit_status"], 2)
        self.assertFalse(result["whole_archive_revalidated"])
        self.assertIn("were not revalidated", result["scope"])

    def test_exact_name_matches_actual_module_not_namespace(self):
        result = self.read(name="A.a.x")
        self.assertEqual(result["records"], [self.records[2]])
        other = self.read(module="Module.Other", name="Unrelated.secret")
        self.assertEqual(other["records"], [self.records[1]])

    def test_mixed_module_shard_filters_only_requested_records(self):
        self.setup_export(target=100000)
        result = self.read()
        self.assertEqual(len(result["selected_shards"]), 1)
        self.assertEqual(result["selection"]["selected_shard_record_count"], 3)
        self.assertEqual(result["records"], [self.records[0], self.records[2]])

    def test_wrong_external_anchor_rejects_before_json_parse(self):
        (self.directory / "report.json").write_text("not JSON")
        with self.assertRaisesRegex(ValueError, "Known report hash mismatch"):
            self.read()

    def test_anchor_is_required_and_strict(self):
        for value in ("", "x" * 64, "a" * 63, "A" * 64):
            with self.subTest(value=value), self.assertRaises(ValueError):
                prototype.query(self.directory, report_sha256=value, module="Module.Target")

    def test_report_must_be_terminal_and_export_integrity_passed(self):
        for path, value in (("finished_at", None), ("schema_version", 1),
                            ("export", "not_run"), ("integrity", "failed")):
            with self.subTest(path=path):
                original = copy.deepcopy(self.report)
                if path == "export":
                    self.report["checks"]["declaration_export"]["status"] = value
                elif path == "integrity":
                    self.report["checks"]["serialized_artifact_integrity"]["status"] = value
                else:
                    self.report[path] = value
                self.pin_report()
                with self.assertRaises(ValueError):
                    self.read()
                self.report = original
                self.pin_report()

    def test_changed_index_bytes_rejected(self):
        (self.directory / "declaration.json").write_bytes(b"[]")
        with self.assertRaisesRegex(ValueError, "index hash mismatch"):
            self.read()

    def test_report_and_index_counts_are_independent_anchors(self):
        self.report["checks"]["declaration_export"]["declaration_count"] += 1
        self.pin_report()
        with self.assertRaisesRegex(ValueError, "counts disagree"):
            self.read()

    def test_report_and_index_canonical_hashes_are_independent_anchors(self):
        self.index["reconstructed_json_sha256"] = "a" * 64
        self.reanchor_index()
        with self.assertRaisesRegex(ValueError, "reconstructed hashes disagree"):
            self.read()

    def test_report_format_and_shard_count_are_checked(self):
        for key, value in (("format", "other"), ("shard_count", 999)):
            with self.subTest(key=key):
                old = self.report["checks"]["declaration_export"][key]
                self.report["checks"]["declaration_export"][key] = value
                self.pin_report()
                with self.assertRaises(ValueError):
                    self.read()
                self.report["checks"]["declaration_export"][key] = old
                self.pin_report()

    def test_unselected_metadata_offsets_are_checked(self):
        self.index["shards"][1]["record_start"] = 999
        self.reanchor_index()
        with self.assertRaisesRegex(ValueError, "offset mismatch"):
            self.read()

    def test_missing_or_reordered_shard_metadata_rejected(self):
        old = copy.deepcopy(self.index)
        for mode in ("missing", "reordered"):
            with self.subTest(mode=mode):
                self.index = copy.deepcopy(old)
                if mode == "missing":
                    self.index["shards"].pop(1)
                else:
                    self.index["shards"].reverse()
                self.reanchor_index()
                with self.assertRaises(ValueError):
                    self.read()

    def test_duplicate_or_alias_shard_paths_rejected(self):
        self.index["shards"][1]["path"] = self.index["shards"][0]["path"]
        self.reanchor_index()
        with self.assertRaisesRegex(ValueError, "Duplicate shard path"):
            self.read()

    def test_escaping_shard_path_rejected_even_if_unselected(self):
        self.index["shards"][1]["path"] = "../outside.json"
        self.reanchor_index()
        with self.assertRaisesRegex(ValueError, "escapes report directory"):
            self.read()

    def test_selected_symlink_escape_rejected(self):
        shard_path = self.directory / self.index["shards"][0]["path"]
        shard_path.unlink()
        outside = self.directory.parent / (self.directory.name + "-outside")
        outside.write_text("outside")
        self.addCleanup(outside.unlink)
        shard_path.symlink_to(outside)
        with self.assertRaisesRegex(ValueError, "escapes report directory"):
            self.read()

    def test_selected_corruption_and_missing_shard_fail(self):
        shard_path = self.directory / self.index["shards"][0]["path"]
        shard_path.write_bytes(b"bad")
        with self.assertRaisesRegex(ValueError, "Stored artifact hash or size mismatch"):
            self.read()
        shard_path.unlink()
        with self.assertRaises(OSError):
            self.read()

    def test_successful_read_does_not_cache_later_corruption(self):
        self.read()
        (self.directory / self.index["shards"][2]["path"]).write_bytes(b"later")
        with self.assertRaisesRegex(ValueError, "Stored artifact hash or size mismatch"):
            self.read()

    def test_decoded_hash_is_checked_after_stored_hash(self):
        self.index["shards"][0]["decoded_sha256"] = "a" * 64
        self.reanchor_index()
        with self.assertRaisesRegex(ValueError, "Decoded artifact hash or size mismatch"):
            self.read()

    def test_selected_count_endpoints_and_modules_are_checked(self):
        original = copy.deepcopy(self.index)
        for key, value in (("first_name", "wrong"), ("last_name", "wrong"),
                           ("modules", ["Module.Ghost", "Module.Target"])):
            with self.subTest(key=key):
                self.index = copy.deepcopy(original)
                self.index["shards"][0][key] = value
                self.reanchor_index()
                with self.assertRaisesRegex(ValueError, "Selected shard metadata mismatch"):
                    self.read()

    def test_selected_record_count_is_checked(self):
        self.replace_payload(0, [self.records[0], dict(self.records[0], name="extra")])
        with self.assertRaisesRegex(ValueError, "Selected shard metadata mismatch"):
            self.read()

    def test_duplicate_selected_names_fail_as_ambiguous(self):
        changed = dict(self.records[2], name=self.records[0]["name"])
        self.replace_payload(2, [changed], update_endpoints=True)
        with self.assertRaisesRegex(ValueError, "Duplicate declaration name"):
            self.read(name=self.records[0]["name"])

    def test_empty_nonarray_or_invalid_records_fail(self):
        for replacement in ([], {"not": "array"}, [None], [{"name": "A.z"}],
                            [{"name": 42, "module": "Module.Target"}]):
            with self.subTest(replacement=replacement):
                self.replace_payload(0, replacement)
                with self.assertRaises(ValueError):
                    self.read()

    def test_module_and_name_absence_fail_without_prefix_fallback(self):
        for kwargs in ({"module": "Module"}, {"name": "A.missing"},
                       {"name": "Unrelated.secret"}, {"module": "A", "name": "A.z"}):
            with self.subTest(kwargs=kwargs), self.assertRaisesRegex(ValueError, "absent"):
                self.read(**kwargs)

    def test_unselected_payloads_are_never_opened_or_claimed_valid(self):
        other_path = self.directory / self.index["shards"][1]["path"]
        other_path.write_bytes(b"deliberately corrupt unselected payload")
        with mock.patch.object(prototype, "read_payload", wraps=prototype.read_payload) as read:
            result = self.read()
        opened = [call.args[1]["path"] for call in read.call_args_list]
        self.assertEqual(opened, [self.index["shards"][0]["path"],
                                  self.index["shards"][2]["path"]])
        self.assertFalse(result["whole_archive_revalidated"])
        self.assertIn("Unselected shard payloads", result["scope"])

    def test_empty_and_legacy_exports_fail_selective_lookup(self):
        self.setup_export(records=[])
        with self.assertRaisesRegex(ValueError, "module is absent"):
            self.read()
        self.index = []
        self.reanchor_index()
        with self.assertRaisesRegex(ValueError, "index must be an object"):
            self.read()

    def test_malformed_index_metadata_is_rejected(self):
        old = copy.deepcopy(self.index)
        for key, value in (("modules", ["Module.Target", "Module.Target"]),
                           ("modules", []), ("encoding", "unknown"),
                           ("stored_bytes", True), ("record_start", False),
                           ("declaration_count", 0)):
            with self.subTest(key=key, value=value):
                self.index = copy.deepcopy(old)
                self.index["shards"][0][key] = value
                self.reanchor_index()
                with self.assertRaises(ValueError):
                    self.read()

    def test_cli_success_and_failure_do_not_mutate_artifacts(self):
        before = {p.relative_to(self.directory): p.read_bytes()
                  for p in self.directory.rglob("*") if p.is_file()}
        args = [sys.executable, str(Path(prototype.__file__)), str(self.directory),
                "--module", "Module.Target", "--name", "A.z",
                "--report-sha256", self.anchor]
        successful = subprocess.run(args, capture_output=True, check=False)
        self.assertEqual(successful.returncode, 0, successful.stderr.decode())
        self.assertEqual(json.loads(successful.stdout)["records"], [self.records[0]])
        args[-1] = "0" * 64
        failed = subprocess.run(args, capture_output=True, check=False)
        self.assertEqual(failed.returncode, 1)
        self.assertEqual(failed.stdout, b"")
        self.assertIn(b"Known report hash mismatch", failed.stderr)
        after = {p.relative_to(self.directory): p.read_bytes()
                 for p in self.directory.rglob("*") if p.is_file()}
        self.assertEqual(before, after)

    def test_cli_rejects_missing_explicit_anchor(self):
        result = subprocess.run(
            [sys.executable, str(Path(prototype.__file__)), str(self.directory),
             "--module", "Module.Target"], capture_output=True, check=False)
        self.assertEqual(result.returncode, 2)
        self.assertEqual(result.stdout, b"")
        self.assertIn(b"--report-sha256", result.stderr)


if __name__ == "__main__":
    unittest.main()
