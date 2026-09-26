import Supplement.ConjectureD.Analytic.Bessel.BesselDerivative
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdFourierBound

/-!
# Real bounds for vertical threshold derivatives

The two factors produced by differentiating the actual nonconstant threshold
coefficient have exponential bounds uniform over the half-line `y ≥ Y > 0`.
-/

namespace ConjectureD.Analytic

open Real

/-- Uniform exponential bound for the derivative of the square-root prefactor. -/
theorem inv_two_sqrt_mul_besselK0_le_exp {Y y n : ℝ}
    (hY : 0 < Y) (hyY : Y ≤ y) (hn : 1 ≤ n) :
    (1 / (2 * Real.sqrt y)) * besselK0 (2 * Real.pi * y * n) ≤
      (1 / (2 * Y)) * Real.exp (-(2 * Real.pi * Y * n)) := by
  have hy : 0 < y := lt_of_lt_of_le hY hyY
  have hsy : 0 < Real.sqrt y := Real.sqrt_pos.2 hy
  have hysq : Real.sqrt y * Real.sqrt y = y := Real.mul_self_sqrt hy.le
  have hk := sqrt_mul_besselK0_le_exp hy hn
  have hexp : Real.exp (-(2 * Real.pi * y * n)) ≤
      Real.exp (-(2 * Real.pi * Y * n)) := by
    apply Real.exp_le_exp.mpr
    have hn0 : 0 ≤ n := le_trans zero_le_one hn
    have h := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left hyY (show 0 ≤ 2 * Real.pi by positivity)) hn0
    linarith
  have hid : (1 / (2 * Real.sqrt y)) * besselK0 (2 * Real.pi * y * n) =
      (1 / (2 * y)) * (Real.sqrt y * besselK0 (2 * Real.pi * y * n)) := by
    field_simp
    nlinarith [congrArg (fun z : ℝ => z * besselK0 (2 * Real.pi * y * n)) hysq]
  rw [hid]
  calc
    (1 / (2 * y)) * (Real.sqrt y * besselK0 (2 * Real.pi * y * n)) ≤
        (1 / (2 * y)) * Real.exp (-(2 * Real.pi * y * n)) :=
      mul_le_mul_of_nonneg_left hk (by positivity)
    _ ≤ (1 / (2 * Y)) * Real.exp (-(2 * Real.pi * Y * n)) := by
      apply mul_le_mul
      · exact one_div_le_one_div_of_le (by positivity) (by linarith)
      · exact hexp
      · exact (Real.exp_pos _).le
      · positivity

/-- Uniform exponential bound for the Bessel derivative factor. -/
theorem sqrt_mul_norm_deriv_besselK0_le_exp {Y y n : ℝ}
    (hY : 0 < Y) (hyY : Y ≤ y) (hn : 1 ≤ n) :
    Real.sqrt y * ‖deriv besselK0 (2 * Real.pi * y * n)‖ ≤
      Real.sqrt Real.pi * (1 + 1 / (Real.pi * Y)) *
        Real.exp (-(2 * Real.pi * Y * n)) := by
  have hy : 0 < y := lt_of_lt_of_le hY hyY
  have hn0 : 0 < n := lt_of_lt_of_le zero_lt_one hn
  have ht : 0 < 2 * Real.pi * y * n := by positivity
  have hny : y ≤ y * n := by nlinarith
  have hty : y ≤ 2 * Real.pi * y * n := by
    have hpi : 1 ≤ 2 * Real.pi := by linarith [Real.pi_gt_three]
    have h := mul_le_mul_of_nonneg_right hpi (show 0 ≤ y * n by positivity)
    nlinarith
  have hratio : 2 / (2 * Real.pi * y * n) ≤ 1 / (Real.pi * Y) := by
    apply (div_le_div_iff₀ ht (by positivity : 0 < Real.pi * Y)).2
    have h := mul_le_mul_of_nonneg_left (le_trans hyY hny)
      (show 0 ≤ 2 * Real.pi by positivity)
    nlinarith
  have hexp : Real.exp (-(2 * Real.pi * y * n)) ≤
      Real.exp (-(2 * Real.pi * Y * n)) := by
    apply Real.exp_le_exp.mpr
    have h := mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left hyY (show 0 ≤ 2 * Real.pi by positivity)) hn0.le
    linarith
  calc
    Real.sqrt y * ‖deriv besselK0 (2 * Real.pi * y * n)‖ ≤
        Real.sqrt (2 * Real.pi * y * n) * ‖deriv besselK0 (2 * Real.pi * y * n)‖ :=
      mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt hty) (norm_nonneg _)
    _ ≤ Real.sqrt (2 * Real.pi * y * n) *
        (Real.sqrt Real.pi * (1 + 2 / (2 * Real.pi * y * n)) *
          (Real.exp (-(2 * Real.pi * y * n)) / Real.sqrt (2 * Real.pi * y * n))) :=
      mul_le_mul_of_nonneg_left (norm_deriv_besselK0_le ht) (Real.sqrt_nonneg _)
    _ = Real.sqrt Real.pi * (1 + 2 / (2 * Real.pi * y * n)) *
        Real.exp (-(2 * Real.pi * y * n)) := by
      have hs : Real.sqrt (2 * Real.pi * y * n) ≠ 0 :=
        ne_of_gt (Real.sqrt_pos.2 ht)
      field_simp
    _ ≤ Real.sqrt Real.pi * (1 + 1 / (Real.pi * Y)) *
        Real.exp (-(2 * Real.pi * Y * n)) := by
      apply mul_le_mul
      · exact mul_le_mul_of_nonneg_left (by linarith [hratio]) (Real.sqrt_nonneg _)
      · exact hexp
      · exact (Real.exp_pos _).le
      · positivity

end ConjectureD.Analytic
