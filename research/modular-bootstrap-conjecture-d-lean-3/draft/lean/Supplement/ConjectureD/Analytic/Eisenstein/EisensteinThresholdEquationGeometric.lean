import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdDerivativeGeometric

/-!
# Cubically weighted exponential control of the threshold equation

Second spatial derivatives introduce a cubic frequency majorant. Its convergent
integer sum and explicit cusp estimate follow from the cubic geometric series.
-/

noncomputable section

namespace ConjectureD.Analytic

private theorem hasSum_cube_mul_geometric {r : ℝ} (hr : ‖r‖ < 1) :
    HasSum (fun n : ℕ => (n : ℝ)^3 * r^n)
      (r * (1 + 4 * r + r^2) / (1 - r)^4) := by
  have h := hasSum_pow_mul_geometric_of_norm_lt_one 3 hr
  norm_num [Finset.sum_range_succ, Nat.stirlingSecond] at h
  have hr' : r < 1 := lt_of_le_of_lt (le_abs_self r) (by simpa [Real.norm_eq_abs] using hr)
  have hd : 1 - r ≠ 0 := (sub_pos.mpr hr').ne'
  convert h using 1
  field_simp [hd]
  ring

/-- The exact cubic integer-frequency exponential sum; its zero term vanishes. -/
theorem hasSum_natAbs_cube_mul_exp_neg {A : ℝ} (hA : 0 < A) :
    HasSum (fun j : ℤ => (j.natAbs : ℝ)^3 * Real.exp (-A * (j.natAbs : ℝ)))
      (2 * Real.exp (-A) * (1 + 4 * Real.exp (-A) + Real.exp (-A)^2) /
        (1 - Real.exp (-A))^4) := by
  have hr : ‖Real.exp (-A)‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    exact Real.exp_lt_one_iff.mpr (neg_lt_zero.mpr hA)
  have hn : HasSum (fun n : ℕ => (n : ℝ)^3 * Real.exp (-A * (n : ℝ)))
      (Real.exp (-A) * (1 + 4 * Real.exp (-A) + Real.exp (-A)^2) /
        (1 - Real.exp (-A))^4) := by
    convert hasSum_cube_mul_geometric hr using 1
    ext n
    rw [← Real.exp_nat_mul]
    congr 2
    ring
  have hp : HasSum (fun n : ℕ => ((n : ℤ).natAbs : ℝ)^3 *
      Real.exp (-A * ((n : ℤ).natAbs : ℝ)))
      (Real.exp (-A) * (1 + 4 * Real.exp (-A) + Real.exp (-A)^2) /
        (1 - Real.exp (-A))^4) := by
    simpa using hn
  have hm : HasSum (fun n : ℕ => ((-(n : ℤ)).natAbs : ℝ)^3 *
      Real.exp (-A * ((-(n : ℤ)).natAbs : ℝ)))
      (Real.exp (-A) * (1 + 4 * Real.exp (-A) + Real.exp (-A)^2) /
        (1 - Real.exp (-A))^4) := by
    simpa using hn
  convert HasSum.of_nat_of_neg
      (f := fun j : ℤ => (j.natAbs : ℝ)^3 * Real.exp (-A * (j.natAbs : ℝ))) hp hm
      using 1
  simp only [Int.natAbs_zero, Nat.cast_zero, zero_pow (by decide : 3 ≠ 0),
    zero_mul, sub_zero]
  ring

/-- Genuine summability of the cubic majorant at every positive exponential rate. -/
theorem summable_natAbs_cube_mul_exp_neg {A : ℝ} (hA : 0 < A) :
    Summable (fun j : ℤ => (j.natAbs : ℝ)^3 * Real.exp (-A * (j.natAbs : ℝ))) :=
  (hasSum_natAbs_cube_mul_exp_neg hA).summable

/-- The cubic sum, with its ordinary convergence proved separately. -/
theorem tsum_natAbs_cube_mul_exp_neg {A : ℝ} (hA : 0 < A) :
    (∑' j : ℤ, (j.natAbs : ℝ)^3 * Real.exp (-A * (j.natAbs : ℝ))) =
      2 * Real.exp (-A) * (1 + 4 * Real.exp (-A) + Real.exp (-A)^2) /
        (1 - Real.exp (-A))^4 :=
  (hasSum_natAbs_cube_mul_exp_neg hA).tsum_eq

/-- A fixed explicit exponential estimate for the cubic integer-frequency sum. -/
theorem tsum_natAbs_cube_mul_exp_neg_le {A : ℝ} (hA : 1 ≤ A) :
    (∑' j : ℤ, (j.natAbs : ℝ)^3 * Real.exp (-A * (j.natAbs : ℝ))) ≤
      104 * Real.exp (-A) := by
  rw [tsum_natAbs_cube_mul_exp_neg (zero_lt_one.trans_le hA)]
  have hq : Real.exp (-A) ≤ 1 / 2 := by
    rw [Real.exp_neg, inv_eq_one_div,
      div_le_div_iff₀ (Real.exp_pos A) (by norm_num : (0 : ℝ) < 2)]
    nlinarith [Real.add_one_le_exp A]
  have hq0 : 0 ≤ Real.exp (-A) := (Real.exp_pos _).le
  have hq2 : Real.exp (-A)^2 ≤ 1 / 4 := by
    nlinarith [mul_nonneg hq0 (sub_nonneg.mpr hq)]
  have hd : (1 / 16 : ℝ) ≤ (1 - Real.exp (-A))^4 := by
    have h := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by linarith : (1 / 2 : ℝ) ≤ 1 - Real.exp (-A)) 4
    norm_num at h ⊢
    exact h
  have hb : 2 * Real.exp (-A) * (1 + 4 * Real.exp (-A) + Real.exp (-A)^2) ≤
      (13 / 2 : ℝ) * Real.exp (-A) := by
    have hc : 1 + 4 * Real.exp (-A) + Real.exp (-A)^2 ≤ 13 / 4 := by linarith
    nlinarith [mul_le_mul_of_nonneg_left hc (by positivity : 0 ≤ 2 * Real.exp (-A))]
  apply (div_le_iff₀ (by linarith : 0 < (1 - Real.exp (-A))^4)).mpr
  have hc := mul_le_mul_of_nonneg_left hd (by positivity : 0 ≤ 104 * Real.exp (-A))
  nlinarith

/-- The cubic majorant decays exponentially at cusp height at least one. -/
theorem tsum_natAbs_cube_mul_exp_neg_height_le {y : ℝ} (hy : 1 ≤ y) :
    (∑' j : ℤ, (j.natAbs : ℝ)^3 *
      Real.exp (-(2 * Real.pi * y) * (j.natAbs : ℝ))) ≤
      104 * Real.exp (-(2 * Real.pi * y)) := by
  apply tsum_natAbs_cube_mul_exp_neg_le
  nlinarith [Real.pi_gt_three]

end ConjectureD.Analytic
