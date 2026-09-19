# Quadrature

## Status

The prescribed-count existence theorem C4 is now complete in [UnitNodes.lean](../ConjectureD/Quadrature/UnitNodes.lean); see [the integrated proof and source-correspondence note](unit-node.md). This note retains the midpoint, variation and library-search details from its initial component development. The complete proof additionally constructs the positive density family and its continuous quantiles.

The derivative-integral to partition-variation bridge is now proved for differentiable functions with integrable derivative norm, including every real polynomial on a compact interval. Generic supporting-functional lemmas also isolate the interior and perturbation steps, without asserting that the actual moment curve satisfies their hypotheses.

## Source

The proof baseline is `input/construction.md`, C4, and source X at commit `09655955244e982cae6344d1ccfdc423b6e14277`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`, section `sec:quantile-proof`. The source was read with `git show` from the local reference checkout pinned in the source manifest.

The numerical estimate has a simpler proof for bounded variation functions than the derivative-integral proof in X: split a cell at its midpoint, bound each sample error by half the cell length times the variation of that half, and use additivity of variation over adjacent closed intervals. Continuity provides interval integrability. This proves the sharp constant directly using the library's partition-based total variation.

## Declaration

`ConjectureD/Quadrature/Midpoint.lean` provides:

* `sample_integral_error_le_variation`: error at any sample point in a closed interval is at most interval length times total variation.
* `midpoint_integral_error_le_half_variation`: error at the midpoint is at most half the interval length times total variation.
* `composite_midpoint_error_le_variation`: composite error is at most half the maximum cell length times variation over the entire interval.
* `unit_midpoint_error_le_variation`: exactly `n` midpoint samples on `[0,1]` have normalized error at most `1/(2*n)` times variation, for every positive natural `n`.
* `monotone_transport_midpoint_error`: composing with a continuous monotone map from `[0,1]` into the original interval preserves that bound with the original function's variation. An inverse cumulative distribution is an intended application; no quantile existence or parameter continuity is assumed implicitly.

All variation expressions are `(eVariationOn f (Set.Icc a b)).toReal`, accompanied by the necessary `BoundedVariationOn` hypothesis. Here `eVariationOn` is mathlib's supremum of sums of distances along finite ordered partitions. Finiteness is necessary because `ENNReal.toReal` sends infinity to zero.

`ConjectureD/Quadrature/Variation.lean` proves the extended-real and real forms of the bound by the integral of `‖deriv f‖`. It also derives bounded variation from these hypotheses. The proof sums mathlib's `norm_sub_le_integral_of_norm_deriv_le_of_le` along every ordered partition, telescopes the interval integrals, bounds by the full interval integral, and then takes the supremum defining variation. The polynomial corollaries have only a polynomial and ordered endpoints as hypotheses. `polynomial_monotone_transport_midpoint_error` combines the derivative bound and the numerical midpoint estimate, giving exactly the convention in source X.

`ConjectureD/Quadrature/MomentInterior.lean` provides `mem_interior_of_functional_margin`, `mem_interior_of_functional_margin_of_le`, and `closedBall_subset_interior_of_functional_margin`. The middle lemma permits an arbitrary functional-dependent margin, allowing the later variation norm construction to use it. All require a convex set with nonempty interior and actual proved supporting-functional margins; they do not package C4 as an assumption.

## Library search

Searches of the pinned mathlib analysis, topology, and measure-theory sources and web searches for Lean equal-weight quadrature found no existing formal prescribed-count quadrature theorem. This is a search outcome, not a proof that no external formalization exists.

The exact reused library declarations include `BoundedVariationOn.dist_le`, `eVariationOn.Icc_add_Icc`, `eVariationOn.sum'`, `eVariationOn.comp_le_of_monotoneOn`, `intervalIntegral.norm_integral_le_of_norm_le_const`, and `intervalIntegral.sum_integral_adjacent_intervals`.

The implementation adopted the quantile route. Actual moment geometry, positive density realization, a continuous family, and continuous inverse distributions are now proved. The density family uses a polynomial Gram inverse and a finite partition of unity, as described in [density-family.md](density-family.md), instead of exponential-family minimization. The midpoint estimate is unchanged.

The pinned mathlib supports the convex interior step through `geometric_hahn_banach_of_nonempty_interior_point` in `Mathlib.Analysis.LocallyConvex.Separation`, and finite-dimensional full-span verification through `interior_convexHull_nonempty_iff_affineSpan_eq_top` in `Mathlib.Analysis.Normed.Affine.AddTorsorBases`. The latter does not by itself prove full affine span for a moment curve.

The initial scratch compatibility build of the manifest's Brouwer candidate, `harfe/fixed-point-theorems-lean4` at `770940ddf9878cf61952ed53d910b92bca841838`, failed after switching only the scratch toolchain and dependency configuration from 4.32 to the pinned 4.34 environment. A subsequent [two-file compatibility port](brouwer-port.md) builds the actual theorem and its complete five-file source closure from fresh external build artifacts, with only standard logical axioms. The note records the exact exported type, source and patch hashes, license, build log, and reproduction command. The theorem quantifies over continuous self-maps of nonempty compact convex subsets of a finite-dimensional real normed space. Its actual application to the constructed quadrature map is now part of the C4 proof.

## Verification

From the unit root, `lake build ConjectureD.Quadrature.Midpoint ConjectureD.Quadrature.Variation ConjectureD.Quadrature.MomentInterior` exits 0 (2706 jobs) with Lean 4.34.0 and mathlib commit `5ed2965256430c3649e86755f9576b54eca72435`. Individual `lake env lean` checks also succeed. Importing the built modules and running `#print axioms` on all fourteen project declarations reports exactly `propext`, `Classical.choice`, and `Quot.sound` for each. No `sorry`, axiom, native evaluation, external calculation, or additional dependency was introduced.

## Remaining obligation

All abstract C4 dependencies are now proved and connected by `exists_unit_nodes_of_variation_reserve`, including actual moment-body interior, the reserve margin, positive density realization, family continuity, quantiles, and exact `Fin N` matching. The remaining construction task is to prove the required integer mass and variation reserve for each actual signed reference/tail cell, then use this existence theorem in the modular layer recursion.
