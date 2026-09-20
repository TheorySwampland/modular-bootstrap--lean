#!/usr/bin/env python3
"""Rebuild and inspect the delivered Lean sources; never infer an absent endpoint.

Run with ``uv run python script/verify.py`` from the unit root. Exit 0 means all
implemented-source checks passed AND designated construction endpoints exist;
exit 2 means those checks passed but the construction is still incomplete.
Neither exit status substitutes for semantic comparison with input/statement.md.
"""

from __future__ import annotations

import argparse
from collections.abc import Iterator
from datetime import datetime, timezone
import hashlib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import time
import uuid

from verification_artifact import check_report_artifacts, write_command_log, write_declarations


ROOT = Path(__file__).resolve().parents[1]
VENDORED_LIBRARIES = {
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
LOCAL_MODULE_ROOTS = {
    "ConjectureD": ROOT,
    **{prefix: ROOT / vendor["root"] for prefix, vendor in VENDORED_LIBRARIES.items()},
}
STANDARD_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
# Deliberately empty: a conditional refutation lemma is not a constructed family.
# Populate this mapping only when actual closed construction/refutation theorems
# have been implemented and their complete types have been reviewed.
ACTUAL_ENDPOINTS: dict[str, str] = {}
REVIEW_DECLARATIONS = [
    "ConjectureD.shift", "ConjectureD.dimension", "ConjectureD.spin",
    "ConjectureD.energy", "ConjectureD.Spectrum", "ConjectureD.Spectrum.mk",
    "ConjectureD.qPower", "ConjectureD.primaryCharacter",
    "ConjectureD.vacuumCharacter", "ConjectureD.partitionFunction",
    "ConjectureD.TorusAdmissible", "ConjectureD.TorusAdmissible.mk",
    "ConjectureD.PureAdmissible", "ConjectureD.HasGap",
    "ConjectureD.firstDimension", "ConjectureD.UniformConjectureD",
    "ConjectureD.MarkerFamilyExists", "ConjectureD.markerFamily_refutes_uniform",
    "ConjectureD.pure_bound_iff_energy_ge_abs_spin",
    "ConjectureD.HasGap.firstDimension_eq",
    "ConjectureD.familyCharge", "ConjectureD.familyGap", "ConjectureD.familyMargin",
    "ConjectureD.family_gap_violation", "ConjectureD.exists_family_index",
    "brouwer_fixed_point",
]


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def iter_audit_lines(data: bytes) -> Iterator[str]:
    """Decode one physical LF line at a time, retaining str.splitlines behavior.

    UTF-8 is strict even for ignored diagnostic lines. Malformed tagged JSON
    before invalid UTF-8 on a later physical line can fail first; the former
    whole-stream decoder detected that later UTF-8 error before parsing JSON.
    Both paths reject the input. A single physical line can still be large.
    """
    offset = 0
    with io.BytesIO(data) as stream:
        for physical_line in stream:
            try:
                lines = physical_line.decode().splitlines()
            except UnicodeDecodeError as error:
                # Keep whole-stream byte locations without decoding it as a whole.
                raise UnicodeDecodeError(error.encoding, data, offset + error.start,
                                         offset + error.end, error.reason) from None
            offset += len(physical_line)
            del physical_line
            yield from lines
            del lines


def git_blob_hash(data: bytes) -> str:
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()


def export_omissions(declarations: list[dict], axioms: list[dict]) -> list[dict]:
    omissions = []
    for record in declarations + axioms:
        for field in ("complete_type", "review_type", "definition", "review_definition"):
            value = record.get(field)
            if isinstance(value, str) and re.search(r"⋯|…|\.{3}", value):
                omissions.append({"name": record["name"], "field": field})
    return omissions


def parse_git_tree(output: bytes) -> dict[str, tuple[str, str, str]]:
    result = {}
    for record in output.split(b"\0"):
        if record:
            metadata, path = record.split(b"\t", 1)
            mode, kind, identity = metadata.decode("ascii").split()
            result[os.fsdecode(path)] = (mode, kind, identity)
    return result


def archive_previous_report(output: Path) -> Path | None:
    """Preserve prior generated output without moving arbitrary user directories."""
    if not output.exists() or not any(output.iterdir()):
        return None
    allowed = {"log", "report.json", "report.partial.json", "audit-driver.lean", "declaration", "declaration.json", "declaration.md",
               "axiom.json", "imported-module.json", "imported-source.json", ".verification-output.json"}
    def owned_atomic_temporary(path: Path) -> bool:
        # Preserve only names generated by atomic_write_json for known records.
        # The stable owner check below still applies; a temporary cannot own a run.
        return (re.fullmatch(r"\.(?:report(?:\.partial)?\.json|\.verification-output\.json)"
                             r"\.[0-9a-f]{32}\.tmp", path.name) is not None
                and not path.is_symlink() and path.is_file())

    if any(path.name not in allowed and not owned_atomic_temporary(path) for path in output.iterdir()):
        raise ValueError(f"Refusing to archive a directory containing non-verification files: {output}")
    metadata = output / ".verification-output.json"
    previous_report = output / "report.json"
    recognized = metadata.exists() or previous_report.exists()
    if not recognized:
        raise ValueError(f"Existing output has no verification report or ownership marker: {output}")
    owner = json.loads((metadata if metadata.exists() else previous_report).read_text())
    if owner.get("unit_root") != str(ROOT):
        raise ValueError(f"Existing output belongs to another research unit: {output}")
    archive = ROOT / ".lake" / ("verification-report-backup-" + uuid.uuid4().hex)
    if archive.resolve().is_relative_to(output.resolve()):
        raise ValueError(f"Output directory would contain its own archive: {output}")
    archive.parent.mkdir(exist_ok=True)
    output.rename(archive)
    return archive


def write_json(path: Path, data: object) -> None:
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


class CheckpointFailure(RuntimeError):
    """The partial report could not be committed; stop without further work."""


def atomic_write_json(path: Path, data: object) -> None:
    """Publish one JSON snapshot; retain a failed temporary for explicit recovery.

    A replace or directory-fsync failure has an uncertain publication outcome.
    Callers must abort instead of claiming the new snapshot was durable.
    """
    temporary = path.with_name("." + path.name + "." + uuid.uuid4().hex + ".tmp")
    with temporary.open("x", encoding="utf-8", newline="\n") as stream:
        json.dump(data, stream, ensure_ascii=False, indent=2)
        stream.write("\n")
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temporary, path)
    directory = os.open(path.parent, os.O_RDONLY)
    try:
        os.fsync(directory)
    finally:
        os.close(directory)


REQUIRED_FINAL_CHECKS = (
    "clean_project_build", "declaration_export", "imported_local_source_coverage",
    "import_source_export", "imported_dependency_source_coverage", "complete_printed_expression",
    "dependency_unchanged_during_verification", "source_unchanged_during_verification",
    "transitive_axiom_closure", "actual_construction_endpoints",
    "serialized_artifact_integrity",
)


def local_module_path(module: str) -> Path:
    prefix = module.split(".", 1)[0]
    return LOCAL_MODULE_ROOTS[prefix] / (module.replace(".", "/") + ".lean")


def contained_file(directory: Path, relative: str) -> Path:
    path = (directory / relative).resolve()
    if not path.is_relative_to(directory.resolve()):
        raise ValueError(f"Source path escapes its declared directory: {relative}")
    return path


def project_source_closure(modules: list[str]) -> list[Path]:
    paths: set[Path] = set()
    pending = list(modules)
    while pending:
        module = pending.pop()
        path = local_module_path(module)
        if path in paths:
            continue
        paths.add(path)
        for line in path.read_text().splitlines():
            match = re.match(r"(?:public\s+)?import\s+(.*)", line)
            if match:
                pending.extend(name for name in match.group(1).split()
                               if name.split(".", 1)[0] in LOCAL_MODULE_ROOTS)
    return sorted(paths)


def source_manifest(modules: list[str]) -> dict[str, str]:
    """Hash proof inputs, not outputs that would introduce circular hashes."""
    paths = [ROOT / name for name in (
        "ENTRY.md", "ACCEPTANCE.md", "FORMALIZATION.md", "lakefile.toml",
        "lake-manifest.json", "lean-toolchain",
    )]
    paths += project_source_closure(modules)
    for directory in ("script", "input"):
        paths += [p for p in (ROOT / directory).rglob("*")
                  if p.is_file() and "__pycache__" not in p.parts and p.suffix != ".pyc"]
    for descriptor in VENDORED_LIBRARIES.values():
        vendor = ROOT / descriptor["root"]
        if vendor.exists():
            paths += [p for p in vendor.rglob("*") if p.is_file() and p.suffix != ".lean"]
            provenance = json.loads((vendor / "PROVENANCE.json").read_text())
            paths.append(contained_file(ROOT, provenance["patch"]["path"]))
    return {str(p.relative_to(ROOT)): sha256(p.read_bytes()) for p in sorted(set(paths))}


class Verification:
    def __init__(self, output: Path):
        self.output = output
        previous_report = archive_previous_report(output)
        self.output.mkdir(parents=True, exist_ok=True)
        atomic_write_json(self.output / ".verification-output.json", {"unit_root": str(ROOT)})
        self.log = output / "log"
        self.log.mkdir(exist_ok=True)
        self.run_id = uuid.uuid4().hex
        self.checkpoint_sequence = 0
        self.journal_failed = False
        self.active_command: dict | None = None
        self.commands: list[dict] = []
        self.checks: dict[str, dict] = {}
        self.before_sources: dict[str, str] | None = None
        self.before_dependencies: dict | None = None
        self.imported_sources: list[dict] | None = None
        self.dependency_trees: dict[str, dict] = {}
        self.report: dict = {
            "schema_version": 2, "run_id": self.run_id,
            "verification_implementation": {
                "path": str(Path(__file__).resolve()), "sha256": sha256(Path(__file__).read_bytes()),
                "python_executable": sys.executable, "python_version": sys.version,
            },
            "started_at": datetime.now(timezone.utc).isoformat(),
            "status": "incomplete", "unit_root": str(ROOT),
            "standard_axiom_allowlist": sorted(STANDARD_AXIOMS),
            "additional_axiom_allowlist": [],
            "checks": self.checks, "commands": self.commands,
        }
        if previous_report is not None:
            self.report["retained_previous_verification_report"] = str(previous_report)
        self._checkpoint("initialized")

    def _checkpoint(self, phase: str) -> None:
        """Persist observations only. This file never certifies a finished audit."""
        if self.journal_failed:
            raise CheckpointFailure("An earlier checkpoint failed; verification cannot continue.")
        sequence = self.checkpoint_sequence + 1
        snapshot = dict(self.report)
        snapshot.update(status="incomplete", partial=True)
        snapshot.pop("exit_status", None)
        snapshot.pop("finished_at", None)
        snapshot["checkpoint"] = {
            "schema_version": 1, "run_id": self.run_id, "sequence": sequence,
            "phase": phase, "observed_at": datetime.now(timezone.utc).isoformat(),
            "active_command": self.active_command,
            "final_report_published": False,
            "scope": "Incomplete observations from this run only; absent outcomes remain unknown. "
                     "A separately published final report records completed gate observations, not "
                     "observed launcher exit or a guarantee of publication durability.",
        }
        try:
            atomic_write_json(self.output / "report.partial.json", snapshot)
        except BaseException as error:
            self.journal_failed = True
            if isinstance(error, Exception):
                raise CheckpointFailure(f"Could not commit checkpoint {sequence} ({phase}).") from error
            raise
        self.checkpoint_sequence = sequence

    def run(self, label: str, args: list[str], *, cwd: Path = ROOT) -> subprocess.CompletedProcess:
        if self.active_command is not None:
            raise CheckpointFailure("An earlier command has incomplete evidence; no next command may start.")
        index = len(self.commands) + 1
        self.active_command = {
            "index": index, "label": label, "argv": list(args), "cwd": str(cwd),
            "state": "launch_intent", "exit_status": None,
            "process_duration_seconds": None, "stream_hash_status": "pending",
            "log_status": "pending", "launch_intent_at": datetime.now(timezone.utc).isoformat(),
        }
        self._checkpoint("command_launch_intent")
        print(f"[{index}] {label}", flush=True)
        started = time.monotonic()
        result = subprocess.run(args, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        process_duration = round(time.monotonic() - started, 3)
        self.active_command.update(
            state="process_exited_artifacts_pending", exit_status=result.returncode,
            process_duration_seconds=process_duration,
            process_exit_observed_at=datetime.now(timezone.utc).isoformat(),
            stdout_bytes=len(result.stdout), stderr_bytes=len(result.stderr),
        )
        # Preserve the observed outcome before hashing or compressing large streams.
        self._checkpoint("command_process_exited")
        self.active_command.update(
            stdout_sha256=sha256(result.stdout), stderr_sha256=sha256(result.stderr),
            stream_hash_status="complete",
        )
        self._checkpoint("command_stream_hashes_completed")
        relative_log = Path("log") / f"{index:03d}-{label}.log"
        log_metadata = write_command_log(self.output, str(relative_log), result.stdout, result.stderr)
        # The completed record must not outrun the saved log's durability.
        log_path = (self.output / log_metadata["log"]).resolve()
        if not log_path.is_relative_to(self.output.resolve()):
            raise ValueError("Command log escaped the output directory.")
        with log_path.open("rb") as stream:
            os.fsync(stream.fileno())
        directory = os.open(log_path.parent, os.O_RDONLY)
        try:
            os.fsync(directory)
        finally:
            os.close(directory)
        self.commands.append({
            "label": label, "argv": args, "cwd": str(cwd),
            "exit_status": result.returncode, "duration_seconds": round(time.monotonic() - started, 3),
            **log_metadata,
        })
        self.active_command = None
        self._checkpoint("command_completed")
        return result

    def check(self, name: str, passed: bool, **detail: object) -> None:
        self.checks[name] = {"status": "passed" if passed else "failed", **detail}
        self._checkpoint("check_completed:" + name)

    def sources(self) -> None:
        source = json.loads((ROOT / "input/source-manifest.json").read_text())
        frozen = self.run("frozen-comment", [sys.executable, "script/check-source.py"])
        self.check("frozen_comment", frozen.returncode == 0)
        roots = source["local_access"]["repository_roots"]
        blobs = []
        for entry in source["repository_sources"]:
            root = Path(os.path.expandvars(roots[entry["repository"]])).expanduser()
            object_name = entry["commit"] + ":" + entry["path"]
            identity = self.run("source-identity-" + entry["id"],
                                ["git", "-C", str(root), "rev-parse", object_name])
            actual = identity.stdout.decode().strip()
            content = self.run("source-content-" + entry["id"],
                               ["git", "-C", str(root), "cat-file", "blob", object_name])
            git_hash = hashlib.sha1(b"blob " + str(len(content.stdout)).encode() + b"\0" + content.stdout).hexdigest()
            passed = identity.returncode == content.returncode == 0 and actual == git_hash == entry["git_blob_sha1"]
            blobs.append({"id": entry["id"], "repository_root": str(root),
                          "commit": entry["commit"], "path": entry["path"],
                          "expected_git_blob_sha1": entry["git_blob_sha1"],
                          "actual_git_blob_sha1": actual, "recomputed_git_blob_sha1": git_hash,
                          "content_sha256": sha256(content.stdout),
                          "status": "passed" if passed else "failed"})
        self.check("repository_source_blobs", all(x["status"] == "passed" for x in blobs), sources=blobs)
        self.checks["external_computational_evidence"] = {
            "status": "not_applicable", "adopted_inputs": [],
            "reason": "No external computational input has been adopted by the implemented proofs. "
                      "A future computational certificate must add its input/output hashes here.",
        }
        self._checkpoint("check_completed:external_computational_evidence")
        self.vendored_sources()

    def vendored_sources(self) -> None:
        for prefix, descriptor in VENDORED_LIBRARIES.items():
            self.vendored_source(prefix, descriptor)

    def vendored_source(self, prefix: str, descriptor: dict[str, str]) -> None:
        """Check each adopted library against its own pinned original and exact patch."""
        vendor = ROOT / descriptor["root"]
        check_name = descriptor["check"]
        log_prefix = descriptor["log_prefix"]
        if not vendor.exists():
            self.checks[check_name] = {
                "status": "not_applicable", "reason": f"No vendored {prefix} source is present."
            }
            self._checkpoint("check_completed:" + check_name)
            return
        provenance_path = vendor / "PROVENANCE.json"
        provenance = json.loads(provenance_path.read_text())
        upstream = Path(os.path.expandvars(provenance["upstream_local_repository"])).expanduser()
        if not upstream.is_absolute():
            upstream = ROOT / upstream
        patch = contained_file(ROOT, provenance["patch"]["path"])
        patch_hash = sha256(patch.read_bytes())
        entries = provenance["files"]
        listed = {entry["path"] for entry in entries}
        observed = {str(path.relative_to(vendor)) for path in vendor.rglob("*.lean")}
        observed.add("LICENSE")
        layout_ok = listed == observed and len(listed) == len(entries)
        source_map = json.loads((ROOT / "input/source-manifest.json").read_text())
        candidates = source_map["formal_library_candidates"]
        candidate = next(entry for entry in candidates if
                         entry["repository"] == descriptor["repository"])
        pin_ok = provenance["commit"] == candidate["commit"]
        repository_ok = provenance["repository"].removesuffix(".git").removeprefix("https://github.com/") == candidate["repository"]
        file_results = []
        with tempfile.TemporaryDirectory(prefix="conjecture-d-vendor-") as temporary:
            original_tree = Path(temporary)
            for entry in entries:
                current = contained_file(vendor, entry["path"])
                original_path = contained_file(original_tree, entry["path"])
                object_name = provenance["commit"] + ":" + entry["path"]
                identity = self.run(log_prefix + "-identity-" + current.stem,
                                    ["git", "-C", str(upstream), "rev-parse", object_name])
                content = self.run(log_prefix + "-content-" + current.stem,
                                   ["git", "-C", str(upstream), "cat-file", "blob", object_name])
                actual_git_blob = hashlib.sha1(b"blob " + str(len(content.stdout)).encode() + b"\0" + content.stdout).hexdigest()
                original_ok = identity.returncode == content.returncode == 0 and (
                    identity.stdout.decode().strip() == actual_git_blob == entry["upstream_git_blob_sha1"]
                    and sha256(content.stdout) == entry["upstream_sha256"])
                current_hash = sha256(current.read_bytes())
                current_ok = current_hash == entry["sha256"]
                original_path.parent.mkdir(parents=True, exist_ok=True)
                original_path.write_bytes(content.stdout)
                file_results.append({
                    "path": entry["path"], "expected_git_blob_sha1": entry["upstream_git_blob_sha1"],
                    "actual_git_blob_sha1": actual_git_blob,
                    "expected_upstream_sha256": entry["upstream_sha256"],
                    "actual_upstream_sha256": sha256(content.stdout),
                    "expected_vendored_sha256": entry["sha256"], "actual_vendored_sha256": current_hash,
                    "upstream_identity_status": "passed" if original_ok else "failed",
                    "vendored_identity_status": "passed" if current_ok else "failed",
                })
            originals_ok = all(item["upstream_identity_status"] == "passed" for item in file_results)
            patch_hash_ok = patch_hash == provenance["patch"]["sha256"]
            patch_status = "not_run"
            if originals_ok and patch_hash_ok and layout_ok:
                applied = self.run(log_prefix + "-apply-compatibility-patch", ["git", "apply", str(patch)], cwd=original_tree)
                patch_status = "passed" if applied.returncode == 0 else "failed"
                for item in file_results:
                    reconstructed = contained_file(original_tree, item["path"])
                    reconstructed_hash = sha256(reconstructed.read_bytes()) if reconstructed.exists() else None
                    item["patched_upstream_sha256"] = reconstructed_hash
                    item["patch_reconstruction_status"] = "passed" if reconstructed_hash == item["actual_vendored_sha256"] else "failed"
                reconstructed_paths = {str(path.relative_to(original_tree)) for path in original_tree.rglob("*") if path.is_file()}
                if reconstructed_paths != listed:
                    patch_status = "failed"
            patched_ok = patch_status == "passed" and all(item.get("patch_reconstruction_status") == "passed" for item in file_results)
        self.check(check_name, pin_ok and repository_ok and layout_ok and patch_hash_ok and
                   patched_ok and all(item["vendored_identity_status"] == "passed" for item in file_results),
                   module_prefix=prefix, repository=provenance["repository"], commit=provenance["commit"], upstream_repository=str(upstream),
                   provenance_sha256=sha256(provenance_path.read_bytes()), files=file_results,
                   pin_matches_source_map=pin_ok and repository_ok,
                   missing_manifest_entries=sorted(observed - listed), extra_manifest_entries=sorted(listed - observed),
                   patch={"path": str(patch.relative_to(ROOT)), "expected_sha256": provenance["patch"]["sha256"],
                          "actual_sha256": patch_hash, "application_status": patch_status},
                   trust="Vendored proof source, rechecked by the clean Lean build; no added mathematical axiom is permitted.")

    def dependency_snapshot(self, stage: str) -> dict:
        manifest_bytes = (ROOT / "lake-manifest.json").read_bytes()
        manifest = json.loads(manifest_bytes)
        overrides_path = ROOT / ".lake/package-overrides.json"
        overrides = {}
        entries = []
        overrides_bytes = overrides_path.read_bytes() if overrides_path.exists() else None
        if overrides_bytes is not None:
            entries = json.loads(overrides_bytes)["packages"]
            overrides = {entry["name"]: entry for entry in entries}
        dependencies = []
        snapshot = {
            "lake_manifest_sha256": sha256(manifest_bytes),
            "manifest": manifest,
            "package_overrides": {
                "path": str(overrides_path), "sha256": sha256(overrides_bytes) if overrides_bytes is not None else None,
                "content": entries,
            },
            "packages": dependencies,
        }
        pending_key = "dependency_identity_" + stage + "_in_progress"
        self.report[pending_key] = snapshot
        self._checkpoint("dependency_" + stage + "_started")
        for entry in manifest["packages"]:
            override = overrides.get(entry["name"])
            if override is not None and override.get("type") != "path":
                dependencies.append({"name": entry["name"], "status": "failed",
                                     "reason": "Only pinned Git sources and path overrides are supported."})
                self._checkpoint("dependency_" + stage + "_package_completed")
                continue
            root = Path(override["dir"]) if override else ROOT / manifest["packagesDir"] / entry["name"]
            if not root.is_absolute():
                root = ROOT / root
            head = self.run(f"dependency-{stage}-head-" + entry["name"], ["git", "-C", str(root), "rev-parse", "HEAD"])
            dirty = self.run(f"dependency-{stage}-status-" + entry["name"],
                             ["git", "-C", str(root), "status", "--porcelain", "--untracked-files=no"])
            actual = head.stdout.decode().strip()
            passed = entry.get("type") == "git" and head.returncode == dirty.returncode == 0 and actual == entry["rev"] and not dirty.stdout
            dependencies.append({"name": entry["name"], "root": str(root.resolve()),
                                 "url": entry.get("url"), "locked_revision": entry.get("rev"),
                                 "actual_revision": actual, "working_tree_status": dirty.stdout.decode(),
                                 "uses_path_override": override is not None,
                                 "status": "passed" if passed else "failed"})
            self._checkpoint("dependency_" + stage + "_package_completed")
        self.report.pop(pending_key)
        self.report["dependency_identity_" + stage] = snapshot
        self._checkpoint("dependency_" + stage + "_completed")
        return snapshot

    def capture_inputs(self, modules: list[str]) -> None:
        self.report["selected_root_modules"] = list(modules)
        self.before_sources = source_manifest(modules)
        self.report["source_content_sha256"] = self.before_sources
        self.report["source_snapshot_time"] = "Before frozen-source preflight, dependency validation, clean build and declaration inspection."
        self.report["source_manifest_scope"] = "Lean sources in the selected import closure, scripts, frozen input, entry and acceptance contract, formalization guidance, toolchain/dependency locks, and every adopted library's provenance, license, compatibility patch and other non-Lean metadata. Generated reports, Owner review and execution-state prose are excluded. Other project modules are explicitly listed as not built."
        self.report["project_sources_not_built"] = {
            str(p.relative_to(ROOT)): "not_run" for p in sorted((ROOT / "ConjectureD").rglob("*.lean"))
            if str(p.relative_to(ROOT)) not in self.before_sources
        }
        self._checkpoint("source_identity_before_captured")
        self.before_dependencies = self.dependency_snapshot("before")
        self.report["dependency_identity_before"] = self.before_dependencies
        self._checkpoint("inputs_before_captured")

    def dependencies(self) -> list[str]:
        if self.before_dependencies is None:
            raise ValueError("Dependency identities must be captured before preflight.")
        snapshot = self.before_dependencies
        manifest = snapshot["manifest"]
        overrides = snapshot["package_overrides"]
        entries = overrides["content"]
        lake = ["lake"]
        if overrides["sha256"] is not None:
            self.report["package_overrides"] = overrides
            lake += ["--packages", overrides["path"]]
        locked_names = {entry["name"] for entry in manifest["packages"]}
        extra = sorted({entry["name"] for entry in entries} - locked_names)
        duplicate_overrides = len(entries) != len({entry["name"] for entry in entries})
        self.check("override_names", not extra and not duplicate_overrides,
                   unpinned_overrides=extra, duplicate_override_names=duplicate_overrides)
        dependencies = snapshot["packages"]
        self.check("dependency_identities", all(x["status"] == "passed" for x in dependencies), packages=dependencies)
        version = self.run("lean-version", lake + ["env", "lean", "--version"])
        requested = (ROOT / "lean-toolchain").read_text().strip()
        self.check("lean_toolchain", version.returncode == 0 and
                   ("version " + requested.rsplit(":v", 1)[-1] + ",") in version.stdout.decode(),
                   requested=requested, actual=version.stdout.decode().strip())
        self.run("lake-version", ["lake", "--version"])
        lean_path = self.run("resolved-lean-path", lake + ["env", "printenv", "LEAN_PATH"])
        self.report["resolved_lean_path"] = lean_path.stdout.decode().strip()
        prefix = self.run("lean-toolchain-prefix", lake + ["env", "lean", "--print-prefix"])
        self.report["lean_toolchain_prefix"] = prefix.stdout.decode().strip()
        self.check("lean_toolchain_prefix", prefix.returncode == 0 and bool(prefix.stdout.strip()))
        self.check("ambient_lean_path", not os.environ.get("LEAN_PATH") and not os.environ.get("LEAN_SRC_PATH"),
                   preexisting_lean_path=os.environ.get("LEAN_PATH"), preexisting_lean_src_path=os.environ.get("LEAN_SRC_PATH"))
        return lake

    def build_and_audit(self, lake: list[str], modules: list[str]) -> None:
        if self.before_sources is None:
            raise ValueError("Source identities must be captured before preflight.")
        build_dir = ROOT / ".lake/build"
        if build_dir.exists():
            backup = ROOT / ".lake" / ("verification-backup-" + uuid.uuid4().hex)
            backup.mkdir()
            build_dir.rename(backup / "build")
            self.report["retained_previous_project_build"] = str(backup / "build")
        self.report["clean_build_method"] = "Previous unit .lake/build atomically moved aside; all selected project modules rebuilt; shared dependency caches retained."
        result = self.run("clean-project-build", lake + ["--rehash", "--no-cache", "build", *modules])
        self.check("clean_project_build", result.returncode == 0, modules=modules)
        if result.returncode != 0:
            self.checks["declaration_export"] = {"status": "not_run", "reason": "Clean project build failed."}
            self._checkpoint("check_completed:declaration_export")
            self.checks["transitive_axiom_closure"] = {"status": "not_run", "reason": "Clean project build failed."}
            self._checkpoint("check_completed:transitive_axiom_closure")
        else:
            audit_source = "".join("import " + module + "\n" for module in modules)
            audit_source += (ROOT / "script/audit.lean").read_text()
            driver = self.output / "audit-driver.lean"
            driver.write_text(audit_source)
            self.report["audit_driver_sha256"] = sha256(driver.read_bytes())
            audit = self.run("declaration-audit", lake + ["env", "lean", str(driver)])
            declarations, axioms, imported_modules, imported_sources = [], [], [], []
            for line in iter_audit_lines(audit.stdout):
                if line.startswith("DECLARATION\t"):
                    declarations.append(json.loads(line.split("\t", 1)[1]))
                elif line.startswith("AXIOM\t"):
                    axioms.append(json.loads(line.split("\t", 1)[1]))
                elif line.startswith("MODULES\t"):
                    imported_modules = json.loads(line.split("\t", 1)[1])
                elif line.startswith("MODULE_SOURCE\t"):
                    imported_sources.append(json.loads(line.split("\t", 1)[1]))
            audit.stdout = b""
            declaration_index = write_declarations(self.output, declarations)
            self.checks["declaration_export"] = {
                "status": "not_run", "declaration_count": len(declarations), "report": "declaration.json",
                "format": declaration_index["format"], "shard_count": len(declaration_index["shards"]),
                "index_sha256": sha256((self.output / "declaration.json").read_bytes()),
                "reconstructed_json_sha256": declaration_index["reconstructed_json_sha256"],
            }
            self._checkpoint("check_completed:declaration_export")
            write_json(self.output / "axiom.json", axioms)
            write_json(self.output / "imported-module.json", imported_modules)
            write_json(self.output / "imported-source.json", imported_sources)
            self.imported_sources = imported_sources
            self.check("import_source_export", audit.returncode == 0 and bool(imported_modules) and
                       len(imported_sources) == len(imported_modules) and
                       {item["module"] for item in imported_sources} == set(imported_modules),
                       imported_module_count=len(imported_modules), resolved_source_count=len(imported_sources))
            imported_local_sources = {
                str(local_module_path(module).relative_to(ROOT))
                for module in imported_modules if module.split(".", 1)[0] in LOCAL_MODULE_ROOTS
            }
            expected_local_sources = {
                str(path.relative_to(ROOT)) for path in project_source_closure(modules)
            }
            self.check("imported_local_source_coverage", audit.returncode == 0 and
                       imported_local_sources == expected_local_sources,
                       imported_but_not_hashed=sorted(imported_local_sources - expected_local_sources),
                       hashed_but_not_imported=sorted(expected_local_sources - imported_local_sources))
            omissions = export_omissions(declarations, axioms)
            self.check("complete_printed_expression", not omissions and bool(declarations), omissions=omissions)
            self.check("declaration_export", audit.returncode == 0 and bool(declarations) and not omissions,
                       declaration_count=len(declarations), report="declaration.json",
                       format=declaration_index["format"], shard_count=len(declaration_index["shards"]),
                       index_sha256=sha256((self.output / "declaration.json").read_bytes()),
                       reconstructed_json_sha256=declaration_index["reconstructed_json_sha256"])
            forbidden = sorted({a for d in declarations for a in d["axioms"]} - STANDARD_AXIOMS)
            unsafe = [d["name"] for d in declarations if d["unsafe"] or d["partial"]]
            self.check("transitive_axiom_closure", audit.returncode == 0 and bool(declarations) and not forbidden and not unsafe,
                       standard_axioms=sorted({a for d in declarations for a in d["axioms"]} & STANDARD_AXIOMS),
                       additional_axioms=forbidden, unsafe_or_partial_project_declarations=unsafe,
                       report="axiom.json", scope="All declarations in built ConjectureD and vendored FixedPointTheorems/Homogenization modules, regardless of declaration namespace; imported transitive axiom closures included.")
            self.report["vendored_declaration_names"] = [
                d["name"] for d in declarations
                if d["module"].split(".", 1)[0] in VENDORED_LIBRARIES
            ]
            self.report["vendored_declaration_names_by_library"] = {
                prefix: [d["name"] for d in declarations if d["module"].split(".", 1)[0] == prefix]
                for prefix in VENDORED_LIBRARIES
            }
            self.review(declarations)

    def imported_source_coverage(self) -> None:
        if self.imported_sources is None or self.before_dependencies is None:
            return
        packages = sorted(self.before_dependencies["packages"],
                          key=lambda entry: len(Path(entry.get("root", "/")).parts), reverse=True)
        toolchain = Path(self.report["lean_toolchain_prefix"]).resolve()
        results = []
        for item in self.imported_sources:
            module = item["module"]
            source = Path(item["source"]).resolve()
            olean = Path(item["olean"]).resolve()
            module_file = module.replace(".", "/") + ".olean"
            owner = next((entry for entry in packages if "root" in entry and
                          olean.is_relative_to(Path(entry["root"]) / ".lake/build/lib/lean")), None)
            result = dict(item)
            if owner is not None:
                root = Path(owner["root"])
                result.update(kind="dependency", dependency=owner["name"])
                if owner["name"] not in self.dependency_trees:
                    tree = self.run("dependency-locked-tree-" + owner["name"],
                                    ["git", "-C", str(root), "ls-tree", "-r", "-z", "--full-tree", owner["locked_revision"]])
                    self.dependency_trees[owner["name"]] = parse_git_tree(tree.stdout) if tree.returncode == 0 else {}
                relative_source = str(source.relative_to(root)) if source.is_relative_to(root) else None
                locked_entry = self.dependency_trees[owner["name"]].get(relative_source)
                actual_hash = git_blob_hash(source.read_bytes()) if source.is_file() else None
                passed = (locked_entry is not None and locked_entry[0] in {"100644", "100755"}
                          and locked_entry[1] == "blob" and locked_entry[2] == actual_hash
                          and olean == (root / ".lake/build/lib/lean" / module_file).resolve())
                result.update(source_relative_to_dependency=relative_source,
                              locked_git_blob_sha1=locked_entry[2] if locked_entry else None,
                              actual_git_blob_sha1=actual_hash)
                if not passed:
                    result["reason"] = "Resolved imported source/binary is outside its owning locked package, absent from its Git tree, or differs from the pinned regular-file blob."
            elif olean.is_relative_to(ROOT / ".lake/build/lib/lean"):
                result["kind"] = "project"
                passed = (module.split(".", 1)[0] in LOCAL_MODULE_ROOTS and
                          source == local_module_path(module).resolve() and
                          olean == (ROOT / ".lake/build/lib/lean" / module_file).resolve())
                if not passed:
                    result["reason"] = "Resolved project source or binary does not match the recorded local module root."
            elif olean.is_relative_to(toolchain / "lib/lean"):
                result["kind"] = "toolchain"
                passed = source.is_file() and source.is_relative_to(toolchain / "src/lean")
                if not passed:
                    result["reason"] = "Toolchain binary resolves to a source outside the pinned Lean installation."
            else:
                result["kind"] = "unknown"
                result["reason"] = "Imported binary is outside the project, locked dependency roots, and pinned Lean installation."
                passed = False
            result["status"] = "passed" if passed else "failed"
            results.append(result)
        write_json(self.output / "imported-source.json", results)
        self.check("imported_dependency_source_coverage", bool(results) and all(item["status"] == "passed" for item in results),
                   imported_source_count=len(results),
                   dependency_source_count=sum(item["kind"] == "dependency" for item in results),
                   failures=[item for item in results if item["status"] == "failed"], report="imported-source.json")

    def revalidate_inputs(self, modules: list[str]) -> None:
        if self.before_dependencies is not None:
            after_dependencies = self.dependency_snapshot("after")
            self.report["dependency_identity_after"] = after_dependencies
            self.check("dependency_unchanged_during_verification", after_dependencies == self.before_dependencies)
            self.check("dependency_identity_after", all(item["status"] == "passed" for item in after_dependencies["packages"]))
        self.imported_source_coverage()
        if self.before_sources is not None:
            after_sources = source_manifest(modules)
            changed = sorted(path for path in self.before_sources.keys() | after_sources.keys()
                             if self.before_sources.get(path) != after_sources.get(path))
            self.check("source_unchanged_during_verification", not changed, changed_paths=changed)

    def review(self, declarations: list[dict]) -> None:
        by_name = {d["name"]: d for d in declarations}
        required_roles = {"constructed_family", "negation_of_original_D"}
        configured = required_roles <= ACTUAL_ENDPOINTS.keys()
        missing = {role: name for role, name in ACTUAL_ENDPOINTS.items() if name not in by_name}
        self.checks["actual_construction_endpoints"] = {
            "status": "passed" if configured and not missing else "not_run",
            "designated_endpoints": ACTUAL_ENDPOINTS, "missing_declarations": missing,
            "reason": "No actual constructed family and unconditional negation of D have yet been designated. "
                      "Conditional implications and arithmetic lemmas do not satisfy this gate."
                      if not configured else "Presence is mechanical evidence; complete types still require semantic review.",
        }
        self._checkpoint("check_completed:actual_construction_endpoints")
        names = list(REVIEW_DECLARATIONS)
        compiler_definitions = {"recOn", "casesOn", "noConfusion", "noConfusionType", "brecOn", "below"}
        names += [d["name"] for d in declarations if d["kind"] in {"theorem", "definition", "constructor"} and
                  d["source_line"] is not None and d["name"].startswith("ConjectureD.") and
                  "._" not in d["name"] and ".match_" not in d["name"] and
                  d["name"].split(".")[-1] not in compiler_definitions and d["name"] not in names]
        names += [name for name in ACTUAL_ENDPOINTS.values() if name not in names]
        lines = ["# Verification declaration view", "", "Generated from the cleanly rebuilt Lean environment. The complete JSON export also includes generated declaration and dependency records.", "",
                 "**Construction status: incomplete.** The implemented theorem types below expose their hypotheses. No closed construction endpoint is silently inferred from a conditional theorem.", "",
                 "Each custom semantic definition is printed with its actual value; standard concepts resolve in the pinned dependencies. All explicit, implicit, instance and universe parameters are retained in the exported complete types. This compact view uses ordinary application notation; [the complete JSON export index](declaration.json) links lossless shards that also print every implicit application argument and proof term explicitly. [The verification guide](../verification-guide.md#declaration-inspection) explains reconstruction and hash checking.", ""]
        for name in names:
            if name not in by_name:
                continue
            d = by_name[name]
            source = str(local_module_path(d["module"]).relative_to(ROOT))
            link = "../../" + source + ("#L" + str(d["source_line"]) if d["source_line"] else "")
            lines += ["## " + name, "", f"[{d['kind']} declaration]({link})", "", "```lean", d["review_type"], "```", ""]
            if d["universe_parameters"]:
                lines += ["Universe parameters: `" + "`, `".join(d["universe_parameters"]) + "`.", ""]
            if d["definition"] is not None:
                lines += ["Definition:", "", "```lean", d["review_definition"], "```", ""]
            lines += ["Transitive axioms: " + (", ".join("`" + a + "`" for a in d["axioms"]) or "none") + ".", ""]
        (self.output / "declaration.md").write_text("\n".join(lines), encoding="utf-8")

    def finish(self) -> int:
        for name in REQUIRED_FINAL_CHECKS:
            self.checks.setdefault(name, {"status": "not_run"})
        if self.active_command is not None:
            self.report["unfinished_command"] = self.active_command
        self._checkpoint("before_artifact_finalization")
        try:
            detail = check_report_artifacts(self.output, self.report)
            self.check("serialized_artifact_integrity", True, **detail,
                       scope="Every recorded completed command stream and each report-anchored declaration export are reread and checked against their recorded byte counts and SHA-256 hashes; pending or unregistered artifacts are not covered.")
        except (OSError, ValueError, KeyError, TypeError) as error:
            self.check("serialized_artifact_integrity", False, error=repr(error))
        failed = any(c["status"] == "failed" for c in self.checks.values())
        incomplete = self.active_command is not None or any(
            self.checks[name]["status"] != "passed" for name in REQUIRED_FINAL_CHECKS
        )
        self.report["status"] = "failed" if failed else "incomplete" if incomplete else "mechanical_checks_passed"
        self.report["semantic_correspondence"] = "Owner review required; source identity and a successful build do not establish semantic correspondence."
        self.report["finished_at"] = datetime.now(timezone.utc).isoformat()
        exit_status = 1 if failed else 2 if incomplete else 0
        self.report["exit_status"] = exit_status
        self.report["final_report_semantics"] = {
            "exit_status": "Computed from observed checks; not an observed launcher exit status.",
            "publication": "The file appears only after complete serialization and atomic replacement. "
                           "A failure after replacement can leave this valid report visible while "
                           "directory synchronization or launcher completion remains unknown. "
                           "Neither file presence nor this field certifies those later outcomes.",
        }
        self._checkpoint("final_report_ready")
        atomic_write_json(self.output / "report.json", self.report)
        print(json.dumps({"status": self.report["status"], "report": str(self.output / "report.json"), "exit_status": exit_status}), flush=True)
        return exit_status


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ROOT / "work/verification")
    parser.add_argument("--module", action="append", help="Selected root module; repeat for multiple roots. Defaults to ConjectureD when present.")
    args = parser.parse_args()
    lock = ROOT / ".lake/verification.lock"
    lock.parent.mkdir(exist_ok=True)
    try:
        descriptor = os.open(lock, os.O_CREAT | os.O_EXCL | os.O_WRONLY)
    except FileExistsError:
        print("A verification lock exists. Check its recorded PID before removing a stale lock.", file=sys.stderr)
        return 1
    try:
        verification = None
        modules = []
        try:
            os.write(descriptor, str(os.getpid()).encode())
            os.close(descriptor)
            verification = Verification(args.output.resolve())
            modules = args.module or (["ConjectureD"] if (ROOT / "ConjectureD.lean").exists() else
                sorted({str(p.relative_to(ROOT).with_suffix("")).replace(os.sep, ".")
                        for p in (ROOT / "ConjectureD").rglob("*.lean")}))
            verification.capture_inputs(modules)
            commit = verification.run("repository-head", ["git", "rev-parse", "HEAD"])
            status = verification.run("repository-status", ["git", "status", "--porcelain"])
            verification.report["base_commit"] = commit.stdout.decode().strip()
            verification.report["working_tree_status_at_start"] = status.stdout.decode()
            storage_test = verification.run("verification-artifact-regression", [
                sys.executable, "-m", "unittest", "discover", "-s", "script",
                "-p", "test_verif*.py", "-v",
            ])
            verification.check("verification_artifact_regression", storage_test.returncode == 0)
            vendor_test = verification.run("vendored-source-regression", [
                sys.executable, "-m", "unittest", "discover", "-s", "script",
                "-p", "test_vendor_verification.py", "-v",
            ])
            verification.check("vendored_source_regression", vendor_test.returncode == 0)
            verification.sources()
            lake = verification.dependencies()
            if not modules:
                verification.check("project_modules", False, reason="No project Lean modules exist.")
            elif any(c["status"] == "failed" for c in verification.checks.values()):
                verification.checks["clean_project_build"] = {"status": "not_run", "reason": "Source/dependency preflight failed."}
                verification._checkpoint("check_completed:clean_project_build")
            else:
                verification.build_and_audit(lake, modules)
        except (OSError, ValueError, KeyError, StopIteration) as error:
            if verification is not None:
                verification.check("verification_execution", False, error=repr(error))
            else:
                print(f"Verification setup failed: {error}", file=sys.stderr)
        finally:
            if verification is not None and not verification.journal_failed and verification.active_command is None:
                try:
                    verification.revalidate_inputs(modules)
                except (OSError, ValueError, KeyError) as error:
                    verification.check("input_revalidation", False, error=repr(error))
        return verification.finish() if verification is not None else 1
    finally:
        lock.unlink(missing_ok=True)



if __name__ == "__main__":
    sys.exit(main())
