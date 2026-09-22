import ConjectureD.Construction.CanonicalTailCellThermal
import ConjectureD.Construction.LayerScheduleNode

/-! The emitted canonical node prefix is literally the node field of the
same scheduled finite repair state. Both guards retain their exact branches,
so these identities require no reachability or activation hypothesis. -/

noncomputable section
namespace ConjectureD.Construction

variable (R₀ R K s n : ℕ)

theorem canonicalTailExecuteSlot_nodes (m : ℕ) (J : ℤ) (state : FiniteRepairState) :
    (executeSlot m FiniteRepairState.front (canonicalTailScheduledUpdate R₀ R K s n m)
      J state).nodes = state.nodes ++
        guardedSlotNodes m FiniteRepairState.front (canonicalTailScheduledNodes R₀ R K s n m)
          J state := by
  unfold executeSlot guardedSlotNodes
  split_ifs
  · simp only [List.append_nil]
  · exact canonicalTailRawStep_nodes R₀ R K s n state m J

theorem canonicalTailSlotState_nodes (m : ℕ) (slots : List ℤ) (state : FiniteRepairState) :
    (slotState (executeSlot m FiniteRepairState.front
      (canonicalTailScheduledUpdate R₀ R K s n m)) slots state).nodes =
      state.nodes ++ slotNodeBlock
        (executeSlot m FiniteRepairState.front (canonicalTailScheduledUpdate R₀ R K s n m))
        (guardedSlotNodes m FiniteRepairState.front (canonicalTailScheduledNodes R₀ R K s n m))
        slots state := by
  induction slots generalizing state with
  | nil => simp
  | cons J slots ih =>
      rw [slotState_cons, ih, canonicalTailExecuteSlot_nodes,
        slotNodeBlock_cons, List.append_assoc]

/-- The actual state after each complete layer contains exactly the initial
node list followed by all actual emitted blocks in their original order. -/
theorem canonicalTailScheduledLayerState_nodes (T : ℕ) (initial : FiniteRepairState) (k : ℕ) :
    (scheduledLayerState T FiniteRepairState.front
      (canonicalTailScheduledUpdate R₀ R K s n) initial k).nodes =
      scheduledNodePrefix T FiniteRepairState.front
        (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNodes R₀ R K s n)
        initial initial.nodes k := by
  induction k with
  | zero => simp only [scheduledLayerState_zero, scheduledNodePrefix_zero]
  | succ k ih =>
      rw [scheduledLayerState_succ_eq_slot_fold]
      change (slotState (executeSlot (T + k) FiniteRepairState.front
        (canonicalTailScheduledUpdate R₀ R K s n (T + k))) (layerSlots (T + k))
        (scheduledLayerState T FiniteRepairState.front
          (canonicalTailScheduledUpdate R₀ R K s n) initial k)).nodes = _
      rw [canonicalTailSlotState_nodes, ih, scheduledNodePrefix_succ]
      rfl

end ConjectureD.Construction
