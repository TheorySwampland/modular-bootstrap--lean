# Projected mass and energy on the low region

`CuspLowMeasure` connects the literal lower-domain integrals to the actual
projected form vector `v = cuspMeanZeroFormPart (coreForm F)`. Its hypotheses
are only `F : smoothCore`; the lower region is the actual
`modularInterior ∩ {z | z.im ≤ 1}`.

`cuspProjected_mass_decomposition` proves exactly

\[
 \|iv\|^2=
 \int_{\mathrm{cuspLowRegion}}
   \frac{|F(z)-\operatorname{avg}F(1)|^2}{(\Im z)^2}\,dz
 +\|\mathrm{cuspRestrict}\,1\,(iv)\|^2.
\]

The proof splits the genuine modular `L²` norm at height one, uses the
actual restricted-cusp representative, and transports the low indicator
through the proved coordinate measure. The modular measure is supported on
the open fundamental region almost everywhere. The literal inverse-square
density then gives the displayed ordinary low integral. The separate
`cuspProjected_low_mass_integrable` theorem proves its integrability.

`cuspProjected_low_vertical_energy_integrable` and
`cuspProjected_low_vertical_energy_le` prove genuine ordinary integrability
and

\[
 \int_{\mathrm{cuspLowRegion}}|F_y(z)|^2\,dz\le\|Dv\|^2.
\]

The stronger `cuspProjected_low_vertical_component_energy_le` bounds this
integral by the squared norm of the actual vertical component alone. Its
representative is `y F_y` on the low region because the scalar profile lift
is zero there. The factor `y²` cancels the actual hyperbolic density.
No derivative energy outside the fundamental region is introduced.

This module supplies the measure bridge. It does not prove the separate
one-dimensional fiber estimate or the global explicit gap.

Validation: `lake build ConjectureD.Analytic.CuspLowMeasure` passes without
warnings (3363 jobs). `/tmp/AuditCuspLowMeasure.lean` checks all five public
complete types and transitive axiom closures; its output is
`/tmp/AuditCuspLowMeasure.out`. Only `propext`, `Classical.choice`, and
`Quot.sound` occur. The mass decomposition and energy transport were also
reviewed independently against their actual representative and measure APIs.
