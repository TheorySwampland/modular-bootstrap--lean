import ConjectureD.Construction.CanonicalTailStepOutput
import ConjectureD.Construction.TailCellStateGeometry

/-! Sharp front geometry and the actual output invariant of each canonical tail step. -/

noncomputable section
namespace ConjectureD.Construction

/-- The canonical repair band is exactly the geometric cutoff at the actual
initial energy scale. -/
theorem canonicalTailStepBand_eq_layerCutoff (R n m : ℕ) :
    canonicalTailStepBand R n m = layerCutoff ((R * n : ℕ) : ℝ) m := by
  simp only [canonicalTailStepBand, layerCutoff, Nat.cast_add, Nat.cast_ofNat]

/-- Every raw step preserves the sharp within-layer upper bound, including
the identity branch when its actual cell-selection premises fail. -/
theorem canonicalTailRawStep_layer_front_upper (R₀ R K s n : ℕ)
    (state : FiniteRepairState) (m : ℕ) (J : ℤ) {U : ℝ}
    (hf : ∀ j : ℤ, state.front j ≤ max (U + 1) (max ((m : ℝ) + 2) |(j : ℝ)|)) :
    ∀ j : ℤ, (canonicalTailRawStep R₀ R K s n state m J).front j ≤
      max (U + 1) (max ((m : ℝ) + 2) |(j : ℝ)|) := by
  by_cases h : CanonicalTailStepValid R₀ R K s n state m J
  · rw [canonicalTailRawStep_valid h]
    exact state.addTailCell_layer_front_upper (selectedCanonicalTailStepCell h)
      (canonicalTailStepBand R n m) (canonicalTailStepBand_ge_one R n m)
      h.physical (selectedCanonicalTailStepCell_right_lt h) hf h.front_upper
  · rwa [canonicalTailRawStep_invalid h]

/-- The sharp front bound places the full previously cleared region inside
the exact cutoff used by the canonical repair. -/
theorem canonicalTailRawStep_cleared_of_layer_upper (R₀ R K s n : ℕ)
    (state : FiniteRepairState) (m : ℕ) (J : ℤ) (hc : state.Cleared)
    (hf : ∀ j : ℤ, state.front j ≤
      max (((R * n : ℕ) : ℝ) + 1) (max ((m : ℝ) + 2) |(j : ℝ)|)) :
    (canonicalTailRawStep R₀ R K s n state m J).Cleared := by
  apply canonicalTailRawStep_cleared R₀ R K s n state m J hc
  rw [canonicalTailStepBand_eq_layerCutoff]
  exact state.front_le_layerCutoff_of_layer_upper (Nat.cast_nonneg (R * n)) hf

/-- The same actual step preserves the thermal identity, ordinary
integrability, clearance, and the sharp within-layer front bound together. -/
theorem canonicalTailRawStep_layer_output_invariant (R₀ R K s n : ℕ)
    (state : FiniteRepairState) (m : ℕ) (J : ℤ)
    (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (ho : state.HasThermalOutput a b ha hb) (hi : state.ThermalIntegrable)
    (hc : state.Cleared)
    (hf : ∀ j : ℤ, state.front j ≤
      max (((R * n : ℕ) : ℝ) + 1) (max ((m : ℝ) + 2) |(j : ℝ)|)) :
    (canonicalTailRawStep R₀ R K s n state m J).HasThermalOutput a b ha hb ∧
      (canonicalTailRawStep R₀ R K s n state m J).ThermalIntegrable ∧
      (canonicalTailRawStep R₀ R K s n state m J).Cleared ∧
      ∀ j : ℤ, (canonicalTailRawStep R₀ R K s n state m J).front j ≤
        max (((R * n : ℕ) : ℝ) + 1) (max ((m : ℝ) + 2) |(j : ℝ)|) :=
  ⟨canonicalTailRawStep_hasThermalOutput R₀ R K s n state m J a b ha hb ho hi,
    canonicalTailRawStep_thermalIntegrable R₀ R K s n state m J hi,
    canonicalTailRawStep_cleared_of_layer_upper R₀ R K s n state m J hc hf,
    canonicalTailRawStep_layer_front_upper R₀ R K s n state m J hf⟩

end ConjectureD.Construction
