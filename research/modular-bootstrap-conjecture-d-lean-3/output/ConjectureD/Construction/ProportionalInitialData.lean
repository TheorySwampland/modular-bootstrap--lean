import ConjectureD.Construction.ProportionalInitialCell
import ConjectureD.Construction.ProportionalInitialBudget
import ConjectureD.Construction.RealInitialRow

/-!
# Actual proportional initial data with ordered auxiliary constants

This closes the complete initial-cell existence and exterior error budget
on every sufficiently large member of the exact charge sequence. The same
auxiliary integers and positive interval of gap ratios are used throughout.
-/

noncomputable section

open Set MeasureTheory Real
open ConjectureD.Analytic
open scoped BigOperators

namespace ConjectureD.Construction

/-- The actual real-gap initial family, including every integer spin in
the closed reference window. -/
abbrev ProportionalInitialCellFamily (s K : ℕ) (κ : ℝ)
    (ha : 2 ≤ 100 * (K : ℝ) / 31) (hb : 1 ≤ κ * (100 * (K : ℝ) / 31)) :=
  ∀ J : realInitialRows ((markerReferenceRadius : ℝ) * (κ * (100 * (K : ℝ) / 31))),
    InitialReferenceCell J (max (κ * (100 * (K : ℝ) / 31)) |(J : ℝ)|)
      (proportionalCutoff (100 * (K : ℝ) / 31) s)
      (proportionalDegree (100 * (K : ℝ) / 31) s)
      (canonicalMarkerReferenceDensity (100 * (K : ℝ) / 31)
        (κ * (100 * (K : ℝ) / 31)) ha hb J)

/-- Fixed auxiliary constants precede every real `κ` in a positive
interval. Every sufficiently large exact charge then has actual initial
unit-node cells and total exterior error at most one eighth of the envelope.
No analytic cell or numerical budget premise remains. -/
theorem exists_proportional_initial_data :
    ∃ (R s : ℕ), 16 * markerReferenceRadius ≤ R ∧ 11 ≤ s ∧
      2 ≤ initialRepairRatio s ∧ ∃ κ₀ : ℝ, 0 < κ₀ ∧
      ∀ κ : ℝ, 0 < κ → κ < κ₀ →
      ∃ K₀ : ℕ, 1 ≤ K₀ ∧ ∀ K : ℕ, K₀ ≤ K →
      ∃ (ha : 2 ≤ 100 * (K : ℝ) / 31) (hb : 1 ≤ κ * (100 * (K : ℝ) / 31)),
      ∃ (hU : 1 ≤ proportionalCutoff (100 * (K : ℝ) / 31) s),
      (markerReferenceBandThreshold : ℝ) ≤ κ * (100 * (K : ℝ) / 31) ∧
      κ * (100 * (K : ℝ) / 31) ≤ 100 * (K : ℝ) / 31 ∧
      (markerReferenceRadius : ℝ) * (κ * (100 * (K : ℝ) / 31)) ≤
        proportionalCutoff (100 * (K : ℝ) / 31) s ∧
      proportionalCutoff (100 * (K : ℝ) / 31) s ≤ 100 * (K : ℝ) / 31 ∧
      ∃ cells : ProportionalInitialCellFamily s K κ ha hb,
      ∀ (j : ℤ) (e : ℝ), |(j : ℝ)| ≤ e →
        (∑ J, |if 2 * proportionalCutoff (100 * (K : ℝ) / 31) s + 4 < e then
          (cells J).exteriorNumerator
            (2 * proportionalCutoff (100 * (K : ℝ) / 31) s + 4)
            (by linarith) j e else 0|) ≤
          exp (7 * sqrt ((100 * (K : ℝ) / 31) * e)) / 8 := by
  obtain ⟨R, hR1, hR, hC⟩ := exists_initialParameter_radius markerReferenceRadius
    markerReferenceNegativeExponent markerReferenceNegativeExponent_pos.le
  obtain ⟨s₀, hs₀, hs⟩ := exists_proportionalInitialRepair_budget_ratio
  let s : ℕ := max 11 s₀
  have hs11 : 11 ≤ s := le_max_left _ _
  have hs1 : 1 ≤ s := by omega
  have hspos : (0 : ℝ) < s := by exact_mod_cast (show 0 < s by omega)
  have hs1r : (1 : ℝ) ≤ s := by exact_mod_cast hs1
  have hR1r : (1 : ℝ) ≤ R := by exact_mod_cast hR1
  have hRpos : (0 : ℝ) < R := by linarith
  obtain ⟨hρ, hbudget⟩ := hs s (le_max_right _ _)
  refine ⟨R, s, hR, hs11, hρ, 1 / (4 * R * (s : ℝ) ^ 2), by positivity, ?_⟩
  intro κ hκpos hκ
  let Q : ℝ := 1 / (κ * (s : ℝ) ^ 2)
  have hκscale : κ * (s : ℝ) ^ 2 ≤ 1 := by
    have hm := (lt_div_iff₀ (show 0 < 4 * (R : ℝ) * (s : ℝ) ^ 2 by positivity)).mp hκ
    nlinarith [mul_nonneg (show 0 ≤ (R : ℝ) - 1 by linarith)
      (show 0 ≤ κ * (s : ℝ) ^ 2 by positivity)]
  have hκone : κ ≤ 1 := by
    nlinarith [mul_nonneg hκpos.le (show 0 ≤ (s : ℝ) ^ 2 - 1 by nlinarith)]
  have hQ : 1 ≤ Q := by
    dsimp [Q]
    exact (le_div_iff₀ (by positivity)).mpr (by simpa using hκscale)
  obtain ⟨Ki, hKi, hi⟩ := exists_proportional_initial_reference_cell hR hC hs1 hκpos hκ.le
  obtain ⟨Kb, _, hb⟩ := hbudget Q hQ
  obtain ⟨Kd, _, hd⟩ := exists_proportionalParameter_degree_threshold hs1 0
  obtain ⟨Ku, _, hu⟩ := exists_proportionalParameter_charge_threshold ((s : ℝ) ^ 2)
  obtain ⟨Kr, _, hr⟩ := exists_proportionalParameter_gap_threshold hκpos
    (markerReferenceBandThreshold : ℝ)
  refine ⟨max Ki (max Kb (max Kd (max Ku Kr))), hKi.trans (le_max_left _ _), ?_⟩
  intro K hK
  have hKiK : Ki ≤ K := (le_max_left _ _).trans hK
  have hKbK : Kb ≤ K := (le_max_left _ _).trans ((le_max_right _ _).trans hK)
  have hKdK : Kd ≤ K := (le_max_left _ _).trans
    ((le_max_right _ _).trans ((le_max_right _ _).trans hK))
  have hKuK : Ku ≤ K := (le_max_left _ _).trans ((le_max_right _ _).trans
    ((le_max_right _ _).trans ((le_max_right _ _).trans hK)))
  have hKrK : Kr ≤ K := (le_max_right _ _).trans ((le_max_right _ _).trans
    ((le_max_right _ _).trans ((le_max_right _ _).trans hK)))
  obtain ⟨ha, hb', hcells⟩ := hi K hKiK
  have ha0 : 0 ≤ 100 * (K : ℝ) / 31 := by linarith
  have hU : 1 ≤ proportionalCutoff (100 * (K : ℝ) / 31) s := by
    unfold proportionalCutoff
    exact (le_div_iff₀ (by positivity)).mpr (by simpa using hu K hKuK)
  have hlarge := (hd K hKdK).2
  have hba : κ * (100 * (K : ℝ) / 31) ≤ 100 * (K : ℝ) / 31 := by
    simpa using mul_le_mul_of_nonneg_right hκone ha0
  have hQU : proportionalCutoff (100 * (K : ℝ) / 31) s = Q * (κ * (100 * (K : ℝ) / 31)) := by
    dsimp [proportionalCutoff, Q]
    field_simp
  have hT0 : 0 ≤ (markerReferenceRadius : ℝ) * (κ * (100 * (K : ℝ) / 31)) := by positivity
  have hTU : (markerReferenceRadius : ℝ) * (κ * (100 * (K : ℝ) / 31)) ≤
      proportionalCutoff (100 * (K : ℝ) / 31) s := by
    have hgap := proportionalParameter_gap_le_cutoff ha0 hR1 hs1 hκ.le
    have hm := (le_div_iff₀ (show 0 < 4 * (R : ℝ) by positivity)).mp hgap
    have hRr : (markerReferenceRadius : ℝ) ≤ R := by
      exact_mod_cast (show markerReferenceRadius ≤ R by omega)
    have hscale := mul_le_mul_of_nonneg_right hRr
      (show 0 ≤ κ * (100 * (K : ℝ) / 31) by positivity)
    nlinarith [mul_nonneg (show 0 ≤ (R : ℝ) by positivity)
      (show 0 ≤ κ * (100 * (K : ℝ) / 31) by positivity)]
  have hTa := hTU.trans (proportionalParameter_cutoff_le_charge ha0 hs1)
  let cells : ProportionalInitialCellFamily s K κ ha hb' := fun J =>
    Classical.choice (hcells J ((mem_realInitialRows hT0 J).mp J.property))
  refine ⟨ha, hb', hU, hr K hKrK, hba, hTU,
    proportionalParameter_cutoff_le_charge ha0 hs1, cells, ?_⟩
  intro j e he
  have hsum := sum_abs_proportionalInitialRepairExterior_indicator_le_budget cells hs1 hρ
    hU hlarge hQ hba hQU (realInitialRows_card_le_charge hT0 hTa) j e he
  exact hsum.trans ((mul_le_mul_of_nonneg_right (hb K hKbK) (exp_nonneg _)).trans_eq (by ring))

end ConjectureD.Construction
