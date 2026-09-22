import ConjectureD.Construction.InitialReferenceRepairBudgetCell
import ConjectureD.Construction.InitialReferenceRepairBudgetRow
import ConjectureD.Construction.InitialReferenceRepairBudgetParameter

/-!
# The actual finite initial repair error is at most one eighth

The sum consists of the genuine canonical exterior numerators of every
initial-cell residual. The integer spin window is exact, and one threshold
works for all physical output rows and all output energies.
-/

noncomputable section

open Set MeasureTheory Real
open ConjectureD.Analytic
open scoped BigOperators

namespace ConjectureD.Construction

/-- Summing the actual canonical repairs over the whole closed initial spin
window costs precisely the extra polynomial degree already included in the
proved total budget. -/
theorem sum_abs_initialReferenceRepairExterior_le_budget
    {R s n : ℕ} (hR : 16 * markerReferenceRadius ≤ R) (hs : 1 ≤ s)
    (hn : 1 ≤ n) (hρ : 2 ≤ initialRepairRatio s)
    (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ))
    (cells : ∀ J : initialReferenceRows (markerReferenceRadius * n),
      InitialReferenceCell J (max (n : ℝ) |(J : ℝ)|) ((R * n : ℕ) : ℝ) (R * s * n)
        (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb J))
    (B : ℝ) (hB : 1 ≤ B) (hcut : ∀ J, (cells J).right < B)
    (j : ℤ) (e : ℝ) (he : |(j : ℝ)| ≤ e) (hBe : B ≤ e) :
    (∑ J, |(cells J).exteriorNumerator B hB j e|) ≤
      initialReferenceRepairBudget R s n B *
        exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) := by
  have hR1 : 1 ≤ R := by have := markerReferenceRadius_gt_three; omega
  let X : ℝ := 1 + ((R * s ^ 2 * n : ℕ) : ℝ) + B
  let C : ℝ := 2 * canonicalRepairCellCoefficient *
    markerReferenceCompactMassCoefficient ((R : ℝ) + 1) *
    exp (markerReferenceCompactMassExponent ((R : ℝ) + 1) * ((R * s * n : ℕ) : ℝ) +
      canonicalRepairKernelExponent * B) / (initialRepairRatio s) ^ (R * s * n) *
    exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e))
  have hC : 0 ≤ C := by
    have := canonicalRepairCellCoefficient_pos
    have := markerReferenceCompactMassCoefficient_pos ((R : ℝ) + 1) (by positivity)
    have hρ0 : 0 < initialRepairRatio s := by linarith
    dsimp [C]
    positivity
  have hX : 1 + (R : ℝ) * (s : ℝ) ^ 2 * n ≤ X := by
    dsimp [X]
    push_cast
    linarith
  have hsum := sum_le_initialReferenceRows_degree_eleven hR hs hC hX
    (fun J => |(cells J).exteriorNumerator B hB j e|) (fun J => by
      have hcell := (cells J).abs_exteriorNumerator_le_initial_budget
        hR1 hs hn hρ B hB (hcut J) j e he hBe
      convert hcell using 1
      dsimp [C, X, initialReferenceRepairCellBudget]
      ring)
  convert hsum using 1
  dsimp [initialReferenceRepairBudget, initialReferenceRepairBudgetCoefficient, C, X]
  ring

/-- The exterior indicator makes the same total bound valid at every
physical output energy, including below the common repair cutoff. -/
theorem sum_abs_initialReferenceRepairExterior_indicator_le_budget
    {R s n : ℕ} (hR : 16 * markerReferenceRadius ≤ R) (hs : 1 ≤ s)
    (hn : 1 ≤ n) (hρ : 2 ≤ initialRepairRatio s)
    (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ))
    (cells : ∀ J : initialReferenceRows (markerReferenceRadius * n),
      InitialReferenceCell J (max (n : ℝ) |(J : ℝ)|) ((R * n : ℕ) : ℝ) (R * s * n)
        (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb J))
    (j : ℤ) (e : ℝ) (he : |(j : ℝ)| ≤ e) :
    (∑ J, |if initialReferenceRepairBand R n < e then
      (cells J).exteriorNumerator (initialReferenceRepairBand R n)
        (initialReferenceRepairBand_one R n) j e else 0|) ≤
      initialReferenceRepairBudget R s n (initialReferenceRepairBand R n) *
        exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) := by
  by_cases hBe : initialReferenceRepairBand R n < e
  · simp_rw [ite_eq_left hBe]
    exact sum_abs_initialReferenceRepairExterior_le_budget hR hs hn hρ ha hb cells
      _ (initialReferenceRepairBand_one R n)
      (fun J => (cells J).right_lt_initial_repairBand) j e he hBe.le
  · simp only [ite_eq_right hBe, abs_zero, Finset.sum_const_zero]
    have hB := initialReferenceRepairBand_one R n
    have hcoeff := initialReferenceRepairBudgetCoefficient_pos R
    have hρ0 : 0 < initialRepairRatio s := by linarith
    unfold initialReferenceRepairBudget
    positivity

/-- Fix the actual radius first. A later integer ratio and one common band
threshold make the sum of the absolute genuine initial repair errors at most
`H/8`, uniformly over all output spins and energies and every valid choice of
the actual initial unit-node cells. -/
theorem exists_initialReferenceRepair_sum_le_eighth (R : ℕ)
    (hR : 16 * markerReferenceRadius ≤ R) :
    ∃ s₀ : ℕ, 11 ≤ s₀ ∧ ∀ s : ℕ, s₀ ≤ s →
      2 ≤ initialRepairRatio s ∧ ∃ n₀ : ℕ, 1 ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n →
        ∀ (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ)),
        ∀ cells : (∀ J : initialReferenceRows (markerReferenceRadius * n),
          InitialReferenceCell J (max (n : ℝ) |(J : ℝ)|) ((R * n : ℕ) : ℝ) (R * s * n)
            (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb J)),
        ∀ j : ℤ, ∀ e : ℝ, |(j : ℝ)| ≤ e →
          (∑ J, |if initialReferenceRepairBand R n < e then
            (cells J).exteriorNumerator (initialReferenceRepairBand R n)
              (initialReferenceRepairBand_one R n) j e else 0|) ≤
            exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) / 8 := by
  have hR1 : 1 ≤ R := by have := markerReferenceRadius_gt_three; omega
  obtain ⟨s₀, hs₀, hs⟩ := exists_initialReferenceRepair_budget_ratio R hR1
  refine ⟨s₀, hs₀, ?_⟩
  intro s hslarge
  obtain ⟨hρ, n₀, hn₀, hn⟩ := hs s hslarge
  refine ⟨hρ, n₀, hn₀, ?_⟩
  intro n hnlarge ha hb cells j e he
  have hs1 : 1 ≤ s := by omega
  have hsum := sum_abs_initialReferenceRepairExterior_indicator_le_budget
    hR hs1 (hn₀.trans hnlarge) hρ ha hb cells j e he
  have hbudget := mul_le_mul_of_nonneg_right (hn n hnlarge)
    (exp_nonneg (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)))
  exact hsum.trans (by simpa only [initialReferenceRepairBand, div_eq_mul_inv,
    one_mul, mul_comm] using hbudget)

end ConjectureD.Construction
