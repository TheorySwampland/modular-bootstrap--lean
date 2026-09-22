# Archive state

## Result

This historical unit ends at `bd33d69` (2026-09-20). The result is **incomplete**: the concrete admissible family and unconditional negation of D were not proved. The endpoint reduction remains `ConjectureD.MarkerFamilyExists → ¬ ConjectureD.UniformConjectureD`, with the family-existence hypothesis unresolved. Subsequent development is in [lean-2](../../modular-bootstrap-conjecture-d-lean-2/README.md).

The original import root covers 904 project proof modules, the root itself, five Brouwer modules and 139 elliptic modules: **1,049 local modules**. Lean is `leanprover/lean4:v4.34.0`; mathlib is pinned at `5ed2965256430c3649e86755f9576b54eca72435`. The formal sources and locked dependencies are preserved at their original paths.

## Mathematical scope

* [Canonical Poincaré seed](poincare-canonical-seed.md): an actual modular, spatially real smooth threshold seed for every complex energy and integer spin, compact norm-analytic continuation agreeing with the literal series for `Re s > 1`, and ordinary signed finite-input superposition.
* [Spinning Fourier coefficient](poincare-spinning-fourier.md): ordinary zero-energy horizontal Fourier unfolding and identification of the continued threshold coefficient. This does not establish termwise convergence of the original denominator sum at threshold.
* [Central Kloosterman zeta](poincare-central-zeta.md): local continuation, height coherence, Bessel factorization and one actual uniform estimate `‖centralZeta j J 0‖ ≤ C |j J|` for nonzero signed pairs.
* [Spatial orbit kernel](spatial-orbit-kernel.md): the literal point kernel, smoothness, covariance, recurrence and mass; absolute and joint normal convergence of the orbit sum for `Re s > 1`. Threshold positivity and the full counterexample do not follow from this result.

Earlier analytic and construction components are described in the retained mathematical notes and [OWNER-REVIEW.md](../OWNER-REVIEW.md). The final fixed batch integrated 181 proof modules: 85 canonical-seed and 96 arithmetic/spatial modules.

## Remaining obligation

* F1: canonical smooth full seeds and continued ordinary zero-energy Fourier coefficients are proved. Their complete Fourier–Laplace density output, source `Q_hol`/`Q_phys` identification, induced threshold-atom identity and physical edge/support statement remain. Existing entire-energy and higher-kernel estimates are inputs, not substitutes for that identification.
* F2: the both-nonzero continued central-zeta bound `C|jJ|` is proved in this batch. Its contribution must still be assembled into the actual full Fourier–Laplace output used by the construction.
* F3–F5: ordinary finite-input superposition is proved. The full output `σ + (Rσ)dω + a(σ)δ₀`, the corrected continued spatial positive kernel, and its matching Fourier–Laplace pairing remain. A convergent positive-valued scalar kernel is not by itself a positive-definite kernel.
* F6–F8: extend the existing higher-kernel holomorphic response to the actual full central-plus-rank-one energy response; instantiate fixed-disk propagation, low-band coercivity/inverse, ordinary L1 smoothing and the signed threshold anchor. Generic inverse libraries do not supply these actual inputs.
* C1–C2 and C5–C8: construct exact local repair and its holomorphic/exterior estimates; apply the proved moment-cancellation estimate. Establish actual vacuum/reference/initial-cell/tail density bounds and ordered parameter choices. Existing conditional construction implications, integer-mass endpoint selection, physical transport and scheduled tail-reserve inequalities still need those inputs.
* C9–C10: instantiate the actual finite-slot recursion, prove its permanent atomic spectrum and quantitative node counts, and show convergence of complete modular outputs to the same spectral transform.
* Final delivery: construct `MarkerFamilyExists`, derive unconditional `¬ UniformConjectureD`, designate and inspect the actual endpoint types/semantic definitions, and pass complete acceptance on the delivered identities.

These are the gaps at the archived checkpoint, not a new work schedule. Later unintegrated proof sources and their historical review status are retained in [draft/](../draft/README.md).

## Historical verification

* Before the final two-file safety repair, the clean pinned build passed in 693.669 seconds. The [original build log](verification/log/344-clean-project-build.log) and [stop receipt](promotion-181/owner-stop-result.json) are retained.
* Owner stopped the subsequent exhaustive export (exit `143`). The legacy verifier finalized **failed**, exit `1`; export-dependent checks remained failed and actual endpoints were not run. The full report is preserved in Git at `bd33d69`, not as a current report.
* The explicit-recursion [safety repair](promotion-181/safety-repair/README.md) changed exactly two files. Its [patch](promotion-181/safety-repair/repair.patch), [source delta](promotion-181/safety-repair/source-delta.json) and passing [incremental root build](promotion-181/safety-repair/build.json) are retained. There was no post-repair clean-build result.
* The final [readable check](promotion-181/targeted-check/command.json), [actual output](promotion-181/targeted-check/stdout.log) and [review](promotion-181/targeted-check/review.json) passed for 15,248 local declarations. They record only `propext`, `Classical.choice` and `Quot.sound`, with no unsafe/partial local declarations. The output contains 21 actual theorem types and four semantic definitions.
* The earlier 109-module audit at `1872447` remained interrupted; its four-type supplement did not complete that audit. The older full audit at `096483a` passed its 22 implemented gates but returned incomplete/exit `2` because actual construction endpoints were absent. Neither result extends to later sources.

These are historical observations on their recorded source identities. The retained JSON records are original bytes; paths and hashes inside them may refer to removed reports or scripts available in Git at `bd33d69`. They are not an executable verification bundle for the cleaned directory. Current build instructions are in [README.md](../README.md).

## Cleanup

On 2026-09-23, this unit was organized as a historical archive. The cleanup preserves the formal proof contents and project layout, the frozen input, third-party provenance and compatibility patches, mathematical notes, selected final verification records, and distinct unfinished sources with their required historical dependencies. Eleven pinned reference originals were extracted from the old source-content captures into [input/source/](../input/source/README.md); every recovered original matches its recorded Git blob.

The retired verifier and its tests, repeated reports and type exports, intermediate promotion/recovery packets, temporary logs and local build backups have been removed. Useful sources were extracted from `.lake/` before clearing it. An optional shared-dependency template is retained in `config/package-overrides.json`. Removed files were sent to Trash; Git history and shared dependencies were not cleaned.

The unit occupied 30,373,896 KiB before cleanup (about 29 GiB) and about 13 MiB afterward, excluding repository Git storage and shared dependencies. The draft contains 130 mathematical/interface modules and 194 required historical dependency modules (324 unchanged Lean files), including six original formulations recovered from `/tmp/`.

File-content comparison confirmed unchanged formal Lean sources, toolchain and dependency locks, vendored proof/provenance/patch contents, and the original input files except the source-map navigation update. All 324 draft copies match their original bytes and have their local import sources available. The frozen-comment check passed. This cleanup does not add proofs or promote the archive to a completed result; no new Lean build was run.

The same-day temporary-directory cleanup removed 2,919 confirmed old-unit files or directories from `/tmp/` and the system temporary directory, totaling 4,448,244 KiB (about 4.24 GiB), by moving them to Trash. Source identity and ownership were checked before removal, and live open-file paths, running Lean search paths, modification times and inode identities were checked again before moving. Recent files, other research sources and entries of uncertain ownership were retained. Six distinct or more general mathematical drafts were copied unchanged into `draft/source/`; no new Lean build was run.
