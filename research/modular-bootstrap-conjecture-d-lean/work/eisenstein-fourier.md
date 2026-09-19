# Scalar Eisenstein Fourier coefficient

The ordinary horizontal constant Fourier coefficient of the canonical scalar Eisenstein continuation is now proved. For every real `y > 0`, complex `s` with `Re s ≥ 1/2`, and `s ≠ 1`,

\[
\int_0^1 E(x+iy,s)\,dx
= y^s+\phi(s)y^{1-s},
\]

where `E = scalarEisenstein` is the theta continuation already identified with the actual scalar Poincaré sum on `Re s > 1`, and `φ = spectralScattering` is the regularized actual completed-zeta scattering coefficient. Both sides are analytic on a full complex neighborhood of each parameter in the stated region.

The actual threshold derivative also has the proved ordinary constant coefficient

\[
\int_0^1 \partial_s E(x+iy,\tfrac12)\,dx
=\sqrt y\bigl(2\log y+\phi'(\tfrac12)\bigr).
\]

The integrands in these statements have explicit interval-integrability certificates. Differentiation under the horizontal integral follows from complex differentiability in the uniform norm on continuous functions on `[0,1]`, rather than an interchange assumed from a formal expansion.

## Construction

* `EisensteinFourierTheta.lean` proves the actual Fourier coefficients of the rank-two theta function. The ordinary integral with phase `exp(-2πijx)` selects precisely the integer pairs `(m,n)` satisfying `m*n = j` in the absolutely summable Poisson-transformed rectangular Gaussian. The constant coefficient is the sum of the two coordinate axes, with their shared origin subtracted once.
* `EisensteinFourierMellin.lean` identifies this averaged theta kernel with actual one-dimensional theta kernels and evaluates its convergent Mellin transform for `Re s > 1` using the pinned Hurwitz-zeta functional-equation pair.
* `EisensteinFourierAverage.lean` constructs the ordinary interval integral as a bounded complex-linear functional on continuous horizontal functions. It proves that this functional preserves genuine `HasMellin` certificates, including their integrability field.
* `EisensteinFourierBound.lean` and `EisensteinFourierUniform.lean` establish the uniform horizontal lattice lower bound, theta summability, time continuity, rapid tail decay, and an actual continuous-function-valued weak functional-equation pair. Evaluation of its completed Mellin transform equals twice the canonical completed lattice Eisenstein function.
* `EisensteinFourierScalar.lean` normalizes that vector-valued completion by `spectralZetaReciprocal(2*s)/2`. Evaluation is exactly the canonical `scalarEisenstein`. Analyticity in the uniform norm supplies ordinary horizontal integrability of both the function and its parameter derivative.
* `EisensteinFourierDerivative.lean` computes the exact derivative of the incoming and outgoing scalar channel at `s = 1/2`.
* `EisensteinFourierConstant.lean` joins these ingredients, proves an entire identity for the pole-removed averaged completion, obtains the actual constant coefficient, and transports the derivative through the genuine horizontal integral.

## Normalization

If `P` denotes the continuous-function-valued theta functional-equation pair, then `P.Λ(s)(x)` is `2 * completedLatticeEisenstein(x+iy,s)`. The convergent averaged Mellin identity is

\[
\operatorname{avg}P.\Lambda(s)
=2\bigl(y^s\Lambda(2s)+y^{1-s}\Lambda(2s-1)\bigr).
\]

The factor `1/2` in `scalarHorizontalMap` therefore produces incoming coefficient exactly one. Writing

\[
H(s)=s(s-1)\operatorname{avg}P.\Lambda_0(s)+1,
\]

the entire identity is

\[
(2s-1)H(s)
=(s-1)y^s\xi(2s)+s y^{1-s}\xi(2s-1).
\]

It is proved first from convergent Mellin transforms, then on the whole complex plane by analytic uniqueness. Recovering the normalized coefficient divides by `(s-1)*ξ(2s)` and never divides by `2s-1`. Thus the half-value and its derivative are certified analytic statements, not totalized evaluations at a pole.

## Endpoint

The principal declarations are:

* `integral_scalarEisenstein_horizontal`: the ordinary constant coefficient for `Re s ≥ 1/2`, `s ≠ 1`.
* `integral_complexPoincareSeries_zero_zero_horizontal`: the same coefficient for the original scalar Poincaré sum on `Re s > 1`.
* `integral_scalarEisenstein_horizontal_analyticAt`: analyticity of the actual integrated coefficient.
* `integral_scalarEisenstein_horizontal_hasDerivAt`: differentiation commutes with the actual horizontal integral throughout the stated physical region.
* `integral_deriv_scalarEisenstein_horizontal_half`: the exact ordinary constant coefficient of the actual threshold derivative.
* `latticeTheta_horizontal_fourier`: the actual all-frequency theta integral selection law.

## Scope

This is the scalar `J = 0` Eisenstein channel. No nonzero Fourier coefficient of the scalar Eisenstein continuation is yet identified with a finite divisor sum or a Bessel integral. The proved theta selection law supplies the actual integrand for that next step; the Mellin interchange and the connection to the independently constructed `besselK0` remain separate obligations. No spinful `J ≠ 0` Poincaré continuation, full spatial smoothness, Fourier–Laplace spectral density, or complete Green operator follows from this result alone.

Some continuous-map identities are defined for every `s` and include totalized values at poles. Analyticity and the physical coefficient theorems carry the stated restrictions; no regularity at `s = 1` is claimed.

## Verification

The eight new modules are checked through `lake build ConjectureD.Analytic.EisensteinFourierConstant`. Principal declaration types and axiom closures are inspected separately. Only the standard logical axioms `propext`, `Classical.choice`, and `Quot.sound` occur; no `sorry`, new axiom, native evaluation, or assumed Fourier expansion is used. No root import, acceptance script, or commit is changed by this task.
