import ConjectureD.Construction.TailCellStateUpdate
import ConjectureD.Construction.FiniteRepairStateLocalIntegrability
import ConjectureD.Construction.CanonicalTailParameter

/-! One deterministic actual tail step. A valid slot selects the established
physical cell and uses that same cell for its state update and node list.
An invalid slot is the identity. The error budget holds for all input states,
so it can be used before proving that every needed slot is valid.
-/

noncomputable section
namespace ConjectureD.Construction

open MeasureTheory Set Real Analytic
open scoped Classical

/-- The concrete premises for selecting an actual cell at the current row front. -/
structure CanonicalTailStepValid (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J : ℤ) : Prop where
  radius_pos : 0 < R₀
  scale_pos : 0 < R
  degree_pos : 0 < K
  ratio_pos : 0 < s
  threshold : scheduledTailCellThreshold radius_pos scale_pos degree_pos ratio_pos ≤ n
  layer : R₀ * n ≤ m
  front_lower : (m : ℝ) ≤ state.front J
  front_upper : state.front J < (m : ℝ) + 1
  physical : |(J : ℝ)| ≤ state.front J
  thermal : state.ThermalIntegrable
  envelope : ∀ E ∈ Icc (state.front J) (state.front J + 1),
    |state.numerator J E - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E J| ≤
      exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E))

/-- The repair cutoff attached to the literal scheduled layer. -/
def canonicalTailStepBand (R n m : ℕ) : ℝ := ((R * n + m + 4 : ℕ) : ℝ)

theorem canonicalTailStepBand_ge_one (R n m : ℕ) : 1 ≤ canonicalTailStepBand R n m := by
  unfold canonicalTailStepBand
  exact_mod_cast (show 1 ≤ R * n + m + 4 by omega)

/-- The actual deterministic cell selected from the proved physical existence theorem. -/
def selectedCanonicalTailStepCell {R₀ R K s n : ℕ} {state : FiniteRepairState}
    {m : ℕ} {J : ℤ} (h : CanonicalTailStepValid R₀ R K s n state m J) :
    TailCell J (state.front J) (tailMomentDegree K (R * s ^ 2 * n) m) (state.numerator J) :=
  selectedScheduledTailCell h.radius_pos h.scale_pos h.degree_pos h.ratio_pos
    h.threshold h.layer h.front_lower h.front_upper h.physical
    (state.integrableOn_numerator h.thermal J (state.front J) (state.front J + 1)) h.envelope

theorem selectedCanonicalTailStepCell_right_lt {R₀ R K s n : ℕ} {state : FiniteRepairState}
    {m : ℕ} {J : ℤ} (h : CanonicalTailStepValid R₀ R K s n state m J) :
    (selectedCanonicalTailStepCell h).right < canonicalTailStepBand R n m := by
  have hr := (selectedCanonicalTailStepCell h).right_mem.2
  have hb : (m : ℝ) + 2 < canonicalTailStepBand R n m := by
    unfold canonicalTailStepBand
    push_cast
    nlinarith [Nat.cast_nonneg (α := ℝ) R, Nat.cast_nonneg (α := ℝ) n]
  exact (by linarith [h.front_upper] : (selectedCanonicalTailStepCell h).right < (m : ℝ) + 2).trans hb

/-- A valid step appends precisely its actual canonical cell repair; invalid slots do nothing. -/
def canonicalTailRawStep (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J : ℤ) : FiniteRepairState :=
  if h : CanonicalTailStepValid R₀ R K s n state m J then
    state.addTailCell (selectedCanonicalTailStepCell h) (canonicalTailStepBand R n m)
      (canonicalTailStepBand_ge_one R n m) h.physical (selectedCanonicalTailStepCell_right_lt h)
  else state

/-- The node list uses the identical selected cell as the actual state update. -/
def canonicalTailRawNodeList (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J : ℤ) : List (ℝ × ℤ) :=
  if h : CanonicalTailStepValid R₀ R K s n state m J then
    List.ofFn (fun i => ((selectedCanonicalTailStepCell h).node i, J))
  else []

theorem canonicalTailRawStep_valid {R₀ R K s n : ℕ} {state : FiniteRepairState}
    {m : ℕ} {J : ℤ} (h : CanonicalTailStepValid R₀ R K s n state m J) :
    canonicalTailRawStep R₀ R K s n state m J =
      state.addTailCell (selectedCanonicalTailStepCell h) (canonicalTailStepBand R n m)
        (canonicalTailStepBand_ge_one R n m) h.physical (selectedCanonicalTailStepCell_right_lt h) := by
  simp only [canonicalTailRawStep, dite_eq_left h]

theorem canonicalTailRawStep_invalid {R₀ R K s n : ℕ} {state : FiniteRepairState}
    {m : ℕ} {J : ℤ} (h : ¬CanonicalTailStepValid R₀ R K s n state m J) :
    canonicalTailRawStep R₀ R K s n state m J = state := by
  simp only [canonicalTailRawStep, dite_eq_right h]

theorem canonicalTailRawNodeList_valid {R₀ R K s n : ℕ} {state : FiniteRepairState}
    {m : ℕ} {J : ℤ} (h : CanonicalTailStepValid R₀ R K s n state m J) :
    canonicalTailRawNodeList R₀ R K s n state m J =
      List.ofFn (fun i => ((selectedCanonicalTailStepCell h).node i, J)) := by
  simp only [canonicalTailRawNodeList, dite_eq_left h]

theorem canonicalTailRawNodeList_invalid {R₀ R K s n : ℕ} {state : FiniteRepairState}
    {m : ℕ} {J : ℤ} (h : ¬CanonicalTailStepValid R₀ R K s n state m J) :
    canonicalTailRawNodeList R₀ R K s n state m J = [] := by
  simp only [canonicalTailRawNodeList, dite_eq_right h]

theorem canonicalTailRawStep_nodes (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J : ℤ) :
    (canonicalTailRawStep R₀ R K s n state m J).nodes =
      state.nodes ++ canonicalTailRawNodeList R₀ R K s n state m J := by
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawStep_valid h, canonicalTailRawNodeList_valid h]
    rfl
  · rw [canonicalTailRawStep_invalid h, canonicalTailRawNodeList_invalid h, List.append_nil]

theorem canonicalTailRawStep_front_same {R₀ R K s n : ℕ} {state : FiniteRepairState}
    {m : ℕ} {J : ℤ} (h : CanonicalTailStepValid R₀ R K s n state m J) :
    (canonicalTailRawStep R₀ R K s n state m J).front J =
      (selectedCanonicalTailStepCell h).right := by
  rw [canonicalTailRawStep_valid h, FiniteRepairState.addTailCell_front_same]

theorem canonicalTailRawStep_front_advance {R₀ R K s n : ℕ} {state : FiniteRepairState}
    {m : ℕ} {J : ℤ} (h : CanonicalTailStepValid R₀ R K s n state m J) :
    state.front J + 1 / 2 ≤ (canonicalTailRawStep R₀ R K s n state m J).front J := by
  rw [canonicalTailRawStep_front_same h]
  exact (selectedCanonicalTailStepCell h).right_mem.1

theorem canonicalTailRawStep_front_mono (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J j : ℤ) :
    state.front j ≤ (canonicalTailRawStep R₀ R K s n state m J).front j := by
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawStep_valid h]
    exact state.addTailCell_front_mono _ _ _ _ _ j
  · rw [canonicalTailRawStep_invalid h]

theorem canonicalTailRawStep_front_upper (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J : ℤ) :
    (canonicalTailRawStep R₀ R K s n state m J).front J ≤ state.front J + 1 := by
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawStep_front_same h]
    exact (selectedCanonicalTailStepCell h).right_mem.2
  · rw [canonicalTailRawStep_invalid h]
    linarith

theorem canonicalTailRawStep_front_other (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J : ℤ) {j : ℤ} (hj : j ≠ J) :
    (canonicalTailRawStep R₀ R K s n state m J).front j = state.front j := by
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawStep_valid h]
    exact state.addTailCell_front_other _ _ _ _ _ hj
  · rw [canonicalTailRawStep_invalid h]

/-- The recorded interval is the actual before-and-after front, even for invalid slots. -/
def canonicalTailStepInterval (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J : ℤ) : ℝ × ℝ :=
  (state.front J, (canonicalTailRawStep R₀ R K s n state m J).front J)

theorem canonicalTailStepInterval_valid {R₀ R K s n : ℕ} {state : FiniteRepairState}
    {m : ℕ} {J : ℤ} (h : CanonicalTailStepValid R₀ R K s n state m J) :
    canonicalTailStepInterval R₀ R K s n state m J =
      (state.front J, (selectedCanonicalTailStepCell h).right) := by
  simp only [canonicalTailStepInterval, canonicalTailRawStep_front_same h]

theorem canonicalTailRawNodeList_bounds (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J : ℤ) (p : ℝ × ℤ)
    (hp : p ∈ canonicalTailRawNodeList R₀ R K s n state m J) :
    state.front J ≤ p.1 ∧
      p.1 ≤ (canonicalTailRawStep R₀ R K s n state m J).front J ∧ p.2 = J := by
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawNodeList_valid h] at hp
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
    rw [canonicalTailRawStep_front_same h]
    exact ⟨((selectedCanonicalTailStepCell h).node_mem i).1,
      ((selectedCanonicalTailStepCell h).node_mem i).2, rfl⟩
  · rw [canonicalTailRawNodeList_invalid h] at hp
    simp only [List.not_mem_nil] at hp

theorem canonicalTailRawStep_thermalIntegrable (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J : ℤ) (hi : state.ThermalIntegrable) :
    (canonicalTailRawStep R₀ R K s n state m J).ThermalIntegrable := by
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawStep_valid h]
    exact state.addTailCell_thermalIntegrable _ _ _ _ _ hi
  · rwa [canonicalTailRawStep_invalid h]

theorem canonicalTailRawStep_cleared (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J : ℤ) (hc : state.Cleared)
    (hf : ∀ j : ℤ, state.front j ≤ max (canonicalTailStepBand R n m) |(j : ℝ)|) :
    (canonicalTailRawStep R₀ R K s n state m J).Cleared := by
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawStep_valid h]
    exact state.addTailCell_cleared _ _ _ _ _ hc hf
  · rwa [canonicalTailRawStep_invalid h]

/-- The actual local error bound holds without assuming the input slot is valid.
In the invalid branch the state difference is literally zero. -/
theorem canonicalTailRawStep_error (R₀ R K s n : ℕ) (state : FiniteRepairState)
    (m : ℕ) (J : ℤ) (ha : 100 ≤ R * s ^ 2 * n) (hbase : 1 ≤ R₀ * n)
    (hK : tailRepairExponent canonicalRepairCellCoefficient canonicalRepairKernelExponent
      (4 * π + 14) 2 + 16 ≤ (K : ℝ) * log 2)
    (j : ℤ) (E : ℝ) (hphysical : |(j : ℝ)| ≤ E)
    (hE : (canonicalTailRawStep R₀ R K s n state m J).front j ≤ E) :
    |(canonicalTailRawStep R₀ R K s n state m J).numerator j E - state.numerator j E| ≤
      Layer.slotBudget m * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)) := by
  have hε : 0 ≤ Layer.slotBudget m := by unfold Layer.slotBudget; positivity
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawStep_valid h] at hE ⊢
    apply state.addTailCell_error _ _ _ _ _ (Layer.slotBudget m)
      (fun e => exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e))) hε
      (fun _ => (exp_pos _).le) ?_ j E hphysical hE
    intro j e he hBe
    have hL : 1 ≤ state.front J := by
      have hm : (1 : ℝ) ≤ m := by exact_mod_cast hbase.trans h.layer
      exact hm.trans h.front_lower
    exact (selectedCanonicalTailStepCell h).exteriorNumerator_le_slotBudget
      (by exact_mod_cast ha) hL h.front_upper h.physical
      (initialParameter_U_le_a R n (Nat.succ_le_iff.mpr h.ratio_pos)) h.envelope
      j e he hBe.le (canonicalTailChargeThreshold_spec _ ha) hK
  · rw [canonicalTailRawStep_invalid h]
    simp only [sub_self, abs_zero]
    exact mul_nonneg hε (exp_pos _).le

/-- The fixed canonical parameter theorem discharges every numerical error premise. -/
theorem canonicalTailRawStep_error_canonical (R s : ℕ) (hR : 0 < R) (hs : 0 < s)
    (n : ℕ) (hn : canonicalTailParameterThreshold R s hR hs ≤ n)
    (state : FiniteRepairState) (m : ℕ) (J j : ℤ) (E : ℝ)
    (hphysical : |(j : ℝ)| ≤ E)
    (hE : (canonicalTailRawStep markerReferenceRadius R canonicalTailMomentMultiplier s n
      state m J).front j ≤ E) :
    |(canonicalTailRawStep markerReferenceRadius R canonicalTailMomentMultiplier s n
      state m J).numerator j E - state.numerator j E| ≤
      Layer.slotBudget m * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)) := by
  have hp := canonicalTailParameterThreshold_spec R s hR hs n hn
  exact canonicalTailRawStep_error markerReferenceRadius R canonicalTailMomentMultiplier s n
    state m J hp.1 (by omega) canonicalTailMomentMultiplier_budget j E hphysical hE

/-- Actual thermal integrability and the current pointwise envelope suffice
to activate every admissible slot on the fixed canonical schedule. -/
theorem canonicalTailStepValid_of_canonical (R s : ℕ) (hR : 0 < R) (hs : 0 < s)
    (n : ℕ) (hn : canonicalTailParameterThreshold R s hR hs ≤ n)
    (state : FiniteRepairState) (m : ℕ) (J : ℤ)
    (hm : markerReferenceRadius * n ≤ m)
    (hL : (m : ℝ) ≤ state.front J) (hLt : state.front J < (m : ℝ) + 1)
    (hJ : |(J : ℝ)| ≤ state.front J) (hi : state.ThermalIntegrable)
    (herror : ∀ E ∈ Icc (state.front J) (state.front J + 1),
      |state.numerator J E - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E J| ≤
        exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E))) :
    CanonicalTailStepValid markerReferenceRadius R canonicalTailMomentMultiplier s n state m J :=
  { radius_pos := markerReferenceRadius_pos
    scale_pos := hR
    degree_pos := canonicalTailMomentMultiplier_pos
    ratio_pos := hs
    threshold := (canonicalTailParameterThreshold_cell R s hR hs).trans hn
    layer := hm
    front_lower := hL
    front_upper := hLt
    physical := hJ
    thermal := hi
    envelope := herror }

end ConjectureD.Construction
