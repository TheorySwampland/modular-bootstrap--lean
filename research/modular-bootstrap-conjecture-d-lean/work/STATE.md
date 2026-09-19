# Execution state

## Status

The delivery is **incomplete**. The concrete family and unconditional negation of D have not been proved. No new mathematical axiom, external computational input, or trusted native evaluation has been adopted.

This goal turn started from clean commit `e6c93d1`. Lean is `leanprover/lean4:v4.34.0`; mathlib is pinned at `5ed2965256430c3649e86755f9576b54eca72435`, with matching shared path overrides recorded under `.lake/package-overrides.json`.

## Checked implementation

* [Contract.lean](../ConjectureD/Contract.lean) defines the actual eta characters, set of distinct weight pairs, positive integer multiplicity, finite dimension sublevels, thermal summability, full S/T crossing, inclusive pure support, attained gap, and the original uniform conjecture. It proves the energy-cone equivalence and the agreement of an attained gap with `sInf` of the dimension set. Nonempty locally finite spectra have attained gaps; no nonemptiness condition was silently added to the public class.
* [Arithmetic.lean](../ConjectureD/Arithmetic.lean) proves the fixed positive margin, strict violation, and Archimedean growth for the proposed marker family.
* [Reduction.lean](../ConjectureD/Reduction.lean) defines `MarkerFamilyExists` and proves `markerFamily_refutes_uniform : MarkerFamilyExists → ¬ UniformConjectureD`. Its hypothesis is the unresolved construction target, not an axiom or a completed counterexample.
* [Character.lean](../ConjectureD/Character.lean) proves absolute convergence of the character expansion from the public thermal condition and the exact energy-spin numerator formula, including the vacuum. The nonvacuum numerator contains no extra energy-shift factor.
* [Regrouping.lean](../ConjectureD/Regrouping.lean) proves finite nonempty fibres, positive natural multiplicity, inherited local finiteness, and preservation of summable and absolutely convergent series. See [the bridge note](regrouping.md).
* [Analytic/Eta.lean](../ConjectureD/Analytic/Eta.lean) proves actual eta T and squared-norm S/T laws, nonvanishing, and invariance of `sqrt(im τ) * ‖eta τ‖²`. Mathlib's actual eta S theorem is stronger than the preliminary handoff inventory suggested.

`lake build` passed for the public contract, arithmetic, reduction, character, and regrouping import root. The eta module separately passed `lake build ConjectureD.Analytic.Eta`; the import root is being extended. The frozen comment check `uv run python script/check-source.py` passed. These checks are intermediate evidence, not the clean-build and complete declaration audit required for final acceptance.

## Active work

Parallel work is connecting energy-spin unit nodes to the public spectrum, deriving local finiteness from finite layer blocks, proving finite-dimensional quadrature components, implementing the entire cosine-root series, and producing a reproducible clean-build/type/axiom/source-identity audit. Current uncommitted work must be inspected rather than presumed complete.

## Remaining obligation

The canonical point-seed continuation and Fourier output, joint arithmetic estimate, continued spatial Gram positivity, low-band coercivity and inverse, ordinary-mass smoothing and anchor, exact repair estimates, prescribed-count node existence, uniform reference/tail estimates, actual inductive construction, and convergence of complete modular outputs remain to be proved and connected. Generic bridge theorems with explicit inputs do not discharge these existence and analytic obligations.

Continue from [ENTRY.md](../ENTRY.md), the actual Lean modules, and the detailed inventory notes. Preserve the original `kernel_complete` objective. No genuine external blocker has been established; substantial formal mathematics remains available to implement.
