# Weighted half-line source

`Analytic/CuspHalfLineWeightedInput.lean` constructs the actual multiplier
`cuspHalfLineWeight α hα` on `Lp ℂ 2 (volume.restrict (Ioi 0))`. Its representative
is `exp (-α*t) * f(t)`, for real `α ≥ 0`; it is a symmetric complex-linear
contraction, including `α = 0`.

The literal AE source lift and the identity `y^(-α) = exp (-α * log y)` prove
`cuspHalfLineSourceEmbedding_weight`: `J∞ ∘ weight = cuspWeightedInput ∘ J∞`.
Symmetric inner-product identities then prove
`cuspHalfLineSourceCoefficient_weightedInput`:
`J∞† ∘ cuspWeightedInput = weight ∘ J∞†`. Both also have operator-composition
forms. `cuspHalfLineWeight_truncation` proves exact commutation with the literal
source indicator for every real cutoff.

The half-line weight has norm at most one. The ambient modular multiplier has
the separate bound `(1/2)^(-α)`, since the fundamental domain includes heights
below one. No form-domain membership, weighted resolvent, or continuation
statement is inferred here.

The focused build and all nine public type/axiom checks pass without warnings;
only the three standard axioms occur. Independent review by `form_riesz`
confirmed the weight sign, conjugation, normalization, completed-space types,
and cutoff boundaries. Validation evidence is in `.lake/half-line-weighted-input`.
