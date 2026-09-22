import ConjectureD.Construction.InitialRepairStateSeed
import ConjectureD.Construction.InitialRepairStateBudget
import ConjectureD.Construction.InitialReferenceRepairBudget

/-! The actual initial state on the proved integer schedule, with its numerical
repair budget applied to the same cells, history, and ordinary output. -/

noncomputable section

open MeasureTheory Set Real UpperHalfPlane
open scoped BigOperators MatrixGroups

namespace ConjectureD.Construction
open Analytic PoincareEnergyContinuation PoincareEnergyFourier PoincareFourier

variable (R s n : ℕ)
  (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ))
  (cells : ∀ J : initialReferenceRows (markerReferenceRadius * n),
    InitialReferenceCell J (max (n : ℝ) |(J : ℝ)|) ((R * n : ℕ) : ℝ) (R * s * n)
      (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb J))

/-- The selected actual cells determine one finite state with the proved common repair band. -/
def canonicalInitialRepairState : FiniteRepairState :=
  initialRepairState (initialReferenceRows (markerReferenceRadius * n))
    ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb ((R * n : ℕ) : ℝ) (R * s * n) cells
    (initialReferenceRepairBand R n) (initialReferenceRepairBand_one R n)
    (fun J => (cells J).right_lt_initial_repairBand)

theorem canonicalInitialRepairState_cleared :
    (canonicalInitialRepairState R s n ha hb cells).Cleared :=
  initialRepairState_cleared _ _ _ _ _ _ _ _ _ _ _

theorem canonicalInitialRepairState_thermalIntegrable :
    (canonicalInitialRepairState R s n ha hb cells).ThermalIntegrable :=
  initialRepairState_thermalIntegrable _ _ _ _ _ _ _ _ _ _ _

/-- The stored continuum and actual unit nodes are the literal output of its repair history. -/
theorem canonicalInitialRepairState_hasThermalOutput :
    (canonicalInitialRepairState R s n ha hb cells).HasThermalOutput
      ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb :=
  initialRepairState_hasThermalOutput _ _ _ _ _ _ _ _ _ _ _

/-- Every physical row is cleared through the initial reference threshold. -/
theorem max_le_canonicalInitialRepairState_front
    (hR : 16 * markerReferenceRadius ≤ R) (j : ℤ) :
    max (((markerReferenceRadius * n : ℕ) : ℝ)) |(j : ℝ)| ≤
      (canonicalInitialRepairState R s n ha hb cells).front j := by
  apply max_le_initialRepairFront_of_cover (initialReferenceRows (markerReferenceRadius * n))
    ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb ((R * n : ℕ) : ℝ) (R * s * n) cells
  · exact_mod_cast Nat.mul_le_mul_right n (show markerReferenceRadius ≤ R by omega)
  · intro j hj
    exact (mem_initialReferenceRows _ j).mpr hj

/-- The literal initial seed remains modular. -/
theorem canonicalInitialRepairState_seed_smul (τ : UpperHalfPlane) (g : SL(2, ℤ)) :
    (canonicalInitialRepairState R s n ha hb cells).seed
        ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb (g • τ) =
      (canonicalInitialRepairState R s n ha hb cells).seed
        ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb τ :=
  FiniteRepairState.seed_smul _ _ _ _ _ τ g

theorem continuous_canonicalInitialRepairState_seed :
    Continuous ((canonicalInitialRepairState R s n ha hb cells).seed
      ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb) :=
  FiniteRepairState.continuous_seed _ _ _ _ _

/-- The same literal state has the ordinary convergent atom-and-continuum Fourier output. -/
theorem hasSum_canonicalInitialRepairState_seed_output (y : ℝ) (hy : 0 < y) (x : ℝ) :
    HasSum (fun j : ℤ => (sqrt y : ℂ) *
      (((canonicalInitialRepairState R s n ha hb cells).atomicThermalOutput
          (n : ℝ) j (2 * π * y) univ +
        (canonicalInitialRepairState R s n ha hb cells).continuumThermalOutput
          j (2 * π * y) univ : ℝ) : ℂ) * cuspFourierMode j x)
      ((canonicalInitialRepairState R s n ha hb cells).seed
        ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb (rowPoint y hy x) -
          vacuumDirectRow ((R * s ^ 2 * n : ℕ) : ℝ) y x) :=
  FiniteRepairState.hasSum_seed_atomic_continuum _ _ _ _ _
    (canonicalInitialRepairState_hasThermalOutput R s n ha hb cells) y hy x

/-- The numerical budget bounds the actual sum of the same initial cell repair errors. -/
theorem canonicalInitialRepairState_repair_error_le_eighth
    (hR : 16 * markerReferenceRadius ≤ R) (hs : 1 ≤ s) (hn : 1 ≤ n)
    (hρ : 2 ≤ initialRepairRatio s)
    (hbudget : initialReferenceRepairBudget R s n (initialReferenceRepairBand R n) ≤ 1 / 8)
    (j : ℤ) (e : ℝ) (he : |(j : ℝ)| ≤ e) :
    (∑ J, |if initialReferenceRepairBand R n < e then
      (cells J).exteriorNumerator (initialReferenceRepairBand R n)
        (initialReferenceRepairBand_one R n) j e else 0|) ≤
      exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) / 8 := by
  have hsum := sum_abs_initialReferenceRepairExterior_indicator_le_budget
    hR hs hn hρ ha hb cells j e he
  apply hsum.trans
  have h := mul_le_mul_of_nonneg_right hbudget
    (exp_nonneg (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)))
  nlinarith

/-- The already-proved actual total repair error can be applied directly to
this state without repeating the numerical parameter selection. -/
theorem canonicalInitialRepairState_error_le_five_eighths_of_sum
    (hR : 16 * markerReferenceRadius ≤ R) (hs : 1 ≤ s)
    (hnb : markerReferenceBandThreshold ≤ n) (j : ℤ) (e : ℝ)
    (he : (canonicalInitialRepairState R s n ha hb cells).front j ≤ e)
    (hsum : (∑ J, |if initialReferenceRepairBand R n < e then
      (cells J).exteriorNumerator (initialReferenceRepairBand R n)
        (initialReferenceRepairBand_one R n) j e else 0|) ≤
      exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) / 8) :
    |(canonicalInitialRepairState R s n ha hb cells).numerator j e -
        vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) e j| ≤
      5 * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) / 8 := by
  have hR1 : 1 ≤ R := by have := markerReferenceRadius_gt_three; omega
  have hna : (n : ℝ) ≤ ((R * s ^ 2 * n : ℕ) : ℝ) := by
    exact_mod_cast (Nat.le_mul_of_pos_left n hR1).trans (initialParameter_U_le_a R n hs)
  have hTU : (markerReferenceRadius : ℝ) * (n : ℝ) ≤ ((R * n : ℕ) : ℝ) := by
    exact_mod_cast Nat.mul_le_mul_right n (show markerReferenceRadius ≤ R by omega)
  have hcover (j : ℤ) (hj : |(j : ℝ)| ≤ (markerReferenceRadius : ℝ) * (n : ℝ)) :
      j ∈ initialReferenceRows (markerReferenceRadius * n) := by
    apply (mem_initialReferenceRows _ j).mpr
    simpa only [Nat.cast_mul] using hj
  exact initialRepairState_error_le_five_eighths
    (initialReferenceRows (markerReferenceRadius * n))
    ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb ((R * n : ℕ) : ℝ) (R * s * n) cells
    (initialReferenceRepairBand R n) (initialReferenceRepairBand_one R n)
    (fun J => (cells J).right_lt_initial_repairBand)
    (by exact_mod_cast hnb) hna hTU hcover j e he hsum

/-- The reference half-budget and proved actual repair eighth-budget give the
same state's `5H/8` reserve without any additional analytic error premise. -/
theorem canonicalInitialRepairState_error_le_five_eighths
    (hR : 16 * markerReferenceRadius ≤ R) (hs : 1 ≤ s) (hn : 1 ≤ n)
    (hρ : 2 ≤ initialRepairRatio s) (hnb : markerReferenceBandThreshold ≤ n)
    (hbudget : initialReferenceRepairBudget R s n (initialReferenceRepairBand R n) ≤ 1 / 8)
    (j : ℤ) (e : ℝ)
    (he : (canonicalInitialRepairState R s n ha hb cells).front j ≤ e) :
    |(canonicalInitialRepairState R s n ha hb cells).numerator j e -
        vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) e j| ≤
      5 * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) / 8 := by
  apply canonicalInitialRepairState_error_le_five_eighths_of_sum R s n ha hb cells
    hR hs hnb j e he
  exact canonicalInitialRepairState_repair_error_le_eighth R s n ha hb cells
    hR hs hn hρ hbudget j e ((le_max_right _ _).trans
      ((max_le_canonicalInitialRepairState_front R s n ha hb cells hR j).trans he))

/-- The actual unprocessed continuum keeps the quantitative positive edge factor. -/
theorem canonicalInitialRepairState_density_lower
    (hR : 16 * markerReferenceRadius ≤ R) (hs : 1 ≤ s) (hn : 1 ≤ n)
    (hρ : 2 ≤ initialRepairRatio s) (hnb : markerReferenceBandThreshold ≤ n)
    (hbudget : initialReferenceRepairBudget R s n (initialReferenceRepairBand R n) ≤ 1 / 8)
    (j : ℤ) (e : ℝ)
    (he : (canonicalInitialRepairState R s n ha hb cells).front j ≤ e)
    (hedge : |(j : ℝ)| + 1 ≤ e) :
    (π ^ 4 / 625) * (e ^ 2 - (j : ℝ) ^ 2) *
        exp (8 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) ≤
      (canonicalInitialRepairState R s n ha hb cells).numerator j e := by
  have hR1 : 1 ≤ R := by have := markerReferenceRadius_gt_three; omega
  have hna : n ≤ R * s ^ 2 * n :=
    (Nat.le_mul_of_pos_left n hR1).trans (initialParameter_U_le_a R n hs)
  have ha100 : (100 : ℝ) ≤ ((R * s ^ 2 * n : ℕ) : ℝ) := by
    exact_mod_cast markerReferenceBandThreshold_ge_hundred.trans (hnb.trans hna)
  apply referenceDensity_lower_of_vacuum_error j ha100 hedge
    ((canonicalInitialRepairState R s n ha hb cells).numerator j)
  have herr := canonicalInitialRepairState_error_le_five_eighths R s n ha hb cells
    hR hs hn hρ hnb hbudget j e he
  have hp := exp_pos (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e))
  linarith

end ConjectureD.Construction
