# Physical cell coordinate

The frozen construction uses `x = sqrt(E − |J|)`, with inverse `E = |J| + x²`. Its reference measure is the existing `referenceMeasure J`: `dE / sqrt(E² − J²)` above the spin threshold. Thus a signed numerator `q` has the exact ordinary coordinate density

\[
f(x)=\frac{2q(|J|+x^2)}{\sqrt{x^2+2|J|}}.
\]

This is the literal normalization in [construction C1 and C8](../input/construction.md), not an assumed moment-preserving substitution.

## Endpoint

[CellCoordinateResidual](../ConjectureD/Construction/CellCoordinateResidual.lean) proves `exists_physical_cell_canceling_residual`. Its inputs are ordinary integrability of the actual numerator `q` on the physical cell, a physical lower bound `c(E²−J²)P−H ≤ q(E)`, nonnegativity of `c,P,H`, and the explicit terminal-window and shortest-cell reserve inequalities. It constructs:

* An endpoint `V ∈ [U,W]` and positive natural `N` equal to the ordinary signed physical mass on `(L,V)`.
* Exactly `Fin N` unit atoms in the physical energy interval `[L,V]`; repeated nodes retain multiplicity.
* The actual signed measure consisting of those atoms minus the signed density `q dω_J` on the cell.
* Zero total signed mass, zero total variation outside `[L,V]`, and genuinely integrable vanishing moments `p(sqrt(E−|J|))` through the requested degree.

[CellCoordinate](../ConjectureD/Construction/CellCoordinate.lean) also exposes the ordinary mass and polynomial-moment matching endpoint directly. Every polynomial multiplier is proved integrable. [CellCoordinateMeasure](../ConjectureD/Construction/CellCoordinateMeasure.lean) gives actual signed integration and complex coordinate-monomial cancellation, rather than treating the residual as a formal difference of functionals.

## Transport

[CellCoordinateIntegral](../ConjectureD/Construction/CellCoordinateIntegral.lean) uses mathlib's one-dimensional Jacobian theorem to prove ordinary integrability equivalences and equal integrals, both for signed mass and arbitrary real coordinate multipliers. It handles `L = |J|` by working on open intervals and using the null endpoints. No finite unweighted reference-measure premise is needed. In particular the scalar threshold is allowed whenever the numerator itself is integrable; the construction endpoint retains the source's `0<L`.

[CellCoordinateGeometry](../ConjectureD/Construction/CellCoordinateGeometry.lean) proves inverse and interval transport identities and the source's exact tail bounds

\[
\frac1{4\sqrt{L+1}}\le\sqrt{V-|J|}-\sqrt{L-|J|}\le1
\]

under `|J|≤L` and `1/2≤V−L≤1`, including a spin-opening endpoint. [CellCoordinateNodes](../ConjectureD/Construction/CellCoordinateNodes.lean) transports the same `Fin N` tuple back to energy and proves equality of all coordinate-test sums.

[CellCoordinateWindow](../ConjectureD/Construction/CellCoordinateWindow.lean) applies the existing signed-density C3/C4 endpoint theorem with the actual transformed terminal-window length. An energy half-window does not have a coordinate length of one half. Its required mass condition is explicitly `1 < (A*u²−B)*(w−u)`, with the transformed endpoints `u,w`.

## Lower bound

[CellCoordinateBound](../ConjectureD/Construction/CellCoordinateBound.lean) proves that the physical lower bound `q(E)≥c(E²−J²)P−H` supplies

\[
f(x)\ge(2cP\sqrt L)x^2-\frac{2H}{\sqrt L}.
\]

The factor `E²−J²` and physical denominator are retained in the calculation. [CellCoordinateVacuum](../ConjectureD/Construction/CellCoordinateVacuum.lean) instantiates this with the actual proved `vacuumLeading_ge_exp` and the explicit approximation input `|q(E)−vacuumLeading(a,E,J)|≤exp(7 sqrt(aE))`. Its coefficients are `c=2π⁴/625`, `P=exp(8 sqrt(aL))`, and `H=exp(7 sqrt(aW))`.

## Verification and scope

The two leaf imports are `ConjectureD.Construction.CellCoordinateResidual` and `ConjectureD.Construction.CellCoordinateVacuum`. Their targeted builds pass. The ordinary-transport, prescribed-node, signed-residual and vacuum-bound endpoint axiom audits use only `propext`, `Classical.choice`, and `Quot.sound`.

The current construction density and its approximation inequality are still explicit inputs. The terminal-window scalar inequality and the C3 numerical reserve remain explicit; the existing [TailReserve](../ConjectureD/Construction/TailReserve.lean) uniform asymptotics are not silently identified with them. This work proves the missing actual coordinate and finite-measure construction bridge. It does not construct the full continued kernel, the current correction sequence, all ordered parameter choices, or an unconditional counterexample.
