import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdEquationCoefficient
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdEquationBound

/-!
# Second height derivative bounds and the exact mode equation

The Bessel coefficient equation cancels the horizontal frequency square. Its
remaining term is a scalar multiple of the already summable original series.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex

theorem complex_int_sq_eq_natAbs_sq (j : ℤ) : (j : ℂ) ^ 2 = (j.natAbs : ℂ) ^ 2 := by
  cases j with
  | ofNat n => simp
  | negSucc n => simp only [Int.cast_negSucc, Int.natAbs_negSucc, Nat.cast_succ]; ring

/-- Each actual mode satisfies the threshold equation with its exact scalar potential. -/
theorem eisensteinThreshold_second_coefficients (y : ℝ) (j : ℤ) :
    eisensteinThresholdDxxCoefficient y j + eisensteinThresholdDyyCoefficient y j =
      -(1 / (4 * (y : ℂ) ^ 2)) * eisensteinThresholdCoefficient y j := by
  unfold eisensteinThresholdDxxCoefficient eisensteinThresholdDyyCoefficient
  push_cast
  simp only [mul_pow, complex_int_sq_eq_natAbs_sq]
  ring

theorem norm_eisensteinThresholdDyyCoefficient_le {y : ℝ} (hy : 0 < y) (j : ℤ) :
    ‖eisensteinThresholdDyyCoefficient y j‖ ≤
      ‖eisensteinThresholdDxxCoefficient y j‖ +
        (1 / (4 * y ^ 2)) * ‖eisensteinThresholdCoefficient y j‖ := by
  have heq : eisensteinThresholdDyyCoefficient y j =
      -eisensteinThresholdDxxCoefficient y j -
        (1 / (4 * (y : ℂ) ^ 2)) * eisensteinThresholdCoefficient y j := by
    linear_combination eisensteinThreshold_second_coefficients y j
  rw [heq]
  refine (norm_sub_le _ _).trans_eq ?_
  simp only [norm_neg, norm_mul, norm_div, norm_one, norm_ofNat, norm_pow,
    Complex.norm_real, Real.norm_of_nonneg hy.le]

/-- A summable positive-height majorant for the actual second height derivative. -/
def eisensteinThresholdDyyMajorant (Y : ℝ) (j : ℤ) : ℝ :=
  16 * Real.pi ^ 2 * (j.natAbs : ℝ) ^ 3 * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) +
    (1 / (4 * Y ^ 2)) *
      (4 * (j.natAbs : ℝ) * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))))

theorem norm_eisensteinThresholdDyyCoefficient_le_of_le {Y y : ℝ}
    (hY : 0 < Y) (hYy : Y ≤ y) (j : ℤ) :
    ‖eisensteinThresholdDyyCoefficient y j‖ ≤ eisensteinThresholdDyyMajorant Y j := by
  have hy : 0 < y := hY.trans_le hYy
  have hr : (1 : ℝ) / (4 * y ^ 2) ≤ 1 / (4 * Y ^ 2) := by gcongr
  apply (norm_eisensteinThresholdDyyCoefficient_le hy j).trans
  exact add_le_add (norm_eisensteinThresholdDxxCoefficient_le_of_le hY hYy j)
    (mul_le_mul hr (norm_eisensteinThresholdCoefficient_le_of_le hY hYy j)
      (norm_nonneg _) (by positivity))

theorem summable_eisensteinThresholdDyyMajorant {Y : ℝ} (hY : 0 < Y) :
    Summable (eisensteinThresholdDyyMajorant Y) :=
  (summable_eisensteinThresholdDxxMajorant hY).add
    ((summable_eisensteinThresholdMajorant hY).mul_left (1 / (4 * Y ^ 2)))

theorem summable_eisensteinThresholdDyyCoefficient {y : ℝ} (hy : 0 < y) :
    Summable (eisensteinThresholdDyyCoefficient y) :=
  (summable_eisensteinThresholdDyyMajorant hy).of_norm_bounded
    (norm_eisensteinThresholdDyyCoefficient_le_of_le hy le_rfl)

theorem summable_norm_eisensteinThresholdDyyCoefficient {y : ℝ} (hy : 0 < y) :
    Summable (fun j : ℤ => ‖eisensteinThresholdDyyCoefficient y j‖) :=
  (summable_eisensteinThresholdDyyCoefficient hy).norm

/-- An explicit second height derivative cusp bound, after removing the constant mode. -/
theorem tsum_norm_eisensteinThresholdDyyCoefficient_le {y : ℝ} (hy : 1 ≤ y) :
    (∑' j : ℤ, ‖eisensteinThresholdDyyCoefficient y j‖) ≤
      (1664 * Real.pi ^ 2 + 8) * Real.exp (-(2 * Real.pi * y)) := by
  have hy0 : 0 < y := zero_lt_one.trans_le hy
  have hsx := summable_norm_eisensteinThresholdDxxCoefficient hy0
  have hsa := summable_norm_eisensteinThresholdCoefficient hy0
  have hr : (1 : ℝ) / (4 * y ^ 2) ≤ 1 / 4 := by
    apply (div_le_iff₀ (by positivity : 0 < 4 * y ^ 2)).mpr
    nlinarith [sq_nonneg (y - 1)]
  calc
    _ ≤ ∑' j : ℤ, (‖eisensteinThresholdDxxCoefficient y j‖ +
        (1 / (4 * y ^ 2)) * ‖eisensteinThresholdCoefficient y j‖) :=
      (summable_norm_eisensteinThresholdDyyCoefficient hy0).tsum_le_tsum
        (norm_eisensteinThresholdDyyCoefficient_le hy0)
        (hsx.add (hsa.mul_left _))
    _ = (∑' j : ℤ, ‖eisensteinThresholdDxxCoefficient y j‖) +
        (1 / (4 * y ^ 2)) * (∑' j : ℤ, ‖eisensteinThresholdCoefficient y j‖) := by
      rw [hsx.tsum_add (hsa.mul_left _), tsum_mul_left]
    _ ≤ 1664 * Real.pi ^ 2 * Real.exp (-(2 * Real.pi * y)) +
        (1 / 4) * (32 * Real.exp (-(2 * Real.pi * y))) :=
      add_le_add (tsum_norm_eisensteinThresholdDxxCoefficient_le hy)
        (mul_le_mul hr (tsum_norm_eisensteinThresholdCoefficient_le hy)
          (tsum_nonneg fun _ => norm_nonneg _) (by norm_num))
    _ = _ := by ring

end ConjectureD.Analytic
