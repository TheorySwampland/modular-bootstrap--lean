# Vacuum bound on a physical cell

`Construction/CellCoordinateVacuum.lean` connects the proved bound for the actual denominator-one vacuum numerator to the actual square-root-coordinate density.

Assume `a ≥ 100`, `|j| ≤ L`, and the explicit pointwise approximation bound

\[
|q(E)-\operatorname{vacuumLeading}(a,E,j)|\le e^{7\sqrt{aE}}
\qquad (L\le E\le W).
\]

`cell_numerator_lower_bound_of_vacuum_error` proves

\[
q(E)\ge\frac{2\pi^4}{625}(E^2-j^2)e^{8\sqrt{aL}}-e^{7\sqrt{aW}}.
\]

The proof uses `vacuumLeading_ge_exp` and monotonicity of the square root and exponential. The edge factor is retained, including at `E=|j|`.

For `0<L≤W`, `cellCoordinateDensity_lower_bound_of_vacuum_error` applies the actual reference-measure coordinate formula and gives

\[
f(x)\ge\left(\frac{4\pi^4}{625}e^{8\sqrt{aL}}\sqrt L\right)x^2
-\frac{2e^{7\sqrt{aW}}}{\sqrt L}.
\]

The approximation inequality remains an explicit input. This module does not construct the current numerator, establish its approximation error, or prove the numerical quadrature reserves. It supplies the transformed-density hypothesis once that error invariant is available.

The module builds successfully; both public endpoint audits use only the standard logical axioms. Existing vendored dependency deprecation warnings are unchanged.
