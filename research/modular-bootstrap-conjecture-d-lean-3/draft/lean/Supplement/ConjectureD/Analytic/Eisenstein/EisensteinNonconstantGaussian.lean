import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierTheta

/-!
# The threshold Mellin integrand of one nonconstant theta mode

At exponent one half the theta square-root prefactor converts the Mellin weight
to the actual reciprocal-time Gaussian integrand used in the order-zero Bessel
representation.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex Real

theorem complex_mellin_half_weight {t : ℝ} (ht : 0 < t) :
    (t : ℂ) ^ ((1 / 2 : ℂ) - 1) = ((1 / Real.sqrt t : ℝ) : ℂ) := by
  rw [show (1 / 2 : ℂ) - 1 = -((1 / 2 : ℝ) : ℂ) by norm_num,
    Complex.cpow_neg, ← Complex.ofReal_cpow ht.le, ← Real.sqrt_eq_rpow]
  simp

theorem mellin_half_theta_prefactor {y t : ℝ} (hy : 0 < y) (ht : 0 < t) :
    (t : ℂ) ^ ((1 / 2 : ℂ) - 1) * ((1 / Real.sqrt (t / y) : ℝ) : ℂ) =
      ((Real.sqrt y / t : ℝ) : ℂ) := by
  rw [complex_mellin_half_weight ht, ← Complex.ofReal_mul]
  congr 1
  rw [Real.sqrt_div ht.le]
  have hst : Real.sqrt t ≠ 0 := (Real.sqrt_pos.mpr ht).ne'
  have hsy : Real.sqrt y ≠ 0 := (Real.sqrt_pos.mpr hy).ne'
  have hsq : Real.sqrt t ^ 2 = t := Real.sq_sqrt ht.le
  field_simp
  nlinarith

theorem rectangularGaussianWeight_eq_exp (y t : ℝ) (p : ℤ × ℤ) :
    rectangularGaussianWeight (t * y) (y / t) p =
      Real.exp (-(Real.pi * y * (p.1 : ℝ) ^ 2) * t -
        (Real.pi * y * (p.2 : ℝ) ^ 2) / t) := by
  rw [rectangularGaussianWeight, ← Real.exp_add]
  congr 1
  ring

/-- The threshold weighted Gaussian has exactly the reciprocal-time Bessel integrand. -/
theorem mellin_half_rectangularGaussian {y t : ℝ} (hy : 0 < y) (ht : 0 < t)
    (p : ℤ × ℤ) :
    (t : ℂ) ^ ((1 / 2 : ℂ) - 1) *
        (((1 / Real.sqrt (t / y) : ℝ) : ℂ) *
          (rectangularGaussianWeight (t * y) (y / t) p : ℂ)) =
      (Real.sqrt y : ℂ) *
        ((Real.exp (-(Real.pi * y * (p.1 : ℝ) ^ 2) * t -
          (Real.pi * y * (p.2 : ℝ) ^ 2) / t) / t : ℝ) : ℂ) := by
  rw [← mul_assoc, mellin_half_theta_prefactor hy ht,
    rectangularGaussianWeight_eq_exp]
  push_cast
  ring

end ConjectureD.Analytic
