# Actual scalar logarithmic coordinate

The new `ConjectureD.Analytic.CuspLogCoordinate` import proves the concrete
mass, energy and ordinary differential identities for a smooth compact
complex profile `b : ℝ → ℂ` whose topological support lies in `Ioi 1`.
The actual logarithmic coordinate is
\[
v(t)=e^{-t/2}b(e^t),
\]
defined as `cuspLogCoordinate b`. The scalar multiplication is real scalar
multiplication on `ℂ`, hence the displayed usual multiplication.

## Exact transport

`CuspLogCoordinateBasic` identifies this exponential formula with the existing
`cuspPullback`. It proves
`cuspLift (cuspLogCoordinate b) y = b y` for every `y > 0`, actual global
smoothness of `v`, compact support contained in `Ioi 0`, and `v 0 = 0`.

The complete `cuspLogCoordinate_mass` endpoint gives both ordinary
integrability assertions and the equality
\[
\int_1^\infty\frac{|b(y)|^2}{y^2}\,dy
=\int_0^\infty|v(t)|^2\,dt.
\]
It uses the pinned `integral_comp_exp_Ioi` and
`integrableOn_comp_exp_Ioi` change-of-variables theorems with the exact
exponential Jacobian. The proof derives finiteness from compact support; it
does not rely on an equality between totalized divergent integrals.

`CuspLogCoordinateDeriv` reuses the proved forward cusp-lift chain rules.
The inverse identity holds on the whole open positive half-line, so its first
and second derivatives transfer to the actual ordinary derivatives of `b`.
In particular `cuspLogCoordinate_laplacian` proves
\[
-y^2b''(y)=\sqrt y\left(-v''(\log y)+\tfrac14v(\log y)\right)
\qquad(y>0).
\]
This differential result needs only the asserted smoothness of `b`; compact
support is not a premise.

## Energy

`CuspLogCoordinateEnergy` first proves the exact pointwise cancellation
\[
e^t\,|b'(e^t)|^2=|v'(t)+v(t)/2|^2
\]
in forward cusp-lift form. Its ordinary integral identity and integrability
equivalence work for any differentiable logarithmic profile, independently
of compactness.

`CuspLogCoordinateEnergyCore` proves
\[
|v'+v/2|^2=|v'|^2+|v|^2/4+
\langle v,v'\rangle_{\mathbb R},
\qquad
(|v|^2/2)'=\langle v,v'\rangle_{\mathbb R}.
\]
All terms are genuinely integrable for the compact profile. The actual
fundamental theorem of calculus, together with `v(0)=0` and compact support
at infinity, makes the cross-term integral zero. The final bundled endpoint
`cuspLogCoordinate_energy` therefore supplies convergence of both ordinary
integrals and
\[
\int_1^\infty |b'(y)|^2\,dy
=\int_0^\infty\left(|v'(t)|^2+\tfrac14|v(t)|^2\right)dt.
\]
No boundary cancellation is assumed.

The same core also exports a noncompact version. Its explicit premises are
global `C¹` regularity, square integrability of `v` and `v'` on `Ioi 0`,
`v(0)=0`, and the actual limit `|v(t)|²→0` as `t→∞`. Cross-term integrability
is derived from the two squared-norm assumptions, and cancellation again
uses FTC. These reusable premises remain to be discharged by any particular
noncompact profile; the concrete compact-profile endpoint discharges them
internally. The constant-response worker has the exact API.

## Square integrability

`CuspLogCoordinateLp.memLp_two_cuspLogCoordinate_iff` proves for every
measurable `b` the actual standard `MemLp` equivalence between the existing
weighted scalar measure `cuspMeasure 1` and ordinary volume on `Ioi 0`.
The former is `dy/y²` restricted to `Ici 1`; removing the single endpoint
does not alter integrability. No compactness or decay assumption is added
to this equivalence.

This batch gives ordinary function identities and weighted `L²` membership
transport. It does not package a new quotient-level linear isometric
equivalence or identify full unbounded operator domains. The modular profile
norm identities, graph-closure membership and scalar-channel gluing are
owned by separate tasks.

## Verification

The aggregate targeted Lake build passes (3024 jobs). Complete-type and
transitive axiom inspection covers all 41 public declarations in the six new
modules, including the bundled finite-integral endpoints; every axiom closure
contains only `propext`, `Classical.choice` and `Quot.sound`. Independent
read-only review found no defect in the derivative transfer, constants,
endpoint cancellation or actual measure interpretation. The root task owns
the later integrated clean audit and canonical scope update.
