# Weighted Schur gradient

`CuspWeightedSchurGradient.lean` constructs both continued gradient output
operators in `CuspSchurWeighted`. Their source is the actual bounded multiplier
`cuspWeightedInput α hα`, with no finite source-height restriction. The vertical
scalar contribution uses the finite-collar-plus-tail operator
`cuspGreenWeightedFrameLocalOutput`; its coefficient receives the original
source, since that operator already implements the weight. The Schur correction
uses the weighted numerator and the existing constant-response trace vectors.
Both full operators are analytic at `κ = 0` in operator norm when `α > 0`.

`CuspWeightedSchurGradientPhysical.lean` identifies these operators with the
height restriction of the actual closed gradient of
`actualSchurSolution (1/4 - κ²) (cuspWeightedInput α hα f)`. The horizontal
identity holds for `α ≥ 0` and arbitrary auxiliary heights. The vertical identity
requires `α > 0`, `0 ≤ L ≤ T`; both physical identities require `0 < κ.re` and
`κ ≠ 1/2`. Pointwise and continuous-linear-map equalities are exported as
`continuedLocalSchurGradientX/Y_apply_eq_physical` and
`continuedLocalSchurGradientX/Y_eq_physical`.

The output indicator is applied after taking the actual gradient. These results
do not differentiate a sharp cutoff, impose compact source support, or assert an
inverse at a singular parameter. The equalities identify the actual Schur
candidate; later local graph arguments supply their own regular parameter disk.

Both targeted builds finished with exit code 0 and no new warnings (3564 and
3574 jobs respectively). The focused full-type/axiom driver
`/tmp/CuspWeightedSchurGradientAudit.lean` finished with exit code 0; its 14
closures cover all 12 public declarations and both private helpers and contain
only `propext`, `Classical.choice`, and `Quot.sound`. The output is
`/tmp/CuspWeightedSchurGradientAudit.out` (9628 bytes). Independent semantic
review by the `moment_compact` worker passed source weighting, Schur coefficient
normalization, output restriction order, physical domains, and stated scope.
The actual scalar-gradient dependency was separately built and reviewed by its
owner. This focused validation supplements the forthcoming batch audit.

Frozen source SHA-256:

- `CuspWeightedSchurGradient.lean`:
  `4e082a9c8c09b5aee125df127ba1757681bf65e864faf05a0104aaaa666e1c45`
- `CuspWeightedSchurGradientPhysical.lean`:
  `7d0df419578aaa2e550ba4642342c95dff833d051bcfe34f6e266a0d19ff526d`
