# Integer-layer bridge

[Layer.lean](../ConjectureD/Layer.lean) formalizes the finite-slot and local-finiteness consequences in C9–C10 of the construction contract. The namespace is `ConjectureD.Layer`.

## Node

The node index is the disjoint sum `Unit ⊕ (Fin initialCount ⊕ Σ m : ℕ, Fin (layerCount m))`. The first summand is the persistent marker, the second the finite initial block, and the last the finite blocks belonging to natural-number layers. Repeated energy-spin coordinates remain distinct at this stage.

`finite_layer_sublevel` proves that the lower bound `m ≤ layerEnergy m i` forces every bounded-energy sublevel to involve only finitely many layers. The proof uses `Nat.le_floor` and a finite union of finite block ranges. `finite_energy_sublevel` adjoins the marker and finite initial block. `locallyFinite_coordinate` transports the result along any coordinate map whose dimension equals a constant shift plus node energy; its conclusion is exactly `Regrouping.LocallyFinite`.

`energy_marker`, `energy_property`, and `node_countable` provide marker attainment, componentwise property inheritance, and countability. `summable_node_norm` and `summable_node` prove that summability of finite layer norm totals gives absolute convergence and convergence of the whole node series, respectively. No uniform bound on the number of nodes per layer is assumed.

## Slot

`slot` implements the deterministic rule that a cleared front remains fixed while an uncleared front advances to a selected endpoint. `front_le_slot` proves monotonicity under a half-unit advancement condition. `two_slots_advance` allows separate endpoint selectors for the two slots, so the selected endpoint may change after the first modular correction; the half-unit bounds still force the front past `m + 1`.

`Slot m` is `Fin (2 * m + 1) × Fin 2`, and `slot_card` proves that it has `4 * m + 2` elements. `slotBudget` uses the frozen normalization `1 / (512 * (2*m+1) * (m+1) * (m+2))`. `sum_slotBudget` connects the actual finite slot sum to `layerBudget`. The theorem `layerBudget_eq` identifies that layer cost with `(1/256) * (1/(m+1) - 1/(m+2))`.

`sum_layerBudget` proves the exact finite telescoping identity, and `sum_layerBudget_le` bounds every finite initial sum by `1/256`. This proves `summable_layerBudget` and `tsum_layerBudget_le`; `summable_correction` then proves convergence for any sequence of corrections whose norms are dominated by this budget times a fixed pointwise majorant.

## Verification

On 2026-09-19, `lake env lean ConjectureD/Layer.lean` exited with status 0 and no warnings. `lake build ConjectureD.Regrouping ConjectureD.Layer` also exited with status 0 under the unit's pinned Lean 4.34.0 and mathlib dependency.

A temporary full-source copy with `#print axioms` was checked using `lake env lean /tmp/conjecture-d-layer-audit.lean`. The checked declarations were `finite_layer_sublevel`, `finite_energy_sublevel`, `locallyFinite_coordinate`, `energy_property`, `node_countable`, `summable_node_norm`, `summable_node`, `front_le_slot`, `two_slots_advance`, `slot_card`, `sum_slotBudget`, `layerBudget_eq`, `sum_layerBudget`, `sum_layerBudget_le`, `summable_layerBudget`, `tsum_layerBudget_le`, and `summable_correction`. Every reported transitive axiom set was `{propext, Classical.choice, Quot.sound}`.

This module does not produce the layer endpoints, their exact moment-matching nodes, or the modular corrections. Their existence, half-unit advancement, support and analytic error bounds remain explicit construction obligations. It proves the combinatorial and convergence consequences once those concrete data are available.
