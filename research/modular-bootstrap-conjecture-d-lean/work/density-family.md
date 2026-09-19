# Density family

## Result

[DensityFamily.lean](../ConjectureD/Quadrature/DensityFamily.lean) proves that every continuous map from a compact Hausdorff parameter space into the interior of the actual interval moment body has a jointly continuous family of strictly positive probability densities with exactly those moments. The conclusion includes all moment coordinates from degree zero through degree `k`.

The principal theorem is `exists_positive_density_family_of_mem_interior`. Its hypotheses are a nondegenerate real interval, a compact Hausdorff parameter space, a continuous target moment map, and membership of every target in `interior (momentBody k a b)`. It assumes no representing measure, pointwise density choice, continuous density family, minimizer, or quantile. The density family's actual interval integrals equal `probabilityMomentVector (target p)`, whose constant coordinate is one.

## Construction

The proof combines the actual pointwise positive-density realization from [PositiveDensity.lean](../ConjectureD/Quadrature/PositiveDensity.lean) with the polynomial Gram inverse from [DensityCorrection.lean](../ConjectureD/Quadrature/DensityCorrection.lean).

At each parameter, choose one positive continuous realizing density. Adding the inverse Gram response gives a density with exactly the nearby target moments. The response depends continuously on those moments, and sufficiently small changes preserve positivity over the full compact interval. Compactness of the parameter space reduces these neighborhoods to a finite cover. A subordinate continuous partition of unity combines the local sections. Its nonnegative weights sum to one, so the combination remains strictly positive and retains the exact target moments. Joint continuity follows from the finite sum of jointly continuous sections.

The local-to-global theorem `exists_continuous_positive_density_family` states this argument for arbitrary finite moment vectors, including mass. Its per-point realization hypothesis is discharged in the principal theorem by `exists_positiveDensity_with_all_moments`. All intervals and moment integrals are the actual objects used elsewhere in the quadrature proof.

## Source adaptation

This implements the positive-density-family requirement in step 2 of source X's `sec:quantile-proof` by finite partitions of unity and a polynomial moment right inverse. X uses exponential densities, coercive minimization, and the covariance Hessian. The present route proves the same required positive continuous family directly, so it does not need to assume or formalize that particular minimizer construction. The normalized moment geometry, sharp quantile estimate, prescribed integer node count, and reserve condition remain unchanged.

The pinned mathlib sources were inspected before implementation. The partition argument uses `IsCompact.elim_finite_subcover` and `exists_continuous_sum_one_of_isOpen_isCompact` from `Mathlib.Topology.PartitionOfUnity`. This provides actual continuous weights and their support control. Exact moment preservation uses finite-sum interchange for interval integrals with continuity-derived integrability for every summand.

## Verification

From the unit root, `lake build ConjectureD.Quadrature.DensityFamily` passes (2796 jobs); `lake env lean ConjectureD/Quadrature/DensityFamily.lean` also passes. `#print axioms` on all four declarations in the file reports only `propext`, `Classical.choice`, and `Quot.sound`. The complete principal theorem was inspected from the built environment. No additional axiom, evaluation mechanism, or external calculation was introduced.

## Integration

Apply the principal theorem to the compact translated variation reserve set from [VariationBall.lean](../ConjectureD/Quadrature/VariationBall.lean), with target given by subtype inclusion. [MomentFunctional.lean](../ConjectureD/Quadrature/MomentFunctional.lean) proves this set lies in the moment body's interior. The resulting family supplies the positivity, joint continuity, and normalization inputs for [Quantile.lean](../ConjectureD/Quadrature/Quantile.lean). Connecting its sharp finite-sample error to the fixed-point and polynomial-matching theorem completes C4; this module alone does not claim the full Conjecture D construction.
