# Verification guide

Run from the research unit root:

If the upstream fixed-point checkout is absent, prepare its source history once:

```sh
git clone --no-checkout https://github.com/harfe/fixed-point-theorems-lean4.git .lake/vendor-source/fixed-point
```

Prepare the pinned elliptic source history as documented in [its provenance note](../vendor/elliptic/README.md):

```sh
git init .lake/vendor-source/elliptic
git -C .lake/vendor-source/elliptic fetch --depth=1 https://github.com/scottnarmstrong/CoarseGraining.git 28ca42c02fd286c8f63a45be3344f6f82d026db3
```

The vendored proofs compile without those checkouts, but provenance verification needs their original pinned Git objects. Then run:

```sh
uv run --python 3.13 python script/verify.py --module ConjectureD
```

This command rebuilds the selected root and its project import closure. The report marks other project modules `not_run`; they are excluded from the tested-source manifest until the root imports them or they are explicitly selected with another `--module` argument. Avoid editing the selected sources or running another project build during verification.

The verifier preserves the previous project `.lake/build` by moving it into `.lake/verification-backup-<identifier>/build`. The new build starts without any project artifacts. Shared dependency caches are retained. Old backups can be inspected or removed with `trash` after their contents are no longer useful.

Each run also moves the preceding generated report directory into `.lake/verification-report-backup-<identifier>` before writing fresh output. This preserves prior evidence while preventing obsolete successful exports or logs from appearing in a later failed run. The verifier refuses to archive an output directory containing unrelated files or belonging to another unit.

The default final output is `work/verification/report.json`. Its exit status is 0 only when the implemented-source checks pass and actual construction/refutation endpoints have been designated; 1 indicates a failed check; 2 means the implemented-source checks passed while construction remains incomplete. A conditional theorem whose premise asserts the desired family does not meet the construction gate. The current expanded audit was interrupted before saving a final report; its [recovery record](verification-interruption.md) is explicitly incomplete. Python 3.13.2 passed the repair regressions; the next command selects that available 3.13 runtime rather than relying on the default interpreter.

The verifier now saves atomic `report.partial.json` checkpoints with a run identifier, sequence, input identities, observed checks and pending-command state. Every partial checkpoint is marked incomplete. Observed exits and stream lengths are saved before hashing; completed commands are registered after their log is written and synchronized. Unknown outcomes stay unknown. Failed checkpoint writes stop further verification, and the lock covers finalization. A final report records the computed check result, not an observation of later launcher termination or a guarantee of post-replacement directory synchronization. These checkpoints preserve evidence; they do not resume an interrupted run or replace the required clean audit.

## Source identity

The report records the repository base commit and a SHA-256 content manifest of the actual selected Lean sources, verification scripts, frozen inputs, entry and acceptance contract, formalization guidance, and toolchain/dependency locks. Generated reports and the mutable Owner-review/state prose are excluded to avoid circular hashes. The manifest and dependency identities are captured before source preflight, then checked again after the build and audit. Changes during preflight, changes to package overrides, and changes during the build therefore fail the final identity check.

All eleven `repository_sources` entries in the frozen source manifest are checked at their recorded commits, including their Git blob SHA-1, a freshly recomputed Git blob hash, and content SHA-256. The original comment is checked against both its capture metadata and source manifest. The reference repositories are read from the manifest's `local_access.repository_roots`; they must exist locally with the pinned history.

The pinned Lake manifest covers mathlib and every transitive package. If `.lake/package-overrides.json` exists, its exact content and hash are recorded, each path override is compared with its locked Git revision, and tracked source changes are rejected. Untracked files that are not imported are permitted. Overrides for unlisted packages and duplicate override names are rejected. The report records Lean's actual version, installation prefix and resolved `LEAN_PATH`; preexisting ambient `LEAN_PATH` or `LEAN_SRC_PATH` settings are rejected.

Lean reports the actual resolved source and `.olean` path of every imported module. For dependency imports, the verifier checks ownership against the locked package roots and compares the source bytes with a regular-file blob in that package's locked Git tree. An imported untracked `.lean` file therefore fails even when unrelated untracked files are present harmlessly. One `git ls-tree` command per used package supplies the blob identities; all imported-file hashes are computed locally. Toolchain imports must resolve inside the pinned Lean installation, including `Lake` modules. Detailed results are saved in [the imported-source report](verification/imported-source.json).

The vendored fixed-point library is checked separately against `vendor/fixed-point/PROVENANCE.json`. Each of its five Lean files and its license is compared with the recorded current hash and the exact original Git blob at the pinned upstream commit. The verifier reconstructs a temporary tree of those original bytes, applies the recorded compatibility patch, and checks that every resulting file exactly matches the delivered source. The patch, provenance manifest and license are included in the tested-source hash manifest. The upstream repository path in the provenance manifest must contain the pinned commit; no mathematical axiom is accepted in place of the imported proof.

The elliptic proof is checked by the same independent original-blob, delivered-hash, exact-layout and temporary patch-reconstruction checks against `vendor/elliptic/PROVENANCE.json`: all 139 Lean sources and the Apache-2.0 licence are covered. Its added auxiliary measurability premise is disclosed in [the library note](../vendor/elliptic/README.md); the actual weak-Hessian and modular application endpoints retain their original mathematical inputs. Every imported elliptic module participates in the clean build, source ownership checks and full declaration/axiom export.

## Declaration inspection

[The compact declaration view](verification/declaration.md) is generated by Lean from the built environment. It includes the public semantics, definition values, structure constructors, and theorem types, with direct source links. Standard mathematical notation is retained in this view. [The complete JSON export index](verification/declaration.json) lists ordered shards under `verification/declaration/`. These retain every exported declaration field from the actual environment, including explicit, implicit, section and typeclass parameters, proof terms, universe parameters, direct type/value dependencies, and generated declarations. The complete fields use the printer policy recorded by that run; older runs can retain coercion notation such as `↑n`. These are pretty-printed views, not a serialization of Lean’s internal expression syntax. Omission-marker truncation is rejected in every complete and review field. Each shard records its hash, byte count, declaration count, original offset, first and last names, and module list. Shards target four MiB; an individual larger declaration remains intact in a gzip shard.

The index also hashes the exact reconstructed JSON array in its original order. This array has the same format as the single-file export used before report schema 2. Reconstruct it, inspect one complete declaration, or check all stored declarations and command streams with:

```sh
uv run python script/verification_artifact.py export work/verification > .lake/declaration-full.json
uv run python script/verification_artifact.py export work/verification --name ConjectureD.UniformConjectureD
uv run python script/verification_artifact.py check work/verification
```

`export` also reads the older single-array format in retained reports. `check` requires the new schema 2 report, which records the declaration-index hash and each log's storage metadata. The verifier itself performs the same artifact integrity check before returning its final status; storage corruption fails verification.

For a few complete declarations, use the optional read-only query instead of reconstructing the full export:

```sh
uv run python script/verification_query.py REPORT_DIRECTORY \
  --module ConjectureD.Analytic.ModularEllipticContinuous \
  --name ConjectureD.Analytic.ModularGradient.laplacian_exists_local_continuousRepresentative \
  --report-sha256 KNOWN_REPORT_SHA256
```

Supply the report hash recorded for the chosen completed run, and its actual report directory; during a new audit, use the retained snapshot directory. The hash is an external snapshot anchor, not a value the query derives and trusts from the file under inspection. Omit `--name` to return every declaration in the exact exported module. Module ownership is Lean's recorded `module` field, not the declaration's namespace.

The query checks the report/index hash, count and reconstructed-hash anchors, all index offsets and path metadata, and every selected shard's complete bytes and record metadata. It returns every field, including complete types, definitions and transitive axioms, in original order, together with the concrete report/index/shard anchors and selection scope. It reads only shards listing the requested module, without a new Lean export or a persistent cache.

Its result explicitly says `whole_archive_revalidated: false`. Unselected payloads, command logs and the complete reconstructed-array hash are not freshly checked; their earlier full validation remains part of the pinned report's evidence. The query preserves the report's original status and makes no claim that edited current sources match it. Missing or ambiguous names, mismatched anchors, and selected-shard corruption fail. This optional inspection command does not replace `check`, `export`, or any full-audit/acceptance gate; those remain unchanged.

Run its focused selection, tamper and read-only regressions separately with:

```sh
uv run python -m unittest discover -s script -p test_verification_query.py -v
```
The complete fields use `pp.all`, explicit arguments, proof terms, full names, universes, binder types and deep terms, with coercion hiding disabled. The review fields explicitly restore ordinary notation and coercion presentation while retaining proof terms and the omission checks. The pretty-printer has a budget of 100 million steps. Exported types and semantic definitions are checked for omission markers such as `⋯`, `…`, and `...`; any such marker fails the export check instead of being presented as a complete expression.

Audit stdout is decoded one physical LF line at a time, retaining the previous logical line-separator and record-tag behavior. Every reached line, including ignored diagnostics, uses strict UTF-8. If malformed tagged JSON precedes invalid UTF-8 on a later physical line, the JSON error can now be reported first; invalid input still fails. Captured stdout is released only after successful parsing and before declaration serialization. Canonical-array hashes are computed incrementally with the same exact JSON bytes. These changes reduce temporary allocation but do not bound all memory use or shorten any declaration field.

[The axiom export](verification/axiom.json) uses `Lean.collectAxioms`, the same transitive inspection facility as `#print axioms`, including imported declarations. Only `propext`, `Classical.choice`, and `Quot.sound` are permitted. Every other axiom, including `sorryAx` and native-evaluation axioms, fails the check; unsafe or partial project declarations also fail. Complete theorem types are exported separately because theorem premises can carry assumptions without adding an axiom.

Every declaration from built `ConjectureD` and vendored `FixedPointTheorems` and `Homogenization` modules is exported and axiom-checked, regardless of its namespace. The actual imported local-module list must exactly agree with the local source import closure in the hash manifest. This detects an imported local module omitted from the recorded source scope.

Each invoked command has an exact argument vector, working directory, exit status, output hash, duration, and [saved log](verification/log). Logs of at least one MiB use lossless gzip with a fixed timestamp; smaller logs remain plain text. Both stored and decoded bytes have recorded lengths and SHA-256 hashes. The original stdout and stderr lengths and hashes are retained separately, so recovery is unambiguous even if the separator text occurs inside a stream. `gzip -dc <path.log.gz>` displays a compressed log. The generated audit driver is saved and hashed. The report distinguishes the actual construction gate from the checks of implemented helper declarations. Successful source checks and a clean build do not settle the semantic correspondence between the Lean statement and the original source; that remains part of Owner review.

The storage regressions cover lossless order and Unicode/field preservation, oversized records, deterministic compression, missing/changed/reordered shards, index and stream hash failures, path containment, and safe report archival:

```sh
uv run python -m unittest discover -s script -p test_verification_artifact.py -v
```

The vendor regressions exercise both libraries with actual temporary Git object stores, including source tampering, pin mismatch, patch reconstruction and path containment:

```sh
uv run python -m unittest discover -s script -p test_vendor_verification.py -v
```

Both regression suites run in verifier preflight; neither substitutes for checking the actual delivered source trees.
