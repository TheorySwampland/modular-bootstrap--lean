# Execution state

## Status

The delivery is **incomplete**. The concrete family and unconditional negation of D have not been proved. No new mathematical axiom, external computational input, or trusted native evaluation has been adopted.

This goal turn started from clean commit `e6c93d1` and made concrete progress. The first audited batch was committed and pushed as `90b0313`. Lean is `leanprover/lean4:v4.34.0`; mathlib is pinned at `5ed2965256430c3649e86755f9576b54eca72435`, with matching shared path overrides recorded under `.lake/package-overrides.json`.

## Checked implementation

* [Contract.lean](../ConjectureD/Contract.lean) defines the actual eta characters, set of distinct weight pairs, positive integer multiplicity, finite dimension sublevels, thermal summability, full S/T crossing, inclusive pure support, attained gap, and the original uniform conjecture. It proves the energy-cone equivalence and the agreement of an attained gap with `sInf` of the dimension set. Nonempty locally finite spectra have attained gaps; no nonemptiness condition was silently added to the public class.
* [Arithmetic.lean](../ConjectureD/Arithmetic.lean) proves the fixed positive margin, strict violation, and Archimedean growth for the proposed marker family.
* [Reduction.lean](../ConjectureD/Reduction.lean) defines `MarkerFamilyExists` and proves `markerFamily_refutes_uniform : MarkerFamilyExists → ¬ UniformConjectureD`. Its hypothesis is the unresolved construction target, not an axiom or a completed counterexample.
* [Character.lean](../ConjectureD/Character.lean) proves absolute convergence of the character expansion from the public thermal condition and the exact energy-spin numerator formula, including the vacuum. The nonvacuum numerator contains no extra energy-shift factor.
* [Regrouping.lean](../ConjectureD/Regrouping.lean) proves finite nonempty fibres, positive natural multiplicity, inherited local finiteness, and preservation of summable and absolutely convergent series. See [the bridge note](regrouping.md).
* [Analytic/Eta.lean](../ConjectureD/Analytic/Eta.lean) proves actual eta T and squared-norm S/T laws, nonvanishing, and invariance of `sqrt(im τ) * ‖eta τ‖²`. Mathlib's actual eta S theorem is stronger than the preliminary handoff inventory suggested.
* [NodeSpectrum.lean](../ConjectureD/NodeSpectrum.lean) maps energy-spin unit nodes to distinct weight pairs, proves positive multiplicities and weights, integer spins, inclusive pure support, local finiteness, thermal summability, and the attained marker gap. It requires full modularity explicitly when assembling admissibility.
* [Convergence.lean](../ConjectureD/Convergence.lean) obtains that full modularity from pointwise convergence of complete invariant corrections to the actual reduced spectral numerator. `nodeSpectrum_pureAdmissible_of_pointwise_limit` assembles the bridge. Existence of the corrections and their convergence are explicit unproved application obligations.
* [Layer.lean](../ConjectureD/Layer.lean) proves local finiteness for the marker, finite initial block and finite blocks escaping with their integer layer. It proves two-slot front advancement, the exact finite telescoping budget, the infinite `1/256` budget bound, and correction summability under that bound. See [the layer note](layer.md).
* [Thermal.lean](../ConjectureD/Thermal.lean) proves that every positive thermal tilt absorbs fixed polynomial times square-root exponential growth, and derives thermal summability of finite layer nodes from such a count bound. The actual construction's count bound remains to be proved.
* [Analytic/CosRoot.lean](../ConjectureD/Analytic/CosRoot.lean) implements the entire cosine-root series, absolute convergence, agreement with the physical real cosine on nonnegative arguments, vanishing product-minus-one estimates, and summability of the denominator series with bounded weights. Actual Kloosterman arithmetic and locally uniform kernel convergence remain open.
* [Analytic/ScalarNormalization.lean](../ConjectureD/Analytic/ScalarNormalization.lean) proves integrability and the exact scalar `1/sqrt(2)` normalization, separately from the origin Dirac atom transform `sqrt(y)`.
* [Quadrature/Midpoint.lean](../ConjectureD/Quadrature/Midpoint.lean), [Variation.lean](../ConjectureD/Quadrature/Variation.lean), and [MomentInterior.lean](../ConjectureD/Quadrature/MomentInterior.lean) prove the sharp midpoint/monotone-transport error, partition variation bounded by the derivative integral (including polynomials), and functional-margin interior lemmas. They do not yet prove prescribed-count node existence. See [the quadrature note](quadrature.md).

The first clean audit rebuilt the six-module public-contract root and exported 129 actual declarations. The second clean audit rebuilt all 15 implemented modules plus the import root and exported 254 declarations. Both found only `propext`, `Classical.choice`, and `Quot.sound`; no additional axioms, unsafe or partial project declarations. Frozen snapshot, all 11 pinned repository blobs, and all nine actual dependency checkouts passed. No project Lean module was excluded from the second build. The authoritative current result is [work/verification/report.json](verification/report.json), including the precise tested source manifest and command exit statuses. Reproduce with `uv run python script/verify.py --module ConjectureD`; exit `2` means checks passed but actual construction endpoints are missing.

## Active work

The pinned external Brouwer candidate has been probed against Lean 4.34. Initial compatibility errors were in `cubical_sperner_prep.lean`; a bounded port is being tested in an isolated scratch checkout. It has not been added to the project dependency graph. The [quadrature note](quadrature.md) records the baseline and failure evidence; any successful port must retain source identity, licence, patch, and a full axiom audit before adoption.

All other implementation agents have completed their bounded work. Future turns should inspect the worktree, current audit, and any live tool handle before relying on these notes. No background construction process is assumed to keep running.

## Remaining obligation

The canonical point-seed continuation and Fourier output, joint arithmetic estimate, continued spatial Gram positivity, low-band coercivity and inverse, ordinary-mass smoothing and anchor, exact repair estimates, prescribed-count node existence, uniform reference/tail estimates, actual inductive construction, and convergence of complete modular outputs remain to be proved and connected. Generic bridge theorems with explicit inputs do not discharge these existence and analytic obligations.

Continue from [ENTRY.md](../ENTRY.md), the actual Lean modules, and the detailed inventory notes. Preserve the original `kernel_complete` objective. No genuine external blocker has been established; substantial formal mathematics remains available to implement.

The next analytic tasks are to define the actual finite Kloosterman sums and prove their trivial bound, connect them to the intact convergent higher-order kernel, and prove local normal convergence. In parallel, complete the concrete moment-curve interior and continuous quantile/density steps needed to apply the fixed-point theorem. F1/F4 still require a specialized canonical-continuation and modular spectral development; the [analytic inventory](analytic-inventory.md) documents the unsuccessful search for an existing matching formal theorem and the actual available interfaces.
