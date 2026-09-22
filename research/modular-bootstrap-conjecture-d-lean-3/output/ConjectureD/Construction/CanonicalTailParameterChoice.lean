import ConjectureD.Construction.CanonicalTailParameterInitial
import ConjectureD.Construction.InitialReferenceRepairBudget

/-! Ordered actual parameters and a common threshold. The reference radius
and negative-mass bound determine the initial radius; the tail moment
multiplier is already fixed, and a later ratio makes the genuine finite
initial repair sum small. One final natural threshold handles all of them. -/

noncomputable section

open MeasureTheory Set Real
open scoped BigOperators
open ConjectureD.Analytic

namespace ConjectureD.Construction

/-- The actual unit-node cell family for the complete initial spin window. -/
abbrev CanonicalInitialCellFamily (R s n : ℕ)
    (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ)) :=
  ∀ J : initialReferenceRows (markerReferenceRadius * n),
    InitialReferenceCell J (max (n : ℝ) |(J : ℝ)|) ((R * n : ℕ) : ℝ) (R * s * n)
      (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) n ha hb J)

/-- The actual construction parameters are inhabited in the required order.
For every later natural scale the same threshold supplies the actual initial
unit-node family with total error at most `H/8`, and the complete canonical
tail threshold supplies all unbounded tail cells and their slot budgets. -/
theorem exists_canonical_common_parameter :
    ∃ (R : ℕ) (hRpos : 0 < R), 16 * markerReferenceRadius ≤ R ∧
      markerReferenceNegativeExponent ≤ sqrt (R : ℝ) ∧
      ∃ (s : ℕ) (hspos : 0 < s), 11 ≤ s ∧ 100 < R * s ^ 2 ∧
        2 ≤ initialRepairRatio s ∧
        ∃ n₀ : ℕ, markerReferenceBandThreshold ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n →
          canonicalTailParameterThreshold R s hRpos hspos ≤ n ∧
          initialReferenceRepairBudget R s n (initialReferenceRepairBand R n) ≤ 1 / 8 ∧
          ∀ (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ)),
            ∃ cells : CanonicalInitialCellFamily R s n ha hb,
              (∀ J, (cells J).residual.variation.real univ ≤
                2 * markerReferenceCompactMassCoefficient ((R : ℝ) + 1) *
                  (1 + ((R * s ^ 2 * n : ℕ) : ℝ)) ^ 9 *
                  exp (markerReferenceCompactMassExponent ((R : ℝ) + 1) *
                    ((R * s * n : ℕ) : ℝ))) ∧
              ∀ (j : ℤ) (e : ℝ), |(j : ℝ)| ≤ e →
                (∑ J, |if initialReferenceRepairBand R n < e then
                  (cells J).exteriorNumerator (initialReferenceRepairBand R n)
                    (initialReferenceRepairBand_one R n) j e else 0|) ≤
                  exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)) / 8 := by
  obtain ⟨R, hR1, hR, hCN⟩ := exists_initialParameter_radius markerReferenceRadius
    markerReferenceNegativeExponent markerReferenceNegativeExponent_pos.le
  obtain ⟨s, hs11, hbudget⟩ := exists_initialReferenceRepair_budget_ratio R hR1
  obtain ⟨hρ, nb, hnb, hb⟩ := hbudget s le_rfl
  have hs1 : 1 ≤ s := by omega
  have hRpos : 0 < R := by omega
  have hspos : 0 < s := by omega
  obtain ⟨ni, hni, hi⟩ := exists_canonical_initial_tail_threshold hR hCN hs1
  refine ⟨R, hRpos, hR, hCN, s, hspos, hs11,
    initialParameter_ratio_gt_hundred hR1 hs11, hρ,
    max ni nb, hni.trans (le_max_left _ _), ?_⟩
  intro n hn
  obtain ⟨htail, hcells⟩ := hi n ((le_max_left _ _).trans hn)
  have hnBudget : nb ≤ n := (le_max_right _ _).trans hn
  have hnorm : initialReferenceRepairBudget R s n (initialReferenceRepairBand R n) ≤ 1 / 8 :=
    hb n hnBudget
  refine ⟨htail, hnorm, ?_⟩
  intro ha hn1
  have hc (J : initialReferenceRows (markerReferenceRadius * n)) :=
    hcells ha hn1 J ((mem_initialReferenceRows _ _).mp J.property)
  let cells : CanonicalInitialCellFamily R s n ha hn1 := fun J => Classical.choose (hc J)
  refine ⟨cells, ?_, ?_⟩
  · intro J
    exact Classical.choose_spec (hc J)
  · intro j e he
    have hsum := sum_abs_initialReferenceRepairExterior_indicator_le_budget
      hR hs1 (hnb.trans hnBudget) hρ ha hn1 cells j e he
    exact hsum.trans ((mul_le_mul_of_nonneg_right hnorm
      (exp_nonneg (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * e)))).trans_eq (by ring))

end ConjectureD.Construction
