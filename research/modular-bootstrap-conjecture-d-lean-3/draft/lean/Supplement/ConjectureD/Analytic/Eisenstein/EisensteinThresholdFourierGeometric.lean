import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Weighted geometric control of the threshold Fourier series

The integer-frequency majorant has an actual convergent sum. Its exact value
also gives an explicit exponential bound, uniformly above a positive height.
-/

noncomputable section

namespace ConjectureD.Analytic

/-- The weighted exponential series over integer frequencies converges to its
exact geometric-series value. The zero frequency contributes zero. -/
theorem hasSum_natAbs_mul_exp_neg {A : ℝ} (hA : 0 < A) :
    HasSum (fun j : ℤ => (j.natAbs : ℝ) * Real.exp (-A * (j.natAbs : ℝ)))
      (2 * Real.exp (-A) / (1 - Real.exp (-A)) ^ 2) := by
  have hr : ‖Real.exp (-A)‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    exact Real.exp_lt_one_iff.mpr (neg_lt_zero.mpr hA)
  have hn : HasSum (fun n : ℕ => (n : ℝ) * Real.exp (-A * (n : ℝ)))
      (Real.exp (-A) / (1 - Real.exp (-A)) ^ 2) := by
    convert hasSum_coe_mul_geometric_of_norm_lt_one hr using 1
    ext n
    rw [← Real.exp_nat_mul]
    congr 2
    ring
  have hp : HasSum (fun n : ℕ => ((n : ℤ).natAbs : ℝ) *
      Real.exp (-A * ((n : ℤ).natAbs : ℝ)))
      (Real.exp (-A) / (1 - Real.exp (-A)) ^ 2) := by
    simpa using hn
  have hm : HasSum (fun n : ℕ => ((-(n : ℤ)).natAbs : ℝ) *
      Real.exp (-A * ((-(n : ℤ)).natAbs : ℝ)))
      (Real.exp (-A) / (1 - Real.exp (-A)) ^ 2) := by
    simpa using hn
  convert HasSum.of_nat_of_neg
      (f := fun j : ℤ => (j.natAbs : ℝ) * Real.exp (-A * (j.natAbs : ℝ))) hp hm
      using 1
  simp only [Int.natAbs_zero, Nat.cast_zero, zero_mul, sub_zero]
  ring

/-- The actual integer-frequency geometric majorant is summable. -/
theorem summable_natAbs_mul_exp_neg {A : ℝ} (hA : 0 < A) :
    Summable (fun j : ℤ => (j.natAbs : ℝ) * Real.exp (-A * (j.natAbs : ℝ))) :=
  (hasSum_natAbs_mul_exp_neg hA).summable

/-- The sum of the geometric majorant, with convergence established separately. -/
theorem tsum_natAbs_mul_exp_neg {A : ℝ} (hA : 0 < A) :
    (∑' j : ℤ, (j.natAbs : ℝ) * Real.exp (-A * (j.natAbs : ℝ))) =
      2 * Real.exp (-A) / (1 - Real.exp (-A)) ^ 2 :=
  (hasSum_natAbs_mul_exp_neg hA).tsum_eq

/-- An explicit exponentially small bound on the full integer-frequency sum. -/
theorem tsum_natAbs_mul_exp_neg_le {A : ℝ} (hA : 1 ≤ A) :
    (∑' j : ℤ, (j.natAbs : ℝ) * Real.exp (-A * (j.natAbs : ℝ))) ≤
      8 * Real.exp (-A) := by
  rw [tsum_natAbs_mul_exp_neg (lt_of_lt_of_le zero_lt_one hA)]
  have hq : Real.exp (-A) ≤ 1 / 2 := by
    rw [Real.exp_neg, inv_eq_one_div, div_le_div_iff₀ (Real.exp_pos A) (by norm_num : (0 : ℝ) < 2)]
    nlinarith [Real.add_one_le_exp A]
  have hd : (1 / 4 : ℝ) ≤ (1 - Real.exp (-A)) ^ 2 := by
    nlinarith [sq_nonneg (Real.exp (-A) - 1 / 2)]
  apply (div_le_iff₀ (by linarith : 0 < (1 - Real.exp (-A)) ^ 2)).2
  nlinarith [mul_le_mul_of_nonneg_left hd (by positivity : 0 ≤ 8 * Real.exp (-A))]

/-- At cusp height at least one the majorant has the expected exponential decay. -/
theorem tsum_natAbs_mul_exp_neg_height_le {y : ℝ} (hy : 1 ≤ y) :
    (∑' j : ℤ, (j.natAbs : ℝ) *
      Real.exp (-(2 * Real.pi * y) * (j.natAbs : ℝ))) ≤
      8 * Real.exp (-(2 * Real.pi * y)) := by
  apply tsum_natAbs_mul_exp_neg_le
  nlinarith [Real.pi_gt_three]

end ConjectureD.Analytic
