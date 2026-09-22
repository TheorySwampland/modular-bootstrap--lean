import ConjectureD.Construction.InitialRepairState
import ConjectureD.Construction.LayerScheduleBlock

/-! Front and node bounds for the actual initial repair state. The selected
cell endpoint lies in its prescribed unit window, and every recorded node
occurrence lies below that endpoint. -/

noncomputable section

open Set

namespace ConjectureD.Construction

open Analytic

variable (S : Finset ℤ) (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b) (U : ℝ) (k : ℕ)
  (cells : ∀ J : S, InitialReferenceCell J (max b |(J : ℝ)|) U k
    (canonicalMarkerReferenceDensity a b ha hb J))
  (B0 : ℝ) (hB0 : 1 ≤ B0) (hcut : ∀ J, (cells J).right < B0)

/-- Repaired rows end within the actual selected endpoint window. -/
theorem initialRepairFront_le_upper_of_mem (j : ℤ) (hj : j ∈ S) :
    initialRepairFront S a b ha hb U k cells j ≤ U + 1 :=
  (initialRepairFront_mem_window S a b ha hb U k cells j hj).2

/-- The physical reference front on unselected rows obeys the same common bound. -/
theorem initialRepairFront_le_max (hbU : b ≤ U + 1) (j : ℤ) :
    initialRepairFront S a b ha hb U k cells j ≤ max (U + 1) |(j : ℝ)| := by
  by_cases hj : j ∈ S
  · exact (initialRepairFront_le_upper_of_mem S a b ha hb U k cells j hj).trans
      (le_max_left _ _)
  · rw [initialRepairFront_of_notMem S a b ha hb U k cells j hj]
    exact max_le_max hbU le_rfl

theorem initialRepairState_front_le_max (hbU : b ≤ U + 1) (j : ℤ) :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).front j ≤
      max (U + 1) |(j : ℝ)| :=
  initialRepairFront_le_max S a b ha hb U k cells hbU j

include cells in
/-- One actual selected cell forces the reference threshold below the window. -/
theorem initialRepairThreshold_le_upper_of_nonempty (hS : S.Nonempty) : b ≤ U + 1 := by
  obtain ⟨J, hJ⟩ := hS
  exact (le_max_left b |(J : ℝ)|).trans
    ((cells ⟨J, hJ⟩).left_le_right.trans (cells ⟨J, hJ⟩).right_mem.2)

theorem initialRepairState_front_le_max_of_nonempty (hS : S.Nonempty) (j : ℤ) :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).front j ≤
      max (U + 1) |(j : ℝ)| :=
  initialRepairState_front_le_max S a b ha hb U k cells B0 hB0 hcut
    (initialRepairThreshold_le_upper_of_nonempty S a b ha hb U k cells hS) j

/-- The actual initial front meets the upper comparison at the start of any layer. -/
theorem initialRepairState_front_le_layer_start (hS : S.Nonempty) (m : ℕ) (j : ℤ) :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).front j ≤
      max (U + 1) (max ((m : ℝ) + 1) |(j : ℝ)|) :=
  (initialRepairState_front_le_max_of_nonempty S a b ha hb U k cells B0 hB0 hcut hS j).trans
    (max_le_max le_rfl (le_max_right _ _))

/-- Every literal initial node occurrence lies below its cell's selected endpoint. -/
theorem initialRepairNodes_energy_le (p : ℝ × ℤ)
    (hp : p ∈ initialRepairNodes S a b ha hb U k cells) : p.1 ≤ U + 1 := by
  obtain ⟨J, _, hp⟩ := List.mem_flatMap.mp hp
  obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
  exact ((cells J).node_mem i).2.trans (cells J).right_mem.2

theorem initialRepairState_node_energy_le (p : ℝ × ℤ)
    (hp : p ∈ (initialRepairState S a b ha hb U k cells B0 hB0 hcut).nodes) :
    p.1 ≤ U + 1 :=
  initialRepairNodes_energy_le S a b ha hb U k cells p hp

/-- The initial finite node list is strictly below every later layer cutoff. -/
theorem initialRepairNodes_lt_layerCutoff (m : ℕ) (p : ℝ × ℤ)
    (hp : p ∈ initialRepairNodes S a b ha hb U k cells) : p.1 < layerCutoff U m :=
  lt_layerCutoff_of_initial_upper (initialRepairNodes_energy_le S a b ha hb U k cells p hp)

theorem initialRepairState_node_lt_layerCutoff (m : ℕ) (p : ℝ × ℤ)
    (hp : p ∈ (initialRepairState S a b ha hb U k cells B0 hB0 hcut).nodes) :
    p.1 < layerCutoff U m :=
  initialRepairNodes_lt_layerCutoff S a b ha hb U k cells m p hp

end ConjectureD.Construction
