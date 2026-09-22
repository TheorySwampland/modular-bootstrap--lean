import ConjectureD.Construction.CanonicalTailRecurrence
import ConjectureD.Construction.LayerScheduleError

/-!
# Unconditional envelope along the actual partial recurrence

The raw update has an ordinary error estimate even before slot validity is
known. Combining that estimate with the literal partial-prefix budget proves
the required envelope at all still-unprocessed physical points. This avoids
assuming the validity which the envelope will subsequently establish.
-/

noncomputable section
namespace ConjectureD.Construction

open Set Real Analytic

/-- Both a skipped actual slot and an executed actual repair preserve ordinary
thermal integrability, without any front or parameter invariant. -/
theorem canonicalTailExecuteSlot_thermalIntegrable (R s n m : ℕ) (J : ℤ)
    (state : FiniteRepairState) (hi : state.ThermalIntegrable) :
    (executeSlot m FiniteRepairState.front (canonicalTailUpdate R s n m) J state).ThermalIntegrable := by
  unfold executeSlot
  split_ifs
  · exact hi
  · exact canonicalTailUpdate_thermalIntegrable R s n m J state hi

/-- Every literal partial slot prefix retains ordinary thermal integrability. -/
theorem canonicalTailPartialState_thermalIntegrable (R s n : ℕ)
    (initial : FiniteRepairState) (hi : initial.ThermalIntegrable) (k r : ℕ) :
    (canonicalTailPartialState R s n initial k r).ThermalIntegrable := by
  rw [canonicalTailPartialState_eq_fold]
  have hfold (slots : List (ℕ × ℤ)) (state : FiniteRepairState)
      (hstate : state.ThermalIntegrable) :
      (slots.foldl (fun state p => executeSlot p.1 FiniteRepairState.front
        (canonicalTailUpdate R s n p.1) p.2 state) state).ThermalIntegrable := by
    induction slots generalizing state with
    | nil => exact hstate
    | cons p slots ih =>
        exact ih _ (canonicalTailExecuteSlot_thermalIntegrable R s n p.1 p.2 state hstate)
  exact hfold _ initial hi

/-- The same ordinary integrability holds after every full finite layer prefix. -/
theorem canonicalTailState_thermalIntegrable (R s n : ℕ)
    (initial : FiniteRepairState) (hi : initial.ThermalIntegrable) (k : ℕ) :
    (canonicalTailState R s n initial k).ThermalIntegrable := by
  simpa only [canonicalTailPartialState_zero] using
    canonicalTailPartialState_thermalIntegrable R s n initial hi k 0


theorem canonicalTailPartialState_front_ge_initial (R s n : ℕ)
    (initial : FiniteRepairState) (k r : ℕ) (j : ℤ) :
    initial.front j ≤ (canonicalTailPartialState R s n initial k r).front j := by
  rw [canonicalTailPartialState_eq_fold]
  exact front_le_foldl FiniteRepairState.front _
    (fun state p j => executeSlot_front_mono_of_update p.1 FiniteRepairState.front
      (canonicalTailUpdate R s n p.1) (canonicalTailUpdate_front_mono R s n p.1)
      p.2 state j) initial _ j

theorem canonicalTailPartialState_front_ge_physical (R s n : ℕ)
    (initial : FiniteRepairState) (k r : ℕ) (j : ℤ)
    (hj : |(j : ℝ)| ≤ initial.front j) :
    |(j : ℝ)| ≤ (canonicalTailPartialState R s n initial k r).front j :=
  hj.trans (canonicalTailPartialState_front_ge_initial R s n initial k r j)


/-- The actual partial recurrence preserves the reference envelope with the
explicit accumulated coefficient `5/8 + 1/256 = 161/256`. No cell-validity or
complete-layer invariant is assumed. -/
theorem canonicalTailPartialState_error (R s : ℕ) (hR : 0 < R) (hs : 0 < s)
    (n : ℕ) (hn : canonicalTailParameterThreshold R s hR hs ≤ n)
    (initial : FiniteRepairState) (hi : initial.ThermalIntegrable)
    (hinitial : ∀ (j : ℤ) (E : ℝ), |(j : ℝ)| ≤ E → initial.front j ≤ E →
      |initial.numerator j E - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
        (5 / 8 : ℝ) * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)))
    (k r : ℕ) (j : ℤ) (E : ℝ) (hphysical : |(j : ℝ)| ≤ E)
    (hpost : (canonicalTailPartialState R s n initial k r).front j ≤ E) :
    |(canonicalTailPartialState R s n initial k r).numerator j E -
        vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
      (161 / 256 : ℝ) * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)) := by
  let slots := scheduledPartialSlotPrefix (markerReferenceRadius * n) k r
  let step : (ℕ × ℤ) → FiniteRepairState → FiniteRepairState := fun p state =>
    executeSlot p.1 FiniteRepairState.front (canonicalTailUpdate R s n p.1) p.2 state
  let active : FiniteRepairState → ℝ × ℤ → Prop := fun state x =>
    |(x.2 : ℝ)| ≤ x.1 ∧ state.front x.2 ≤ x.1
  let H : ℝ × ℤ → ℝ := fun x => exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * x.1))
  have hvalid : ∀ p ∈ slots, ∀ state, state.ThermalIntegrable → (step p state).ThermalIntegrable := by
    intro p _ state hstate
    dsimp [step, executeSlot]
    split_ifs
    · exact hstate
    · exact canonicalTailUpdate_thermalIntegrable R s n p.1 p.2 state hstate
  have hactive : ∀ p ∈ slots, ∀ state, state.ThermalIntegrable →
      ∀ x, active (step p state) x → active state x := by
    intro p _ state _ x hx
    refine ⟨hx.1, ?_⟩
    exact (executeSlot_front_mono_of_update p.1 FiniteRepairState.front
      (canonicalTailUpdate R s n p.1) (canonicalTailUpdate_front_mono R s n p.1)
      p.2 state x.2).trans hx.2
  have herror : ∀ p ∈ slots, ∀ state, state.ThermalIntegrable →
      ∀ x, active (step p state) x →
        ‖(step p state).numerator x.2 x.1 - state.numerator x.2 x.1‖ ≤
          Layer.slotBudget p.1 * H x := by
    intro p _ state _ x hx
    by_cases hclear : (p.1 : ℝ) + 1 ≤ state.front p.2
    · simp only [step, executeSlot_of_cleared _ _ _ _ _ hclear, sub_self, norm_zero]
      exact mul_nonneg (by unfold Layer.slotBudget; positivity) (exp_pos _).le
    · have hunclear : state.front p.2 < (p.1 : ℝ) + 1 := lt_of_not_ge hclear
      change active (executeSlot p.1 FiniteRepairState.front
        (canonicalTailUpdate R s n p.1) p.2 state) x at hx
      rw [executeSlot_of_uncleared _ _ _ _ _ hunclear] at hx
      change ‖(executeSlot p.1 FiniteRepairState.front
        (canonicalTailUpdate R s n p.1) p.2 state).numerator x.2 x.1 - _‖ ≤ _
      rw [executeSlot_of_uncleared _ _ _ _ _ hunclear]
      simpa only [canonicalTailUpdate, Real.norm_eq_abs, H] using
        canonicalTailRawStep_error_canonical R s hR hs n hn state p.1 p.2 x.2 x.1 hx.1 hx.2
  have hstart : ∀ x, active initial x →
      ‖initial.numerator x.2 x.1 - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) x.1 x.2‖ ≤
        (5 / 8 : ℝ) * H x := by
    intro x hx
    simpa only [Real.norm_eq_abs, H] using hinitial x.2 x.1 hx.1 hx.2
  have hfold : canonicalTailPartialState R s n initial k r =
      slots.foldl (fun state p => step p state) initial :=
    canonicalTailPartialState_eq_fold R s n initial k r
  have hx : active (slots.foldl (fun state p => step p state) initial) (E, j) := by
    rw [← hfold]
    exact ⟨hphysical, hpost⟩
  have hbound := norm_foldl_sub_reference_le slots step FiniteRepairState.ThermalIntegrable
    active (fun state x => state.numerator x.2 x.1) (fun p => Layer.slotBudget p.1) H
    hvalid hactive herror initial hi
    (fun x => vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) x.1 x.2) (5 / 8) hstart (E, j) hx
  have hcost : (5 / 8 : ℝ) + (slots.map (fun p => Layer.slotBudget p.1)).sum ≤ 161 / 256 := by
    have hc := sum_scheduledPartialSlotPrefix_slotBudget_le (markerReferenceRadius * n) k r
    change (slots.map (fun p => Layer.slotBudget p.1)).sum ≤ (1 / 256 : ℝ) at hc
    linarith
  have hfinal := hbound.trans (mul_le_mul_of_nonneg_right hcost (exp_pos _).le)
  rw [← hfold] at hfinal
  simpa only [Real.norm_eq_abs, H] using hfinal

/-- The explicit error coefficient is strictly below the unit envelope. -/
theorem canonicalTailPartialState_error_le (R s : ℕ) (hR : 0 < R) (hs : 0 < s)
    (n : ℕ) (hn : canonicalTailParameterThreshold R s hR hs ≤ n)
    (initial : FiniteRepairState) (hi : initial.ThermalIntegrable)
    (hinitial : ∀ (j : ℤ) (E : ℝ), |(j : ℝ)| ≤ E → initial.front j ≤ E →
      |initial.numerator j E - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
        (5 / 8 : ℝ) * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)))
    (k r : ℕ) (j : ℤ) (E : ℝ) (hphysical : |(j : ℝ)| ≤ E)
    (hpost : (canonicalTailPartialState R s n initial k r).front j ≤ E) :
    |(canonicalTailPartialState R s n initial k r).numerator j E -
        vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
      exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)) := by
  have h := canonicalTailPartialState_error R s hR hs n hn initial hi hinitial k r j E
    hphysical hpost
  have hH := exp_pos (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E))
  nlinarith

/-- Complete states are the zero-slot partial states, so the same explicit
bound holds at every actual completed layer. -/
theorem canonicalTailState_error (R s : ℕ) (hR : 0 < R) (hs : 0 < s)
    (n : ℕ) (hn : canonicalTailParameterThreshold R s hR hs ≤ n)
    (initial : FiniteRepairState) (hi : initial.ThermalIntegrable)
    (hinitial : ∀ (j : ℤ) (E : ℝ), |(j : ℝ)| ≤ E → initial.front j ≤ E →
      |initial.numerator j E - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
        (5 / 8 : ℝ) * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)))
    (k : ℕ) (j : ℤ) (E : ℝ) (hphysical : |(j : ℝ)| ≤ E)
    (hpost : (canonicalTailState R s n initial k).front j ≤ E) :
    |(canonicalTailState R s n initial k).numerator j E -
        vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
      (161 / 256 : ℝ) * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)) := by
  simpa only [canonicalTailPartialState_zero] using
    canonicalTailPartialState_error R s hR hs n hn initial hi hinitial k 0 j E hphysical hpost

theorem canonicalTailState_error_le (R s : ℕ) (hR : 0 < R) (hs : 0 < s)
    (n : ℕ) (hn : canonicalTailParameterThreshold R s hR hs ≤ n)
    (initial : FiniteRepairState) (hi : initial.ThermalIntegrable)
    (hinitial : ∀ (j : ℤ) (E : ℝ), |(j : ℝ)| ≤ E → initial.front j ≤ E →
      |initial.numerator j E - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
        (5 / 8 : ℝ) * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)))
    (k : ℕ) (j : ℤ) (E : ℝ) (hphysical : |(j : ℝ)| ≤ E)
    (hpost : (canonicalTailState R s n initial k).front j ≤ E) :
    |(canonicalTailState R s n initial k).numerator j E -
        vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
      exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)) := by
  simpa only [canonicalTailPartialState_zero] using
    canonicalTailPartialState_error_le R s hR hs n hn initial hi hinitial k 0 j E hphysical hpost

end ConjectureD.Construction
