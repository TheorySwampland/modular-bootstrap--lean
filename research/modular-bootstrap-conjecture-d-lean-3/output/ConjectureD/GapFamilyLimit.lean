import ConjectureD.GapFamilyContract
import Mathlib.Order.Filter.AtTopBot.Archimedean

/-!
# Limit and choice interface for the exact gap families

The analytic construction need only supply a spectrum at each sufficiently
large index. These lemmas choose a total family and derive the limits from
the attained gap, using the exact charge sequence of Theorem 2.2.
-/

noncomputable section

open Filter

namespace ConjectureD

theorem tendsto_gapFamilyShift_atTop : Tendsto gapFamilyShift atTop atTop := by
  have h :=
    (tendsto_natCast_atTop_atTop : Tendsto (fun K : ℕ => (K : ℝ)) atTop atTop).const_mul_atTop
      (show 0 < (100 : ℝ) / 31 by norm_num)
  apply h.congr
  intro K
  dsimp [gapFamilyShift]
  ring

theorem tendsto_gapFamilyCharge_atTop : Tendsto gapFamilyCharge atTop atTop := by
  exact tendsto_atTop_add_const_right atTop 1
    (tendsto_gapFamilyShift_atTop.const_mul_atTop (by norm_num : (0 : ℝ) < 12))

/-- Every real charge threshold is reached by all sufficiently large indices. -/
theorem eventually_gapFamilyShift_ge (A : ℝ) :
    ∀ᶠ K in atTop, A ≤ gapFamilyShift K :=
  tendsto_gapFamilyShift_atTop.eventually_ge_atTop A

/-- Eventual real-parameter estimates specialize to the paper's entire sequence. -/
theorem eventually_on_gapFamilyShift {P : ℝ → Prop} (h : ∀ᶠ a in atTop, P a) :
    ∀ᶠ K in atTop, P (gapFamilyShift K) :=
  tendsto_gapFamilyShift_atTop.eventually h

theorem tendsto_inv_gapFamilyShift_zero :
    Tendsto (fun K => (gapFamilyShift K)⁻¹) atTop (nhds 0) :=
  tendsto_inv_atTop_zero.comp tendsto_gapFamilyShift_atTop

theorem tendsto_fixedGap_ratio_zero (δ : ℝ) :
    Tendsto (fun K => δ / gapFamilyShift K) atTop (nhds 0) := by
  simpa [div_eq_mul_inv] using tendsto_inv_gapFamilyShift_zero.const_mul δ

theorem tendsto_proportionalGap_dimension_ratio (κ : ℝ) :
    Tendsto (fun K => (gapFamilyShift K + κ * gapFamilyShift K) /
      gapFamilyCharge K) atTop (nhds ((1 + κ) / 12)) := by
  have hlim : Tendsto (fun K => (1 + κ) / (12 + (gapFamilyShift K)⁻¹))
      atTop (nhds ((1 + κ) / 12)) := by
    have hnum : Tendsto (fun _ : ℕ => (1 + κ)) atTop (nhds (1 + κ)) :=
      tendsto_const_nhds
    have hden : Tendsto (fun K => 12 + (gapFamilyShift K)⁻¹) atTop (nhds 12) := by
      simpa using tendsto_inv_gapFamilyShift_zero.const_add 12
    exact hnum.div hden (by norm_num)
  apply hlim.congr'
  filter_upwards [eventually_ge_atTop (1 : ℕ)] with K hK
  have ha : gapFamilyShift K ≠ 0 := (gapFamilyShift_pos hK).ne'
  have hc : gapFamilyCharge K ≠ 0 :=
    ne_of_gt (lt_trans (by norm_num : (0 : ℝ) < 1) (gapFamilyCharge_gt_one hK))
  unfold gapFamilyCharge at hc ⊢
  field_simp

theorem proportionalGap_ratio_gt_threshold {κ : ℝ} (hκ : 0 < κ) :
    (1 : ℝ) / 12 < (1 + κ) / 12 := by
  linarith

/-- Classical choice extends an eventual supply of spectra by an irrelevant
finite prefix. No spectral condition is required on that prefix. -/
theorem exists_gapFamily_of_eventually_realizesGap (g : ℕ → ℝ)
    (h : ∀ᶠ K in atTop, ∃ s : Spectrum, RealizesGap K (g K) s) :
    ∃ K₀ : ℕ, 1 ≤ K₀ ∧ ∃ family : ℕ → Spectrum,
      ∀ K, K₀ ≤ K → RealizesGap K (g K) (family K) := by
  classical
  obtain ⟨N, hN⟩ := eventually_atTop.1 h
  have hex : ∀ K : ℕ, ∃ s : Spectrum, max N 1 ≤ K → RealizesGap K (g K) s := by
    intro K
    by_cases hK : max N 1 ≤ K
    · obtain ⟨s, hs⟩ := hN K ((le_max_left N 1).trans hK)
      exact ⟨s, fun _ => hs⟩
    · exact ⟨⟨∅, fun _ => 0⟩, fun hcontra => (hK hcontra).elim⟩
  choose family hfamily using hex
  exact ⟨max N 1, le_max_right N 1, family, hfamily⟩

/-- All quantifiers and the normalized-dimension limit in part (i) follow
from the exact eventual spectra at every sufficiently large integer index. -/
theorem proportionalGapFamilyExists_of_eventually_realizesGap
    (h : ∃ κ₀ : ℝ, 0 < κ₀ ∧ ∀ κ : ℝ, 0 < κ → κ < κ₀ →
      ∀ᶠ K in atTop, ∃ s : Spectrum, RealizesGap K (κ * gapFamilyShift K) s) :
    ProportionalGapFamilyExists := by
  obtain ⟨κ₀, hκ₀, h⟩ := h
  refine ⟨κ₀, hκ₀, ?_⟩
  intro κ hκ hκlt
  obtain ⟨K₀, hK₀, family, hf⟩ :=
    exists_gapFamily_of_eventually_realizesGap _ (h κ hκ hκlt)
  refine ⟨K₀, hK₀, family, hf, ?_, proportionalGap_ratio_gt_threshold hκ⟩
  apply (tendsto_proportionalGap_dimension_ratio κ).congr'
  filter_upwards [eventually_ge_atTop K₀] with K hK
  rw [(hf K hK).firstDimension_eq]

/-- The fixed shifted gap is eventually exactly `δ`, including at the
threshold `δ = 0`; its quotient by the diverging shift tends to zero. -/
theorem fixedGapFamilyExists_of_eventually_realizesGap
    (h : ∀ δ : ℝ, 0 ≤ δ →
      ∀ᶠ K in atTop, ∃ s : Spectrum, RealizesGap K δ s) :
    FixedGapFamilyExists := by
  intro δ hδ
  obtain ⟨K₀, hK₀, family, hf⟩ :=
    exists_gapFamily_of_eventually_realizesGap (fun _ => δ) (h δ hδ)
  refine ⟨K₀, hK₀, family, hf, ?_, ?_⟩
  · apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop K₀] with K hK
    exact (hf K hK).firstShiftedEnergy_eq.symm
  · apply (tendsto_fixedGap_ratio_zero δ).congr'
    filter_upwards [eventually_ge_atTop K₀] with K hK
    rw [(hf K hK).firstShiftedEnergy_eq]

end ConjectureD
