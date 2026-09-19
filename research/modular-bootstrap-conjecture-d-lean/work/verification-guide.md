# Verification guide

Run from the research unit root:

If the upstream fixed-point checkout is absent, prepare its source history once:

```sh
git clone --no-checkout https://github.com/harfe/fixed-point-theorems-lean4.git .lake/vendor-source/fixed-point
```

The vendored proof compiles without that checkout, but provenance verification needs its original pinned Git objects. Then run:

```sh
uv run python script/verify.py --module ConjectureD
```

This command rebuilds the selected root and its project import closure. The report marks other project modules `not_run`; they are excluded from the tested-source manifest until the root imports them or they are explicitly selected with another `--module` argument. Avoid editing the selected sources or running another project build during verification.

The verifier preserves the previous project `.lake/build` by moving it into `.lake/verification-backup-<identifier>/build`. The new build starts without any project artifacts. Shared dependency caches are retained. Old backups can be inspected or removed with `trash` after their contents are no longer useful.

Each run also moves the preceding generated report directory into `.lake/verification-report-backup-<identifier>` before writing fresh output. This preserves prior evidence while preventing obsolete successful exports or logs from appearing in a later failed run. The verifier refuses to archive an output directory containing unrelated files or belonging to another unit.

The default output is [verification/report.json](verification/report.json). Its exit status is 0 only when the implemented-source checks pass and actual construction/refutation endpoints have been designated; 1 indicates a failed check; 2 means the implemented-source checks passed while construction remains incomplete. The current expected result is **incomplete**, with exit status 2. A conditional theorem whose premise asserts the desired family does not meet the construction gate.

## Source identity

The report records the repository base commit and a SHA-256 content manifest of the actual selected Lean sources, verification scripts, frozen inputs, entry and acceptance contract, formalization guidance, and toolchain/dependency locks. Generated reports and the mutable Owner-review/state prose are excluded to avoid circular hashes. The manifest and dependency identities are captured before source preflight, then checked again after the build and audit. Changes during preflight, changes to package overrides, and changes during the build therefore fail the final identity check.

All eleven `repository_sources` entries in the frozen source manifest are checked at their recorded commits, including their Git blob SHA-1, a freshly recomputed Git blob hash, and content SHA-256. The original comment is checked against both its capture metadata and source manifest. The reference repositories are read from the manifest's `local_access.repository_roots`; they must exist locally with the pinned history.

The pinned Lake manifest covers mathlib and every transitive package. If `.lake/package-overrides.json` exists, its exact content and hash are recorded, each path override is compared with its locked Git revision, and tracked source changes are rejected. Untracked files that are not imported are permitted. Overrides for unlisted packages and duplicate override names are rejected. The report records Lean's actual version, installation prefix and resolved `LEAN_PATH`; preexisting ambient `LEAN_PATH` or `LEAN_SRC_PATH` settings are rejected.

Lean reports the actual resolved source and `.olean` path of every imported module. For dependency imports, the verifier checks ownership against the locked package roots and compares the source bytes with a regular-file blob in that package's locked Git tree. An imported untracked `.lean` file therefore fails even when unrelated untracked files are present harmlessly. One `git ls-tree` command per used package supplies the blob identities; all imported-file hashes are computed locally. Toolchain imports must resolve inside the pinned Lean installation, including `Lake` modules. Detailed results are saved in [the imported-source report](verification/imported-source.json).

The vendored fixed-point library is checked separately against `vendor/fixed-point/PROVENANCE.json`. Each of its five Lean files and its license is compared with the recorded current hash and the exact original Git blob at the pinned upstream commit. The verifier reconstructs a temporary tree of those original bytes, applies the recorded compatibility patch, and checks that every resulting file exactly matches the delivered source. The patch, provenance manifest and license are included in the tested-source hash manifest. The upstream repository path in the provenance manifest must contain the pinned commit; no mathematical axiom is accepted in place of the imported proof.

## Declaration inspection

[The compact declaration view](verification/declaration.md) is generated by Lean from the built environment. It includes the public semantics, definition values, structure constructors, and theorem types, with direct source links. Standard mathematical notation is retained in this view. [The complete JSON export](verification/declaration.json) additionally prints implicit application arguments, proof terms, universe parameters, direct type/value dependencies, and generated declarations. It does not replace complete types with handwritten substitutes.

The pretty-printer has an increased step budget. Exported types and semantic definitions are checked for omission markers such as `⋯`, `…`, and `...`; any such marker fails the export check instead of being presented as a complete expression.

[The axiom export](verification/axiom.json) uses `Lean.collectAxioms`, the same transitive inspection facility as `#print axioms`, including imported declarations. Only `propext`, `Classical.choice`, and `Quot.sound` are permitted. Every other axiom, including `sorryAx` and native-evaluation axioms, fails the check; unsafe or partial project declarations also fail. Complete theorem types are exported separately because theorem premises can carry assumptions without adding an axiom.

Every declaration from built `ConjectureD` and vendored `FixedPointTheorems` modules is exported and axiom-checked, regardless of its namespace. The actual imported local-module list must exactly agree with the local source import closure in the hash manifest. This detects an imported local module omitted from the recorded source scope.

Each invoked command has an exact argument vector, working directory, exit status, output hash, duration, and [saved log](verification/log). The generated audit driver is saved and hashed. The report distinguishes the actual construction gate from the checks of implemented helper declarations. Successful source checks and a clean build do not settle the semantic correspondence between the Lean statement and the original source; that remains part of Owner review.
