import ConjectureD.Construction.InitialRepairState
import ConjectureD.Construction.MarkerReferenceDensityBound

/-! The actual initial state inherits the reference half-budget and the
finite initial-repair eighth-budget on its unprocessed physical region. -/

noncomputable section

open Real
open scoped BigOperators

namespace ConjectureD.Construction

open Analytic

variable (S : Finset ℤ) (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b) (U : ℝ) (k : ℕ)
  (cells : ∀ J : S, InitialReferenceCell J (max b |(J : ℝ)|) U k
    (canonicalMarkerReferenceDensity a b ha hb J))
  (B0 : ℝ) (hB0 : 1 ≤ B0) (hcut : ∀ J, (cells J).right < B0)

/-- The same actual initial-state numerator has error at most `5H/8` after
the finite initial budget has been discharged. -/
theorem initialRepairState_error_le_five_eighths
    (hnb : (markerReferenceBandThreshold : ℝ) ≤ b) (hba : b ≤ a)
    (hTU : (markerReferenceRadius : ℝ) * b ≤ U)
    (hcover : ∀ j : ℤ, |(j : ℝ)| ≤ (markerReferenceRadius : ℝ) * b → j ∈ S)
    (j : ℤ) (e : ℝ)
    (he : (initialRepairState S a b ha hb U k cells B0 hB0 hcut).front j ≤ e)
    (hrepair : (∑ J : S, |if B0 < e then (cells J).exteriorNumerator B0 hB0 j e else 0|) ≤
      exp (7 * sqrt (a * e)) / 8) :
    |(initialRepairState S a b ha hb U k cells B0 hB0 hcut).numerator j e -
        vacuumLeading a e j| ≤ 5 * exp (7 * sqrt (a * e)) / 8 := by
  have hfront := (max_le_initialRepairFront_of_cover S a b ha hb U k cells
    ((markerReferenceRadius : ℝ) * b) hTU hcover j).trans he
  exact initialRepairNumerator_error_le_five_eighths S a b ha hb U k cells B0 hB0
    (fun j e => vacuumLeading a e j) (fun _ e => exp (7 * sqrt (a * e))) j e he
    (canonicalMarkerReferenceDensity_uniform_error a b ha hb e j hnb hba
      ((le_max_left _ _).trans hfront) ((le_max_right _ _).trans hfront)) hrepair

/-- The actual unprocessed initial continuum retains the vacuum's positive physical-edge factor. -/
theorem initialRepairState_density_lower
    (hnb : (markerReferenceBandThreshold : ℝ) ≤ b) (hba : b ≤ a)
    (hTU : (markerReferenceRadius : ℝ) * b ≤ U)
    (hcover : ∀ j : ℤ, |(j : ℝ)| ≤ (markerReferenceRadius : ℝ) * b → j ∈ S)
    (j : ℤ) (e : ℝ)
    (he : (initialRepairState S a b ha hb U k cells B0 hB0 hcut).front j ≤ e)
    (hedge : |(j : ℝ)| + 1 ≤ e)
    (hrepair : (∑ J : S, |if B0 < e then (cells J).exteriorNumerator B0 hB0 j e else 0|) ≤
      exp (7 * sqrt (a * e)) / 8) :
    (π ^ 4 / 625) * (e ^ 2 - (j : ℝ) ^ 2) * exp (8 * sqrt (a * e)) ≤
      (initialRepairState S a b ha hb U k cells B0 hB0 hcut).numerator j e := by
  have ha100 : 100 ≤ a := by
    have ht : (100 : ℝ) ≤ markerReferenceBandThreshold := by
      exact_mod_cast markerReferenceBandThreshold_ge_hundred
    exact ht.trans (hnb.trans hba)
  apply referenceDensity_lower_of_vacuum_error j ha100 hedge
    ((initialRepairState S a b ha hb U k cells B0 hB0 hcut).numerator j)
  have h := initialRepairState_error_le_five_eighths S a b ha hb U k cells B0 hB0 hcut
    hnb hba hTU hcover j e he hrepair
  have hp := exp_pos (7 * sqrt (a * e))
  linarith

end ConjectureD.Construction
