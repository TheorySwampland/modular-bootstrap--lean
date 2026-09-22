import ConjectureD.Construction.CanonicalTailStep
import ConjectureD.Construction.TailCellStateOutput

/-! The deterministic tail step retains the actual modular history and its
ordinary atom-plus-continuum output. Valid slots add the selected cell once;
invalid slots preserve the state exactly.
-/

noncomputable section

namespace ConjectureD.Construction

open MeasureTheory Set Analytic
open scoped Classical

/-- Every deterministic step preserves the complete actual thermal output
identity, including the identity branch for an invalid slot. -/
theorem canonicalTailRawStep_hasThermalOutput (R₀ R K s n : ℕ)
    (state : FiniteRepairState) (m : ℕ) (J : ℤ)
    (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (ho : state.HasThermalOutput a b ha hb) (hi : state.ThermalIntegrable) :
    (canonicalTailRawStep R₀ R K s n state m J).HasThermalOutput a b ha hb := by
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawStep_valid h]
    exact state.addTailCell_hasThermalOutput (selectedCanonicalTailStepCell h)
      (canonicalTailStepBand R n m) (canonicalTailStepBand_ge_one R n m)
      h.physical (selectedCanonicalTailStepCell_right_lt h) a b ha hb ho hi
  · rwa [canonicalTailRawStep_invalid h]

/-- The output identity, actual integrability, and pointwise clearance
persist together under the same deterministic state update. -/
theorem canonicalTailRawStep_output_invariant (R₀ R K s n : ℕ)
    (state : FiniteRepairState) (m : ℕ) (J : ℤ)
    (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (ho : state.HasThermalOutput a b ha hb) (hi : state.ThermalIntegrable)
    (hc : state.Cleared)
    (hf : ∀ j : ℤ, state.front j ≤ max (canonicalTailStepBand R n m) |(j : ℝ)|) :
    (canonicalTailRawStep R₀ R K s n state m J).HasThermalOutput a b ha hb ∧
      (canonicalTailRawStep R₀ R K s n state m J).ThermalIntegrable ∧
      (canonicalTailRawStep R₀ R K s n state m J).Cleared :=
  ⟨canonicalTailRawStep_hasThermalOutput R₀ R K s n state m J a b ha hb ho hi,
    canonicalTailRawStep_thermalIntegrable R₀ R K s n state m J hi,
    canonicalTailRawStep_cleared R₀ R K s n state m J hc hf⟩

/-- The common physical front bound is preserved at the step's own cutoff. -/
theorem canonicalTailRawStep_front_le_max (R₀ R K s n : ℕ)
    (state : FiniteRepairState) (m : ℕ) (J : ℤ)
    (hf : ∀ j : ℤ, state.front j ≤ max (canonicalTailStepBand R n m) |(j : ℝ)|) :
    ∀ j : ℤ, (canonicalTailRawStep R₀ R K s n state m J).front j ≤
      max (canonicalTailStepBand R n m) |(j : ℝ)| := by
  intro j
  by_cases hj : j = J
  · subst j
    by_cases h : CanonicalTailStepValid R₀ R K s n state m J
    · rw [canonicalTailRawStep_front_same h]
      exact (selectedCanonicalTailStepCell_right_lt h).le.trans (le_max_left _ _)
    · rw [canonicalTailRawStep_invalid h]
      exact hf J
  · rw [canonicalTailRawStep_front_other R₀ R K s n state m J hj]
    exact hf j

/-- The retained repair history records exactly the same selected cell as
the state transition and its appended unit-node list. -/
theorem canonicalTailRawStep_history (R₀ R K s n : ℕ)
    (state : FiniteRepairState) (m : ℕ) (J : ℤ) :
    (canonicalTailRawStep R₀ R K s n state m J).history = state.history ++
      if h : CanonicalTailStepValid R₀ R K s n state m J then
        [(selectedCanonicalTailStepCell h).repairDatum (canonicalTailStepBand R n m)
          (canonicalTailStepBand_ge_one R n m) h.physical
          (selectedCanonicalTailStepCell_right_lt h)]
      else [] := by
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawStep_valid h, dite_eq_left h]
    rfl
  · rw [canonicalTailRawStep_invalid h, dite_eq_right h, List.append_nil]

/-- A valid deterministic step adds precisely its actual modular cell repair. -/
theorem canonicalTailRawStep_seed_valid {R₀ R K s n : ℕ} {state : FiniteRepairState}
    {m : ℕ} {J : ℤ} (h : CanonicalTailStepValid R₀ R K s n state m J)
    (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b) (τ : UpperHalfPlane) :
    (canonicalTailRawStep R₀ R K s n state m J).seed a b ha hb τ =
      state.seed a b ha hb τ +
        (selectedCanonicalTailStepCell h).repairSeed (canonicalTailStepBand R n m)
          (canonicalTailStepBand_ge_one R n m) h.physical
          (selectedCanonicalTailStepCell_right_lt h) τ := by
  rw [canonicalTailRawStep_valid h]
  exact state.addTailCell_seed _ _ _ _ _ a b ha hb τ

/-- The valid step adds the thermal output of that same canonical repair. -/
theorem canonicalTailRawStep_thermalOutput_valid {R₀ R K s n : ℕ}
    {state : FiniteRepairState} {m : ℕ} {J : ℤ}
    (h : CanonicalTailStepValid R₀ R K s n state m J)
    (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b) (j : ℤ) (t : ℝ) :
    (canonicalTailRawStep R₀ R K s n state m J).thermalOutput a b ha hb j t =
      state.thermalOutput a b ha hb j t +
        (selectedCanonicalTailStepCell h).repairOutput (canonicalTailStepBand R n m)
          (canonicalTailStepBand_ge_one R n m) h.physical
          (selectedCanonicalTailStepCell_right_lt h) j t := by
  rw [canonicalTailRawStep_valid h]
  exact state.addTailCell_thermalOutput _ _ _ _ _ a b ha hb j t

end ConjectureD.Construction
