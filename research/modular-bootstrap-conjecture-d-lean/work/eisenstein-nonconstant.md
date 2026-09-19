# Nonconstant scalar Eisenstein coefficient

The actual ordinary horizontal Fourier coefficient of the scalar threshold derivative is now proved. For every real height \(y>0\) and nonzero integer frequency \(j\),

\[
\int_0^1 \partial_s E(x+iy,\tfrac12)e^{-2\pi i jx}\,dx
=4\sqrt y\,d(|j|)\,K_0(2\pi y|j|).
\]

Here \(E\) is the canonical theta continuation `scalarEisenstein`, already identified with the original scalar Poincaré sum on \(\operatorname{Re}s>1\). The divisor count is exactly `j.natAbs.divisors.card`. The Bessel function is the existing actual ordinary integral

\[
K_0(T)=\int_1^\infty \frac{e^{-Tv}}{\sqrt{v^2-1}}\,dv,
\]

with genuine integrability at every positive \(T\). No Fourier expansion or Bessel identity is assumed.

## Construction

* `EisensteinNonconstantAverage.lean` constructs the ordinary Fourier integral as a bounded complex-linear functional on continuous functions on the horizontal interval. For nonzero frequency it annihilates the constant pole corrections. Applying it to the actual continuous-function-valued theta Mellin continuation gives a genuine `HasMellin` certificate for every complex exponent. The modified theta integrand's artificial value at \(t=1\) is handled by almost-everywhere equality.
* `EisensteinNonconstantDivisor.lean` uses the pinned library's finite integer divisor-pair set. It proves that the actual theta coefficient equals the finite sum over \(mn=j\), proves the exact cardinality \(2d(|j|)\), and also gives the natural-divisor version after simultaneous sign cancellation.
* `EisensteinNonconstantArgument.lean` proves both Gaussian parameters are positive for every contributing pair and their common Bessel argument is \(2\pi y|j|\).
* `EisensteinNonconstantBesselCosh.lean` and `EisensteinNonconstantBessel.lean` prove ordinary convergence and the exact identity
  \[
  \int_0^\infty e^{-at-b/t}\frac{dt}{t}=2K_0(2\sqrt{ab}),\qquad a,b>0.
  \]
  The proof uses genuine hyperbolic-cosine and exponential changes of variables, reflection of the even full-line integrand, and positive scaling.
* `EisensteinNonconstantGaussian.lean` checks that the half-exponent Mellin weight times the theta prefactor is precisely \(\sqrt y/t\).
* `EisensteinNonconstantMellin.lean` combines finite factor-pair integration, the common Bessel argument, and the exact pair count. Its main theorem is a `HasMellin` certificate with value \(4\sqrt y\,d(|j|)K_0(2\pi y|j|)\), including integrability.
* `EisensteinNonconstantThreshold.lean` proves the actual threshold derivative in the horizontal uniform norm. The normalized reciprocal-zeta factor \(\Lambda(2s)^{-1}/2\) has derivative one at one half, so the derivative of the normalized scalar family is exactly the unhalved continuous theta Mellin completion.
* `EisensteinNonconstantCoefficient.lean` defines the actual ordinary scalar Fourier coefficient, identifies its normalized Mellin formula, proves analyticity and genuine horizontal integrability, and transports the parameter derivative through the bounded Fourier functional.

## Normalization

Let \(M_j(y,s)\) denote the actual Mellin transform of the theta Fourier coefficient. For every nonzero \(j\), this transform converges for all complex \(s\) and is entire. The exact ordinary scalar coefficient is

\[
\int_0^1 E(x+iy,s)e^{-2\pi i jx}\,dx
=\frac{\operatorname{spectralZetaReciprocal}(2s)}{2}M_j(y,s).
\]

The reciprocal factor vanishes at \(s=\tfrac12\), and its displayed quotient has derivative one there. Thus the threshold derivative is exactly \(M_j(y,\tfrac12)\). Each integer factor pair contributes \(2\sqrt y K_0(2\pi y|j|)\); there are exactly \(2d(|j|)\) pairs. This fixes the coefficient four.

## Endpoint

The principal declarations are:

* `hasMellin_latticeTheta_horizontal_fourier`: actual theta Fourier Mellin convergence at every complex exponent for nonzero frequency.
* `hasMellin_latticeTheta_horizontal_fourier_half`: the exact divisor–Bessel Mellin certificate at one half.
* `scalarEisensteinFourier_eq_mellin`: exact reciprocal-zeta normalization of the actual ordinary scalar coefficient.
* `integral_complexPoincareSeries_nonconstant_eq_mellin`: identification with the original scalar Poincaré sum in its convergence half-plane.
* `scalarEisensteinFourier_analyticAt`: actual nonconstant coefficient analyticity for \(\operatorname{Re}s\ge\tfrac12\).
* `scalarEisensteinFourier_hasDerivAt`: differentiation commutes with the ordinary Fourier integral for \(\operatorname{Re}s\ge\tfrac12\), \(s\ne1\).
* `scalarEisensteinFourier_hasDerivAt_half`: exact derivative of the ordinary coefficient at the threshold.
* `integral_deriv_scalarEisenstein_fourier_half`: the actual ordinary Fourier coefficient of the pointwise threshold derivative, with the formula stated above.

The interval-integrability theorems for the function and derivative are separate exported declarations. The definitions of `scalarEisensteinFourier`, `scalarThetaFourierMellin`, `horizontalFourierPhase`, and `besselK0` were printed during the endpoint audit.

## Scope

These results concern the scalar input spin \(J=0\), every fixed positive height, and each integer output frequency separately. The prior constant-channel result supplies the zero mode. This batch does not reconstruct the complete Fourier series or prove estimates uniform jointly in the spatial variables, full spatial smoothness, nonzero input-spin continuation, or the continued Fourier–Laplace density and Green kernel. The general complex-exponent coefficient is identified with its genuinely convergent entire Mellin integral; a general complex-order Bessel formula is not asserted.

The extracted nonconstant coefficient is analytic even at \(s=1\), because the constant pole is annihilated. This is a statement about the extracted coefficient, not regularity of the pointwise scalar Eisenstein function at its pole. The differentiation-under-integral theorem correctly retains \(s\ne1\).

## Verification

The nine new modules compile through `lake build ConjectureD.Analytic.EisensteinNonconstantCoefficient`. The complete principal types and semantic definitions were exported from the built environment. All inspected transitive axiom closures contain only `propext`, `Classical.choice`, and `Quot.sound`; there is no `sorry`, new mathematical axiom, native evaluation, or hidden Fourier-expansion hypothesis.

A transient file-descriptor error affected the usual shell launcher. Verification ran successfully through Node's process API using the same absolute Elan Lake executable, working directory, locked toolchain, and dependency configuration. No toolchain or system setting was changed. This task changed only the nine new proof modules and this note, without root imports, state, verification scripts, or commits.
