"""Regressions for pinned, patched vendor source verification; no Lean invocation."""

from contextlib import contextmanager, redirect_stdout
from copy import deepcopy
import difflib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile
import unittest
from unittest.mock import patch

import verify


PRODUCTION_LOCAL_PREFIXES = set(verify.LOCAL_MODULE_ROOTS)


class VendorVerificationTest(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name).resolve()
        self.descriptors = {
            "FixedPointTheorems": {
                "root": "vendor/fixed-point",
                "repository": "harfe/fixed-point-theorems-lean4",
                "check": "vendored_fixed_point_source",
                "log_prefix": "vendor",
            },
            "Homogenization": {
                "root": "vendor/elliptic",
                "repository": "scottnarmstrong/CoarseGraining",
                "check": "vendored_elliptic_source",
                "log_prefix": "vendor-elliptic",
            },
        }
        self.fixtures = {}
        self.output_number = 0
        for name in ("ENTRY.md", "ACCEPTANCE.md", "FORMALIZATION.md", "lakefile.toml",
                     "lake-manifest.json", "lean-toolchain"):
            (self.root / name).write_text("fixture\n")
        (self.root / "input").mkdir()
        (self.root / "script").mkdir()
        (self.root / "work").mkdir()
        (self.root / "ConjectureD").mkdir()
        (self.root / "ConjectureD/Entry.lean").write_text(
            "import FixedPointTheorems.Main\npublic import Homogenization.Main\n"
            "import Mathlib.Data.Nat.Basic\n")
        (self.root / "ConjectureD/Unused.lean").write_text("-- outside selected closure\n")
        candidates = []
        for prefix, descriptor in self.descriptors.items():
            fixture = self.make_fixture(prefix, descriptor)
            self.fixtures[prefix] = fixture
            candidates.append({"repository": descriptor["repository"], "commit": fixture["commit"]})
        self.source_map = {"formal_library_candidates": candidates}
        self.save_source_map()
        local_roots = {"ConjectureD": self.root,
                       **{prefix: self.root / item["root"]
                          for prefix, item in self.descriptors.items()}}
        for name, value in (("ROOT", self.root), ("VENDORED_LIBRARIES", self.descriptors),
                            ("LOCAL_MODULE_ROOTS", local_roots)):
            replacement = patch.object(verify, name, value)
            replacement.start()
            self.addCleanup(replacement.stop)

    def git(self, directory, *args):
        environment = dict(os.environ)
        environment.update(GIT_CONFIG_NOSYSTEM="1", GIT_CONFIG_GLOBAL=os.devnull,
                           GIT_AUTHOR_NAME="Vendor fixture", GIT_AUTHOR_EMAIL="fixture@example.invalid",
                           GIT_COMMITTER_NAME="Vendor fixture",
                           GIT_COMMITTER_EMAIL="fixture@example.invalid")
        return subprocess.run(
            ["git", "-c", "core.hooksPath=" + os.devnull, "-c", "commit.gpgsign=false",
             "-C", str(directory), *args],
            env=environment, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE).stdout

    def make_fixture(self, prefix, descriptor):
        upstream = self.root / "upstream" / prefix
        upstream.mkdir(parents=True)
        self.git(upstream, "init", "-q")
        originals = {
            f"{prefix}/Main.lean": f"import {prefix}.Helper\n".encode(),
            f"{prefix}/Helper.lean": f"namespace {prefix}\ndef witness : Nat := 1\nend {prefix}\n".encode(),
            "LICENSE": b"Fixture license notice\n",
        }
        current = dict(originals)
        helper = f"{prefix}/Helper.lean"
        current[helper] = originals[helper].replace(b":= 1", b":= 2")
        for name, content in originals.items():
            destination = upstream / name
            destination.parent.mkdir(parents=True, exist_ok=True)
            destination.write_bytes(content)
        self.git(upstream, "add", ".")
        self.git(upstream, "commit", "-qm", "Original fixture")
        commit = self.git(upstream, "rev-parse", "HEAD").decode().strip()
        vendor = self.root / descriptor["root"]
        for name, content in current.items():
            destination = vendor / name
            destination.parent.mkdir(parents=True, exist_ok=True)
            destination.write_bytes(content)
        patch_path = self.root / "work" / f"{prefix}.patch"
        patch_path.write_text("".join(difflib.unified_diff(
            originals[helper].decode().splitlines(keepends=True),
            current[helper].decode().splitlines(keepends=True),
            fromfile="a/" + helper, tofile="b/" + helper)))
        provenance = {
            "schema_version": 1,
            "repository": "https://github.com/" + descriptor["repository"] + ".git",
            "commit": commit,
            "upstream_local_repository": str(upstream.relative_to(self.root)),
            "license": "fixture-only",
            "patch": {"path": str(patch_path.relative_to(self.root)),
                      "sha256": verify.sha256(patch_path.read_bytes())},
            "files": [
                {"path": name, "upstream_git_blob_sha1": verify.git_blob_hash(content),
                 "upstream_sha256": verify.sha256(content), "sha256": verify.sha256(current[name])}
                for name, content in originals.items()
            ],
        }
        (vendor / "PROVENANCE.json").write_text(json.dumps(provenance))
        return {"vendor": vendor, "upstream": upstream, "patch": patch_path,
                "commit": commit, "helper": helper, "provenance": provenance}

    def save_source_map(self):
        (self.root / "input/source-manifest.json").write_text(json.dumps(self.source_map))

    @contextmanager
    def changed_provenance(self, prefix):
        path = self.fixtures[prefix]["vendor"] / "PROVENANCE.json"
        original = path.read_bytes()
        value = deepcopy(self.fixtures[prefix]["provenance"])
        try:
            yield value, path
        finally:
            path.write_bytes(original)

    def validate(self):
        self.output_number += 1
        verifier = verify.Verification(self.root / f"result-{self.output_number}")
        with redirect_stdout(io.StringIO()):
            verifier.vendored_sources()
        return verifier

    def assert_rejected(self, prefix):
        verifier = self.validate()
        self.assertEqual(verifier.checks[self.descriptors[prefix]["check"]]["status"], "failed")
        for other, descriptor in self.descriptors.items():
            if other != prefix:
                self.assertEqual(verifier.checks[descriptor["check"]]["status"], "passed")
        return verifier.checks[self.descriptors[prefix]["check"]]

    def test_both_pinned_vendors_reconstruct_with_separate_checks_and_logs(self):
        verifier = self.validate()
        for descriptor in self.descriptors.values():
            record = verifier.checks[descriptor["check"]]
            self.assertEqual(record["status"], "passed")
            self.assertEqual(record["patch"]["application_status"], "passed")
            self.assertTrue(all(item["patch_reconstruction_status"] == "passed" for item in record["files"]))
            self.assertIn(descriptor["log_prefix"] + "-apply-compatibility-patch",
                          [item["label"] for item in verifier.commands])
        self.assertEqual(len({item["log"] for item in verifier.commands}), len(verifier.commands))

    def test_modified_current_source_is_rejected(self):
        for prefix, fixture in self.fixtures.items():
            with self.subTest(prefix=prefix):
                path = fixture["vendor"] / fixture["helper"]
                original = path.read_bytes()
                path.write_bytes(original + b"-- unrecorded edit\n")
                record = self.assert_rejected(prefix)
                self.assertTrue(any(item["vendored_identity_status"] == "failed" for item in record["files"]))
                path.write_bytes(original)

    def test_changed_original_hash_or_blob_identity_is_rejected(self):
        for prefix in self.fixtures:
            for field, wrong in (("upstream_sha256", "0" * 64), ("upstream_git_blob_sha1", "0" * 40)):
                with self.subTest(prefix=prefix, field=field), self.changed_provenance(prefix) as (data, path):
                    data["files"][0][field] = wrong
                    path.write_text(json.dumps(data))
                    record = self.assert_rejected(prefix)
                    self.assertEqual(record["patch"]["application_status"], "not_run")

    def test_changed_current_hash_in_metadata_is_rejected(self):
        for prefix in self.fixtures:
            with self.subTest(prefix=prefix), self.changed_provenance(prefix) as (data, path):
                data["files"][0]["sha256"] = "0" * 64
                path.write_text(json.dumps(data))
                self.assert_rejected(prefix)

    def test_rehashed_current_edit_still_fails_patch_reconstruction(self):
        for prefix, fixture in self.fixtures.items():
            with self.subTest(prefix=prefix), self.changed_provenance(prefix) as (data, path):
                source = fixture["vendor"] / fixture["helper"]
                original = source.read_bytes()
                source.write_bytes(original.replace(b":= 2", b":= 3"))
                next(item for item in data["files"] if item["path"] == fixture["helper"])["sha256"] = \
                    verify.sha256(source.read_bytes())
                path.write_text(json.dumps(data))
                record = self.assert_rejected(prefix)
                self.assertTrue(any(item["patch_reconstruction_status"] == "failed" for item in record["files"]))
                source.write_bytes(original)

    def test_extra_lean_source_and_duplicate_manifest_entry_are_rejected(self):
        for prefix, fixture in self.fixtures.items():
            with self.subTest(prefix=prefix, case="extra"):
                extra = fixture["vendor"] / prefix / "Unlisted.lean"
                extra.write_text("-- unlisted source\n")
                record = self.assert_rejected(prefix)
                self.assertIn(f"{prefix}/Unlisted.lean", record["missing_manifest_entries"])
                extra.unlink()
            with self.subTest(prefix=prefix, case="duplicate"), self.changed_provenance(prefix) as (data, path):
                data["files"].append(deepcopy(data["files"][0]))
                path.write_text(json.dumps(data))
                self.assert_rejected(prefix)

    def test_patch_hash_and_hash_consistent_wrong_patch_are_rejected(self):
        for prefix, fixture in self.fixtures.items():
            with self.subTest(prefix=prefix, case="hash"), self.changed_provenance(prefix) as (data, path):
                data["patch"]["sha256"] = "0" * 64
                path.write_text(json.dumps(data))
                self.assert_rejected(prefix)
            with self.subTest(prefix=prefix, case="content"), self.changed_provenance(prefix) as (data, path):
                original = fixture["patch"].read_bytes()
                fixture["patch"].write_bytes(original.replace(b"+def witness : Nat := 2", b"+def witness : Nat := 3"))
                data["patch"]["sha256"] = verify.sha256(fixture["patch"].read_bytes())
                path.write_text(json.dumps(data))
                record = self.assert_rejected(prefix)
                self.assertTrue(any(item["patch_reconstruction_status"] == "failed" for item in record["files"]))
                fixture["patch"].write_bytes(original)

    def test_wrong_source_map_pin_or_repository_is_rejected(self):
        for prefix, descriptor in self.descriptors.items():
            with self.subTest(prefix=prefix, case="pin"):
                candidate = next(item for item in self.source_map["formal_library_candidates"]
                                 if item["repository"] == descriptor["repository"])
                original = candidate["commit"]
                candidate["commit"] = "f" * 40
                self.save_source_map()
                self.assertFalse(self.assert_rejected(prefix)["pin_matches_source_map"])
                candidate["commit"] = original
                self.save_source_map()
            with self.subTest(prefix=prefix, case="repository"), self.changed_provenance(prefix) as (data, path):
                data["repository"] = "https://github.com/unrelated/repository.git"
                path.write_text(json.dumps(data))
                self.assertFalse(self.assert_rejected(prefix)["pin_matches_source_map"])

    def test_source_and_patch_path_escape_are_rejected(self):
        for prefix in self.fixtures:
            for kind in ("source", "patch"):
                with self.subTest(prefix=prefix, kind=kind), self.changed_provenance(prefix) as (data, path):
                    if kind == "source":
                        data["files"][0]["path"] = "../outside.lean"
                    else:
                        data["patch"]["path"] = "../outside.patch"
                    path.write_text(json.dumps(data))
                    with self.assertRaisesRegex(ValueError, "escapes"):
                        self.validate()

    def test_symlinked_source_escape_is_rejected(self):
        for prefix, fixture in self.fixtures.items():
            with self.subTest(prefix=prefix):
                source = fixture["vendor"] / fixture["helper"]
                original = source.read_bytes()
                outside = self.root / f"{prefix}-outside.lean"
                outside.write_bytes(original)
                source.unlink()
                source.symlink_to(outside)
                with self.assertRaisesRegex(ValueError, "escapes"):
                    self.validate()
                source.unlink()
                source.write_bytes(original)

    def test_module_closure_includes_both_vendor_roots_only_as_imported(self):
        expected = {self.root / "ConjectureD/Entry.lean"}
        for prefix, fixture in self.fixtures.items():
            expected |= {fixture["vendor"] / prefix / name for name in ("Main.lean", "Helper.lean")}
        self.assertEqual(set(verify.project_source_closure(["ConjectureD.Entry"])), expected)
        self.assertEqual(verify.local_module_path("Homogenization.Helper"),
                         self.fixtures["Homogenization"]["vendor"] / "Homogenization/Helper.lean")

    def test_source_manifest_hashes_both_vendor_metadata_and_patches(self):
        baseline = verify.source_manifest(["ConjectureD.Entry"])
        self.assertNotIn("ConjectureD/Unused.lean", baseline)
        for prefix, fixture in self.fixtures.items():
            paths = [fixture["vendor"] / "LICENSE", fixture["vendor"] / "PROVENANCE.json", fixture["patch"]]
            for path in paths:
                with self.subTest(prefix=prefix, path=path.name):
                    key = str(path.relative_to(self.root))
                    self.assertEqual(baseline[key], verify.sha256(path.read_bytes()))
                    original = path.read_bytes()
                    path.write_bytes(original + b"\n")
                    changed = verify.source_manifest(["ConjectureD.Entry"])
                    self.assertNotEqual(baseline[key], changed[key])
                    path.write_bytes(original)


class VendorAuditCoverageTest(unittest.TestCase):
    def test_lean_audit_defining_module_prefixes_match_python_local_roots(self):
        source = Path(__file__).with_name("audit.lean").read_text()
        prefixes = set(re.findall(r"\(`([A-Za-z0-9_]+)\)\.isPrefixOf moduleName", source))
        self.assertEqual(prefixes, PRODUCTION_LOCAL_PREFIXES)


if __name__ == "__main__":
    unittest.main()
