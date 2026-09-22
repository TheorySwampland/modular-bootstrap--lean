import ConjectureD.Construction.CanonicalInitialRepairStateGeometry
import ConjectureD.Construction.CanonicalTailRecurrenceFrontier
import ConjectureD.Construction.CanonicalTailRecurrenceOutput

/-! The concrete initial cell family followed by the literal canonical tail
schedule. Every stage has its actual thermal output and the quantitative
front and continuum estimates proved from the common numerical parameters. -/

noncomputable section
namespace ConjectureD.Construction

open Set Real Analytic

variable (R s n : ℕ)
  (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ))
  (cells : ∀ J : initialReferenceRows (markerReferenceRadius * n),
    InitialReferenceCell J (max (n : ℝ) |(J : ℝ)|) ((R * n : ℕ) : ℝ) (R * s * n)
      (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb J))

/-- The fully concrete finite state after `k` prescribed tail layers. -/
def canonicalScheduledRepairState (k : ℕ) : FiniteRepairState :=
  canonicalTailState R s n (canonicalInitialRepairState R s n ha hb cells) k

@[simp] theorem canonicalScheduledRepairState_zero :
    canonicalScheduledRepairState R s n ha hb cells 0 =
      canonicalInitialRepairState R s n ha hb cells := rfl

/-- The ordinary measure identity and clearance hold for the actual state,
without any additional analytic or cell-validity hypothesis. -/
theorem canonicalScheduledRepairState_output_invariant (k : ℕ) :
    (canonicalScheduledRepairState R s n ha hb cells k).HasThermalOutput
        ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb ∧
      (canonicalScheduledRepairState R s n ha hb cells k).ThermalIntegrable ∧
      (canonicalScheduledRepairState R s n ha hb cells k).Cleared ∧
      ∀ j : ℤ, (canonicalScheduledRepairState R s n ha hb cells k).front j ≤
        max (((R * n : ℕ) : ℝ) + 1)
          (max (((markerReferenceRadius * n + k : ℕ) : ℝ) + 1) |(j : ℝ)|) :=
  canonicalTailState_output_invariant R s n _ _ _ ha hb
    (canonicalInitialRepairState_hasThermalOutput R s n ha hb cells)
    (canonicalInitialRepairState_thermalIntegrable R s n ha hb cells)
    (canonicalInitialRepairState_cleared R s n ha hb cells)
    (canonicalInitialRepairState_front_le_layer_start R s n ha hb cells) k

theorem canonicalScheduledRepairState_front_monotone (j : ℤ) :
    Monotone (fun k => (canonicalScheduledRepairState R s n ha hb cells k).front j) :=
  canonicalTailState_front_monotone R s n _ j

variable (hR : 16 * markerReferenceRadius ≤ R) (hs : 1 ≤ s) (hn : 1 ≤ n)
  (hρ : 2 ≤ initialRepairRatio s) (hnb : markerReferenceBandThreshold ≤ n)
  (hbudget : initialReferenceRepairBudget R s n (initialReferenceRepairBand R n) ≤ 1 / 8)

include hR hs hn hρ hnb hbudget

/-- The actual initial repair budget supplies the reserve in the exact form
consumed by the unconditional tail-error induction. -/
theorem canonicalInitialRepairState_error_mul_five_eighths
    (j : ℤ) (E : ℝ)
    (hE : (canonicalInitialRepairState R s n ha hb cells).front j ≤ E) :
    |(canonicalInitialRepairState R s n ha hb cells).numerator j E -
        vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
      (5 / 8 : ℝ) * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)) := by
  calc
    _ ≤ 5 * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)) / 8 :=
      canonicalInitialRepairState_error_le_five_eighths R s n ha hb cells
        hR hs hn hρ hnb hbudget j E hE
    _ = _ := by ring

variable (hnTail : canonicalTailParameterThreshold R s
    (by have := markerReferenceRadius_gt_three; omega) (by omega) ≤ n)

include hnTail

/-- Every actual scheduled state clears all physical rows through its current
absolute layer. All local cell hypotheses were established on reached prefixes. -/
theorem canonicalScheduledRepairState_frontInvariant (k : ℕ) :
    FrontInvariant (markerReferenceRadius * n + k) FiniteRepairState.front
      (canonicalScheduledRepairState R s n ha hb cells k) :=
  canonicalTailState_frontInvariant R s _ _ n hnTail _
    (canonicalInitialRepairState_thermalIntegrable R s n ha hb cells)
    (fun j E _ hE => canonicalInitialRepairState_error_mul_five_eighths
      R s n ha hb cells hR hs hn hρ hnb hbudget j E hE)
    (max_le_canonicalInitialRepairState_front R s n ha hb cells hR) k

/-- On the genuinely unprocessed region, the actual continuum stays within
the proved vacuum envelope at every stage. -/
theorem canonicalScheduledRepairState_error_le (k : ℕ) (j : ℤ) (E : ℝ)
    (hE : (canonicalScheduledRepairState R s n ha hb cells k).front j ≤ E) :
    |(canonicalScheduledRepairState R s n ha hb cells k).numerator j E -
        vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
      exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)) := by
  have hf := canonicalScheduledRepairState_frontInvariant R s n ha hb cells
    hR hs hn hρ hnb hbudget hnTail k j
  have hphysical : |(j : ℝ)| ≤ E := (le_max_right _ _).trans (hf.trans hE)
  exact canonicalTailPartialState_error_le R s _ _ n hnTail _
    (canonicalInitialRepairState_thermalIntegrable R s n ha hb cells)
    (fun j E _ hE => canonicalInitialRepairState_error_mul_five_eighths
      R s n ha hb cells hR hs hn hρ hnb hbudget j E hE)
    k 0 j E hphysical hE

/-- A single concrete family supplies the exact finite-stage output, ordinary
integrability, clearance, advancing frontier, and unprocessed error bound. -/
theorem canonicalScheduledRepairState_spec (k : ℕ) :
    (canonicalScheduledRepairState R s n ha hb cells k).HasThermalOutput
        ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb ∧
      (canonicalScheduledRepairState R s n ha hb cells k).ThermalIntegrable ∧
      (canonicalScheduledRepairState R s n ha hb cells k).Cleared ∧
      FrontInvariant (markerReferenceRadius * n + k) FiniteRepairState.front
        (canonicalScheduledRepairState R s n ha hb cells k) ∧
      ∀ (j : ℤ) (E : ℝ), (canonicalScheduledRepairState R s n ha hb cells k).front j ≤ E →
        |(canonicalScheduledRepairState R s n ha hb cells k).numerator j E -
          vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
            exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)) := by
  obtain ⟨ho, hi, hc, _⟩ :=
    canonicalScheduledRepairState_output_invariant R s n ha hb cells k
  exact ⟨ho, hi, hc,
    canonicalScheduledRepairState_frontInvariant R s n ha hb cells
      hR hs hn hρ hnb hbudget hnTail k,
    canonicalScheduledRepairState_error_le R s n ha hb cells
      hR hs hn hρ hnb hbudget hnTail k⟩

end ConjectureD.Construction
