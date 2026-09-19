"""Verifier journal regression tests; install as script/test_verify_journal.py."""

from contextlib import ExitStack, redirect_stdout
import hashlib
import io
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch


import verify


class JournalTest(unittest.TestCase):
    def setUp(self):
        self.stack = ExitStack()
        self.addCleanup(self.stack.close)
        self.root = Path(self.stack.enter_context(tempfile.TemporaryDirectory()))
        self.stack.enter_context(patch.object(verify, "ROOT", self.root))
        self.stack.enter_context(redirect_stdout(io.StringIO()))
        self.output = self.root / "work/verification"

    def create(self):
        return verify.Verification(self.output)

    def partial(self):
        return json.loads((self.output / "report.partial.json").read_text())

    def mock_child(self, result=None):
        if result is None:
            result = subprocess.CompletedProcess(["fixture"], 7, b"alpha\x00\xff", b"error\n")
        return self.stack.enter_context(patch.object(verify.subprocess, "run", return_value=result))

    def mark_required(self, verification):
        verification.checks.update({name: {"status": "passed"}
                                    for name in verify.REQUIRED_FINAL_CHECKS})

    def test_initial_and_check_snapshots_are_partial(self):
        verification = self.create()
        initial = self.partial()
        self.assertEqual(initial["checkpoint"]["phase"], "initialized")
        self.assertEqual(initial["checkpoint"]["sequence"], 1)
        verification.check("fixture", False, reason="observed failure")
        saved = self.partial()
        self.assertEqual(saved["checks"]["fixture"]["status"], "failed")
        self.assertEqual(saved["status"], "incomplete")
        self.assertTrue(saved["partial"])
        self.assertNotIn("exit_status", saved)
        self.assertNotIn("finished_at", saved)
        self.assertFalse((self.output / "report.json").exists())

    def test_failed_check_detail_survives_later_validation_exception(self):
        verification = self.create()
        detail = {"observed_count": 3, "expected_count": 4,
                  "mismatches": [{"name": "fixture", "reason": "missing field"}]}
        with self.assertRaises(AssertionError):
            verification.check("content_assertion", False, **detail)
            raise AssertionError("fixture downstream validation failure")
        saved = self.partial()["checks"]["content_assertion"]
        self.assertEqual(saved, {"status": "failed", **detail})
        self.assertFalse((self.output / "report.json").exists())

    def test_source_identity_precedes_dependency_probe(self):
        verification = self.create()
        before = {"fixture.lean": "source-hash"}

        def dependency(stage):
            saved = self.partial()
            self.assertEqual(saved["source_content_sha256"], before)
            self.assertEqual(saved["checkpoint"]["phase"], "source_identity_before_captured")
            return {"packages": [], "manifest": {"packages": []}}

        with patch.object(verify, "source_manifest", return_value=before), \
                patch.object(verification, "dependency_snapshot", side_effect=dependency):
            verification.capture_inputs(["Fixture"])
        self.assertEqual(self.partial()["dependency_identity_before"], verification.before_dependencies)

    def test_dependency_lock_and_override_identity_precede_first_child(self):
        verification = self.create()
        (self.root / ".lake").mkdir()
        manifest = {"packagesDir": ".lake/packages", "packages": [
            {"name": "fixture", "type": "git", "rev": "abc", "url": "local-fixture"}]}
        overrides = {"packages": [{"name": "fixture", "type": "path", "dir": "local"}]}
        (self.root / "lake-manifest.json").write_text(json.dumps(manifest))
        (self.root / ".lake/package-overrides.json").write_text(json.dumps(overrides))

        def child(args, **kwargs):
            saved = self.partial()["dependency_identity_before_in_progress"]
            self.assertEqual(saved["manifest"], manifest)
            self.assertEqual(saved["package_overrides"]["content"], overrides["packages"])
            self.assertEqual(saved["lake_manifest_sha256"], hashlib.sha256(
                (self.root / "lake-manifest.json").read_bytes()).hexdigest())
            return subprocess.CompletedProcess(args, 0, b"abc\n" if "rev-parse" in args else b"", b"")

        with patch.object(verify.subprocess, "run", side_effect=child):
            snapshot = verification.dependency_snapshot("before")
        self.assertEqual(snapshot["packages"][0]["status"], "passed")
        self.assertNotIn("dependency_identity_before_in_progress", self.partial())

    def test_interrupted_child_has_only_launch_intent(self):
        verification = self.create()

        def child(*args, **kwargs):
            active = self.partial()["checkpoint"]["active_command"]
            self.assertEqual(active["state"], "launch_intent")
            self.assertIsNone(active["exit_status"])
            raise KeyboardInterrupt("fixture interruption")

        with patch.object(verify.subprocess, "run", side_effect=child):
            with self.assertRaises(KeyboardInterrupt):
                verification.run("interrupted", ["fixture"], cwd=self.root)
        self.assertEqual(self.partial()["commands"], [])
        self.assertIsNone(self.partial()["checkpoint"]["active_command"]["exit_status"])

    def test_exit_is_saved_before_hashing_and_log_is_saved_before_completion(self):
        verification = self.create()
        self.mock_child()
        original_hash = verify.sha256
        original_log = verify.write_command_log

        def digest(data):
            active = self.partial()["checkpoint"]["active_command"]
            self.assertEqual(active["exit_status"], 7)
            self.assertEqual(active["stream_hash_status"], "pending")
            self.assertEqual(active["stdout_bytes"], len(b"alpha\x00\xff"))
            self.assertIsInstance(active["process_duration_seconds"], float)
            return original_hash(data)

        def log(*args):
            saved = self.partial()
            self.assertEqual(saved["commands"], [])
            active = saved["checkpoint"]["active_command"]
            self.assertEqual(active["stream_hash_status"], "complete")
            self.assertEqual(active["log_status"], "pending")
            self.assertEqual(active["stdout_sha256"], original_hash(b"alpha\x00\xff"))
            return original_log(*args)

        with patch.object(verify, "sha256", side_effect=digest), \
                patch.object(verify, "write_command_log", side_effect=log):
            result = verification.run("observed", ["fixture"], cwd=self.root)
        saved = self.partial()
        self.assertEqual(result.returncode, 7)
        self.assertIsNone(saved["checkpoint"]["active_command"])
        self.assertEqual(saved["commands"][0]["exit_status"], 7)
        self.assertEqual(saved["commands"][0]["stderr_sha256"], original_hash(b"error\n"))
        self.assertTrue((self.output / saved["commands"][0]["log"]).is_file())

    def test_hash_failure_retains_observed_exit_without_hash_claim(self):
        verification = self.create()
        self.mock_child()
        with patch.object(verify, "sha256", side_effect=MemoryError("fixture hash failure")):
            with self.assertRaises(MemoryError):
                verification.run("hash-failure", ["fixture"], cwd=self.root)
        saved = self.partial()
        self.assertEqual(saved["commands"], [])
        active = saved["checkpoint"]["active_command"]
        self.assertEqual(active["exit_status"], 7)
        self.assertEqual(active["stream_hash_status"], "pending")
        self.assertNotIn("stdout_sha256", active)

    def test_log_failure_retains_hashes_but_no_completed_command(self):
        verification = self.create()
        child = self.mock_child()
        with patch.object(verify, "write_command_log", side_effect=OSError("fixture disk full")):
            with self.assertRaises(OSError):
                verification.run("log-failure", ["fixture"], cwd=self.root)
        saved = self.partial()
        self.assertEqual(saved["commands"], [])
        self.assertEqual(saved["checkpoint"]["active_command"]["stream_hash_status"], "complete")
        self.assertEqual(saved["checkpoint"]["active_command"]["log_status"], "pending")
        with self.assertRaises(verify.CheckpointFailure):
            verification.run("must-not-start", ["fixture"], cwd=self.root)
        self.assertEqual(child.call_count, 1)

    def test_failed_replace_preserves_prior_snapshot_and_stops_work(self):
        verification = self.create()
        before = (self.output / "report.partial.json").read_bytes()
        with patch.object(verify.os, "replace", side_effect=OSError("fixture rename failure")):
            with self.assertRaises(verify.CheckpointFailure):
                verification.check("not-committed", True)
        self.assertEqual((self.output / "report.partial.json").read_bytes(), before)
        self.assertTrue(list(self.output.glob(".report.partial.json.*.tmp")))
        self.assertTrue(verification.journal_failed)
        with self.assertRaises(verify.CheckpointFailure):
            verification.finish()
        self.assertFalse((self.output / "report.json").exists())

    def test_interrupted_serialization_keeps_previous_checkpoint(self):
        verification = self.create()
        before = (self.output / "report.partial.json").read_bytes()

        def torn_json(data, stream, **kwargs):
            stream.write('{"partial":')
            raise KeyboardInterrupt("fixture mid-write interruption")

        with patch.object(verify.json, "dump", side_effect=torn_json):
            with self.assertRaises(KeyboardInterrupt):
                verification.check("interrupted-write", True)
        self.assertEqual((self.output / "report.partial.json").read_bytes(), before)
        self.assertTrue(list(self.output.glob(".report.partial.json.*.tmp")))
        self.assertTrue(verification.journal_failed)

    def test_log_sync_failure_keeps_command_artifact_pending(self):
        verification = self.create()
        self.mock_child()
        original_fsync = verify.os.fsync

        def fsync(descriptor):
            if any((self.output / "log").iterdir()):
                raise OSError("fixture log sync failure")
            return original_fsync(descriptor)

        with patch.object(verify.os, "fsync", side_effect=fsync):
            with self.assertRaises(OSError):
                verification.run("sync-failure", ["fixture"], cwd=self.root)
        saved = self.partial()
        self.assertEqual(saved["commands"], [])
        self.assertEqual(saved["checkpoint"]["active_command"]["log_status"], "pending")

    def test_artifact_finalization_crash_retains_pre_finalization_checkpoint(self):
        verification = self.create()

        def artifacts(*args):
            saved = self.partial()
            self.assertEqual(saved["checkpoint"]["phase"], "before_artifact_finalization")
            self.assertEqual(saved["checks"]["clean_project_build"]["status"], "not_run")
            raise MemoryError("fixture finalization failure")

        with patch.object(verify, "check_report_artifacts", side_effect=artifacts):
            with self.assertRaises(MemoryError):
                verification.finish()
        self.assertFalse((self.output / "report.json").exists())

    def test_missing_gate_cannot_pass_even_with_designated_endpoints(self):
        verification = self.create()
        self.mark_required(verification)
        del verification.checks["clean_project_build"]
        with patch.object(verify, "check_report_artifacts", return_value={}):
            self.assertEqual(verification.finish(), 2)
        self.assertEqual(json.loads((self.output / "report.json").read_text())["status"], "incomplete")

    def test_atomic_final_report_remains_distinct_from_incomplete_checkpoint(self):
        verification = self.create()
        self.mark_required(verification)
        with patch.object(verify, "check_report_artifacts", return_value={"fixture": True}):
            self.assertEqual(verification.finish(), 0)
        final = json.loads((self.output / "report.json").read_text())
        partial = self.partial()
        self.assertEqual(final["status"], "mechanical_checks_passed")
        self.assertIn("pending or unregistered artifacts are not covered",
                      final["checks"]["serialized_artifact_integrity"]["scope"])
        self.assertEqual(final["run_id"], partial["run_id"])
        self.assertNotIn("partial", final)
        self.assertEqual(partial["status"], "incomplete")
        self.assertNotIn("finished_at", partial)
        self.assertNotIn("exit_status", partial)
        self.assertFalse(list(self.output.glob(".*.tmp")))

    def test_final_replace_failure_never_publishes_a_final_report(self):
        verification = self.create()
        self.mark_required(verification)
        original = verify.os.replace

        def replace(source, destination):
            if Path(destination).name == "report.json":
                raise OSError("fixture final replace failure")
            return original(source, destination)

        with patch.object(verify, "check_report_artifacts", return_value={}), \
                patch.object(verify.os, "replace", side_effect=replace):
            with self.assertRaises(OSError):
                verification.finish()
        self.assertEqual(self.partial()["checkpoint"]["phase"], "final_report_ready")
        self.assertFalse((self.output / "report.json").exists())
        self.assertTrue(list(self.output.glob(".report.json.*.tmp")))

    def test_post_replace_sync_failure_does_not_claim_launcher_completion(self):
        verification = self.create()
        self.mark_required(verification)
        original_fsync = verify.os.fsync

        def fsync(descriptor):
            if (self.output / "report.json").exists():
                raise OSError("fixture post-replace directory sync failure")
            return original_fsync(descriptor)

        with patch.object(verify, "check_report_artifacts", return_value={}), \
                patch.object(verify.os, "fsync", side_effect=fsync):
            with self.assertRaises(OSError):
                verification.finish()
        final = json.loads((self.output / "report.json").read_text())
        self.assertEqual(final["status"], "mechanical_checks_passed")
        self.assertIn("not an observed launcher exit", final["final_report_semantics"]["exit_status"])
        self.assertIn("remains unknown", final["final_report_semantics"]["publication"])
        self.assertEqual(self.partial()["status"], "incomplete")
        self.assertFalse(self.partial()["checkpoint"]["final_report_published"])

    def test_archive_accepts_partial_and_preserves_it(self):
        self.create()
        old = (self.output / "report.partial.json").read_bytes()
        second = self.create()
        archived = Path(second.report["retained_previous_verification_report"])
        self.assertEqual((archived / "report.partial.json").read_bytes(), old)
        self.assertNotEqual(json.loads(old)["run_id"], self.partial()["run_id"])

    def test_archive_refuses_unrecognized_or_torn_temporary(self):
        self.create()
        unexpected = self.output / ".report.partial.json.orphan.tmp"
        unexpected.write_text("incomplete")
        with self.assertRaisesRegex(ValueError, "non-verification"):
            self.create()
        self.assertTrue(unexpected.exists())

    def test_archive_preserves_only_generated_regular_atomic_temporaries(self):
        self.create()
        temporaries = {}
        for basename in ("report.partial.json", "report.json", ".verification-output.json"):
            name = "." + basename + "." + "a" * 32 + ".tmp"
            data = b'{"possibly incomplete":\xff'
            (self.output / name).write_bytes(data)
            temporaries[name] = data
        second = self.create()
        archived = Path(second.report["retained_previous_verification_report"])
        for name, data in temporaries.items():
            self.assertEqual((archived / name).read_bytes(), data)

    def test_archive_rejects_matching_temporary_symlink_and_directory(self):
        self.create()
        name = ".report.partial.json." + "b" * 32 + ".tmp"
        path = self.output / name
        outside = self.root / "outside"
        outside.write_text("unrelated")
        path.symlink_to(outside)
        with self.assertRaisesRegex(ValueError, "non-verification"):
            self.create()
        self.assertTrue(path.is_symlink())
        path.unlink()
        path.mkdir()
        with self.assertRaisesRegex(ValueError, "non-verification"):
            self.create()
        self.assertTrue(path.is_dir())

    def test_atomic_temporary_alone_cannot_establish_archive_ownership(self):
        self.output.mkdir(parents=True)
        name = "..verification-output.json." + "c" * 32 + ".tmp"
        (self.output / name).write_text(json.dumps({"unit_root": str(self.root)}))
        with self.assertRaisesRegex(ValueError, "no verification report or ownership marker"):
            self.create()
        self.assertTrue((self.output / name).exists())

    def main_fixture(self, *, finish_error=None):
        test = self

        class FixtureVerification:
            def __init__(self, output):
                self.report, self.checks = {}, {}
                self.journal_failed, self.active_command = False, None

            def capture_inputs(self, modules):
                pass

            def run(self, *args, **kwargs):
                if args[0] == "verification-artifact-regression":
                    command = args[1]
                    test.assertEqual(command[command.index("-p") + 1], "test_verif*.py")
                return subprocess.CompletedProcess([], 0, b"fixture", b"")

            def check(self, name, passed, **detail):
                self.checks[name] = {"status": "passed" if passed else "failed"}

            def sources(self):
                pass

            def dependencies(self):
                return []

            def build_and_audit(self, *args):
                pass

            def revalidate_inputs(self, modules):
                test.assertTrue((test.root / ".lake/verification.lock").exists())

            def finish(self):
                test.assertTrue((test.root / ".lake/verification.lock").exists())
                if finish_error:
                    raise finish_error
                return 2

        with patch.object(verify, "Verification", FixtureVerification), \
                patch.object(sys, "argv", ["verify", "--module", "Fixture", "--output", str(self.output)]):
            return verify.main()

    def test_lock_covers_finish_success(self):
        self.assertEqual(self.main_fixture(), 2)
        self.assertFalse((self.root / ".lake/verification.lock").exists())

    def test_lock_covers_finish_failure(self):
        with self.assertRaises(MemoryError):
            self.main_fixture(finish_error=MemoryError("fixture"))
        self.assertFalse((self.root / ".lake/verification.lock").exists())


if __name__ == "__main__":
    unittest.main(verbosity=2)
