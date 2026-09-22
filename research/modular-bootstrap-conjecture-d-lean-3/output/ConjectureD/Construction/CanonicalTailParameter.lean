import ConjectureD.Construction.CanonicalTailParameterConstant
import ConjectureD.Construction.TailCellSelection
import ConjectureD.Construction.MarkerReferenceDensityBound
import ConjectureD.Construction.InitialParameter

/-! A single actual tail threshold provides the canonical charge, reference
approximation, deterministic physical cells, and their literal slot budgets.
The moment multiplier is fixed before the later integer ratio. -/

noncomputable section

open MeasureTheory Set Real
open ConjectureD.Analytic

namespace ConjectureD.Construction

theorem markerReferenceRadius_pos : 0 < markerReferenceRadius :=
  lt_trans (by norm_num) markerReferenceRadius_gt_three

/-- One finite threshold contains every condition needed by the actual tail
construction for a fixed radius and integer ratio. -/
def canonicalTailParameterThreshold (R s : ℕ) (hR : 0 < R) (hs : 0 < s) : ℕ :=
  max markerReferenceBandThreshold (max canonicalTailChargeThreshold
    (max 10 (scheduledTailCellThreshold markerReferenceRadius_pos hR
      canonicalTailMomentMultiplier_pos hs)))

private theorem canonicalTailParameterThreshold_reference (R s : ℕ) (hR : 0 < R) (hs : 0 < s) :
    markerReferenceBandThreshold ≤ canonicalTailParameterThreshold R s hR hs := le_max_left _ _

private theorem canonicalTailParameterThreshold_charge (R s : ℕ) (hR : 0 < R) (hs : 0 < s) :
    canonicalTailChargeThreshold ≤ canonicalTailParameterThreshold R s hR hs :=
  (le_max_left _ _).trans (le_max_right _ _)

private theorem canonicalTailParameterThreshold_ten (R s : ℕ) (hR : 0 < R) (hs : 0 < s) :
    10 ≤ canonicalTailParameterThreshold R s hR hs :=
  (le_max_left _ _).trans ((le_max_right _ _).trans (le_max_right _ _))

theorem canonicalTailParameterThreshold_cell (R s : ℕ) (hR : 0 < R) (hs : 0 < s) :
    scheduledTailCellThreshold markerReferenceRadius_pos hR canonicalTailMomentMultiplier_pos hs ≤
      canonicalTailParameterThreshold R s hR hs :=
  (le_max_right _ _).trans ((le_max_right _ _).trans (le_max_right _ _))

private theorem one_le_canonicalTailMultiplier (R s : ℕ) (hR : 0 < R) (hs : 0 < s) :
    1 ≤ R * s ^ 2 := Nat.succ_le_iff.mpr (Nat.mul_pos hR (pow_pos hs _))

/-- Every later natural scale has sufficient charge, cutoff, and reference
threshold, and its initial cutoff lies below the charge. -/
theorem canonicalTailParameterThreshold_spec
    (R s : ℕ) (hR : 0 < R) (hs : 0 < s) (n : ℕ)
    (hn : canonicalTailParameterThreshold R s hR hs ≤ n) :
    100 ≤ R * s ^ 2 * n ∧ 10 ≤ markerReferenceRadius * n ∧
      markerReferenceBandThreshold ≤ n ∧ R * n ≤ R * s ^ 2 * n ∧
      4 * π + 4 ≤ 7 * sqrt ((R * s ^ 2 * n : ℕ) : ℝ) := by
  have hna : n ≤ R * s ^ 2 * n := Nat.le_mul_of_pos_left n (one_le_canonicalTailMultiplier R s hR hs)
  have hncharge := (canonicalTailParameterThreshold_charge R s hR hs).trans hn
  have hn10 := (canonicalTailParameterThreshold_ten R s hR hs).trans hn
  have hnref := (canonicalTailParameterThreshold_reference R s hR hs).trans hn
  exact ⟨canonicalTailChargeThreshold_ge_hundred.trans (hncharge.trans hna),
    hn10.trans (Nat.le_mul_of_pos_left n (Nat.succ_le_iff.mpr markerReferenceRadius_pos)),
    hnref, initialParameter_U_le_a R n (Nat.succ_le_iff.mpr hs),
    canonicalTailChargeThreshold_spec _ (hncharge.trans hna)⟩

/-- The actual reference half-error bound holds at every physical exterior
energy for every natural scale in the common schedule. -/
theorem canonicalTailParameter_reference_error
    (R s : ℕ) (hR : 0 < R) (hs : 0 < s) (n : ℕ)
    (hn : canonicalTailParameterThreshold R s hR hs ≤ n)
    (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ))
    (e : ℝ) (j : ℤ) (he : ((markerReferenceRadius * n : ℕ) : ℝ) ≤ e)
    (hj : |(j : ℝ)| ≤ e) :
    |canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) n ha hb j e -
      vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) e j| ≤
        exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) / 2 := by
  apply canonicalMarkerReferenceDensity_uniform_error _ _ ha hb e j
  · exact_mod_cast (canonicalTailParameterThreshold_spec R s hR hs n hn).2.2.1
  · exact_mod_cast (Nat.le_mul_of_pos_left n (one_le_canonicalTailMultiplier R s hR hs))
  · simpa only [Nat.cast_mul] using he
  · exact hj

/-- The selected C8 cell on the common schedule has its genuine canonical
exterior repair bounded by the literal slot allowance. -/
theorem selectedScheduledTailCell_canonical_budget
    (R s : ℕ) (hR : 0 < R) (hs : 0 < s) (n : ℕ)
    (hn : canonicalTailParameterThreshold R s hR hs ≤ n)
    (m : ℕ) (hm : markerReferenceRadius * n ≤ m)
    (L : ℝ) (hL : (m : ℝ) ≤ L) (hLt : L < (m : ℝ) + 1)
    (J : ℤ) (hJ : |(J : ℝ)| ≤ L) (q : ℝ → ℝ)
    (hq : IntegrableOn q (Ioo L (L + 1)) (referenceMeasure J))
    (herror : ∀ E ∈ Icc L (L + 1),
      |q E - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E J| ≤
        exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)))
    (j : ℤ) (e : ℝ) (he : |(j : ℝ)| ≤ e)
    (hBe : ((R * n + m + 4 : ℕ) : ℝ) ≤ e) :
    |(selectedScheduledTailCell markerReferenceRadius_pos hR canonicalTailMomentMultiplier_pos hs
        ((canonicalTailParameterThreshold_cell R s hR hs).trans hn) hm hL hLt hJ hq herror).exteriorNumerator
          ((R * n + m + 4 : ℕ) : ℝ) (by exact_mod_cast (show 1 ≤ R * n + m + 4 by omega)) j e| ≤
      Layer.slotBudget m * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) := by
  obtain ⟨hcharge, hT, _, hU, hroot⟩ := canonicalTailParameterThreshold_spec R s hR hs n hn
  have hL1 : 1 ≤ L := by
    have hm10 : (10 : ℝ) ≤ m := by exact_mod_cast hT.trans hm
    linarith
  exact TailCell.exteriorNumerator_le_slotBudget _ (by exact_mod_cast hcharge)
    hL1 hLt hJ hU herror j e he hBe hroot canonicalTailMomentMultiplier_budget

/-- The common threshold supplies actual physical tail nodes and the actual
repair bound simultaneously in every unbounded scheduled slot. -/
theorem exists_canonical_scheduled_tail_cell
    (R s : ℕ) (hR : 0 < R) (hs : 0 < s) (n : ℕ)
    (hn : canonicalTailParameterThreshold R s hR hs ≤ n)
    (m : ℕ) (hm : markerReferenceRadius * n ≤ m)
    (L : ℝ) (hL : (m : ℝ) ≤ L) (hLt : L < (m : ℝ) + 1)
    (J : ℤ) (hJ : |(J : ℝ)| ≤ L) (q : ℝ → ℝ)
    (hq : IntegrableOn q (Ioo L (L + 1)) (referenceMeasure J))
    (herror : ∀ E ∈ Icc L (L + 1),
      |q E - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E J| ≤
        exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E))) :
    1 ≤ tailMomentDegree canonicalTailMomentMultiplier (R * s ^ 2 * n) m ∧
      ∃ cell : TailCell J L (tailMomentDegree canonicalTailMomentMultiplier (R * s ^ 2 * n) m) q,
        cell.residual.variation.real univ ≤
          12 * exp (4 * π * (((R * s ^ 2 * n : ℕ) : ℝ) + L)) ∧
        ∀ (j : ℤ) (e : ℝ), |(j : ℝ)| ≤ e → ((R * n + m + 4 : ℕ) : ℝ) ≤ e →
          |cell.exteriorNumerator ((R * n + m + 4 : ℕ) : ℝ)
            (by exact_mod_cast (show 1 ≤ R * n + m + 4 by omega)) j e| ≤
              Layer.slotBudget m * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) := by
  have hncell := (canonicalTailParameterThreshold_cell R s hR hs).trans hn
  refine ⟨(scheduledTailCellThreshold_spec markerReferenceRadius_pos hR
    canonicalTailMomentMultiplier_pos hs n hncell m hm L hL hLt J hJ q hq herror).1,
    selectedScheduledTailCell markerReferenceRadius_pos hR canonicalTailMomentMultiplier_pos hs
      hncell hm hL hLt hJ hq herror,
    selectedScheduledTailCell_variation_le markerReferenceRadius_pos hR canonicalTailMomentMultiplier_pos hs
      hncell hm hL hLt hJ hq herror, ?_⟩
  intro j e he hBe
  exact selectedScheduledTailCell_canonical_budget R s hR hs n hn m hm L hL hLt J hJ q hq herror j e he hBe

end ConjectureD.Construction
