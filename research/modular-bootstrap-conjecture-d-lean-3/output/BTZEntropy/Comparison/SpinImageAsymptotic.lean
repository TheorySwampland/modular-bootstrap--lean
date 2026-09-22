import BTZEntropy.Comparison.SpinImageBound
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# Uniform suppression of the noncentral spin image

The actual sum of nonzero modular images is exponentially suppressed relative
to the central exponential. The bound is uniform for every `0 < y ≤ Y`, and
therefore smaller than every prescribed inverse power of `a`.
-/

noncomputable section

open Filter
open scoped Topology

namespace BTZEntropy

/-- One explicit constant for the full positive interval up to `Y`. -/
def spinImageUniformConstant (Y : ℝ) : ℝ :=
  8 * Real.pi * Real.sqrt Y * (Y + 1) * Real.exp (2 * Real.pi) *
    ∑' n : ℤ, 1 / (n : ℝ) ^ 2

theorem spinImageUniformConstant_nonneg {Y : ℝ} (hY : 0 < Y) :
    0 ≤ spinImageUniformConstant Y := by
  unfold spinImageUniformConstant
  apply mul_nonneg (by positivity)
  exact tsum_nonneg fun _ => by positivity

/-- This estimate is of the actual convergent image tail, uniformly up to `Y`. -/
theorem norm_tsum_spinImageTail_normalized_le {a y Y : ℝ}
    (ha : 2 ≤ a) (hy : 0 < y) (hyY : y ≤ Y) :
    ‖∑' n : ℤ, spinImageTail a y n‖ * Real.exp (-(2 * Real.pi * a / y)) ≤
      spinImageUniformConstant Y * a * Real.exp (-spinImageDecayRate Y * a) := by
  have ha0 : 0 ≤ a := by linarith
  have hY : 0 < Y := hy.trans_le hyY
  have hsum : 0 ≤ ∑' n : ℤ, 1 / (n : ℝ) ^ 2 := tsum_nonneg fun _ => by positivity
  have hlinear : a * y + 1 ≤ a * (Y + 1) := by
    nlinarith [mul_le_mul_of_nonneg_left hyY ha0]
  have hrate : -spinImageDecayRate y * a ≤ -spinImageDecayRate Y * a := by
    exact mul_le_mul_of_nonneg_right (neg_le_neg (spinImageDecayRate_antitone hy hyY)) ha0
  calc
    _ ≤ (spinImageBoundConstant a y * ∑' n : ℤ, 1 / (n : ℝ) ^ 2) *
        Real.exp (-(2 * Real.pi * a / y)) :=
      mul_le_mul_of_nonneg_right (norm_tsum_spinImageTail_le ha hy) (Real.exp_nonneg _)
    _ = ((8 * Real.pi * Real.sqrt y * (a * y + 1) * Real.exp (2 * Real.pi)) *
        Real.exp (-spinImageDecayRate y * a)) * ∑' n : ℤ, 1 / (n : ℝ) ^ 2 := by
      rw [mul_right_comm, spinImageBoundConstant_normalized a hy]
    _ ≤ ((8 * Real.pi * Real.sqrt Y * (a * (Y + 1)) * Real.exp (2 * Real.pi)) *
        Real.exp (-spinImageDecayRate Y * a)) * ∑' n : ℤ, 1 / (n : ℝ) ^ 2 := by
      apply mul_le_mul_of_nonneg_right _ hsum
      apply mul_le_mul _ (Real.exp_le_exp.mpr hrate) (Real.exp_nonneg _) (by positivity)
      exact mul_le_mul_of_nonneg_right
        (mul_le_mul (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hyY) (by positivity))
          hlinear (by positivity) (by positivity)) (Real.exp_nonneg _)
    _ = _ := by unfold spinImageUniformConstant; ring

/-- Every inverse-power accuracy has one threshold valid for all `0 < y ≤ Y`. -/
theorem eventually_norm_tsum_spinImageTail_normalized_le_inv_pow
    {Y : ℝ} (hY : 0 < Y) (P : ℕ) :
    ∀ᶠ a : ℝ in atTop, ∀ y : ℝ, 0 < y → y ≤ Y →
      ‖∑' n : ℤ, spinImageTail a y n‖ * Real.exp (-(2 * Real.pi * a / y)) ≤
        1 / a ^ P := by
  have hlim : Tendsto
      (fun a : ℝ => spinImageUniformConstant Y *
        (a ^ (P + 1) * Real.exp (-spinImageDecayRate Y * a))) atTop (𝓝 0) := by
    simpa only [Real.rpow_natCast, mul_zero] using
      (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero
        (P + 1 : ℕ) (spinImageDecayRate Y) (spinImageDecayRate_pos hY)).const_mul
        (spinImageUniformConstant Y)
  filter_upwards [eventually_ge_atTop (2 : ℝ), hlim.eventually_le_const zero_lt_one] with a ha hsmall
  intro y hy hyY
  have ha0 : 0 < a := by linarith
  have hb : spinImageUniformConstant Y * a * Real.exp (-spinImageDecayRate Y * a) ≤
      1 / a ^ P := by
    apply (le_div_iff₀ (pow_pos ha0 P)).mpr
    calc
      _ = spinImageUniformConstant Y *
          (a ^ (P + 1) * Real.exp (-spinImageDecayRate Y * a)) := by rw [pow_succ]; ring
      _ ≤ 1 := hsmall
  exact (norm_tsum_spinImageTail_normalized_le ha hy hyY).trans hb

end BTZEntropy
