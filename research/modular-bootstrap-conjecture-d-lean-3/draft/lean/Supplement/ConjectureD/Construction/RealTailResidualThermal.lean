import ConjectureD.Construction.RealTailCellThermal

/-! The ordinary signed residual at each actual slot is thermally integrable,
and its thermal variation is summable over the complete countable schedule. -/

noncomputable section
open Set MeasureTheory Real
open scoped Classical
namespace ConjectureD.Construction
namespace RealTailLocalData
variable {a U : ℝ} {T : ℕ} {degree : ℕ → ℕ}

/-- The genuine selected residual, zero padded at all inactive slots. -/
def slotResidual (d : RealTailLocalData a U T degree) (initial : FiniteRepairState)
    (p : LayerSlotIndex T) : SignedMeasure ℝ :=
  if h : RealTailStepValid a T (d.slotPreState initial p) p.layer p.row then
    (d.cell _ _ _ h).residual else 0

variable (d : RealTailLocalData a U T degree) (initial : FiniteRepairState)

theorem slotResidual_active (p : d.ActiveSlot initial) :
    d.slotResidual initial p = (d.activeCell initial p).residual := by
  simp only [slotResidual, dite_eq_left p.property, activeCell]

theorem slotResidual_inactive (p : LayerSlotIndex T)
    (hp : ¬RealTailStepValid a T (d.slotPreState initial p) p.layer p.row) :
    d.slotResidual initial p = 0 := by
  simp only [slotResidual, dite_eq_right hp]

theorem integrable_thermal_slotResidual (hT : (1 : ℝ) ≤ T) {t : ℝ} (ht : 0 < t)
    (p : LayerSlotIndex T) :
    Integrable (fun E => exp (-t * E)) (d.slotResidual initial p).variation := by
  by_cases hp : RealTailStepValid a T (d.slotPreState initial p) p.layer p.row
  · let q : d.ActiveSlot initial := ⟨p, hp⟩
    rw [show p = q.val from rfl, d.slotResidual_active]
    apply (d.activeCell initial q).thermal_residual_integrable _ ht.le
    have hb := d.activeCell_front_lower initial q
    linarith
  · rw [d.slotResidual_inactive initial p hp, VectorMeasure.variation_zero]
    exact integrable_zero_measure

theorem summable_integral_thermal_slotResidual (ha : 100 ≤ a) (hT : (1 : ℝ) ≤ T)
    {t : ℝ} (ht : 0 < t) :
    Summable (fun p : LayerSlotIndex T =>
      ∫ E, exp (-t * E) ∂(d.slotResidual initial p).variation) := by
  let active : LayerSlotIndex T → Prop := fun p =>
    RealTailStepValid a T (d.slotPreState initial p) p.layer p.row
  let f : LayerSlotIndex T → ℝ := fun p =>
    ∫ E, exp (-t * E) ∂(d.slotResidual initial p).variation
  have hs : Summable (fun p : {p // active p} => f p) := by
    simpa only [f, slotResidual_active] using
      d.summable_activeCell_residual initial ha hT ht
  apply ((summable_subtype_iff_indicator (s := {p | active p}) (f := f)).mp hs).congr
  intro p
  change Set.indicator {p | active p} f p = f p
  by_cases hp : active p
  · simp [Set.indicator, hp]
  · simp [Set.indicator, hp, f, d.slotResidual_inactive initial p hp]

end RealTailLocalData
end ConjectureD.Construction
