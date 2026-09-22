import ConjectureD.Construction.CanonicalTailCellThermal

/-! The actual residual signed measure at every literal slot, including zero
at skipped or invalid slots. Its ordinary thermal variation is summable over
the complete countable schedule, as needed for the modular residual tail.
-/

noncomputable section

open Set MeasureTheory Real
open scoped Classical

namespace ConjectureD.Construction

/-- The genuine selected residual at a slot; all other slots carry zero. -/
def canonicalTailSlotResidual (R₀ R K s n : ℕ) (initial : FiniteRepairState)
    (p : LayerSlotIndex (R₀ * n)) : SignedMeasure ℝ :=
  if h : CanonicalTailStepValid R₀ R K s n
      (canonicalTailSlotPreState R₀ R K s n initial p) p.layer p.row then
    (selectedCanonicalTailStepCell h).residual else 0

variable (R₀ R K s n : ℕ) (initial : FiniteRepairState)

theorem canonicalTailSlotResidual_active
    (p : CanonicalTailActiveSlot R₀ R K s n initial) :
    canonicalTailSlotResidual R₀ R K s n initial p =
      (canonicalTailActiveCell R₀ R K s n initial p).residual := by
  simp only [canonicalTailSlotResidual, dite_eq_left p.property, canonicalTailActiveCell]

theorem canonicalTailSlotResidual_inactive
    (p : LayerSlotIndex (R₀ * n))
    (hp : ¬CanonicalTailStepValid R₀ R K s n
      (canonicalTailSlotPreState R₀ R K s n initial p) p.layer p.row) :
    canonicalTailSlotResidual R₀ R K s n initial p = 0 := by
  simp only [canonicalTailSlotResidual, dite_eq_right hp]

/-- Every residual transform uses a genuine ordinary integrable thermal
pairing against total variation, at every positive temperature. -/
theorem integrable_thermal_canonicalTailSlotResidual
    (hT : 1 ≤ R₀ * n) {t : ℝ} (ht : 0 < t) (p : LayerSlotIndex (R₀ * n)) :
    Integrable (fun E => exp (-t * E))
      (canonicalTailSlotResidual R₀ R K s n initial p).variation := by
  classical
  by_cases hp : CanonicalTailStepValid R₀ R K s n
      (canonicalTailSlotPreState R₀ R K s n initial p) p.layer p.row
  · let a : CanonicalTailActiveSlot R₀ R K s n initial := ⟨p, hp⟩
    rw [show p = a.val from rfl, canonicalTailSlotResidual_active]
    apply (canonicalTailActiveCell R₀ R K s n initial a).thermal_residual_integrable _ ht.le
    have hb := canonicalTailActiveCell_front_lower R₀ R K s n initial a
    have hT' : (1 : ℝ) ≤ ((R₀ * n : ℕ) : ℝ) := by exact_mod_cast hT
    linarith
  · rw [canonicalTailSlotResidual_inactive R₀ R K s n initial p hp,
      VectorMeasure.variation_zero]
    exact integrable_zero_measure

/-- The complete actual schedule has summable ordinary thermal residual
variation. Its inactive-slot zero padding does not introduce a new hypothesis. -/
theorem summable_integral_thermal_canonicalTailSlotResidual
    (ha : 100 ≤ R * s ^ 2 * n) (hT : 1 ≤ R₀ * n) {t : ℝ} (ht : 0 < t) :
    Summable (fun p : LayerSlotIndex (R₀ * n) =>
      ∫ E, exp (-t * E) ∂(canonicalTailSlotResidual R₀ R K s n initial p).variation) := by
  classical
  let active : LayerSlotIndex (R₀ * n) → Prop := fun p =>
    CanonicalTailStepValid R₀ R K s n
      (canonicalTailSlotPreState R₀ R K s n initial p) p.layer p.row
  let f : LayerSlotIndex (R₀ * n) → ℝ := fun p =>
    ∫ E, exp (-t * E) ∂(canonicalTailSlotResidual R₀ R K s n initial p).variation
  have hs : Summable (fun p : {p // active p} => f p) := by
    simpa only [f, canonicalTailSlotResidual_active] using
      summable_canonicalTailActiveCell_residual R₀ R K s n initial ha hT ht
  apply ((summable_subtype_iff_indicator (s := {p | active p}) (f := f)).mp hs).congr
  intro p
  change Set.indicator {p | active p} f p = f p
  by_cases hp : active p
  · simp [Set.indicator, hp]
  · simp [Set.indicator, hp, f,
      canonicalTailSlotResidual_inactive R₀ R K s n initial p hp]

end ConjectureD.Construction
