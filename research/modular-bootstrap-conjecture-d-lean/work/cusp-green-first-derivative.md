# Scalar Green first derivative

The actual compact-collar Green response now has an entire bounded family of
first logarithmic derivatives and vertical-frame outputs between independent
source and observation collars. The final import is
`ConjectureD.Analytic.CuspGreenFrameOutput`.

For a source class `f` on `[0,T]`, the construction uses the actual boundary
trace and ordinary partial integrals:

\[
 D_{L,T}(\kappa)f(t)=\operatorname{trace}_T(\kappa)f
   +\kappa^2\int_0^t V_{L,T}(\kappa)f(u)\,du
   -\int_0^{\min(t,T)}f(u)\,du.
\]

`CuspCollarPrimitiveContinuity`, `CuspCollarPrimitive`, and
`CuspCollarPrimitiveInterval` prove genuine integrability, continuous output,
complex linearity, and the bound `‖primitive‖ ≤ sqrt T` for `T ≥ 0`. They also
identify these subtype integrals with ordinary real-coordinate interval
integrals. Continuity follows from dominated convergence of the moving cutoff
and its null singleton; no source continuity is needed for the operator.

`CuspGreenSmoothFirst` integrates the actual second derivative equation
`V'' = κ² V - f` from the genuine boundary trace. For a continuous source with
support inside `(0,T)` and `κ ≠ 0`, it certifies the ordinary first derivative
of the literal Green integral at every `t ≥ 0`, including the boundary.
`CuspGreenFirstSmooth` identifies that derivative with
`cuspGreenFirstOperator`. The trace and mixed value operators are already
entire in operator norm, so bounded composition with the primitive proves
entire dependence of the first operator, including `κ = 0`.

The exact physical transport is

\[
 y\,\partial_y[\sqrt y\,V(\log y)]
   =\sqrt y\,[V'(\log y)+\tfrac12 V(\log y)].
\]

`CuspGreenSmoothGradient` proves this for the actual smooth-source form vector.
`CuspGreenFrameSource` embeds the shifted derivative through the actual collar
isometry. Equality with the clipped closed vertical gradient extends from the
proved dense smooth-source range to every collar `L²` source by continuity.
No smoothness premise is imposed on an arbitrary source class.

The main ambient endpoint is
`cuspGreenFrameBoundedOutput_eq_physical`: for `L,T ≥ 0`, `Re κ > 0`, and
`modularHighCut (exp T) F = 0`, the entire bounded output equals
`modularLowCut (exp L)` applied to the vertical component of the actual scalar
pencil response's closed gradient. `cuspGreenFrameLocalizedOutput` precomposes
the source cutoff, giving a literal operator equality for every modular
Hilbert source. Its threshold limit is in bounded-operator norm.

This clips the gradient of the original physical form vector. It does not
differentiate a sharp cutoff or assert global form membership at threshold.
The ordinary derivative theorem is stated for continuous supported sources and
nonzero parameter; the arbitrary-source identification is with the actual
closed physical gradient on `Re κ > 0`. The entire family supplies its finite
height continuation. No additional global spatial smoothness or threshold
finite-energy conclusion is used here.

Validation: the nine-module leaf build completed without warnings. The five
primitive/smooth modules received focused complete-type and axiom audits;
the four assembly modules received a further 26-declaration audit. All audited
closures use only `propext`, `Classical.choice`, and `Quot.sound`. Independent
read-only review checked the literal integrals, the normalization, the dense
source passage, and the physical/threshold scope. Earlier promoted compact
source and bounded value-output modules were left unchanged.
