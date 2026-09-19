"""Integrity regressions for lossless verification packaging; no Lean shortcuts."""

import json
import io
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

import verification_artifact as artifact
import verify


class ArtifactTest(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary.cleanup)
        self.directory = Path(self.temporary.name)
        self.records = [
            {"name": f"Test.d{i}", "module": "Test.A" if i % 2 else "Test.B",
             "complete_type": "∀ (x : ℂ), x = x", "definition": None,
             "axioms": ["propext"], "arbitrary_future_field": {"proof": "p" * (17 + i)}}
            for i in range(7)]

    def write_index(self, index):
        (self.directory / "declaration.json").write_bytes(artifact.json_bytes(index))

    def test_lossless_order_fields_unicode_and_reconstruction(self):
        index = artifact.write_declarations(self.directory, self.records, target=800)
        self.assertGreater(len(index["shards"]), 1)
        recovered = artifact.read_declarations(self.directory)
        self.assertEqual(recovered, self.records)
        self.assertEqual(artifact.json_bytes(recovered), artifact.json_bytes(self.records))
        self.assertEqual(index["reconstructed_json_sha256"], artifact.sha256(artifact.json_bytes(self.records)))

    def test_oversized_declaration_stays_complete_and_gzip_is_deterministic(self):
        index = artifact.write_declarations(self.directory, self.records, target=1)
        original = [(self.directory / shard["path"]).read_bytes() for shard in index["shards"]]
        self.assertTrue(all(shard["encoding"] == "gzip" for shard in index["shards"]))
        repeated = artifact.write_declarations(self.directory, self.records, target=1)
        self.assertEqual(index, repeated)
        self.assertEqual(original, [(self.directory / shard["path"]).read_bytes()
                                    for shard in repeated["shards"]])
        self.assertEqual(artifact.read_declarations(self.directory), self.records)

    def test_empty_and_legacy_export(self):
        artifact.write_declarations(self.directory, [])
        self.assertEqual(artifact.read_declarations(self.directory), [])
        self.write_index(self.records)
        self.assertEqual(artifact.read_declarations(self.directory), self.records)

    def test_unanchored_legacy_read_does_not_require_canonical_reencoding(self):
        # Existing plain-array reads return parsed data even if an unrelated
        # string cannot be re-encoded by the current canonical UTF-8 writer.
        legacy = [*self.records, {"name": "Legacy.unrelated", "text": "\ud800"}]
        (self.directory / "declaration.json").write_text(json.dumps(legacy))
        export = {"declaration_count": 0,
                  "index_sha256": artifact.sha256((self.directory / "declaration.json").read_bytes()),
                  "reconstructed_json_sha256": "0" * 64}
        with patch.object(artifact, "json_bytes", side_effect=AssertionError("unexpected reencoding")):
            self.assertEqual(artifact.read_declarations(self.directory), legacy)
            with self.assertRaisesRegex(ValueError, "disagrees with verification report"):
                artifact.read_report_declarations(self.directory, export)

    def test_changed_shard_bytes_are_rejected(self):
        index = artifact.write_declarations(self.directory, self.records)
        shard = self.directory / index["shards"][0]["path"]
        shard.write_bytes(shard.read_bytes().replace(b"propext", b"sorryAx"))
        with self.assertRaisesRegex(ValueError, "hash or size"):
            artifact.read_declarations(self.directory)

    def test_missing_shard_is_rejected(self):
        index = artifact.write_declarations(self.directory, self.records)
        (self.directory / index["shards"][0]["path"]).unlink()
        with self.assertRaises(FileNotFoundError):
            artifact.read_declarations(self.directory)

    def test_reordered_or_duplicated_shard_is_rejected(self):
        index = artifact.write_declarations(self.directory, self.records, target=800)
        index["shards"].reverse()
        self.write_index(index)
        with self.assertRaisesRegex(ValueError, "order, offset, or uniqueness"):
            artifact.read_declarations(self.directory)
        index["shards"].reverse()
        index["shards"].append(index["shards"][0])
        self.write_index(index)
        with self.assertRaisesRegex(ValueError, "order, offset, or uniqueness"):
            artifact.read_declarations(self.directory)

    def test_omitted_shard_and_changed_metadata_are_rejected(self):
        index = artifact.write_declarations(self.directory, self.records, target=800)
        saved = index["shards"].pop()
        self.write_index(index)
        with self.assertRaisesRegex(ValueError, "Reconstructed"):
            artifact.read_declarations(self.directory)
        index["shards"].append(saved)
        index["shards"][0]["first_name"] = "Wrong.name"
        self.write_index(index)
        with self.assertRaisesRegex(ValueError, "metadata mismatch"):
            artifact.read_declarations(self.directory)

    def test_escaping_or_symlinked_payload_is_rejected(self):
        with self.assertRaisesRegex(ValueError, "escapes"):
            artifact.contained_path(self.directory, "../outside")
        with tempfile.TemporaryDirectory() as outside:
            (self.directory / "link").symlink_to(outside, target_is_directory=True)
            with self.assertRaisesRegex(ValueError, "escapes"):
                artifact.contained_path(self.directory, "link/secret")

    def test_log_recovery_preserves_binary_streams_and_embedded_separator(self):
        stdout = b"\xff\x00" + artifact.STDERR_SEPARATOR + b"\n"
        stderr = artifact.STDERR_SEPARATOR + b"\x80failure"
        plain = artifact.write_command_log(self.directory, "log/plain.log", stdout, stderr)
        with patch.object(artifact, "LOG_COMPRESSION_THRESHOLD", 1):
            compressed = artifact.write_command_log(self.directory, "log/compressed.log", stdout, stderr)
        self.assertEqual(artifact.read_command_log(self.directory, plain), (stdout, stderr))
        self.assertEqual(artifact.read_command_log(self.directory, compressed), (stdout, stderr))
        self.assertEqual(compressed["log_artifact"]["encoding"], "gzip")
        plain["stdout_bytes"] -= 1
        with self.assertRaisesRegex(ValueError, "separator mismatch"):
            artifact.read_command_log(self.directory, plain)

    def test_log_stream_hash_and_decoded_hash_are_checked(self):
        command = artifact.write_command_log(self.directory, "log/test.log", b"ok", b"error")
        command["stderr_sha256"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "stream size or hash"):
            artifact.read_command_log(self.directory, command)
        command["log_artifact"]["decoded_sha256"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "Decoded artifact"):
            artifact.read_command_log(self.directory, command)

    def test_complete_report_integrity_and_index_hash(self):
        index = artifact.write_declarations(self.directory, self.records)
        command = artifact.write_command_log(self.directory, "log/test.log", b"ok", b"")
        report = {"schema_version": 2, "commands": [command], "checks": {
            "declaration_export": {"status": "passed", "declaration_count": len(self.records),
                "index_sha256": artifact.sha256((self.directory / "declaration.json").read_bytes()),
                "reconstructed_json_sha256": index["reconstructed_json_sha256"]}}}
        self.assertEqual(artifact.check_report_artifacts(self.directory, report),
                         {"command_log_count": 1, "declaration_count": 7})
        index["declaration_count"] = 0
        self.write_index(index)
        with self.assertRaisesRegex(ValueError, "index hash"):
            artifact.check_report_artifacts(self.directory, report)

    def test_report_load_reads_index_and_serializes_records_once(self):
        index = artifact.write_declarations(self.directory, self.records, target=800)
        index_path = self.directory / "declaration.json"
        export = {"declaration_count": len(self.records),
                  "index_sha256": artifact.sha256(index_path.read_bytes()),
                  "reconstructed_json_sha256": index["reconstructed_json_sha256"]}
        original_read = Path.read_bytes
        reads = []

        def read_bytes(path):
            reads.append(path)
            return original_read(path)

        with patch.object(Path, "read_bytes", read_bytes), \
                patch.object(artifact, "json_bytes", wraps=artifact.json_bytes) as encode:
            self.assertEqual(artifact.read_report_declarations(self.directory, export), self.records)
            self.assertEqual(reads.count(index_path), 1)
            self.assertEqual(encode.call_count, 1)
            self.assertEqual(encode.call_args.args, (self.records,))
        self.assertEqual(len(reads), 1 + len(index["shards"]))

    def test_report_count_and_canonical_digest_remain_independent_anchors(self):
        index = artifact.write_declarations(self.directory, self.records)
        export = {"declaration_count": len(self.records),
                  "index_sha256": artifact.sha256((self.directory / "declaration.json").read_bytes()),
                  "reconstructed_json_sha256": index["reconstructed_json_sha256"]}
        for field, wrong in (("declaration_count", 0), ("reconstructed_json_sha256", "0" * 64)):
            with self.subTest(field=field):
                with self.assertRaisesRegex(ValueError, "disagrees with verification report"):
                    artifact.read_report_declarations(self.directory, {**export, field: wrong})

    def test_report_loader_still_checks_index_count_and_canonical_digest(self):
        for field, wrong in (("declaration_count", 0), ("reconstructed_json_sha256", "0" * 64)):
            with self.subTest(field=field):
                index = artifact.write_declarations(self.directory, self.records)
                expected_digest = index["reconstructed_json_sha256"]
                index[field] = wrong
                self.write_index(index)
                export = {"declaration_count": len(self.records),
                          "index_sha256": artifact.sha256((self.directory / "declaration.json").read_bytes()),
                          "reconstructed_json_sha256": expected_digest}
                with self.assertRaisesRegex(ValueError, "Reconstructed declaration count or hash"):
                    artifact.read_report_declarations(self.directory, export)

    def test_successful_report_read_does_not_cache_later_shard_corruption(self):
        index = artifact.write_declarations(self.directory, self.records)
        export = {"declaration_count": len(self.records),
                  "index_sha256": artifact.sha256((self.directory / "declaration.json").read_bytes()),
                  "reconstructed_json_sha256": index["reconstructed_json_sha256"]}
        self.assertEqual(artifact.read_report_declarations(self.directory, export), self.records)
        shard = self.directory / index["shards"][0]["path"]
        shard.write_bytes(shard.read_bytes().replace(b"propext", b"sorryAx"))
        with self.assertRaisesRegex(ValueError, "hash or size"):
            artifact.read_report_declarations(self.directory, export)

    def test_report_anchored_empty_and_legacy_exports_remain_readable(self):
        for records in ([], self.records):
            with self.subTest(records=len(records)):
                self.write_index(records)
                export = {"declaration_count": len(records),
                          "index_sha256": artifact.sha256((self.directory / "declaration.json").read_bytes()),
                          "reconstructed_json_sha256": artifact.sha256(artifact.json_bytes(records))}
                self.assertEqual(artifact.read_report_declarations(self.directory, export), records)
                export["reconstructed_json_sha256"] = "0" * 64
                with self.assertRaisesRegex(ValueError, "disagrees with verification report"):
                    artifact.read_report_declarations(self.directory, export)

    def test_archive_recognizes_shards_but_rejects_unrelated_files(self):
        output = self.directory / "output"
        output.mkdir()
        artifact.write_declarations(output, self.records)
        (output / ".verification-output.json").write_text(json.dumps({"unit_root": str(self.directory)}))
        with patch.object(verify, "ROOT", self.directory):
            archive = verify.archive_previous_report(output)
            self.assertEqual(artifact.read_declarations(archive), self.records)
            output.mkdir()
            (output / "unrelated.txt").write_text("preserve this")
            with self.assertRaisesRegex(ValueError, "non-verification"):
                verify.archive_previous_report(output)
            self.assertTrue((output / "unrelated.txt").exists())

    def test_cli_export_rejects_legacy_array_substitution_in_schema2_report(self):
        index = artifact.write_declarations(self.directory, self.records)
        report = {"schema_version": 2, "checks": {"declaration_export": {
            "declaration_count": len(self.records),
            "index_sha256": artifact.sha256((self.directory / "declaration.json").read_bytes()),
            "reconstructed_json_sha256": index["reconstructed_json_sha256"]}}}
        (self.directory / "report.json").write_bytes(artifact.json_bytes(report))
        self.write_index([])
        with patch("sys.argv", ["artifact", "export", str(self.directory)]), \
                patch("sys.stderr", new_callable=io.StringIO) as error:
            self.assertEqual(artifact.main(), 1)
            self.assertIn("index hash mismatch", error.getvalue())

    def test_failed_export_with_unanchored_saved_artifact_is_rejected(self):
        artifact.write_declarations(self.directory, self.records)
        report = {"schema_version": 2, "commands": [],
                  "checks": {"declaration_export": {"status": "not_run"}}}
        with self.assertRaisesRegex(ValueError, "report-anchored index hash"):
            artifact.check_report_artifacts(self.directory, report)


if __name__ == "__main__":
    unittest.main()
