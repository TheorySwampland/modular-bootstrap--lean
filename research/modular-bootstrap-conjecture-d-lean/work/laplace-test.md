# Finite Laplace test and weighted density

[LaplaceTest.lean](../ConjectureD/Analytic/LaplaceTest.lean) and [LaplaceWeight.lean](../ConjectureD/Analytic/LaplaceWeight.lean) prove the elementary normalization and controlled density portions of F5. They do not prove the continued spatial kernel's positivity or its Fourier–Laplace pairing.

## Actual test

`laplaceHeight k = (k+1)/(2π)` is positive. `laplacePoint k x` is the actual upper-half-plane point at that height. `pointSeed_fourier_height_difference` uses the existing actual `pointSeed`, divides each evaluation by its square-root height, applies the integer Fourier projection on `[0,1]`, and subtracts the adjacent-height evaluations. Its result is zero in every unmatched spin and exactly

```text
laplaceTest k E = exp(−(k+1)E) * (1−exp(−E))
```

in the matched spin. The proof evaluates the ordinary horizontal integral, rather than postulating a Fourier coefficient. The test is positive for positive energy, vanishes at zero, and obeys both the exponential bound and the endpoint bound `laplaceTest k E ≤ E * exp(−(k+1)E)`.

`laplaceTest_origin_atom` proves exact annihilation of the origin atom. The scalar rank-one integral is ordinarily integrable and evaluates to `1/sqrt(2y_k) − 1/sqrt(2y_(k+1))`. `rank_one_four_height_identity` consequently proves that the four normalized evaluations of the spatial constant six equal twelve times the product of these scalar integrals. This identifies the rank-one density coefficient separately from the cancelled threshold atom.

`posSemidef_finite_test` reuses the pinned library's actual `Matrix.PosSemidef` and conjugate-transpose product theorem. It proves positivity is preserved by arbitrary finite tests of a given positive kernel, including repeated evaluation points. Its kernel-positivity premise remains explicit; this theorem supplies no positive automorphic kernel.

## Controlled density

[ReferenceMeasure.lean](../ConjectureD/Analytic/ReferenceMeasure.lean) defines the actual spin reference measure on `E>|j|`, proves its scalar `dE/E` identity, and proves finiteness of `ψ²(1+E)^4 dω_j`, where `ψ(E)=exp(−E)(1−exp(−E))`. [LaplaceDensity.lean](../ConjectureD/Analytic/LaplaceDensity.lean) proves polynomial approximation in that finite measure by the actual coordinate `exp(−E)`. Its construction and source correspondence are recorded in [the reference-measure note](reference-measure.md) and [the density note](laplace-density.md).

`energySpaceMeasure j` is exactly `(1+E)^4 dω_j`. `laplaceRegularizer_norm_identity` proves that multiplication by `ψ` preserves the extended `L²` seminorm from the finite regularized measure to this energy-space measure. The inverse direction uses ordinary pointwise division by `ψ`, with its nonvanishing proved almost everywhere on the actual support. Both the norm equality and `MemLp` of the quotient are checked; no boundedness of the inverse multiplier is asserted in the same measure.

`exists_regularized_laplacePolynomial_eLpNorm_sub_lt` therefore approximates every complex weighted-row `MemLp` function by `ψ(E)p(exp(−E))`. The polynomial expansion is then explicitly converted to a finite sum of actual `laplaceTest k E`. The main endpoint is `exists_finite_laplaceTest_eLpNorm_sub_lt`: for every integer spin, every complex weighted-row `MemLp` function, and every positive error, it returns a finite complex coefficient tuple, proves the resulting finite test belongs to that same space, and bounds the extended `L²` error. It has no assumed finite measure, compactification, approximation oracle, or regularizer-nonvanishing premise.

This is the row density required in D's F17–F18. The subsequent [finite-spin theorem](finite-laplace-density.md), [integral-positivity theorem](positive-kernel-integral.md), and [weighted form-difference bounds](kernel-form-continuity.md) complete the corresponding generic passages. The actual continued kernel and its Fourier–Laplace identity remain necessary before F19’s positive compression can be claimed.

## Verification

The pinned `Matrix.PosSemidef`, `ContinuousMap.toLp_denseRange`, Stone–Weierstrass, `eLpNorm`, `MemLp`, and `withDensity` declarations were inspected before reuse. In this mathlib version a non-a.e.-strongly-measurable function has infinite `eLpNorm`; the proved strict finite bounds do not exploit a default zero norm. The point-seed and scalar-transform modules supply the actual functions and the separate convergence certificates.

`lake build ConjectureD.Analytic.LaplaceTest` and `lake build ConjectureD.Analytic.LaplaceWeight` passed. The authoritative full types, semantic definitions, axiom closures, and clean-build source identities are exported by the unit-wide [verification report](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/7d2ce431c896df3baa8c6ef49458dd0ffc512827/research/modular-bootstrap-conjecture-d-lean/work/verification/report.json). An independent read-only semantic review found no defect in these statements or in their measure support and totalized-integral handling.
