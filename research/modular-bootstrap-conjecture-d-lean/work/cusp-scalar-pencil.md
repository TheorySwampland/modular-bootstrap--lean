# The actual scalar cusp pencil

The validated scalar quarter-bound and weak-response construction is now split
into seven project modules. The leaf import is
`ConjectureD.Analytic.CuspScalarPencilRegular`; all 48 public declaration names
from the checked preparation are preserved exactly once.

## Bound and response

[CuspScalarQuarter](../ConjectureD/Analytic/CuspScalarQuarter.lean) transfers the
actual logarithmic energy identity through compact-profile approximation and
the completed scalar lift. For every `w : cuspScalarForm`, it proves

\[
\tfrac14\|iw\|^2\le\|Dw\|^2,
\qquad \tfrac15\|w\|_{\rm form}^2\le\|Dw\|^2,
\qquad \|iw\|^2\le\tfrac45\|w\|_{\rm form}^2.
\]

[CuspScalarResolvent](../ConjectureD/Analytic/CuspScalarResolvent.lean) constructs
the actual Riesz map `S = cuspScalarWeakSolution` and response
`R = cuspScalarWeakResolvent = i ∘ S`. Their source and target are the genuine
modular Hilbert space and completed scalar form space. The response is
positive and selfadjoint, with norm at most `4/5`. The actual shifted weak
equation and uniqueness are proved without an ambient range-density premise.

## Pencil

[CuspScalarPencilBasic](../ConjectureD/Analytic/CuspScalarPencilBasic.lean) defines
`Q(z) = 1 - (z + 1) • R` and
`cuspScalarPencilSolution z = S.comp (Ring.inverse (Q z))`.
It proves both unit-parameter inverse identities, regularity at zero, and
agreement with `S` at minus one.

[CuspScalarPencilWeak](../ConjectureD/Analytic/CuspScalarPencilWeak.lean) proves
the actual test-first equation

\[
\langle Dv,DU(z)f\rangle-z\langle iv,iU(z)f\rangle=\langle iv,f\rangle
\]

and uniqueness in `cuspScalarForm` whenever `Q(z)` is a unit. The equivalent
solution-first equation contains the conjugated parameter.
[CuspScalarPencilAnalytic](../ConjectureD/Analytic/CuspScalarPencilAnalytic.lean)
proves openness of the actual unit set and operator-norm analyticity there.

[PositiveQuarterPencil](../ConjectureD/Analytic/PositiveQuarterPencil.lean)
proves that a positive Hilbert-space response with norm at most `4/5` has a
unit pencil whenever `z.im ≠ 0` or `z.re < 1/4`. Its proof uses the actual
spectrum; it assumes neither compactness nor nontriviality of the Hilbert space.
[CuspScalarPencilRegular](../ConjectureD/Analytic/CuspScalarPencilRegular.lean)
applies this theorem to the actual response. Every `κ` with `0 < κ.re` gives
regularity at `z = 1/4 - κ²`, with physical weak-equation, uniqueness and
operator-norm analyticity wrappers.

This is an actual scalar weak inverse on its proved regular region. The
totalized inverse definition at other parameters does not supply an inverse
identity there. No compactness of the scalar response, threshold invertibility,
or meromorphic extension across the continuous spectrum is asserted.

## Provenance and verification

Before promotion, the preserved source
`.lake/scalar-gluing-next/CuspScalarPencilCombined.lean` matched its manifest
SHA-256 exactly:
`69f67869967a170e94b744dbb886368b2215d9991196f7e1e61b0ed00b3da05f`.
Proof bodies were extracted unchanged; module imports and documentation were
split by responsibility. The private norm helper moved with the Riesz proof.
No combined duplicate or embedded audit was added to the project.

`lake build ConjectureD.Analytic.CuspScalarPencilRegular` passed without
warnings. Prior mathematical reviews of the quarter bound, generic regularity
and wrapper were reused. A focused imported check of eight promoted endpoints
covers the actual quarter bound, response norm, weak equations, uniqueness,
regularity and physical analyticity. Its complete types contain no omission
markers, and its axiom closures contain only `propext`, `Classical.choice` and
`Quot.sound`. Local evidence is retained in
`/tmp/CuspScalarPencilPromotionAudit.lean` and
`/tmp/CuspScalarPencilPromotionAudit.log`.

Root import integration and the full delivery audit remain separate. This
promotion changes no root imports, execution state, verification scripts or
dependency locks.
