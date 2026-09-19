# Actual threshold Fourier reconstruction

The canonical scalar Eisenstein threshold derivative now has a proved Fourier reconstruction at every point \(z=x+iy\) of the upper half-plane:

\[
\partial_s E(z,\tfrac12)
=\sqrt y\bigl(2\log y+\phi'(\tfrac12)\bigr)
+\sum_{\substack{j\in\mathbb Z\\j\ne0}}
4\sqrt y\,d(|j|)K_0(2\pi y|j|)e^{2\pi i jx}.
\]

The sum is absolutely convergent and is identified with the actual derivative of the canonical theta continuation, rather than used to define that derivative. At every fixed positive height the full series converges in the uniform norm on the horizontal circle. The nonconstant series converges uniformly in both coordinates on every whole region \(y\ge Y>0\).

The actual cusp error satisfies the explicit uniform estimate

\[
\left|
\partial_s E(x+iy,\tfrac12)
-\sqrt y\bigl(2\log y+\phi'(\tfrac12)\bigr)
\right|
\le 32e^{-2\pi y},
\qquad y\ge1,\ x\in\mathbb R.
\]

## Identification

`EisensteinThresholdFourierPeriodic.lean` proves ordinary horizontal periodicity from the actual modular translation \(T\). Spectral differentiation preserves that identity. The existing uniform horizontal derivative supplies continuity on the closed unit interval, including equality at the identified endpoints. The resulting continuous circle function is proved equal to the actual derivative at every real horizontal coordinate, and its pinned-library Fourier coefficients are exactly the previously proved ordinary interval integrals.

The pinned theorem `hasSum_fourier_series_of_summable` in `Mathlib.Analysis.Fourier.AddCircle` states uniform-norm reconstruction for a continuous circle function whose Fourier coefficients are summable. Its actual hypotheses are discharged by the circle realization and the explicit Bessel coefficient estimate. This theorem supplies the equality to the actual Eisenstein derivative; no Fourier uniqueness or expansion premise is introduced.

## Estimate

`EisensteinThresholdFourierBound.lean` uses the existing actual \(K_0\) upper bound and \(d(n)\le n\). The square-root height factors cancel, yielding

\[
|a_j(y)|\le4|j|e^{-2\pi y|j|},
\]

with \(a_0(y)=0\). For \(y\ge Y>0\), replacing \(y\) on the right by \(Y\) gives a single summable majorant for the whole region.

`EisensteinThresholdFourierGeometric.lean` proves the exact convergent integer-frequency sum

\[
\sum_{j\in\mathbb Z}|j|e^{-A|j|}
=\frac{2e^{-A}}{(1-e^{-A})^2},
\qquad A>0.
\]

For \(A\ge1\) this is at most \(8e^{-A}\). Multiplication by the coefficient bound gives the constant \(32\) in the cusp estimate.

`EisensteinThresholdFourier.lean` combines the actual coefficient identities, the pinned Fourier reconstruction, the summable height-uniform majorant, and the total coefficient-norm estimate.

## Endpoint

The strongest checked declarations are:

* `hasSum_eisensteinThresholdCircle`: reconstruction of the actual continuous circle function in its uniform norm.
* `hasSum_eisensteinThresholdFourier`: the actual derivative minus its constant channel is the sum of the nonconstant Bessel Fourier terms at every upper-half-plane point.
* `summable_norm_eisensteinThresholdFourierTerm`: absolute convergence of those actual reconstruction terms.
* `tendstoUniformlyOn_eisensteinThresholdFourier`: finite-set partial sums converge to the actual derivative remainder uniformly on the entire region \(\{z:Y\le\operatorname{Im}z\}\), for every \(Y>0\).
* `scalarEisenstein_deriv_half_cusp_bound`: the explicit actual cusp estimate displayed above.

The semantic definitions are printed in the endpoint audit. In particular, `eisensteinThresholdRemainder z` is the actual expression `deriv (scalarEisenstein z) (1/2) - eisensteinThresholdConstant z.im`. It is not a series definition. `eisensteinThresholdFourierTerm` uses the positive reconstruction phase, opposite to the negative phase used for coefficient extraction.

## Scope

This establishes the scalar \(J=0\) threshold derivative, its genuine Fourier reconstruction, and a height-uniform cusp estimate. It does not establish nonzero input-spin Poincaré continuation, termwise spatial differentiation or full spatial smoothness, general complex-order Bessel expansions, a continued Fourier–Laplace spectral density, or the modular spectral/resolvent construction. The completed construction and unconditional counterexample remain separate obligations.

## Verification

The four new modules compile through `lake build ConjectureD.Analytic.EisensteinThresholdFourier`, with no warnings. Complete principal types and semantic definitions were exported. Every inspected transitive axiom closure uses only `propext`, `Classical.choice`, and `Quot.sound`; there is no `sorry`, additional mathematical axiom, native evaluation, or assumed Fourier expansion.

The usual shell launcher intermittently reached its file-descriptor limit. The final build and audit succeeded through Node's process API invoking the same absolute Elan Lake executable with the unit's existing toolchain and dependency configuration. No system or toolchain setting was changed. This task changed only the four new proof modules and this note, without root imports, state, verification scripts, or commits.
