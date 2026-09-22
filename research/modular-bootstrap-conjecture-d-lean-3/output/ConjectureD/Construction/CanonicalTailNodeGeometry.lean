import ConjectureD.Construction.CanonicalTailCellThermal
import ConjectureD.Construction.LayerScheduleNode

/-! Geometry of every actual canonical tail emission. A valid raw slot uses
the physical selected cell; an invalid raw slot emits no nodes. Consequently
the literal scheduled blocks obey these bounds without a state invariant. -/

noncomputable section

namespace ConjectureD.Construction

/-- Every raw emitted node is physical and lies in its named layer window. -/
theorem canonicalTailRawNodeList_layer_bounds (R₀ R K s n : ℕ)
    (state : FiniteRepairState) (m : ℕ) (J : ℤ) (p : ℝ × ℤ)
    (hp : p ∈ canonicalTailRawNodeList R₀ R K s n state m J) :
    (m : ℝ) ≤ p.1 ∧ p.1 < (m : ℝ) + 2 ∧ |(p.2 : ℝ)| ≤ p.1 := by
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawNodeList_valid h] at hp
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
    have hn := (selectedCanonicalTailStepCell h).node_mem i
    have hr := (selectedCanonicalTailStepCell h).right_mem.2
    refine ⟨h.front_lower.trans hn.1, ?_, h.physical.trans hn.1⟩
    change (selectedCanonicalTailStepCell h).node i < (m : ℝ) + 2
    linarith [hn.2, h.front_upper]
  · rw [canonicalTailRawNodeList_invalid h] at hp
    simp only [List.not_mem_nil] at hp

/-- The actual scheduled block inherits raw-emission bounds, including when
some slots are invalid or skipped by the front guard. -/
theorem canonicalTailScheduledLayerBlock_bounds (R₀ R K s n T : ℕ)
    (initial : FiniteRepairState) (k : ℕ) (p : ℝ × ℤ)
    (hp : p ∈ scheduledLayerBlock T FiniteRepairState.front
      (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNodes R₀ R K s n)
      initial k) :
    ((T + k : ℕ) : ℝ) ≤ p.1 ∧ p.1 < ((T + k : ℕ) : ℝ) + 2 ∧
      |(p.2 : ℝ)| ≤ p.1 := by
  unfold scheduledLayerBlock at hp
  refine layerNodeBlock_property (P := fun _ : FiniteRepairState => True)
    (Q := fun q => ((T + k : ℕ) : ℝ) ≤ q.1 ∧
      q.1 < ((T + k : ℕ) : ℝ) + 2 ∧ |(q.2 : ℝ)| ≤ q.1) trivial
    (fun _ _ _ _ => trivial) ?_ p hp
  intro J _ state _ q hq
  have hraw := ((mem_guardedSlotNodes_iff (T + k) FiniteRepairState.front
    (canonicalTailScheduledNodes R₀ R K s n (T + k)) J state q).mp hq).2
  exact canonicalTailRawNodeList_layer_bounds R₀ R K s n state (T + k) J q hraw

/-- Absolute reindexing retains the physical layer window of every occurrence. -/
theorem canonicalTailScheduledAbsoluteLayerBlock_bounds (R₀ R K s n T : ℕ)
    (initial : FiniteRepairState) (m : ℕ) (p : ℝ × ℤ)
    (hp : p ∈ scheduledAbsoluteLayerBlock T FiniteRepairState.front
      (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNodes R₀ R K s n)
      initial m) :
    (m : ℝ) ≤ p.1 ∧ p.1 < (m : ℝ) + 2 ∧ |(p.2 : ℝ)| ≤ p.1 := by
  unfold scheduledAbsoluteLayerBlock at hp
  split_ifs at hp with hm
  · simpa only [Nat.add_sub_of_le hm] using
      canonicalTailScheduledLayerBlock_bounds R₀ R K s n T initial (m - T) p hp
  · simp only [List.not_mem_nil] at hp

/-- The literal absolute block family satisfies every geometric spectrum bound
when the fixed minimum energy lies below the starting layer. -/
theorem canonicalTailScheduledAbsoluteLayerBlock_spectrum_bounds (R₀ R K s n T : ℕ)
    (initial : FiniteRepairState) (b : ℝ) (hbT : b ≤ (T : ℝ))
    (m : ℕ) (p : ℝ × ℤ)
    (hp : p ∈ scheduledAbsoluteLayerBlock T FiniteRepairState.front
      (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNodes R₀ R K s n)
      initial m) :
    b ≤ p.1 ∧ |(p.2 : ℝ)| ≤ p.1 ∧ (m : ℝ) ≤ p.1 ∧ p.1 < (m : ℝ) + 2 := by
  have hm : (T : ℝ) ≤ (m : ℝ) :=
    Nat.cast_le.mpr (scheduledAbsoluteLayerBlock_mem_start hp)
  obtain ⟨hlo, hhi, hphysical⟩ :=
    canonicalTailScheduledAbsoluteLayerBlock_bounds R₀ R K s n T initial m p hp
  exact ⟨hbT.trans (hm.trans hlo), hphysical, hlo, hhi⟩

end ConjectureD.Construction
