# Actual scalar threshold equation

The scalar threshold function
\[
F(z)=\left.\frac{d}{ds}E(z,s)\right|_{s=1/2}
\]
now has genuine ordinary second horizontal and height derivatives satisfying
\[
-y^2\bigl(F_{xx}(z)+F_{yy}(z)\bigr)=\tfrac14F(z).
\]
Here `E` is the previously constructed `scalarEisenstein` continuation, already
identified with the actual scalar Poincaré series in its initial half-plane.
The endpoint is `eisensteinThreshold_laplace_eigenvalue_coordinates` in
`ConjectureD/Analytic/EisensteinThresholdEquation.lean`; its left side contains
ordinary iterated `deriv`, and its right side contains
`deriv (scalarEisenstein z) (1 / 2)`.

## Integral

The Bessel input remains the existing ordinary integral
\[
K_0(t)=\int_1^\infty\frac{e^{-tv}}{\sqrt{v^2-1}}\,dv.
\]
`BesselODEDerivativeBound` proves integrability of its second moment for every
`t > 0`. `BesselODEDerivative` uses a local integrable majorant at `t / 2` to
differentiate the already proved first derivative, obtaining the actual second
moment integral and continuity of the second derivative.

`BesselODEIntegral` applies the improper fundamental theorem of calculus to
`exp (-t*v) * sqrt (v^2-1)`. This primitive is continuous at `v = 1`, vanishes
there, tends to zero at infinity, and has a genuinely integrable derivative.
The resulting identity is
\[
I_1(t)=t\bigl(I_2(t)-K_0(t)\bigr).
\]
`BesselODE` combines that identity with the actual derivative formulas to prove
`besselK0_hasDerivAt_deriv`, `deriv_deriv_besselK0`, and `besselK0_ode`:
\[
K_0''(t)=K_0(t)-K_0'(t)/t,\qquad
t^2K_0''(t)+tK_0'(t)-t^2K_0(t)=0.
\]
No differential equation or alternative special-function characterization is an
input hypothesis.

## Fourier derivative

The prior actual Fourier reconstruction has coefficients
\[
a_j(y)=4\sqrt y\,d(|j|)K_0(2\pi|j|y)\quad(j\ne0),\qquad a_0=0,
\]
and constant channel
\[
C(y)=\sqrt y\bigl(2\log y+\phi'(1/2)\bigr).
\]
`EisensteinThresholdEquationCoefficient` differentiates the already established
first height derivative and uses the proved Bessel equation to obtain
\[
a_j''(y)=\left((2\pi|j|)^2-\frac1{4y^2}\right)a_j(y),
\qquad C''(y)=-\frac{C(y)}{4y^2}.
\]
The complete theorem type has only `y > 0` and the integer mode as premises.

`EisensteinThresholdEquationGeometric` sums the cubic geometric frequency
majorant. `EisensteinThresholdEquationBound` and
`EisensteinThresholdEquationVerticalBound` prove absolute summability and
uniform coefficient bounds above every fixed positive height `Y`:
\[
|a_{xx,j}(y)|\le16\pi^2|j|^3e^{-2\pi Y|j|},
\]
\[
|a_{yy,j}(y)|\le16\pi^2|j|^3e^{-2\pi Y|j|}
+\frac{1}{4Y^2}\,4|j|e^{-2\pi Y|j|}\qquad(y\ge Y>0).
\]
`EisensteinThresholdEquationHorizontal` and
`EisensteinThresholdEquationVertical` use these summable majorants to
differentiate the actual first derivatives. They establish uniform convergence
of the second derivative series on the whole region `Y ≤ z.im`, with no bound
on the horizontal coordinate.

The genuine derivative cusp estimates, valid for `y ≥ 1`, are
\[
|F_{xx}(z)|\le1664\pi^2e^{-2\pi y},
\qquad
\left|F_{yy}(z)+\frac{C(y)}{4y^2}\right|
\le(1664\pi^2+8)e^{-2\pi y}.
\]

## Equation

The integer identity `j² = |j|²` gives the exact per-mode cancellation
\[
a_{xx,j}+a_{yy,j}=-a_j/(4y^2).
\]
Absolute summability permits adding the two derivative series. The previously
proved reconstruction identifies the remaining sum with the actual `F-C`.
Adding the true constant-channel second derivative gives the asserted
hyperbolic eigenvalue equation. No Fourier expansion or PDE is assumed.

The new result concerns the scalar input (`J = 0`) at the spectral threshold.
It supplies ordinary pure second derivatives and their uniformly convergent
Fourier representations. It does not assert all mixed derivatives, a global
`ContDiff` package, membership in an unbounded Laplacian operator domain, an
`L²` eigenvector, a spectral resolution, or the continuation of nonzero input
spin. These remain separate obligations where needed by F1/F4.

## Validation

Targeted Lake builds check the complete new import closure. Local complete-type
and axiom audits check the principal derivative, convergence, bound, and PDE
endpoints; their closures contain only `propext`, `Classical.choice`, and
`Quot.sound`. Independent source review checks the genuine integral and
ordinary-derivative connections. The root task owns the later integrated clean
audit and canonical scope update.
