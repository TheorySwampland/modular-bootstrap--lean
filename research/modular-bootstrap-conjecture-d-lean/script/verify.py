#!/usr/bin/env python3
"""Rebuild and inspect the delivered Lean sources; never infer an absent endpoint.

Run with ``uv run python script/verify.py`` from the unit root. Exit 0 means all
implemented-source checks passed AND designated construction endpoints exist;
exit 2 means those checks passed but the construction is still incomplete.
Neither exit status substitutes for semantic comparison with input/statement.md.
"""

from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import time
import uuid


ROOT = Path(__file__).resolve().parents[1]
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
]


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def write_json(path: Path, data: object) -> None:
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def project_source_closure(modules: list[str]) -> list[Path]:
    paths: set[Path] = set()
    pending = list(modules)
    while pending:
        module = pending.pop()
        path = ROOT / (module.replace(".", "/") + ".lean")
        if path in paths:
            continue
        paths.add(path)
        for line in path.read_text().splitlines():
            match = re.match(r"(?:public\s+)?import\s+(.*)", line)
            if match:
                pending.extend(name for name in match.group(1).split()
                               if name == "ConjectureD" or name.startswith("ConjectureD."))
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
    return {str(p.relative_to(ROOT)): sha256(p.read_bytes()) for p in sorted(set(paths))}


class Verification:
    def __init__(self, output: Path):
        self.output = output
        self.output.mkdir(parents=True, exist_ok=True)
        self.log = output / "log"
        self.log.mkdir(exist_ok=True)
        self.commands: list[dict] = []
        self.checks: dict[str, dict] = {}
        self.report: dict = {
            "schema_version": 1,
            "started_at": datetime.now(timezone.utc).isoformat(),
            "status": "incomplete", "unit_root": str(ROOT),
            "standard_axiom_allowlist": sorted(STANDARD_AXIOMS),
            "additional_axiom_allowlist": [],
            "checks": self.checks, "commands": self.commands,
        }

    def run(self, label: str, args: list[str], *, cwd: Path = ROOT) -> subprocess.CompletedProcess:
        index = len(self.commands) + 1
        print(f"[{index}] {label}", flush=True)
        started = time.monotonic()
        result = subprocess.run(args, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        relative_log = Path("log") / f"{index:03d}-{label}.log"
        (self.output / relative_log).write_bytes(result.stdout + b"\n--- stderr ---\n" + result.stderr)
        self.commands.append({
            "label": label, "argv": args, "cwd": str(cwd),
            "exit_status": result.returncode, "duration_seconds": round(time.monotonic() - started, 3),
            "stdout_sha256": sha256(result.stdout), "stderr_sha256": sha256(result.stderr),
            "log": str(relative_log),
        })
        return result

    def check(self, name: str, passed: bool, **detail: object) -> None:
        self.checks[name] = {"status": "passed" if passed else "failed", **detail}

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

    def dependencies(self) -> list[str]:
        manifest = json.loads((ROOT / "lake-manifest.json").read_text())
        overrides_path = ROOT / ".lake/package-overrides.json"
        overrides = {}
        lake = ["lake"]
        if overrides_path.exists():
            entries = json.loads(overrides_path.read_text())["packages"]
            overrides = {entry["name"]: entry for entry in entries}
            self.report["package_overrides"] = {
                "path": str(overrides_path), "sha256": sha256(overrides_path.read_bytes()),
                "content": entries,
            }
            lake += ["--packages", str(overrides_path)]
        locked_names = {entry["name"] for entry in manifest["packages"]}
        extra = sorted(set(overrides) - locked_names)
        self.check("override_names", not extra, unpinned_overrides=extra)
        dependencies = []
        for entry in manifest["packages"]:
            override = overrides.get(entry["name"])
            if override is not None and override.get("type") != "path":
                dependencies.append({"name": entry["name"], "status": "failed",
                                     "reason": "Only pinned Git sources and path overrides are supported."})
                continue
            root = Path(override["dir"]) if override else ROOT / manifest["packagesDir"] / entry["name"]
            if not root.is_absolute():
                root = ROOT / root
            head = self.run("dependency-head-" + entry["name"], ["git", "-C", str(root), "rev-parse", "HEAD"])
            dirty = self.run("dependency-status-" + entry["name"],
                             ["git", "-C", str(root), "status", "--porcelain", "--untracked-files=no"])
            actual = head.stdout.decode().strip()
            passed = entry.get("type") == "git" and head.returncode == dirty.returncode == 0 and actual == entry["rev"] and not dirty.stdout
            dependencies.append({"name": entry["name"], "root": str(root.resolve()),
                                 "url": entry.get("url"), "locked_revision": entry.get("rev"),
                                 "actual_revision": actual, "working_tree_status": dirty.stdout.decode(),
                                 "uses_path_override": override is not None,
                                 "status": "passed" if passed else "failed"})
        self.check("dependency_identities", all(x["status"] == "passed" for x in dependencies), packages=dependencies)
        version = self.run("lean-version", lake + ["env", "lean", "--version"])
        requested = (ROOT / "lean-toolchain").read_text().strip()
        self.check("lean_toolchain", version.returncode == 0 and
                   ("version " + requested.rsplit(":v", 1)[-1] + ",") in version.stdout.decode(),
                   requested=requested, actual=version.stdout.decode().strip())
        self.run("lake-version", ["lake", "--version"])
        lean_path = self.run("resolved-lean-path", lake + ["env", "printenv", "LEAN_PATH"])
        self.report["resolved_lean_path"] = lean_path.stdout.decode().strip()
        self.check("ambient_lean_path", not os.environ.get("LEAN_PATH"),
                   preexisting_lean_path=os.environ.get("LEAN_PATH"))
        return lake

    def build_and_audit(self, lake: list[str], modules: list[str]) -> None:
        before = source_manifest(modules)
        self.report["source_content_sha256"] = before
        self.report["source_manifest_scope"] = "Lean sources in the selected import closure, scripts, frozen input, entry and acceptance contract, formalization guidance, and toolchain/dependency locks. Generated reports, Owner review and execution-state prose are excluded. Other project modules are explicitly listed as not built."
        self.report["project_sources_not_built"] = {
            str(p.relative_to(ROOT)): "not_run" for p in sorted((ROOT / "ConjectureD").rglob("*.lean"))
            if str(p.relative_to(ROOT)) not in before
        }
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
            self.checks["transitive_axiom_closure"] = {"status": "not_run", "reason": "Clean project build failed."}
        else:
            audit_source = "".join("import " + module + "\n" for module in modules)
            audit_source += (ROOT / "script/audit.lean").read_text()
            driver = self.output / "audit-driver.lean"
            driver.write_text(audit_source)
            self.report["audit_driver_sha256"] = sha256(driver.read_bytes())
            audit = self.run("declaration-audit", lake + ["env", "lean", str(driver)])
            declarations, axioms, imported_modules = [], [], []
            for line in audit.stdout.decode().splitlines():
                if line.startswith("DECLARATION\t"):
                    declarations.append(json.loads(line.split("\t", 1)[1]))
                elif line.startswith("AXIOM\t"):
                    axioms.append(json.loads(line.split("\t", 1)[1]))
                elif line.startswith("MODULES\t"):
                    imported_modules = json.loads(line.split("\t", 1)[1])
            write_json(self.output / "declaration.json", declarations)
            write_json(self.output / "axiom.json", axioms)
            write_json(self.output / "imported-module.json", imported_modules)
            self.check("declaration_export", audit.returncode == 0 and bool(declarations),
                       declaration_count=len(declarations), report="declaration.json")
            forbidden = sorted({a for d in declarations for a in d["axioms"]} - STANDARD_AXIOMS)
            unsafe = [d["name"] for d in declarations if d["unsafe"] or d["partial"]]
            self.check("transitive_axiom_closure", audit.returncode == 0 and bool(declarations) and not forbidden and not unsafe,
                       standard_axioms=sorted({a for d in declarations for a in d["axioms"]} & STANDARD_AXIOMS),
                       additional_axioms=forbidden, unsafe_or_partial_project_declarations=unsafe,
                       report="axiom.json", scope="All declarations in built ConjectureD modules; imported transitive axiom closures included.")
            self.review(declarations)
        self.check("source_unchanged_during_verification", source_manifest(modules) == before)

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
        names = list(REVIEW_DECLARATIONS)
        compiler_definitions = {"recOn", "casesOn", "noConfusion", "noConfusionType", "brecOn", "below"}
        names += [d["name"] for d in declarations if d["kind"] in {"theorem", "definition", "constructor"} and
                  d["source_line"] is not None and d["name"].startswith("ConjectureD.") and
                  "._" not in d["name"] and ".match_" not in d["name"] and
                  d["name"].split(".")[-1] not in compiler_definitions and d["name"] not in names]
        names += [name for name in ACTUAL_ENDPOINTS.values() if name not in names]
        lines = ["# Verification declaration view", "", "Generated from the cleanly rebuilt Lean environment. The complete JSON export also includes generated declaration and dependency records.", "",
                 "**Construction status: incomplete.** The implemented theorem types below expose their hypotheses. No closed construction endpoint is silently inferred from a conditional theorem.", "",
                 "Each custom semantic definition is printed with its actual value; standard concepts resolve in the pinned dependencies. All explicit, implicit, instance and universe parameters are retained in the exported complete types. This compact view uses ordinary application notation; [the JSON export](declaration.json) also prints every implicit application argument and proof term explicitly.", ""]
        for name in names:
            if name not in by_name:
                continue
            d = by_name[name]
            source = d["module"].replace(".", "/") + ".lean"
            link = "../../" + source + ("#L" + str(d["source_line"]) if d["source_line"] else "")
            lines += ["## " + name, "", f"[{d['kind']} declaration]({link})", "", "```lean", d["review_type"], "```", ""]
            if d["universe_parameters"]:
                lines += ["Universe parameters: `" + "`, `".join(d["universe_parameters"]) + "`.", ""]
            if d["definition"] is not None:
                lines += ["Definition:", "", "```lean", d["review_definition"], "```", ""]
            lines += ["Transitive axioms: " + (", ".join("`" + a + "`" for a in d["axioms"]) or "none") + ".", ""]
        (self.output / "declaration.md").write_text("\n".join(lines), encoding="utf-8")

    def finish(self) -> int:
        for name in ("clean_project_build", "declaration_export", "transitive_axiom_closure", "actual_construction_endpoints"):
            self.checks.setdefault(name, {"status": "not_run"})
        failed = any(c["status"] == "failed" for c in self.checks.values())
        incomplete = self.checks["actual_construction_endpoints"]["status"] != "passed"
        self.report["status"] = "failed" if failed else "incomplete" if incomplete else "mechanical_checks_passed"
        self.report["semantic_correspondence"] = "Owner review required; source identity and a successful build do not establish semantic correspondence."
        self.report["finished_at"] = datetime.now(timezone.utc).isoformat()
        exit_status = 1 if failed else 2 if incomplete else 0
        self.report["exit_status"] = exit_status
        write_json(self.output / "report.json", self.report)
        print(json.dumps({"status": self.report["status"], "report": str(self.output / "report.json"), "exit_status": exit_status}), flush=True)
        return exit_status


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ROOT / "work/verification")
    parser.add_argument("--module", action="append", help="Selected root module; repeat for multiple roots. Defaults to ConjectureD when present.")
    args = parser.parse_args()
    verification = Verification(args.output.resolve())
    lock = ROOT / ".lake/verification.lock"
    lock.parent.mkdir(exist_ok=True)
    try:
        descriptor = os.open(lock, os.O_CREAT | os.O_EXCL | os.O_WRONLY)
    except FileExistsError:
        print("A verification lock exists. Check its recorded PID before removing a stale lock.", file=sys.stderr)
        return 1
    try:
        os.write(descriptor, str(os.getpid()).encode())
        os.close(descriptor)
        commit = verification.run("repository-head", ["git", "rev-parse", "HEAD"])
        status = verification.run("repository-status", ["git", "status", "--porcelain"])
        verification.report["base_commit"] = commit.stdout.decode().strip()
        verification.report["working_tree_status_at_start"] = status.stdout.decode()
        verification.sources()
        lake = verification.dependencies()
        modules = args.module or (["ConjectureD"] if (ROOT / "ConjectureD.lean").exists() else
            sorted({str(p.relative_to(ROOT).with_suffix("")).replace(os.sep, ".")
                    for p in (ROOT / "ConjectureD").rglob("*.lean")}))
        if not modules:
            verification.check("project_modules", False, reason="No project Lean modules exist.")
        elif any(c["status"] == "failed" for c in verification.checks.values()):
            verification.checks["clean_project_build"] = {"status": "not_run", "reason": "Source/dependency preflight failed."}
        else:
            verification.build_and_audit(lake, modules)
    except (OSError, ValueError, KeyError) as error:
        verification.check("verification_execution", False, error=repr(error))
    finally:
        lock.unlink(missing_ok=True)
    return verification.finish()


if __name__ == "__main__":
    sys.exit(main())
