# Laplace density

## Scope

[Analytic/LaplaceDensity.lean](../ConjectureD/Analytic/LaplaceDensity.lean) proves the polynomial approximation step in [F5](../input/foundation.md#f5-finite-laplace-differences-and-controlled-density). For every finite Borel measure on an energy half-line `(a,∞)` with `a ≥ 0`, every complex `L²` function can be approximated in `eLpNorm` by an actual complex polynomial in `exp(-E)`. The approximating polynomial is also proved to belong to `L²`.

The density statement is proved from library approximation theorems. No polynomial approximation, inverse transform, representing measure, or completeness assumption is supplied as an input.

## Compactification

`energyExpMap ha` maps the subtype `Set.Ioi a` into `Set.Icc 0 1` by `E ↦ exp(-E)`. Continuity, injectivity, and the measurable-embedding property are proved. `energyCompactification ha f` extends `f` through this embedding with value zero outside its image. Its pullback is exactly `f`, including exceptional values of a chosen representative.

The measurable-embedding identities for `MemLp` and `eLpNorm` prove that this compactification preserves membership and approximation error under the pushed-forward measure. Consequently no unproved change-of-variables assertion is used. The added endpoint `0` carries no pushed-forward mass, since it is outside the image of every finite energy.

## Polynomial approximation

`exists_complexPolynomialOn_near` applies the pinned real Weierstrass theorem to the real and imaginary parts separately. The triangle inequality combines their uniform errors. `polynomialOfRealImag` then combines the two real coefficient lists into one member of `Polynomial ℂ`, with its exact evaluation identity proved.

`ContinuousMap.toLp_denseRange` sends the uniform polynomial density on the compact interval to density in `L²` for any finite Borel measure there. The final theorem pulls this approximation back to the actual energy domain. Both the target and each chosen polynomial are accompanied by `MemLp` proofs, so totalized seminorm values cannot supply a false convergence claim.

`exists_laplacePolynomial_eLpNorm_sub_lt` has inputs `a ≥ 0`, an arbitrary finite measure `μ : Measure (Set.Ioi a)`, `MemLp f 2 μ`, and a real `ε > 0`. It concludes that some `p : Polynomial ℂ` satisfies `MemLp (fun E => p.eval (exp(-E) : ℂ)) 2 μ` and

\[
\|f(E)-p(e^{-E})\|_{L^2(\mu)}<\varepsilon.
\]

The formal error is `eLpNorm` with bound `ENNReal.ofReal ε`.

## Actual reference measure

`exists_laplacePolynomial_eLpNorm_sub_lt_of_ae_above` gives the same conclusion for a finite `Measure ℝ` concentrated on `Ioi a`. It restricts through `Measure.comap Subtype.val` and proves exact equality of membership and seminorms. No functions are assumed to vanish outside the support; their outside values have measure zero.

`exists_laplacePolynomial_reference_eLpNorm_sub_lt` specializes this theorem to the actual `laplaceReferenceMeasure j` from [ReferenceMeasure.lean](../ConjectureD/Analytic/ReferenceMeasure.lean). The finite-measure instance and `laplaceReferenceMeasure_ae_above_edge` discharge the generic measure premises. Thus, for each integer spin including zero, the only approximation inputs are the complex target's `MemLp` proof and `ε > 0`. The conclusion is an actual complex polynomial with membership and error bounds in

\[
L^2\!\left((|j|,\infty),\psi(E)^2(1+E)^4\,d\omega_j(E)\right).
\]

## Library reuse

The proof uses inspected declarations from the pinned mathlib checkout:

* `exists_polynomial_near_continuousMap`: uniform real polynomial approximation on a compact real interval.
* `ContinuousMap.toLp_denseRange`: density of continuous functions for a finite weakly regular Borel measure and a finite exponent. Weak regularity is inferred for the compact metric interval.
* `ContinuousOn.measurableEmbedding`: a continuous injective map from a Borel subset of the real line is a measurable embedding.
* `MeasurableEmbedding.memLp_map_measure_iff` and `MeasurableEmbedding.eLpNorm_map_measure`: exact membership and seminorm transfer, including for arbitrary representatives of measurable equivalence classes.
* `Function.extend_comp`: pointwise recovery through an injective compactification.

## Verification

The command `lake build ConjectureD.Analytic.LaplaceDensity` from the unit root exits 0 (2839 jobs). Targeted declaration inspection reports only `propext`, `Classical.choice`, and `Quot.sound` for the compact polynomial approximation, compactification, generic energy approximation, and actual-reference-measure endpoint. The full unit verifier remains the authority for the delivered source manifest, clean build, and declaration-dependency audit. This module introduces no new mathematical axiom, native evaluation, or external computational certificate.

## Remaining integration

[LaplaceWeight.lean](../ConjectureD/Analytic/LaplaceWeight.lean) now proves the multiplication-by-`ψ` norm identity, the inverse division, and density of finite actual adjacent-height tests in the weighted physical row. [The integration note](laplace-test.md) records these results and the elementary point-seed identities. F5 still needs finite-spin assembly, low-band extension, continuity of the actual kernel quadratic form, the continued Fourier–Laplace pairing, and spatial positivity.
