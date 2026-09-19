# Actual collar mean

`CuspCollarMeanTest.lean` constructs the genuine cusp `L²` test

\[
 w_\varepsilon(x+iy)=\varepsilon^{-1}y^2
   \mathbf 1_{\{1<y<1+\varepsilon\}},\qquad \varepsilon>0.
\]

It is measurable and bounded on its finite-height support; the actual modular
measure is finite. These facts prove its `MemLp` membership before constructing
the Hilbert vector, whose representative is identified almost everywhere.

`CuspCollarMean.lean` defines the complex-linear continuous functional
`cuspCollarMean ε hε u = inner ℂ (cuspCollarMeanTest ε hε) u`. The real-valued
test cancels the hyperbolic density `y⁻²`, giving

\[
 M_\varepsilon u=\varepsilon^{-1}
  \int_1^{1+\varepsilon}\int_{-1/2}^{1/2}g(x+iy)\,dx\,dy
\]

whenever the complex function `g` represents `u` almost everywhere on the
actual cusp. This is `cuspCollarMean_of_ae`. Cross-term integrability follows
from the two genuine `L²` vectors, and the proved high-cusp Bochner transport
supplies Fubini. The cancellation and interval conversion are explicit.

On smooth core values, `cuspCollarMean_core` agrees exactly with
`ε⁻¹ • ∫ y in 1..1+ε, cuspHorizontalAverage F.val y`, using real scalar action
on the complex integral. The same expression is obtained from the averaged
core value. Density and continuity therefore prove

\[
 M_\varepsilon\circ\operatorname{cuspAverage}_1=M_\varepsilon.
\]

`cuspCollarMean_zero_on_kernel` consequently vanishes on every actual
zero-average cusp vector. No width upper bound is required for this bounded
functional; applications to the collar trace may separately use `ε ≤ 1`.

Validation:

- `lake build ConjectureD.Analytic.CuspCollarMean` succeeded, 3261 jobs;
  the final module compiled in 2.5 seconds.
- All 16 declarations, including the private row conversion, passed the
  axiom audit with only `propext`, `Classical.choice`, and `Quot.sound`.
- Principal types were checked in `/tmp/CuspCollarMeanAudit.lean`; its `.out`
  retains the audit results. Placeholder and whitespace checks passed.
- No heartbeat override was added. Both new modules are frozen; the earlier
  projection and form-space files remain unchanged.
