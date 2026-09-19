# Shifted Poincaré residual source

[CuspPoincareResidualSource](../ConjectureD/Analytic/CuspPoincareResidualSource.lean) constructs a genuine modular L² vector with ordinary representative

`y^α ((2πJ)² [P₀,J(5/2+κ) − χ(y) seed₀,J(5/2+κ)] + bκ(y)e_J(x))`.

Here `χ(y) = smoothTransition(y−2)` and `bκ` is the existing literal compact cutoff commutator profile. For every integer J, α ≥ 0 and Re κ > α−1/2, the source has the exact almost-everywhere representative above, the ordinary expression is square-integrable, and the vector is analytic in the Hilbert norm. In particular the quarter-weighted and unweighted sources are analytic at κ = 0.

The proof splits off the actual identity coset only after proving absolute convergence. The nonidentity tail uses the actual row majorant; [CuspPoincareDirectRemnant](../ConjectureD/Analytic/CuspPoincareDirectRemnant.lean) handles the complementary direct term below height three, using the bounded-height power family. [CuspFourierCutoffWeighted](../ConjectureD/Analytic/CuspFourierCutoffWeighted.lean) multiplies the actual compact forcing by the real height weight; its bounded logarithm agrees with log y on the proved profile support [2,3].

The signs match the proved cutoff-seed coordinate equation: subtracting the cutoff seed contributes the plus compact commutator term. This file does not yet identify the source as the weak Laplacian residual of the full unshifted Poincaré series, establish that series in the operator domain, or prove F1 continuation.

The four new modules pass the targeted ordinary Lake leaf build. All 37 public declaration types and axiom closures were checked without print truncation or extra axioms. Independent semantic reviews pass for the direct-remnant construction and the final assembly. Command, signature, source-hash and review evidence is preserved in `.lake/cusp-poincare-residual/`. Existing vendor warnings are replayed by Lake; the new modules have no diagnostics.

[CuspPoincareResidualWeightedInput](../ConjectureD/Analytic/CuspPoincareResidualWeightedInput.lean) now proves that the actual bounded input multiplier `y⁻ᵅ` maps the weighted source exactly to its unweighted L² vector on the same convergence domain. This connects the source to weighted Schur input without assuming a weak residual equation. Its single new endpoint passes a targeted build, complete type/axiom check and independent review; separate evidence is `weighted-input-*` in the same ignored evidence directory.
