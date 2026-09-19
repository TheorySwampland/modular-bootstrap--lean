# Cell endpoint

## Result

[CellEndpoint.lean](../ConjectureD/Construction/CellEndpoint.lean) proves actual positive-integer mass endpoint selection for integrable signed densities and connects the selected interval directly to the exact `Fin N` unit-node theorem.

The strongest endpoint, `exists_signed_cell_of_quadratic_window`, takes `0 ≤ a < u`, an endpoint window `[u,w]` of length at least `1/2`, `A ≥ 0`, an ordinary interval-integrable real density `f` on `[a,w]`, and the pointwise lower bound `f(x) ≥ A*x²-B`. Two explicit scalar inequalities suffice:

\[
A u^2-B>2,\qquad
\left(\frac{A(u-a)^2}{8192(k+1)^6}-B\right)
\frac{u-a}{64(k+1)^6}>\frac12.
\]

It constructs `V ∈ [u,w]`, a positive natural `N = ∫_[a,V] f`, and exactly `N` nodes in `[a,V]` matching every polynomial moment through degree `k`. The positive integer mass and qualifying node tuple are conclusions. No sign condition on the earlier density, presumed endpoint, density family, or node tuple is assumed.

## Declaration

* `exists_integer_mass_endpoint` works under the weaker direct hypotheses `∫_[a,u] f ≥ 0` and `∫_[u,w] f > 1`. It chooses `N = floor(∫_[a,u] f)+1`, proves that this positive integer lies between the primitive's endpoint values, and applies the intermediate value theorem. The primitive's continuity follows from actual interval integrability. The density may change sign anywhere; monotonicity of its primitive is not required.
* `exists_integer_mass_endpoint_of_lower_bound` obtains the increment condition from `f ≥ c > 2` over a window of length at least `1/2`.
* `signed_density_reserve_mono` proves that increasing the right endpoint increases the explicit C3 reserve whenever its initial quadratic bracket is nonnegative. Thus the uniform reserve need only be checked at the shortest permitted cell.
* `exists_integer_mass_cell_unit_nodes` combines the actual endpoint and mass with C3 and C4. It accepts direct primitive increment and initial-mass inequalities, together with the quadratic density bound and one reserve inequality at `u`.
* `exists_signed_cell_of_quadratic_window` derives positive initial mass from the proved C3 strict positivity theorem applied to the constant polynomial. The bound `A*u²-B > 2` gives more than one unit of mass across the terminal window. It then applies the preceding theorem, with all moment integrals guaranteed to exist.

## Source

The implementation addresses the endpoint choice in C7 and C8 of [construction.md](../input/construction.md). The endpoint variable is the ordinary real coordinate of the supplied density; transforming an energy-window construction into that coordinate remains the caller's responsibility. In particular, this theorem does not silently identify an energy interval with its square-root-coordinate interval.

The elementary selection theorem is more general than the source's positive terminal density argument: it only needs the actual net increment to exceed one. The specialized half-window theorem provides the source's sufficient positivity condition explicitly. Signed earlier mass is retained throughout.

## Library search

Before implementation, the pinned primitive-continuity, intermediate-value, and integer-rounding APIs were inspected. The proof uses `intervalIntegral.continuousOn_primitive_interval'` from `Mathlib.MeasureTheory.Integral.DominatedConvergence`, `intermediate_value_Icc`, `Nat.lt_floor_add_one`, and `Nat.floor_le`. It also uses exact adjacent-interval additivity and interval-integrability restriction. No generic good-parameter record or nonemptiness assumption replaces the construction.

## Verification

From the unit root, `lake build ConjectureD.Construction.CellEndpoint` passes (3537 jobs), and direct `lake env lean` also passes. All five declarations were checked with `#print axioms`; only `propext`, `Classical.choice`, and `Quot.sound` occur. The complete strongest theorem type was inspected from the built environment. No new axiom, `sorry`, trusted evaluation, or external calculation was introduced.

## Remaining obligation

Applying the endpoint theorem to the actual modular construction requires the proved coordinate transformation, integrable cell densities, and the numerical lower bounds. It does not establish the preceding full-kernel positivity estimates or the infinite repair induction.
