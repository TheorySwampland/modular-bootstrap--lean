import BTZEntropy.Analytic.SaddleEntropyUniform

/-! Transfer comparison errors normalized by the explicit Gaussian saddle
scale to errors relative to the actual reference count. -/

noncomputable section

open Set Filter

namespace BTZEntropy

universe u

theorem relative_error_le_of_scale {N R S : ℝ} (hS : 0 < S)
    (hclose : |R / S - 1| ≤ 1 / 2) :
    |N / R - 1| ≤ 2 * |(N - R) / S| := by
  have hr : 1 / 2 ≤ R / S := by have := (abs_le.mp hclose).1; linarith
  have hR : 0 < R := (div_pos_iff_of_pos_right hS).mp (by linarith)
  have hRS : S ≤ 2 * R := by
    have := (le_div_iff₀ hS).mp hr
    linarith
  have hid : N / R - 1 = (N - R) / R := by field_simp
  rw [hid, abs_div, abs_of_pos hR, abs_div, abs_of_pos hS]
  apply (div_le_iff₀ hR).2
  have hcancel : |N - R| / S * S = |N - R| := div_mul_cancel₀ _ hS.ne'
  have hmul := mul_le_mul_of_nonneg_left hRS
    (div_nonneg (abs_nonneg (N - R)) hS.le)
  calc
    _ = |N - R| / S * S := hcancel.symm
    _ ≤ |N - R| / S * (2 * R) := hmul
    _ = _ := by ring

theorem saddleCount_eventually_close_to_scale
    (φ : SmoothKernel) (reference : ℝ → ℝ → ℝ)
    (hexp : UniformSaddleCountExpansion φ reference)
    (L U : ℝ) (hL : 0 < L) (hLU : L ≤ U) :
    ∃ K₀ : ℕ, 1 ≤ K₀ ∧ ∀ K, K₀ ≤ K → ∀ x ∈ Icc L U,
      |reference x (ConjectureD.gapFamilyCharge K) /
          saddleCountScale φ x (ConjectureD.gapFamilyCharge K) - 1| ≤ 1 / 2 := by
  obtain ⟨D, hD, c₀, hc₀, h⟩ := hexp 0 L U hL hLU
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (ConjectureD.tendsto_gapFamilyCharge_atTop.eventually_ge_atTop (max c₀ (2 * D)))
  refine ⟨max 1 N, le_max_left _ _, ?_⟩
  intro K hK x hx
  have hc := hN K ((le_max_right _ _).trans hK)
  have hcpos : 0 < ConjectureD.gapFamilyCharge K :=
    lt_of_lt_of_le zero_lt_one (hc₀.trans ((le_max_left _ _).trans hc))
  have he := h _ ((le_max_left _ _).trans hc) x hx
  simp only [countCorrectionPolynomial, Finset.range_zero, Finset.sum_empty,
    Polynomial.eval_zero, add_zero, zero_add, pow_one] at he
  refine he.trans ((div_le_iff₀ hcpos).2 ?_)
  have := (le_max_right c₀ (2 * D)).trans hc
  linarith

theorem uniformRelativeMatching_of_saddleScale_error
    {ι : Type u} {B : ℝ} {selectors : Set ι}
    {family : ι → ℕ → ℝ → ConjectureD.Spectrum}
    (φ : SmoothKernel) (reference : ℝ → ℝ → ℝ)
    (hexp : UniformSaddleCountExpansion φ reference)
    (herr : ∀ q : ℕ, 1 ≤ q → UniformRemainder B selectors q
      (fun σ K δ x =>
        (smoothCount φ (ConjectureD.gapFamilyCharge K) (family σ K δ)
          (x * ConjectureD.gapFamilyCharge K) - reference x (ConjectureD.gapFamilyCharge K)) /
            saddleCountScale φ x (ConjectureD.gapFamilyCharge K))) :
    UniformRelativeMatching B selectors family φ
      (fun K x => reference x (ConjectureD.gapFamilyCharge K)) := by
  refine ⟨uniformReferencePositive_of_saddleCountExpansion φ reference hexp, ?_⟩
  intro q hq L U hL hLU
  obtain ⟨C, hC, N, hN, he⟩ := herr q hq L U hL hLU
  obtain ⟨M, hM, hm⟩ := saddleCount_eventually_close_to_scale φ reference hexp L U hL hLU
  refine ⟨2 * C, mul_pos (by norm_num) hC, max N M,
    hN.trans (le_max_left _ _), ?_⟩
  intro σ hσ K hK δ hδ x hx
  have hKN : N ≤ K := (le_max_left _ _).trans hK
  have hKM : M ≤ K := (le_max_right _ _).trans hK
  have hc : 0 < ConjectureD.gapFamilyCharge K :=
    zero_lt_one.trans (ConjectureD.gapFamilyCharge_gt_one (hN.trans hKN))
  have hS := saddleCountScale_pos φ (hL.trans_le hx.1) hc
  calc
    _ ≤ 2 * |(smoothCount φ (ConjectureD.gapFamilyCharge K) (family σ K δ)
          (x * ConjectureD.gapFamilyCharge K) - reference x (ConjectureD.gapFamilyCharge K)) /
            saddleCountScale φ x (ConjectureD.gapFamilyCharge K)| :=
      relative_error_le_of_scale hS (hm K hKM x hx)
    _ ≤ 2 * (C / ConjectureD.gapFamilyCharge K ^ q) :=
      mul_le_mul_of_nonneg_left (he σ hσ K hKN δ hδ x hx) (by norm_num)
    _ = (2 * C) / ConjectureD.gapFamilyCharge K ^ q := by ring

end BTZEntropy
