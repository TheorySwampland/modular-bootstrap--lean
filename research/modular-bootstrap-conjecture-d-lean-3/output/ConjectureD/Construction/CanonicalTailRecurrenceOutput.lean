import ConjectureD.Construction.CanonicalTailStepGeometry
import ConjectureD.Construction.LayerScheduleConstruction
import ConjectureD.Construction.CanonicalTailRecurrence

/-! The literal scheduled canonical tail updates preserve their actual ordinary
thermal output, integrability, cleared region, and sharp layer upper fronts. -/

noncomputable section
namespace ConjectureD.Construction

open Set MeasureTheory Analytic
open scoped Classical

/-- Every finite list of guarded slots preserves the actual output package.
The step's own validity guard is sufficient; no assertion of slot validity is assumed. -/
theorem canonicalTailSlot_fold_output_invariant (R₀ R K s n : ℕ)
    (m : ℕ) (slots : List ℤ) (state : FiniteRepairState)
    (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (ho : state.HasThermalOutput a b ha hb) (hi : state.ThermalIntegrable)
    (hc : state.Cleared)
    (hf : ∀ j : ℤ, state.front j ≤ max (((R * n : ℕ) : ℝ) + 1)
      (max ((m : ℝ) + 2) |(j : ℝ)|)) :
    let next := slots.foldl (fun st J => executeSlot m FiniteRepairState.front
      (fun J st => canonicalTailRawStep R₀ R K s n st m J) J st) state
    next.HasThermalOutput a b ha hb ∧ next.ThermalIntegrable ∧ next.Cleared ∧
      ∀ j : ℤ, next.front j ≤ max (((R * n : ℕ) : ℝ) + 1)
        (max ((m : ℝ) + 2) |(j : ℝ)|) := by
  induction slots generalizing state with
  | nil => exact ⟨ho, hi, hc, hf⟩
  | cons J slots ih =>
    simp only [List.foldl_cons]
    by_cases hclear : (m : ℝ) + 1 ≤ state.front J
    · rw [executeSlot_of_cleared _ _ _ _ _ hclear]
      exact ih state ho hi hc hf
    · rw [executeSlot_of_uncleared _ _ _ _ _ (lt_of_not_ge hclear)]
      obtain ⟨ho', hi', hc', hf'⟩ :=
        canonicalTailRawStep_layer_output_invariant R₀ R K s n state m J a b ha hb
          ho hi hc hf
      exact ih _ ho' hi' hc' hf'

/-- At every completed layer the literal canonical schedule retains the full
ordinary measure identity and the next layer's starting upper-front bound. -/
theorem scheduledCanonicalTail_output_invariant (T R₀ R K s n : ℕ)
    (initial : FiniteRepairState) (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (ho : initial.HasThermalOutput a b ha hb) (hi : initial.ThermalIntegrable)
    (hc : initial.Cleared)
    (hf : ∀ j : ℤ, initial.front j ≤ max (((R * n : ℕ) : ℝ) + 1)
      (max ((T : ℝ) + 1) |(j : ℝ)|)) (k : ℕ) :
    let state := scheduledLayerState T FiniteRepairState.front
      (fun m J st => canonicalTailRawStep R₀ R K s n st m J) initial k
    state.HasThermalOutput a b ha hb ∧ state.ThermalIntegrable ∧ state.Cleared ∧
      ∀ j : ℤ, state.front j ≤ max (((R * n : ℕ) : ℝ) + 1)
        (max (((T + k : ℕ) : ℝ) + 1) |(j : ℝ)|) := by
  induction k with
  | zero =>
    simpa only [scheduledLayerState_zero, Nat.add_zero] using
      And.intro ho (And.intro hi (And.intro hc hf))
  | succ k ih =>
    obtain ⟨hok, hik, hck, hfk⟩ := ih
    have hout := canonicalTailSlot_fold_output_invariant R₀ R K s n (T + k)
      (layerSlots (T + k)) _ a b ha hb hok hik hck
      (FiniteRepairState.layer_start_front_upper _ hfk)
    obtain ⟨hon, hin, hcn, hfn⟩ := hout
    rw [scheduledLayerState_succ_eq_slot_fold]
    refine ⟨hon, hin, hcn, ?_⟩
    simpa only [Nat.add_assoc] using
      FiniteRepairState.layer_front_upper_succ _ hfn

/-- Every finite prefix of the current layer has the same actual thermal
output and the uniform upper-front bound valid inside that layer. -/
theorem scheduledCanonicalTail_partial_output_invariant (T R₀ R K s n : ℕ)
    (initial : FiniteRepairState) (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (ho : initial.HasThermalOutput a b ha hb) (hi : initial.ThermalIntegrable)
    (hc : initial.Cleared)
    (hf : ∀ j : ℤ, initial.front j ≤ max (((R * n : ℕ) : ℝ) + 1)
      (max ((T : ℝ) + 1) |(j : ℝ)|)) (k r : ℕ) :
    let state := ((layerSlots (T + k)).take r).foldl
      (fun st J => executeSlot (T + k) FiniteRepairState.front
        (fun J st => canonicalTailRawStep R₀ R K s n st (T + k) J) J st)
      (scheduledLayerState T FiniteRepairState.front
        (fun m J st => canonicalTailRawStep R₀ R K s n st m J) initial k)
    state.HasThermalOutput a b ha hb ∧ state.ThermalIntegrable ∧ state.Cleared ∧
      ∀ j : ℤ, state.front j ≤ max (((R * n : ℕ) : ℝ) + 1)
        (max (((T + k : ℕ) : ℝ) + 2) |(j : ℝ)|) := by
  obtain ⟨hok, hik, hck, hfk⟩ :=
    scheduledCanonicalTail_output_invariant T R₀ R K s n initial a b ha hb ho hi hc hf k
  exact canonicalTailSlot_fold_output_invariant R₀ R K s n (T + k)
    ((layerSlots (T + k)).take r) _ a b ha hb hok hik hck
    (FiniteRepairState.layer_start_front_upper _ hfk)

/-- The fixed canonical schedule has its actual atom-plus-continuum thermal
output and a cleared region at every complete layer. -/
theorem canonicalTailState_output_invariant (R s n : ℕ)
    (initial : FiniteRepairState) (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (ho : initial.HasThermalOutput a b ha hb) (hi : initial.ThermalIntegrable)
    (hc : initial.Cleared)
    (hf : ∀ j : ℤ, initial.front j ≤ max (((R * n : ℕ) : ℝ) + 1)
      (max (((markerReferenceRadius * n : ℕ) : ℝ) + 1) |(j : ℝ)|)) (k : ℕ) :
    (canonicalTailState R s n initial k).HasThermalOutput a b ha hb ∧
      (canonicalTailState R s n initial k).ThermalIntegrable ∧
      (canonicalTailState R s n initial k).Cleared ∧
      ∀ j : ℤ, (canonicalTailState R s n initial k).front j ≤
        max (((R * n : ℕ) : ℝ) + 1)
          (max (((markerReferenceRadius * n + k : ℕ) : ℝ) + 1) |(j : ℝ)|) :=
  scheduledCanonicalTail_output_invariant (markerReferenceRadius * n)
    markerReferenceRadius R canonicalTailMomentMultiplier s n initial a b ha hb ho hi hc hf k

/-- The actual partial state preserves the same output and clearance between
successive slots of every prescribed layer. -/
theorem canonicalTailPartialState_output_invariant (R s n : ℕ)
    (initial : FiniteRepairState) (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (ho : initial.HasThermalOutput a b ha hb) (hi : initial.ThermalIntegrable)
    (hc : initial.Cleared)
    (hf : ∀ j : ℤ, initial.front j ≤ max (((R * n : ℕ) : ℝ) + 1)
      (max (((markerReferenceRadius * n : ℕ) : ℝ) + 1) |(j : ℝ)|)) (k r : ℕ) :
    (canonicalTailPartialState R s n initial k r).HasThermalOutput a b ha hb ∧
      (canonicalTailPartialState R s n initial k r).ThermalIntegrable ∧
      (canonicalTailPartialState R s n initial k r).Cleared ∧
      ∀ j : ℤ, (canonicalTailPartialState R s n initial k r).front j ≤
        max (((R * n : ℕ) : ℝ) + 1)
          (max (((markerReferenceRadius * n + k : ℕ) : ℝ) + 2) |(j : ℝ)|) :=
  scheduledCanonicalTail_partial_output_invariant (markerReferenceRadius * n)
    markerReferenceRadius R canonicalTailMomentMultiplier s n initial a b ha hb ho hi hc hf k r

end ConjectureD.Construction
