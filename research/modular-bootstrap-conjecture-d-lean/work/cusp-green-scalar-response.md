# Actual scalar Green form response

For every actual source `f : Lp ℂ 2 (cuspGreenCollarMeasure 0 T)`, with `T ≥ 0` and
`Re κ > 0`, [CuspGreenScalarResponse](../ConjectureD/Analytic/CuspGreenScalarResponse.lean)
constructs an actual vector in the closed scalar cusp form space. Its modular L²
representative is the literal Green integral transported by
`sqrt(y) • cuspGreenCollarResponse 0 T κ f (log y)`, with zero extension below height
one. Arbitrary L² sources are never assumed smooth.

The principal endpoints are:

- `cuspGreenScalarFormOperator` and `cuspGreenScalarResponseOperator`: actual bounded
  linear maps into the scalar form space and modular Hilbert space.
- `cuspGreenScalarResponseOperator_ae`: the literal Green representative for every
  source, proved through actual L² convergence and pointwise source continuity.
- `cuspGreenScalarFormOperator_weak` and `_unique`: the test-first equation
  `energy(w,U) − (1/4 − κ²) inner(iw,iU) = inner(iw,Jf)` against every actual scalar
  form test, and uniqueness there. The spectral parameter is not conjugated.
- `cuspGreenSourceEmbedding_compact_pairing` and
  `cuspGreenScalarFormOperator_compact_test`: the source term is the ordinary
  unnormalized collar integral `∫ inner(cuspLogCoordinate b u, f u)`.
  `cuspGreenCollarSource_inner_integral` certifies its convergence.
- `cuspGreenScalarResponse_mass` and `cuspGreenCollarResponse_mass_integrable`:
  genuine finite physical and logarithmic squared mass of the literal response.

## Construction

[CuspGreenSmoothFormula](../ConjectureD/Analytic/CuspGreenSmoothFormula.lean),
[CuspGreenSmoothEnergy](../ConjectureD/Analytic/CuspGreenSmoothEnergy.lean), and
[CuspGreenSmoothForm](../ConjectureD/Analytic/CuspGreenSmoothForm.lean) construct the
actual graph-limit vector first for smooth compact sources. Smoothness follows
from the finite Green formula's true first-order differential system; its genuine
outgoing tail supplies finite mass and energy. No smooth-profile constructor is
applied to a rough L² source.

[CuspLogCoordinatePairing](../ConjectureD/Analytic/CuspLogCoordinatePairing.lean),
[CuspGreenWeakPairing](../ConjectureD/Analytic/CuspGreenWeakPairing.lean),
[CuspGreenPhysicalWeak](../ConjectureD/Analytic/CuspGreenPhysicalWeak.lean), and
[CuspProfileInner](../ConjectureD/Analytic/CuspProfileInner.lean) retain the literal
measure, complex conjugation, and ordinary integrability in the weak equation.
[CuspGreenSmoothPencil](../ConjectureD/Analytic/CuspGreenSmoothPencil.lean) then proves
that the smooth Green form is the actual scalar pencil solution by its genuine
all-test weak equation and uniqueness.

The [source isometry](cusp-green-source.md) extends to every collar L² class using
proved smooth-source norm equality and density.
[CuspGreenResponseDensity](../ConjectureD/Analytic/CuspGreenResponseDensity.lean)
uses bounded fixed-position Green evaluation and the existing L²-to-AE-subsequence
lemma to identify every completed response with the literal integral. The final
module discharges the intermediate density and smooth-representative premises.

## Verification

Promotion started from `8129bdc`. All seven preserved Green source hashes matched
the snapshot manifest; the comparison is recorded in
`.lake/cusp-green-promotion-hashes.json`. The combined scratch was split into one
coherent fourteen-module source closure, with project imports and no repeated
semantic declarations or scratch namespace. Previously completed independent
reviews of the construction, source normalization, and arbitrary-L² extension
remain applicable; promotion preserves their proof statements and bodies apart
from module boundaries, namespace removal, and the prefixed support helper.

`lake build ConjectureD.Analytic.CuspGreenScalarResponse` passes without warnings
(3445 jobs). Its parent-owned 26-declaration focused type/axiom check is in
`.lake/CuspGreenPromotionAudit.lean`; the log is
`.lake/cusp-green-promotion-audit.log`. Component audits cover the source isometry,
smooth formula/form, response density, and weak/profile pairing modules. Only
`propext`, `Classical.choice`, and `Quot.sound` occur. Root's integrated clean audit
will supply the delivered manifest and full transitive declaration view.

## Boundary

These are scalar Dirichlet cusp-form results in `Re κ > 0`. They do not assert
form-valued continuation at `κ = 0`, C∞ regularity for arbitrary L² sources,
a pointwise derivative representative for every rough response gradient, or the
full unrestricted modular weak equation across the height-one seam. Those remain
separate from the actual scalar form response established here.
