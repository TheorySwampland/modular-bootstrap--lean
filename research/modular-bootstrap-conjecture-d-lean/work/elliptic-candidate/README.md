# Elliptic candidate compatibility result

This tracked directory preserves the scratch candidate’s provenance, compatibility patch, complete successful compilation output and exact type/axiom export. It contains no adopted dependency source tree and is not imported by the project.

For reproduction, copy these evidence files into the ignored `.lake/elliptic-inventory/` directory before following the steps below. The 139 source files are recovered from the hash-verified upstream archive; the source list and per-file identities are in `source-manifest.json`. Existing scratch evidence should be preserved before starting a fresh reproduction.

The minimal transitive source closure of
`Homogenization.Sobolev.Foundations.CubeNeumannW22CZ.WeakInteriorDQ.LimitHessianPointwise`
contains 139 upstream modules (56,061 original lines) and 88 direct Mathlib imports.
All 139 modules compile serially under Lean 4.34.0 / mathlib
`5ed2965256430c3649e86755f9576b54eca72435`.

Upstream: https://github.com/scottnarmstrong/CoarseGraining at
`28ca42c02fd286c8f63a45be3344f6f82d026db3`, Apache-2.0. The upstream lock uses
Lean 4.33.0 / mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`.
Archive SHA-256: `193633b4937ea5ac45500b984aa23b261f89ccb7f8a113be5931e9c344da11ca`.
Patch SHA-256: `eacdb93e187d3f16fab5c3c0aba9e67984df636c74f1510bd98977629a429590`.
The patch changes 19 files and has 915 lines.

`Audit.log` records the target type and structure definitions. `AuditAll.log` adds a `pp.all` export with every existential witness type explicit, plus the full `HasWeakHessianOn`, weak-partial-derivative and scalar-L² semantic definitions. Both audit commands exited successfully, and both axiom exports contain exactly the same three standard axioms.
The target is
`Homogenization.WeakPoissonEquationOn.exists_hasWeakHessianOn_restrict_hessianCoordL2NormSum_le_of_strict_inner_margin`.
Its axioms are exactly `propext`, `Classical.choice`, and `Quot.sound`.
Its hypotheses/conclusion are unchanged. It takes actual `H1Function`, actual weak
Poisson equation, actual L2 forcing and explicit nested-domain/cutoff geometry, then
returns an actual L2 weak Hessian of the same value/gradient representatives on an
inner cube with a quantitative norm bound. This is interior weak H2, not a smooth
representative theorem.

## Correction

Most edits adapt changed `MemLp` projections, norm-inequality arguments, measurability
proof inputs and the renamed `Finset.prod_le_one₀`, retaining statements.

One auxiliary signature necessarily changes:
`Homogenization.tendsto_eLpNorm_zero_of_ae_norm_le_mul_norm` in `SmoothLimit.lean`
now takes `hF : ∀ n, AEStronglyMeasurable (F n) (volumeMeasureOn U)`.
Under mathlib 4.34 the eLpNorm of a non-AEStronglyMeasurable function is infinity;
a positive shrinking multiple of a bounded nonmeasurable function therefore
satisfies the old pointwise bound while its eLpNorm stays infinite. The sole
internal caller proves the added premise from the existing actual MemScalarL2
backward-quotient and derivative witnesses. No assumption is added to the caller,
any downstream theorem, or the actual weak-Hessian target.

A separate substantive private proof in `EnergyIntegrand.lean` preserves the two
original support-only norm-restriction statements without adding measurability.
For a restricted measurable representative `g`, let `N` be a measurable null hull
of its disagreement with `F` under the restricted measure. Then `Nᶜ.indicator g`
is globally strongly measurable; its global disagreement with `F` lies in the
ambient null set `N ∩ S`, since genuine support containment forces `F = 0` off `S`.
This yields global AE strong measurability and handles the nonmeasurable norm case
by the exact infinity value of the current eLpNorm. Neither original norm theorem
changes its assumptions.

## Reproduction

Run from the research-unit directory, with scratch located at
`.lake/elliptic-inventory/` and the research unit's pinned Lake overrides available.

1. Download the archive URL in `source-manifest.json`, verify its archive hash, and
   extract only the 139 source paths in its `sha256` map. Retain byte-exact copies
   under scratch `original/`; verify every source hash. Copy them to the scratch
   working source tree and apply `lean434.patch` there with `patch -p1`.
2. Use scratch `lean-toolchain` containing `leanprover/lean4:v4.34.0`. Pinned Mathlib
   and its dependency oleans must be available. `external-imports.json` lists all
   direct Mathlib prerequisites. Only these missing facades needed an initial
   pinned-Mathlib build: Algebra.Order.Field.GeomSum, Analysis.Calculus.FDeriv.Symmetric,
   Data.Real.Basic, Data.Real.ConjExponents, Data.Real.Pointwise,
   MeasureTheory.Constructions.HaarToSphere, MeasureTheory.Covering.DensityTheorem,
   MeasureTheory.Function.UniformIntegrable, MeasureTheory.Integral.IntervalAverage,
   MeasureTheory.Measure.MeasureSpace, MeasureTheory.SpecificCodomains.Pi.
3. Run `uv run python .lake/elliptic-inventory/port-closure.py --fresh`.
   The script obtains the pinned `LEAN_PATH` through `lake env printenv LEAN_PATH`
   from the research unit, prefixes scratch `.lake/build/lib/lean`, and serially
   invokes the elan Lean binary with `-DautoImplicit=false -DrelaxedAutoImplicit=false`
   in manifest topological order. Each output olean goes exclusively into scratch.
   Without `--fresh`, it reuses only source/dependency-fingerprint-matching successes.
4. Run the exact command, working directory and `LEAN_PATH` in `audit-command.json`
   to reproduce `Audit.log`. Relocate absolute paths if using another checkout.
5. `port-evidence.py` is a **scratch-tree evidence generator**, not a standalone verifier for this tracked directory. It requires reconstructed `original/` and patched source trees, scratch oleans, `port-stamps.json`, `port-report.json`, the successful logs addressed by `port-history.jsonl`, the initial `compatibility-report.json`, and completed audit output. After the fresh rebuild and audit, run `uv run python .lake/elliptic-inventory/port-evidence.py` there to regenerate the final hash/log/trust-scan evidence. The initial record preserves the first eight original successes; a fresh rebuild produces all 139 successes and their logs in the new port history.
6. `AuditAll.lean` may be run using the separately retained `audit-all-command.json` to reproduce the complete binder/semantic export. The archive-plus-hash-check-plus-patch route in steps 1–4 reconstructs the candidate without relying on any prior scratch source or compiled file.

`final-port-report.json` records each final successful source hash, dependency
fingerprint, olean hash, successful command, and log hash. `successful-build.log`
consolidates all 139 final successful outputs. `patched-source-sha256.json` records
all final sources. A comment/string-aware scan of these 139 files finds no
`axiom`, `sorry`, `admit`, `sorryAx`, `native_decide`, `implemented_by`, `unsafe`, or
`partial` code token. The actual target's transitive kernel-axiom audit is the
stronger trust check.

## Matching obligation

The project now has actual local L2 values/first derivatives/source and the complex
first-order weak-Poisson identity. The remaining bridge requires transport through
the centered measure-preserving real chart, separate real/imaginary `H1Function`
packages, and explicit nested cube/cutoff geometry. Center the chart at the desired
point before choosing a cube; a fixed triadic grid's open cubes do not contain every
point at arbitrarily small scales. The source is `(A u)/y²` with the weak
`-Δu = source` sign. The weak-Hessian output still needs bootstrap/embedding and
modular seam/global arguments for smoothness. None is claimed by this candidate.

## Independent review

A separate read-only audit checked all 139 original and patched source hashes, applied every patch hunk in memory, and reconstructed all patched files exactly. Declaration-header comparison found exactly the disclosed auxiliary measurability change; the actual weak-Hessian target and all other existing declaration headers are unchanged. The two new private supported-measurability helpers were reviewed mathematically. No concrete defect or added trust token was found.

`successful-build-output.json` separately retains each successful compiler output as an exact JSON string, with its original log path and SHA-256; stdout and stderr were intentionally combined by the recorded compiler driver. This supplements the human-readable `successful-build.log`. The final source/process freeze has no active Lean or Lake process.
