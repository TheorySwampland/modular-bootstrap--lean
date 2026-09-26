import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdFourierBound
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdDerivativeGeometric

/-!
# Uniform bounds for the horizontal threshold derivative coefficients

Differentiating the Fourier character multiplies the actual coefficient by its
integer frequency. The resulting quadratic exponential majorant is summable
uniformly above every positive height and exponentially small in the cusp.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex
open scoped Real

/-- The horizontal derivative coefficient of the actual nonconstant threshold series. -/
def eisensteinThresholdDxCoefficient (y : ℝ) (j : ℤ) : ℂ :=
  (2 * Real.pi * Complex.I * (j : ℂ)) * eisensteinThresholdCoefficient y j

@[simp] theorem eisensteinThresholdDxCoefficient_zero (y : ℝ) :
    eisensteinThresholdDxCoefficient y 0 = 0 := by
  simp [eisensteinThresholdDxCoefficient]

/-- The derivative introduces precisely one additional absolute integer frequency. -/
theorem norm_eisensteinThresholdDxCoefficient_le {y : ℝ} (hy : 0 < y) (j : ℤ) :
    ‖eisensteinThresholdDxCoefficient y j‖ ≤
      8 * Real.pi * (j.natAbs : ℝ)^2 * Real.exp (-(2 * Real.pi * y * (j.natAbs : ℝ))) := by
  have hfactor : ‖2 * (Real.pi : ℂ) * Complex.I * (j : ℂ)‖ =
      2 * Real.pi * (j.natAbs : ℝ) := by
    rw [norm_mul, norm_mul, norm_mul, Complex.norm_two, Complex.norm_real,
      Real.norm_eq_abs, abs_of_pos Real.pi_pos, Complex.norm_I, Complex.norm_intCast, mul_one]
    rw [Nat.cast_natAbs, Int.cast_abs]
  rw [eisensteinThresholdDxCoefficient, norm_mul, hfactor]
  calc
    _ ≤ (2 * Real.pi * (j.natAbs : ℝ)) *
        (4 * (j.natAbs : ℝ) * Real.exp (-(2 * Real.pi * y * (j.natAbs : ℝ)))) :=
      mul_le_mul_of_nonneg_left (norm_eisensteinThresholdCoefficient_le hy j) (by positivity)
    _ = _ := by ring

/-- The derivative majorant is uniform over all heights above a fixed positive floor. -/
theorem norm_eisensteinThresholdDxCoefficient_le_of_le {Y y : ℝ}
    (hY : 0 < Y) (hYy : Y ≤ y) (j : ℤ) :
    ‖eisensteinThresholdDxCoefficient y j‖ ≤
      8 * Real.pi * (j.natAbs : ℝ)^2 * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) := by
  apply (norm_eisensteinThresholdDxCoefficient_le (hY.trans_le hYy) j).trans
  gcongr

/-- The horizontal derivative majorant is summable at every positive reference height. -/
theorem summable_eisensteinThresholdDxMajorant {Y : ℝ} (hY : 0 < Y) :
    Summable (fun j : ℤ => 8 * Real.pi * (j.natAbs : ℝ)^2 *
      Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))) := by
  simpa only [mul_assoc, neg_mul] using
    (summable_natAbs_sq_mul_exp_neg (A := 2 * Real.pi * Y) (by positivity)).mul_left
      (8 * Real.pi)

/-- Absolute convergence of the actual horizontal derivative coefficients. -/
theorem summable_eisensteinThresholdDxCoefficient {y : ℝ} (hy : 0 < y) :
    Summable (eisensteinThresholdDxCoefficient y) :=
  (summable_eisensteinThresholdDxMajorant hy).of_norm_bounded
    (norm_eisensteinThresholdDxCoefficient_le hy)

theorem summable_norm_eisensteinThresholdDxCoefficient {y : ℝ} (hy : 0 < y) :
    Summable (fun j : ℤ => ‖eisensteinThresholdDxCoefficient y j‖) :=
  (summable_eisensteinThresholdDxCoefficient hy).norm

/-- One summable bound controls the derivative coefficients above any positive height. -/
theorem eisensteinThresholdDxCoefficient_uniform_majorant {Y : ℝ} (hY : 0 < Y) :
    Summable (fun j : ℤ => 8 * Real.pi * (j.natAbs : ℝ)^2 *
      Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))) ∧
    ∀ y : ℝ, Y ≤ y → ∀ j : ℤ,
      ‖eisensteinThresholdDxCoefficient y j‖ ≤
        8 * Real.pi * (j.natAbs : ℝ)^2 *
          Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) :=
  ⟨summable_eisensteinThresholdDxMajorant hY,
    fun _ hYy j => norm_eisensteinThresholdDxCoefficient_le_of_le hY hYy j⟩

/-- The total horizontal derivative coefficient norm is exponentially small in the cusp. -/
theorem tsum_norm_eisensteinThresholdDxCoefficient_le {y : ℝ} (hy : 1 ≤ y) :
    (∑' j : ℤ, ‖eisensteinThresholdDxCoefficient y j‖) ≤
      192 * Real.pi * Real.exp (-(2 * Real.pi * y)) := by
  have hy0 : 0 < y := zero_lt_one.trans_le hy
  calc
    _ ≤ ∑' j : ℤ, 8 * Real.pi * (j.natAbs : ℝ)^2 *
        Real.exp (-(2 * Real.pi * y * (j.natAbs : ℝ))) :=
      (summable_norm_eisensteinThresholdDxCoefficient hy0).tsum_le_tsum
        (norm_eisensteinThresholdDxCoefficient_le hy0)
        (summable_eisensteinThresholdDxMajorant hy0)
    _ = (8 * Real.pi) * ∑' j : ℤ, (j.natAbs : ℝ)^2 *
        Real.exp (-(2 * Real.pi * y) * (j.natAbs : ℝ)) := by
      rw [← tsum_mul_left]
      apply tsum_congr
      intro j
      simp only [neg_mul, mul_assoc]
    _ ≤ (8 * Real.pi) * (24 * Real.exp (-(2 * Real.pi * y))) :=
      mul_le_mul_of_nonneg_left (tsum_natAbs_sq_mul_exp_neg_height_le hy) (by positivity)
    _ = _ := by ring

end ConjectureD.Analytic
