# Horizontal cusp estimate

## Result

[CuspHorizontalPoincare.lean](../ConjectureD/Analytic/CuspHorizontalPoincare.lean) proves the ordinary interval estimate

\[
\int_a^b\left|f(x)-\frac1{b-a}\int_a^b f(t)\,dt\right|^2dx
\le (b-a)^2\int_a^b|f'(x)|^2dx
\]

for every complex-valued `C¹` function and `a < b`. All integrability follows from smoothness. The centered interval `[-1/2,1/2]` has length one, so its ordinary integral is already its normalized mean and the estimate has constant one. Periodicity is not needed for this stronger interval statement.

[CuspHorizontalSlice.lean](../ConjectureD/Analytic/CuspHorizontalSlice.lean) defines the actual horizontal average `cuspHorizontalAverage F y := ∫ x in (-1/2)..(1/2), F (x + y*I)` and its residual. For the actual smooth automorphic core it proves horizontal period one, continuity of the ordinary average, the real horizontal derivative formula, and zero horizontal average of the residual.

[CuspHorizontalTail.lean](../ConjectureD/Analytic/CuspHorizontalTail.lean) proves, for every actual smooth finite-energy core function and every `H ≥ 1`,

\[
\int_{\{\operatorname{Im}\tau>H\}}
\left|F(\tau)-\int_{-1/2}^{1/2}F(x+i\operatorname{Im}\tau)\,dx\right|^2d\mu(\tau)
\le \frac1{H^2}\int_{\mathcal D}|y\partial_xF|^2d\mu
\le \frac1{H^2}\|\mathrm{coreGradient}(F)\|^2.
\]

Here `μ` is the existing actual `modularMeasure`, and the final norm is the existing two-component Hilbert gradient norm. The ordinary left integral is proved integrable, and `cuspHorizontalResidual_memLp_tail` also gives actual `MemLp 2` membership on the restricted high-cusp measure.

## Proof

The pinned library was searched for circle Fourier, Poincaré, and Wirtinger estimates before implementation. The proof uses its actual fundamental-theorem estimate for pairwise differences, followed by an interval Cauchy inequality obtained by integrating a nonnegative square. The same general interval theorem is available to the separate local compactness construction.

[CuspHorizontalMeasure.lean](../ConjectureD/Analytic/CuspHorizontalMeasure.lean) proves the exact horizontal/vertical integral conversion for the actual modular measure. Above height one, the domain is the width-one vertical strip up to the already proved null boundary. The proof uses the actual coordinate-measure equality, its inverse-square density, the complex-to-real-product measure-preserving map, and Tonelli's theorem. It assumes continuity only on the upper half-plane, not an extension across the real axis.

The row inequality is integrated with weight `1/y²`; the bound `1/y² ≤ 1/H²` supplies the tail factor. Multiplication of the real horizontal derivative by `y` cancels the actual hyperbolic density. Extended nonnegative integrals establish finiteness before the ordinary integral inequality is extracted. The horizontal energy is then identified with the actual `xComponent` squared Hilbert norm, and the two-component norm gives the final inequality.

## Scope

These are concrete estimates on the actual smooth automorphic finite-energy core. They do not yet extend the horizontal-average map to every completed form-domain vector, prove compactness on that completed domain, or control the scalar horizontal mode. No Fourier reconstruction, sharp `4π²` Poincaré constant, spectral gap, or resolvent continuation is asserted.

## Verification

`lake build ConjectureD.Analytic.CuspHorizontalTail` succeeds, checking all four modules against the pinned dependencies. A separate Lean audit passed for all 32 source declarations, including the private row-integral helper. It also printed the exact types of the interval estimate, actual tail-integrability statement, `MemLp 2` result, and full-gradient norm bound. Every axiom closure is contained in `{propext, Classical.choice, Quot.sound}`; no added axiom, `sorry`, or native evaluation is used. `git diff --check` is clean for the four modules and this note.
