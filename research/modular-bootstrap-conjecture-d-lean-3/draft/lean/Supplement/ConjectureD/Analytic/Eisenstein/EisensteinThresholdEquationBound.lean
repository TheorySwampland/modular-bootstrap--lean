import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdDerivativeBound
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdEquationGeometric

/-!
# Bounds for the actual second horizontal derivative coefficient

The second derivative of the Fourier character multiplies the actual threshold
coefficient by the negative square of its frequency. A cubic exponential
majorant proves absolute and uniform summability and explicit cusp decay.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex
open scoped Real

/-- The actual Fourier coefficient after differentiating the horizontal character twice. -/
def eisensteinThresholdDxxCoefficient (y : ℝ) (j : ℤ) : ℂ :=
  -((2 * Real.pi * (j : ℂ)) ^ 2) * eisensteinThresholdCoefficient y j

@[simp] theorem eisensteinThresholdDxxCoefficient_zero (y : ℝ) :
    eisensteinThresholdDxxCoefficient y 0 = 0 := by
  simp [eisensteinThresholdDxxCoefficient]

/-- The second coefficient is the derivative-frequency multiple of the first one. -/
theorem eisensteinThresholdDxxCoefficient_eq_frequency_mul_Dx (y : ℝ) (j : ℤ) :
    eisensteinThresholdDxxCoefficient y j =
      (2 * Real.pi * Complex.I * (j : ℂ)) * eisensteinThresholdDxCoefficient y j := by
  unfold eisensteinThresholdDxxCoefficient eisensteinThresholdDxCoefficient
  ring_nf
  simp [Complex.I_sq]

/-- The second horizontal derivative has a cubic integer-frequency majorant. -/
theorem norm_eisensteinThresholdDxxCoefficient_le {y : ℝ} (hy : 0 < y) (j : ℤ) :
    ‖eisensteinThresholdDxxCoefficient y j‖ ≤
      16 * Real.pi^2 * (j.natAbs : ℝ)^3 * Real.exp (-(2 * Real.pi * y * (j.natAbs : ℝ))) := by
  have hfactor : ‖2 * (Real.pi : ℂ) * (j : ℂ)‖ =
      2 * Real.pi * (j.natAbs : ℝ) := by
    rw [norm_mul, norm_mul, Complex.norm_two, Complex.norm_real,
      Real.norm_eq_abs, abs_of_pos Real.pi_pos, Complex.norm_intCast]
    rw [Nat.cast_natAbs, Int.cast_abs]
  rw [eisensteinThresholdDxxCoefficient, norm_mul, norm_neg, norm_pow, hfactor]
  calc
    _ ≤ (2 * Real.pi * (j.natAbs : ℝ))^2 *
        (4 * (j.natAbs : ℝ) * Real.exp (-(2 * Real.pi * y * (j.natAbs : ℝ)))) :=
      mul_le_mul_of_nonneg_left (norm_eisensteinThresholdCoefficient_le hy j) (by positivity)
    _ = _ := by ring

/-- One second-derivative bound controls every height above a fixed positive floor. -/
theorem norm_eisensteinThresholdDxxCoefficient_le_of_le {Y y : ℝ}
    (hY : 0 < Y) (hYy : Y ≤ y) (j : ℤ) :
    ‖eisensteinThresholdDxxCoefficient y j‖ ≤
      16 * Real.pi^2 * (j.natAbs : ℝ)^3 * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) := by
  apply (norm_eisensteinThresholdDxxCoefficient_le (hY.trans_le hYy) j).trans
  gcongr

/-- Genuine summability of the cubic majorant at every positive reference height. -/
theorem summable_eisensteinThresholdDxxMajorant {Y : ℝ} (hY : 0 < Y) :
    Summable (fun j : ℤ => 16 * Real.pi^2 * (j.natAbs : ℝ)^3 *
      Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))) := by
  have hA : 0 < 2 * Real.pi * Y := by positivity
  have h := (summable_natAbs_cube_mul_exp_neg hA).mul_left (16 * Real.pi^2 : ℝ)
  apply h.congr
  intro j
  simp only [mul_assoc, neg_mul]

/-- Absolute convergence of the actual second horizontal derivative coefficients. -/
theorem summable_eisensteinThresholdDxxCoefficient {y : ℝ} (hy : 0 < y) :
    Summable (eisensteinThresholdDxxCoefficient y) :=
  (summable_eisensteinThresholdDxxMajorant hy).of_norm_bounded
    (norm_eisensteinThresholdDxxCoefficient_le hy)

theorem summable_norm_eisensteinThresholdDxxCoefficient {y : ℝ} (hy : 0 < y) :
    Summable (fun j : ℤ => ‖eisensteinThresholdDxxCoefficient y j‖) :=
  (summable_eisensteinThresholdDxxCoefficient hy).norm

/-- A summable majorant uniform on every closed region of positive heights. -/
theorem eisensteinThresholdDxxCoefficient_uniform_majorant {Y : ℝ} (hY : 0 < Y) :
    Summable (fun j : ℤ => 16 * Real.pi^2 * (j.natAbs : ℝ)^3 *
      Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))) ∧
    ∀ y : ℝ, Y ≤ y → ∀ j : ℤ,
      ‖eisensteinThresholdDxxCoefficient y j‖ ≤
        16 * Real.pi^2 * (j.natAbs : ℝ)^3 *
          Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) :=
  ⟨summable_eisensteinThresholdDxxMajorant hY,
    fun _ hYy j => norm_eisensteinThresholdDxxCoefficient_le_of_le hY hYy j⟩

/-- The total norm of the second horizontal derivative coefficients decays in the cusp. -/
theorem tsum_norm_eisensteinThresholdDxxCoefficient_le {y : ℝ} (hy : 1 ≤ y) :
    (∑' j : ℤ, ‖eisensteinThresholdDxxCoefficient y j‖) ≤
      1664 * Real.pi^2 * Real.exp (-(2 * Real.pi * y)) := by
  have hy0 : 0 < y := zero_lt_one.trans_le hy
  calc
    _ ≤ ∑' j : ℤ, 16 * Real.pi^2 * (j.natAbs : ℝ)^3 *
        Real.exp (-(2 * Real.pi * y * (j.natAbs : ℝ))) :=
      (summable_norm_eisensteinThresholdDxxCoefficient hy0).tsum_le_tsum
        (norm_eisensteinThresholdDxxCoefficient_le hy0)
        (summable_eisensteinThresholdDxxMajorant hy0)
    _ = (16 * Real.pi^2) * ∑' j : ℤ, (j.natAbs : ℝ)^3 *
        Real.exp (-(2 * Real.pi * y) * (j.natAbs : ℝ)) := by
      rw [← tsum_mul_left]
      apply tsum_congr
      intro j
      simp only [neg_mul, mul_assoc]
    _ ≤ (16 * Real.pi^2) * (104 * Real.exp (-(2 * Real.pi * y))) :=
      mul_le_mul_of_nonneg_left (tsum_natAbs_cube_mul_exp_neg_height_le hy) (by positivity)
    _ = _ := by ring

end ConjectureD.Analytic
