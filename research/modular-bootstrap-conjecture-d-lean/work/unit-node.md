# Prescribed unit-node quadrature

## Result

[UnitNodes.lean](../ConjectureD/Quadrature/UnitNodes.lean) proves `ConjectureD.Quadrature.exists_unit_nodes_of_variation_reserve`. For every nondegenerate real interval `[a,b]`, natural degree bound `k`, positive natural count `N`, real `β > 1/2`, and real polynomial linear functional `L` with `L(1)=N`, assume

\[
L(p)\ge \beta\operatorname{Var}_{[a,b]}(p)
\]

for every polynomial of degree at most `k` that is nonnegative on the interval. The theorem constructs exactly `Fin N` nodes in `[a,b]` whose unit-weight sums equal `L(p)` for every polynomial through degree `k`. Repeated nodes and interval endpoints are allowed. The functional can come from a signed density; no positive representing measure is assumed.

The complete actual Lean type and its transitive axiom closure are included in [the generated declaration view](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/c81bb07f1e641c73f8e1823b5d5453038cc2ab08/research/modular-bootstrap-conjecture-d-lean/work/verification/declaration.md) and [full export](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/c81bb07f1e641c73f8e1823b5d5453038cc2ab08/research/modular-bootstrap-conjecture-d-lean/work/verification/declaration.json). There is no density, minimizer, approximate quadrature map, continuous node family, or fixed-point existence premise in this theorem's type. `L` is defined on all real polynomials, but its values above the degree cutoff are unrestricted and unused.

This discharges the abstract finite-moment existence claim C4 in [the construction handoff](../input/construction.md). The construction's concrete cell functionals still need proved variation reserves and positive integer masses before this theorem can be applied to them.

## Proof

1. [MomentCurve.lean](../ConjectureD/Quadrature/MomentCurve.lean) proves that `(x,…,x^k)` has full affine span on `[a,b]`. Its moment body is compact and has nonempty interior. Polynomial uniqueness on an interval supplies the required linear independence.
2. [MomentFunctional.lean](../ConjectureD/Quadrature/MomentFunctional.lean) converts the reserve into strict supporting-functional margins for the normalized moment vector. The closed variation displacement set of radius `1/(2N)`, translated to that vector, lies strictly inside the moment body because `β>1/2`.
3. [DensityCorrection.lean](../ConjectureD/Quadrature/DensityCorrection.lean) proves invertibility of the actual polynomial moment Gram map using positivity of the integral of a nonzero polynomial square. The inverse supplies continuous polynomial corrections of all finite moments, including mass, with a uniform norm bound.
4. [PositiveDensity.lean](../ConjectureD/Quadrature/PositiveDensity.lean) proves actual positive continuous density realization of every interior moment vector. Its proof combines the open convex range of positive densities with normalized smooth approximations of point masses.
5. [DensityFamily.lean](../ConjectureD/Quadrature/DensityFamily.lean) constructs a jointly continuous family of positive unit densities over the compact displacement domain. Polynomial corrections give local sections, and a finite partition of unity glues them while preserving exact moments and positivity.
6. [Quantile.lean](../ConjectureD/Quadrature/Quantile.lean) constructs each inverse cumulative distribution and proves joint continuity, integral substitution, and the sharp `1/(2N)` variation error for midpoint quantiles. The required integrability of continuous polynomial tests is proved.
7. [VariationBall.lean](../ConjectureD/Quadrature/VariationBall.lean) applies the audited Brouwer theorem to `z ↦ center + z − Q(z)`. The actual quantile error keeps this correction inside the same compact convex domain. Its fixed point gives exact normalized moments.
8. [MomentMatching.lean](../ConjectureD/Quadrature/MomentMatching.lean) includes the prescribed mass and converts equality of moment coordinates into equality for every polynomial through degree `k`.

Variation is mathlib's `eVariationOn`, the supremum over ordered partitions. Polynomial bounded variation is proved before using its real value. The argument therefore does not obtain a reserve by totalizing an infinite variation to zero.

## Source adaptation

The mathematical target is D §5 (30)–(33), equivalently the C4 handoff. The quantile/fixed-point architecture follows the pinned X `sec:quantile-proof`, but its exponential-family minimization is replaced by the proved Gram-correction and partition-of-unity construction. This change establishes the same required continuous positive moment realization and preserves the exact node count and sharp midpoint error. No source snapshot was altered.

The source's separate strict positivity assumption is unnecessary for the proved result: the reserve and `β>1/2` give strict positivity on each nonconstant nonnegative polynomial, since its variation on a nondegenerate interval is positive. A positive nonzero constant is handled by `L(1)=N>0`. The geometric proof directly uses the corresponding strict supporting margin. The degree-zero case is included.

The source chooses an intermediate reserve radius strictly between `1/2` and `β`. The formal proof uses radius exactly `1/2`: the actual midpoint error is bounded by that radius, Brouwer allows a closed self-map, and the inequality `β>1/2` still places the whole domain strictly inside the moment body.

## Verification

`lake build ConjectureD.Quadrature.UnitNodes` passed. Targeted `#check` and `#print axioms` inspection of the actual theorem reports only `propext`, `Classical.choice`, and `Quot.sound`. The complete import root is verified with `uv run python script/verify.py --module ConjectureD`; its report records the exact tested source manifest and full clean-build result.

The full Conjecture D counterexample remains incomplete. C4 does not establish canonical continuation, spatial positivity, low-band inversion, the actual reference/tail cell reserve, or the infinite modular construction.
