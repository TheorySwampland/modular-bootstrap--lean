# Joint smoothness of the scalar threshold function

The actual scalar threshold function
\[
F(z)=\left.\partial_s E(z,s)\right|_{s=1/2}
\]
is jointly smooth to every finite real differentiability order on the upper
half-plane. The direct canonical endpoint is
`contDiffOn_scalarEisenstein_threshold` in
`ConjectureD/Analytic/EisensteinThresholdSmooth.lean`. It concerns the existing
canonical function, extended by zero only outside its open domain. The
supporting `contDiffOn_eisensteinThresholdCoordinates` concerns its existing
real-pair coordinate representative, not a new function specified only by a
series. `eisensteinThresholdCoordinates_eq_scalarEisenstein` explicitly
identifies its value at every upper-half-plane point with
`deriv (scalarEisenstein z) (1 / 2)`.

## Order

The pinned Lean order type is `ℕ∞ω`. The notation `∞`, equivalently the image
of `(⊤ : ℕ∞)`, means all finite differentiability orders. The larger value
`ω = (⊤ : ℕ∞ω)` denotes analytic regularity. The proved endpoint is genuine
joint `ContDiffOn ℝ ∞`; analytic regularity is not asserted.

## Construction

Write `a_j(y)` for the already proved threshold Fourier coefficient and
`a'_j(y)` for its actual first height derivative. Introduce the concrete
weighted mode families
\[
f_{p,j}(x,y)=(2\pi i j)^p a_j(y)e^{2\pi ijx},\qquad
g_{p,j}(x,y)=(2\pi i j)^p a'_j(y)e^{2\pi ijx}.
\]
All zero-mode conventions are inherited from the original coefficients.

`EisensteinThresholdSmoothBound` proves summability of arbitrary natural
powers of `|j|` times a decaying exponential. The actual norm estimates in
`EisensteinThresholdSmoothNormal` give summable majorants for every `p`,
uniformly in all horizontal positions and all `y ≥ Y > 0`. The bounds also
control the full real Fréchet derivative of each mode.

`EisensteinThresholdSmoothTerm` proves genuine joint first derivatives using
the existing one-variable `HasDerivAt` certificates. The actual Bessel ODE
closes the two families. `EisensteinThresholdSmoothSeries` justifies passing
these derivatives through their absolutely and uniformly convergent sums:
\[
F_p=\sum_j f_{p,j},\qquad G_p=\sum_j g_{p,j},
\]
\[
D F_p=(F_{p+1},G_p),\qquad
D G_p=\left(G_{p+1},-F_{p+2}-\frac{F_p}{4y^2}\right).
\]
These are actual joint Fréchet derivatives over the real numbers. They do not
assume smoothness or a PDE for the canonical function.

`EisensteinThresholdSmoothRecursion` proves a generic simultaneous induction
in the finite differentiability order for this closed derivative system. Its
derivative hypotheses are discharged by the actual series theorems in the
final module. The smooth factor `1/(4y²)` is used only on positive heights.

The previously proved Fourier reconstruction identifies `F_0` with the actual
threshold function minus its constant channel
\[
C(y)=\sqrt y\bigl(2\log y+\phi'(1/2)\bigr).
\]
Adding this smooth channel proves the asserted joint smoothness. The endpoint
therefore includes higher mixed derivatives, beyond the prior separate first
and pure second partial derivatives. A complex-plane coordinate corollary and
pointwise `ContDiffAt` statement are included.

## Bessel

`BesselSmooth.lean` independently proves `ContDiffOn ℝ ∞` for the actual
ordinary `besselK0` integral, its first derivative, and every iterated ordinary
derivative on `(0,∞)`. It uses simultaneous induction for the function and its
first derivative, together with the previously proved integral equation
`K₀'' = K₀ - K₀'/t`. No special-function characterization or regularity
assumption is added.

## Scope

This result supplies genuine joint scalar threshold smoothness, with normal
convergence of every horizontally weighted coefficient and first-height
derivative family above each positive height. It does not prove general
spectral-parameter spatial smoothness, analytic regularity, nonzero-input-spin
continuation, modular operator-domain membership, or a spectral/pretrace
construction. The earlier pointwise threshold PDE remains available through
the new import closure.

## Validation

The aggregate targeted Lake build passed (3733 jobs). Complete-type and
transitive axiom inspection checked all 53 public declarations in the seven
new modules. Their closures contain only `propext`, `Classical.choice`, and
`Quot.sound`. An independent source review found no defect in the joint
derivative summation, recurrence discharge, or identification with the canonical
function. The root task owns integration, the later clean audit, and canonical
scope updates.
