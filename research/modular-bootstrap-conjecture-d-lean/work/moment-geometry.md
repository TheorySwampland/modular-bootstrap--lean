# Moment geometry

## Status

The convex geometry in step 1 of source X's prescribed-count proof is now formalized for the actual curve `v(x) = (x, …, x^k)` on every real interval with `a < b`. The polynomial functional is an actual real linear map on real polynomials; its positivity and variation hypotheses apply only through degree `k`. No representing positive measure is assumed.

The matching wrapper in this component keeps the continuous family of exactly `N` interval nodes explicit. The integrated [UnitNodes.lean](../ConjectureD/Quadrature/UnitNodes.lean) now constructs that family through positive density realization and actual quantiles, discharging the remaining abstract C4 input. The concrete modular counterexample remains incomplete.

## Source

The mathematical baseline is C4 in [construction.md](../input/construction.md) and source X, section `sec:quantile-proof`, equations `eq:variation-reserve` and `eq:moment-interior`. X was inspected from the manifest's local reference checkout with `git show 09655955244e982cae6344d1ccfdc423b6e14277:notes/conjecture-d-counterexample/conjecture-d-counterexample.tex` (blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`).

## Declaration

* [MomentCurve.lean](../ConjectureD/Quadrature/MomentCurve.lean) defines `MomentVector k := Fin k → ℝ`, `momentCurve k x i := x^(i.val+1)`, and `momentBody k a b := convexHull ℝ (momentCurve k '' Icc a b)`. A coefficient-vector polynomial has zero constant term and degree at most `k`. If a linear functional is constant on the interval's moment curve, polynomial uniqueness on infinitely many evaluation points forces that functional to vanish. Dual annihilator separation then proves full affine span, and `momentBody_interior_nonempty` follows from the finite-dimensional affine-span criterion.
* [MomentCompact.lean](../ConjectureD/Quadrature/MomentCompact.lean) proves `isCompact_momentBody` and `isClosed_momentBody`. Carathéodory supplies a finite set of at most `k+1` curve points for any member. The whole body is a finite union of continuous images of standard simplices times tuples of actual interval nodes. This is real-weight representation solely for convex geometry; it is not presented as unit-node quadrature.
* [MomentFunctional.lean](../ConjectureD/Quadrature/MomentFunctional.lean) proves `normalizedMomentVector_mem_interior` from strict positivity on every nonzero nonnegative polynomial through degree `k`. For every nonzero coefficient vector, subtracting its polynomial from its attained interval maximum gives a nonnegative nonzero polynomial. Applying the functional supplies the strict support margin. The same proof with the actual variation reserve establishes `translated_variationReserveBall_subset_interior` whenever `r < β` and `L(1)>0`. Positive finite variation of every nonzero coefficient polynomial is proved from interval polynomial uniqueness and the existing polynomial bounded-variation theorem.
* [VariationBall.lean](../ConjectureD/Quadrature/VariationBall.lean) defines the displacement set by the inequalities `|∑ i, u i*w i| ≤ ρ*Var_I(coordinatePolynomial u)` for every coefficient vector `u`. It proves this set closed, compact, convex, symmetric, and nonempty for `ρ≥0`. Testing coordinate vectors bounds each coordinate, so compactness does not require constructing or assuming an equivalent norm. `exists_eq_center_of_variation_error` applies the audited Brouwer theorem to the translated set, with exactly these variation error inequalities.
* [MomentMatching.lean](../ConjectureD/Quadrature/MomentMatching.lean) uses the index type `Fin N` throughout. `sum_eval_eq_of_unitNodeMoment` proves that matching mass and normalized nonconstant moment coordinates gives equality for every polynomial through degree `k`. `exists_unit_nodes_of_continuous_family` applies the variation-set fixed point to a continuous family of exactly `N` actual interval nodes. The continuous family, interval membership, and uniform moment-error estimate are explicit hypotheses, not completed existence claims.

## Library search

The pinned mathlib declarations used directly include `Polynomial.eq_of_infinite_eval_eq`, `Submodule.exists_dual_map_eq_bot_of_lt_top`, `AffineSubspace.affineSpan_eq_top_iff_vectorSpan_eq_top_of_nonempty`, `interior_convexHull_nonempty_iff_affineSpan_eq_top`, and the existing project separation lemma. Compactness uses `Caratheodory.minCardFinsetOfMemConvexHull`, its affine independence and subset theorems, and compactness of `Convexity.StdSimplex`. Source search found compactness of finite-set convex hulls but no theorem for arbitrary compact finite-dimensional sets, so the actual moment-body compactness proof retains its own finite-dimensional Carathéodory reduction.

## Verification

From the unit root, `lake build ConjectureD.Quadrature.MomentCurve ConjectureD.Quadrature.MomentCompact ConjectureD.Quadrature.VariationBall ConjectureD.Quadrature.MomentFunctional ConjectureD.Quadrature.MomentMatching` passes (3434 jobs). Each of the five modules also passed an individual `lake env lean` check. A generated `#print axioms` audit covers all 46 declarations defined in these files; only standard logical foundations occur. The root verification report remains authoritative for the delivered source manifest and complete import closure.

## Remaining obligation

The continuous positive density family realizing each moment in the translated reserve set, its continuous quantiles, and the sharp node-map error must still be constructed and connected to `exists_unit_nodes_of_continuous_family`. The existing midpoint estimates supply the numerical bound once that family is available. No existence of such a family is inferred merely from the compactness or interior theorem.
