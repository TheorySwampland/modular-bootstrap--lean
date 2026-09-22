import BTZEntropy.Analytic.SaddleEntropy
import BTZEntropy.Analytic.SaddleEntropyAlgebra
import BTZEntropy.Analytic.CoefficientRegularity

/-! Actual coefficient regularity and charge growth turn a uniform real-charge
count expansion into the exact quantified entropy remainder in the contract. -/

noncomputable section

open Set Filter

namespace BTZEntropy

universe u

/-- The charge threshold is common to all ratios in the chosen compact
interval; both positivity and the next-order log error hold at that threshold. -/
theorem saddleCount_log_bound_on_charge
    (φ : SmoothKernel) (reference : ℝ → ℝ → ℝ)
    (hexp : UniformSaddleCountExpansion φ reference)
    (P : ℕ) (L U : ℝ) (hL : 0 < L) (hLU : L ≤ U) :
    ∃ C > 0, ∃ K₀ : ℕ, 1 ≤ K₀ ∧ ∀ K, K₀ ≤ K → ∀ x ∈ Icc L U,
      0 < reference x (ConjectureD.gapFamilyCharge K) ∧
      |Real.log (reference x (ConjectureD.gapFamilyCharge K)) -
        entropyTruncation φ x (ConjectureD.gapFamilyCharge K) P| ≤
      C / ConjectureD.gapFamilyCharge K ^ (P + 1) := by
  obtain ⟨M, hM, hcoeff⟩ := exists_pos_bound_saddleCountCoefficient_range φ P (U := U) hL
  obtain ⟨D, hD, c₀, hc₀, hcount⟩ := hexp P L U hL hLU
  obtain ⟨K₁, hK₁⟩ := eventually_atTop.1
    (ConjectureD.tendsto_gapFamilyCharge_atTop.eventually_ge_atTop
      (max c₀ (max (2 * (P * M)) (4 * D))))
  have hpoly := logarithmPolynomialCoeffBound_nonneg P hM.le
  have hA : 0 ≤ (P : ℝ) * M := mul_nonneg (Nat.cast_nonneg P) hM.le
  refine ⟨4 * D + 2 * (P * M) ^ (P + 1) + logarithmPolynomialCoeffBound P M,
    by positivity, max 1 K₁, le_max_left _ _, ?_⟩
  intro K hK x hx
  have hKpos : 1 ≤ K := (le_max_left 1 K₁).trans hK
  have hcharge := hK₁ K ((le_max_right 1 K₁).trans hK)
  have hc : 1 < ConjectureD.gapFamilyCharge K := ConjectureD.gapFamilyCharge_gt_one hKpos
  have hc₀K : c₀ ≤ ConjectureD.gapFamilyCharge K := (le_max_left _ _).trans hcharge
  have hcMK : 2 * (P * M) ≤ ConjectureD.gapFamilyCharge K :=
    (le_max_left _ _).trans ((le_max_right _ _).trans hcharge)
  have hcDK : 4 * D ≤ ConjectureD.gapFamilyCharge K :=
    (le_max_right _ _).trans ((le_max_right _ _).trans hcharge)
  have hxpos : 0 < x := hL.trans_le hx.1
  have h := saddle_count_pos_and_normalized_log_error φ P hxpos hc.le hM.le
    (fun n _ hn => hcoeff n hn x hx) hcMK hcDK
    (hcount _ hc₀K x hx)
  refine ⟨h.1, ?_⟩
  rw [log_sub_entropyTruncation_eq_log_ratio_sub φ hxpos (zero_lt_one.trans hc) h.1 P]
  exact h.2

/-- Positivity is derived from the order-zero count expansion. -/
theorem uniformReferencePositive_of_saddleCountExpansion
    (φ : SmoothKernel) (reference : ℝ → ℝ → ℝ)
    (hexp : UniformSaddleCountExpansion φ reference) :
    UniformReferencePositive (fun K x => reference x (ConjectureD.gapFamilyCharge K)) := by
  intro L U hL hLU
  obtain ⟨C, hC, K₀, hK₀, h⟩ := saddleCount_log_bound_on_charge φ reference hexp 0 L U hL hLU
  exact ⟨K₀, hK₀, fun K hK x hx => (h K hK x hx).1⟩

/-- No selector or gap can enter the constants: the reference depends only
on the common charge and energy ratio. -/
theorem uniformRemainder_log_reference_of_saddleCountExpansion
    {ι : Type u} (B : ℝ) (selectors : Set ι)
    (φ : SmoothKernel) (reference : ℝ → ℝ → ℝ)
    (hexp : UniformSaddleCountExpansion φ reference) (P : ℕ) :
    UniformRemainder B selectors (P + 1) (fun _ K _ x =>
      Real.log (reference x (ConjectureD.gapFamilyCharge K)) -
        entropyTruncation φ x (ConjectureD.gapFamilyCharge K) P) := by
  intro L U hL hLU
  obtain ⟨C, hC, K₀, hK₀, h⟩ := saddleCount_log_bound_on_charge φ reference hexp P L U hL hLU
  exact ⟨C, hC, K₀, hK₀, fun _ _ K hK _ _ x hx => (h K hK x hx).2⟩

/-- Relative matching to an actual count expansion proves the complete
uniform entropy property with its preassigned coefficient sequence. -/
theorem uniformSmoothEntropyExpansion_of_saddleCountExpansion
    {ι : Type u} {B : ℝ} {selectors : Set ι}
    {family : ι → ℕ → ℝ → ConjectureD.Spectrum}
    (φ : SmoothKernel) (reference : ℝ → ℝ → ℝ)
    (hexp : UniformSaddleCountExpansion φ reference)
    (hmatch : ∀ q : ℕ, 1 ≤ q → UniformRemainder B selectors q
      (fun σ K δ x => smoothCount φ (ConjectureD.gapFamilyCharge K) (family σ K δ)
        (x * ConjectureD.gapFamilyCharge K) /
          reference x (ConjectureD.gapFamilyCharge K) - 1)) :
    UniformSmoothEntropyExpansion B selectors family φ := by
  apply uniformSmoothEntropyExpansion_of_relative_matching
    (reference := fun K x => reference x (ConjectureD.gapFamilyCharge K))
  · exact ⟨uniformReferencePositive_of_saddleCountExpansion φ reference hexp, hmatch⟩
  · exact uniformRemainder_log_reference_of_saddleCountExpansion B selectors φ reference hexp

end BTZEntropy
