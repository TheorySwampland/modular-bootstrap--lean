# Unit-node regrouping

[Regrouping.lean](../ConjectureD/Regrouping.lean) proves the unit-node multiplicity bridge independently of the analytic construction. Its theorem namespace is `ConjectureD.Regrouping`.

## Representation

Given `coordinate : ι → κ` and `height : κ → ℝ`, `LocallyFinite coordinate height` means that every set `{i | height (coordinate i) ≤ bound}` is finite. This is local finiteness of unit nodes, so coincident nodes count separately.

`Coordinate coordinate` is exactly `Set.range coordinate`. The surjection `nodeCoordinate` is mathlib's `Set.rangeFactorization coordinate`, and `Fiber coordinate p` is its preimage of `{p}`. The multiplicity is `Nat.card (Fiber coordinate p)`.

* `fiber_finite` bounds a fibre by the node sublevel at its own height.
* `fiber_nonempty` obtains a node from membership in the coordinate range.
* `multiplicity_pos` proves that each multiplicity is a positive natural number.
* `coordinate_locallyFinite` identifies each coordinate sublevel as the image of a finite node sublevel.
* `coordinate_countable` derives countability of the coordinate range when the node index is countable.

## Sum

The main sum theorem uses an arbitrary complete normed additive commutative group. In particular, it applies to the real thermal series and complex partition-function numerator series.

`fiber_tsum` identifies the finite fibre sum of a coordinate-dependent term with its multiplicity times that term. `hasSum_regroup` applies mathlib's `HasSum.tsum_fiberwise` and this finite-fibre computation. `summable_regroup` and `tsum_regroup` export convergence and equality of sums.

The absolute-convergence API consists of `summable_regroup_of_norm`, `summable_norm_regroup`, `tsum_regroup_of_norm`, and `tsum_norm_regroup`. The last theorem also preserves the weighted absolute-mass series. These statements explicitly require summability; they never infer convergence from totalized `tsum` values.

## Verification

On 2026-09-19, `lake env lean ConjectureD/Regrouping.lean` exited with status 0 and no warnings under Lean 4.34.0, using the shared mathlib override pinned by the unit manifest.

A temporary copy of the complete source with `#print axioms` commands was checked by `lake env lean /tmp/conjecture-d-regrouping-audit.lean`, also with status 0. The declarations checked were `fiber_finite`, `fiber_nonempty`, `multiplicity_pos`, `coordinate_locallyFinite`, `coordinate_countable`, `fiber_tsum`, `hasSum_regroup`, `summable_regroup`, `tsum_regroup`, `summable_norm_regroup`, `tsum_regroup_of_norm`, and `tsum_norm_regroup`. Their transitive axiom sets are contained in `{propext, Classical.choice, Quot.sound}`. `fiber_nonempty` uses no axioms; `coordinate_countable` uses only `Classical.choice`.

This module is a general bridge. Constructing locally finite, summable unit nodes and proving their modular invariance remain separate obligations; these hypotheses are explicit in its complete theorem types.
