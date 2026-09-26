import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdFourierGeometric

/-!
# Quadratically weighted threshold Fourier majorant

The horizontal derivative adds an integer-frequency factor. This module proves
ordinary convergence of its resulting quadratic exponential majorant and an
explicit cusp bound, using the exact square-weighted geometric sum.
-/

noncomputable section

namespace ConjectureD.Analytic

/-- The exact sum of the quadratically weighted exponential majorant over all
integer frequencies. The zero frequency contributes zero. -/
theorem hasSum_natAbs_sq_mul_exp_neg {A : ℝ} (hA : 0 < A) :
    HasSum (fun j : ℤ => (j.natAbs : ℝ) ^ 2 * Real.exp (-A * (j.natAbs : ℝ)))
      (2 * Real.exp (-A) * (1 + Real.exp (-A)) / (1 - Real.exp (-A)) ^ 3) := by
  have hr : ‖Real.exp (-A)‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    exact Real.exp_lt_one_iff.mpr (neg_lt_zero.mpr hA)
  have hn : HasSum (fun n : ℕ => (n : ℝ) ^ 2 * Real.exp (-A * (n : ℝ)))
      (Real.exp (-A) * (1 + Real.exp (-A)) / (1 - Real.exp (-A)) ^ 3) := by
    convert hasSum_sq_mul_geometric_of_norm_lt_one hr using 1
    ext n
    rw [← Real.exp_nat_mul]
    congr 2
    ring
  have hp : HasSum (fun n : ℕ => ((n : ℤ).natAbs : ℝ) ^ 2 *
      Real.exp (-A * ((n : ℤ).natAbs : ℝ)))
      (Real.exp (-A) * (1 + Real.exp (-A)) / (1 - Real.exp (-A)) ^ 3) := by
    simpa using hn
  have hm : HasSum (fun n : ℕ => ((-(n : ℤ)).natAbs : ℝ) ^ 2 *
      Real.exp (-A * ((-(n : ℤ)).natAbs : ℝ)))
      (Real.exp (-A) * (1 + Real.exp (-A)) / (1 - Real.exp (-A)) ^ 3) := by
    simpa using hn
  convert HasSum.of_nat_of_neg
      (f := fun j : ℤ => (j.natAbs : ℝ) ^ 2 * Real.exp (-A * (j.natAbs : ℝ))) hp hm
      using 1
  simp only [Int.natAbs_zero, Nat.cast_zero, zero_pow (by decide : 2 ≠ 0),
    zero_mul, sub_zero]
  ring

/-- The quadratic integer-frequency majorant is genuinely summable. -/
theorem summable_natAbs_sq_mul_exp_neg {A : ℝ} (hA : 0 < A) :
    Summable (fun j : ℤ => (j.natAbs : ℝ) ^ 2 * Real.exp (-A * (j.natAbs : ℝ))) :=
  (hasSum_natAbs_sq_mul_exp_neg hA).summable

/-- The quadratic geometric sum, after establishing convergence. -/
theorem tsum_natAbs_sq_mul_exp_neg {A : ℝ} (hA : 0 < A) :
    (∑' j : ℤ, (j.natAbs : ℝ) ^ 2 * Real.exp (-A * (j.natAbs : ℝ))) =
      2 * Real.exp (-A) * (1 + Real.exp (-A)) / (1 - Real.exp (-A)) ^ 3 :=
  (hasSum_natAbs_sq_mul_exp_neg hA).tsum_eq

/-- An explicit exponential bound on the quadratic integer-frequency sum. -/
theorem tsum_natAbs_sq_mul_exp_neg_le {A : ℝ} (hA : 1 ≤ A) :
    (∑' j : ℤ, (j.natAbs : ℝ) ^ 2 * Real.exp (-A * (j.natAbs : ℝ))) ≤
      24 * Real.exp (-A) := by
  rw [tsum_natAbs_sq_mul_exp_neg (lt_of_lt_of_le zero_lt_one hA)]
  have hq : Real.exp (-A) ≤ 1 / 2 := by
    rw [Real.exp_neg, inv_eq_one_div,
      div_le_div_iff₀ (Real.exp_pos A) (by norm_num : (0 : ℝ) < 2)]
    nlinarith [Real.add_one_le_exp A]
  have hd : (1 / 8 : ℝ) ≤ (1 - Real.exp (-A)) ^ 3 := by
    have h := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by linarith : (1 / 2 : ℝ) ≤ 1 - Real.exp (-A)) 3
    norm_num at h ⊢
    exact h
  apply (div_le_iff₀ (by linarith : 0 < (1 - Real.exp (-A)) ^ 3)).2
  have hb : 2 * Real.exp (-A) * (1 + Real.exp (-A)) ≤ 3 * Real.exp (-A) := by
    nlinarith [Real.exp_pos (-A)]
  have hc := mul_le_mul_of_nonneg_left hd (by positivity : 0 ≤ 24 * Real.exp (-A))
  nlinarith

/-- At height at least one, the differentiated majorant decays exponentially. -/
theorem tsum_natAbs_sq_mul_exp_neg_height_le {y : ℝ} (hy : 1 ≤ y) :
    (∑' j : ℤ, (j.natAbs : ℝ) ^ 2 *
      Real.exp (-(2 * Real.pi * y) * (j.natAbs : ℝ))) ≤
      24 * Real.exp (-(2 * Real.pi * y)) := by
  apply tsum_natAbs_sq_mul_exp_neg_le
  nlinarith [Real.pi_gt_three]

end ConjectureD.Analytic
