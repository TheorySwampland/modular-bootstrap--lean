# Weighted Green tail operator

`CuspGreenTailObserved` constructs the actual collar vector
`exp(κ*t) * cuspGreen 0 t t κ`, including its removable value `t` at κ=0.
The family is entire in the uniform norm on `C(CuspGreenCollar 0 L, ℂ)`.

`CuspGreenTailOperator` combines that vector with the ordinary shifted tail
Laplace functional. `cuspGreenWeightedTailOperator α L T κ` is an actual bounded
operator from half-line L² to continuous functions on the observed collar.
For T≥0, L≤T and Re(α+κ)>0, its application is exactly
`∫u in Ioi T, cuspGreen 0 t u κ * exp(-α*u) * f(u)`, using the separately proved
literal tail-integral identity. The pairing is complex-bilinear, without a
conjugation or additional normalization factor.

The operator is analytic in norm on Re κ>−α, hence through zero when α>0.
For each fixed α>0 and L there is C>0 such that, simultaneously for every
T≥0 and ‖κ‖≤α/2, its norm is at most `C*exp(-(α/2)*T)`. The observed-vector
bound follows from its actual continuity on a compact parameter disk; the
source-tail decay is the proved Laplace bound. These are local continuous-value
outputs, with no assertion of modular gradient or scalar form membership.

Targeted builds passed: observed vector, 3071 jobs; operator, 3096 jobs, both
exit 0 without warnings. The five observed-vector and eight operator complete
types/axiom closures were checked once in `/tmp/CuspGreenTailObservedAudit.lean`
and `/tmp/CuspGreenTailOperatorAudit.lean`; only `propext`, `Classical.choice`
and `Quot.sound` occur. Independent read-only review by `/root/quantile` passed
the normalization, source support, shifted parameter domain and physical
integral identification. The earlier frozen promotion evidence was not exported
again.

Frozen source hashes:
`CuspGreenTailObserved.lean`: `5e931a482e96d8080a5baaa1e6af7cf865fd532efe7c3759cf29a5fd2b8d1647`;
`CuspGreenTailOperator.lean`: `b539a980e78922b141182f7b49cb40b5476fabfae4ecb04b0d78b5c04e4aa126`.
