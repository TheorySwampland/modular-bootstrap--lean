# Positivity through horizontal Fourier integration

[PositiveKernelFeature.lean](../ConjectureD/Analytic/PositiveKernelFeature.lean) and [PositiveKernelIntegral.lean](../ConjectureD/Analytic/PositiveKernelIntegral.lean) close the generic integral-positivity step in F5: a continuous positive semidefinite kernel remains positive after the actual normalized adjacent-height differences and horizontal Fourier projections. The actual continued automorphic kernel's positivity remains an independent, unproved F4 obligation.

## Feature construction

The pinned `Matrix.PosSemidef` means Hermitian symmetry and nonnegative quadratic forms for all finitely supported complex vectors; it is not a pointwise nonnegativity predicate. The scalar feature construction equips the actual finite combinations of point masses with this semidefinite inner product and takes the library's Hilbert completion. Its point features satisfy `inner ℂ (feature x) (feature y) = K x y` exactly. Null vectors are removed by completion; positive definiteness is not assumed.

Joint continuity of `K` implies norm continuity of the feature map. The proof expresses the squared distance between two features using the four kernel values and the real inner-product identity. Thus the feature space and continuity required for integration are constructed from the stated kernel assumptions.

The existing pinned RKHS implementation was inspected before selecting this route. It supports operator-valued kernels; the scalar specialization uses its same standard pre-inner-product/completion construction without introducing a separate operator-valued wrapper or any new mathematical axiom.

## Actual integral test

For `y_k=(k+1)/(2π)`, `laplaceHeightWeight k=1/sqrt(y_k)`. The feature integrated in spin `j` is

```text
exp(2πijx) * [feature(x+iy_k)/sqrt(y_k)
             − feature(x+iy_(k+1))/sqrt(y_(k+1))].
```

Its domain is the compact real interval `[0,1]` with the actual restriction of Lebesgue measure. The finite interval measure and ordinary Bochner integrability of every continuous feature test are proved. `integral_integral_inner` identifies the two iterated scalar integrals with the inner product of the two actual Bochner integrals. This produces a positive Gram matrix for any finite family of spins and heights.

`posSemidef_fourierHeight_interval` states the result with the ordinary real interval integrals `∫ x in 0..1, ∫ y in 0..1`. Its integrand is the exact four-term expansion of `K(z,w)/sqrt(yy')` after both height differences, multiplied by `exp(−2πijx)` and `exp(2πiJy)`. The source's horizontal integrations are therefore justified without assuming that an arbitrary inverse Laplace transform preserves positivity.

The complete endpoint assumes only `K.PosSemidef`, joint continuity of `K`, and a finite family of integer spins and natural height indices. It assumes no feature representation, integrability oracle, or positive integrated matrix. The remaining F5 step is to identify this matrix with the actual continued energy-kernel pairing and use the controlled density and form estimates. F4 still has to construct and prove positivity of that continuous kernel.

## Verification

Targeted Lake compilation and axiom inspection check the actual feature and integral declarations. The unit-wide clean audit exports their full types and transitive dependencies with the delivered source manifest; see [verification/report.json](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/7d2ce431c896df3baa8c6ef49458dd0ffc512827/research/modular-bootstrap-conjecture-d-lean/work/verification/report.json).
