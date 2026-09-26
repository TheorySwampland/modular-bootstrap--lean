import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdDerivativeCoefficient
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdDerivativeBound
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdDerivativeVerticalRealBound

/-!
# Uniform bounds for the actual height derivative coefficients

The derivative of the square-root prefactor and the derivative of the actual
Bessel integral are both controlled by a quadratic frequency majorant. The
constant depends only on the positive lower height, and the summed bound is
exponentially small in the cusp.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex
open scoped Real

/-- An explicit majorant constant for all heights above `Y`. -/
def eisensteinThresholdDyMajorantConstant (Y : ℝ) : ℝ :=
  2 / Y + 8 * Real.pi * Real.sqrt Real.pi * (1 + 1 / (Real.pi * Y))

theorem eisensteinThresholdDyMajorantConstant_pos {Y : ℝ} (hY : 0 < Y) :
    0 < eisensteinThresholdDyMajorantConstant Y := by
  unfold eisensteinThresholdDyMajorantConstant
  positivity

theorem eisensteinThresholdDyMajorantConstant_antitone {Y y : ℝ}
    (hY : 0 < Y) (hYy : Y ≤ y) :
    eisensteinThresholdDyMajorantConstant y ≤ eisensteinThresholdDyMajorantConstant Y := by
  unfold eisensteinThresholdDyMajorantConstant
  gcongr

/-- The actual vertical derivative has a uniform quadratic-frequency bound. -/
theorem norm_eisensteinThresholdDyCoefficient_le_of_le {Y y : ℝ}
    (hY : 0 < Y) (hYy : Y ≤ y) (j : ℤ) :
    ‖eisensteinThresholdDyCoefficient y j‖ ≤
      eisensteinThresholdDyMajorantConstant Y * (j.natAbs : ℝ)^2 *
        Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) := by
  by_cases hj : j = 0
  · subst j
    simp [eisensteinThresholdDyCoefficient]
  have hy : 0 < y := hY.trans_le hYy
  have hn : (1 : ℝ) ≤ (j.natAbs : ℝ) := by
    exact_mod_cast Nat.one_le_iff_ne_zero.mpr (Int.natAbs_ne_zero.mpr hj)
  have hc : (j.natAbs.divisors.card : ℝ) ≤ (j.natAbs : ℝ) := by
    exact_mod_cast Nat.card_divisors_le_self j.natAbs
  have hn2 : (j.natAbs : ℝ) ≤ (j.natAbs : ℝ)^2 := by nlinarith
  have hfirst := inv_two_sqrt_mul_besselK0_le_exp hY hYy hn
  have hsecond := sqrt_mul_norm_deriv_besselK0_le_exp hY hYy hn
  have hnorm : ‖eisensteinThresholdDyCoefficient y j‖ ≤
      4 * (j.natAbs.divisors.card : ℝ) *
        ((1 / (2 * Real.sqrt y)) * besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) +
          (2 * Real.pi * (j.natAbs : ℝ)) *
            (Real.sqrt y * ‖deriv besselK0 (2 * Real.pi * y * (j.natAbs : ℝ))‖)) := by
    rw [eisensteinThresholdDyCoefficient, ite_eq_right hj, norm_mul, norm_mul,
      norm_ofNat, Complex.norm_natCast]
    calc
      _ ≤ 4 * (j.natAbs.divisors.card : ℝ) *
          (‖(((1 / (2 * Real.sqrt y) : ℝ) : ℂ) *
            (besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℂ))‖ +
            ‖(Real.sqrt y : ℂ) * ((2 * Real.pi * (j.natAbs : ℝ) : ℝ) : ℂ) *
              ((deriv besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℝ) : ℂ)‖) :=
        mul_le_mul_of_nonneg_left (norm_add_le _ _) (by positivity)
      _ = _ := by
        simp only [norm_mul, Complex.norm_real,
          Real.norm_of_nonneg (by positivity : 0 ≤ 1 / (2 * Real.sqrt y)),
          Real.norm_of_nonneg (besselK0_nonneg _),
          Real.norm_of_nonneg (Real.sqrt_nonneg y),
          Real.norm_of_nonneg (by positivity : 0 ≤ 2 * Real.pi * (j.natAbs : ℝ))]
        ring
  calc
    _ ≤ _ := hnorm
    _ ≤ 4 * (j.natAbs.divisors.card : ℝ) *
        ((1 / (2 * Y)) * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) +
          (2 * Real.pi * (j.natAbs : ℝ)) *
            (Real.sqrt Real.pi * (1 + 1 / (Real.pi * Y)) *
              Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))))) := by
      exact mul_le_mul_of_nonneg_left
        (add_le_add hfirst (mul_le_mul_of_nonneg_left hsecond (by positivity))) (by positivity)
    _ ≤ 4 * (j.natAbs : ℝ) *
        ((1 / (2 * Y)) * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) +
          (2 * Real.pi * (j.natAbs : ℝ)) *
            (Real.sqrt Real.pi * (1 + 1 / (Real.pi * Y)) *
              Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))))) := by
      gcongr
    _ = (2 / Y) * (j.natAbs : ℝ) * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) +
        (8 * Real.pi * Real.sqrt Real.pi * (1 + 1 / (Real.pi * Y))) *
          (j.natAbs : ℝ)^2 * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) := by
      ring
    _ ≤ (2 / Y) * (j.natAbs : ℝ)^2 * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) +
        (8 * Real.pi * Real.sqrt Real.pi * (1 + 1 / (Real.pi * Y))) *
          (j.natAbs : ℝ)^2 * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) := by
      gcongr
    _ = _ := by unfold eisensteinThresholdDyMajorantConstant; ring

theorem norm_eisensteinThresholdDyCoefficient_le {y : ℝ} (hy : 0 < y) (j : ℤ) :
    ‖eisensteinThresholdDyCoefficient y j‖ ≤
      eisensteinThresholdDyMajorantConstant y * (j.natAbs : ℝ)^2 *
        Real.exp (-(2 * Real.pi * y * (j.natAbs : ℝ))) :=
  norm_eisensteinThresholdDyCoefficient_le_of_le hy le_rfl j

/-- The height derivative majorant converges at every positive lower height. -/
theorem summable_eisensteinThresholdDyMajorant {Y : ℝ} (hY : 0 < Y) :
    Summable (fun j : ℤ => eisensteinThresholdDyMajorantConstant Y * (j.natAbs : ℝ)^2 *
      Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))) := by
  simpa only [mul_assoc, neg_mul] using
    (summable_natAbs_sq_mul_exp_neg (A := 2 * Real.pi * Y) (by positivity)).mul_left
      (eisensteinThresholdDyMajorantConstant Y)

/-- Absolute summability of the actual vertical derivative coefficients. -/
theorem summable_eisensteinThresholdDyCoefficient {y : ℝ} (hy : 0 < y) :
    Summable (eisensteinThresholdDyCoefficient y) :=
  (summable_eisensteinThresholdDyMajorant hy).of_norm_bounded
    (norm_eisensteinThresholdDyCoefficient_le hy)

theorem summable_norm_eisensteinThresholdDyCoefficient {y : ℝ} (hy : 0 < y) :
    Summable (fun j : ℤ => ‖eisensteinThresholdDyCoefficient y j‖) :=
  (summable_eisensteinThresholdDyCoefficient hy).norm

/-- One summable majorant controls all actual height derivatives above the chosen floor. -/
theorem eisensteinThresholdDyCoefficient_uniform_majorant {Y : ℝ} (hY : 0 < Y) :
    Summable (fun j : ℤ => eisensteinThresholdDyMajorantConstant Y * (j.natAbs : ℝ)^2 *
      Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))) ∧
    ∀ y : ℝ, Y ≤ y → ∀ j : ℤ,
      ‖eisensteinThresholdDyCoefficient y j‖ ≤
        eisensteinThresholdDyMajorantConstant Y * (j.natAbs : ℝ)^2 *
          Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) :=
  ⟨summable_eisensteinThresholdDyMajorant hY,
    fun _ hYy j => norm_eisensteinThresholdDyCoefficient_le_of_le hY hYy j⟩

/-- The summed actual height derivative coefficients decay exponentially in the cusp. -/
theorem tsum_norm_eisensteinThresholdDyCoefficient_le {y : ℝ} (hy : 1 ≤ y) :
    (∑' j : ℤ, ‖eisensteinThresholdDyCoefficient y j‖) ≤
      (24 * (2 + 8 * Real.pi * Real.sqrt Real.pi * (1 + 1 / Real.pi))) *
        Real.exp (-(2 * Real.pi * y)) := by
  have hy0 : 0 < y := zero_lt_one.trans_le hy
  calc
    _ ≤ ∑' j : ℤ, eisensteinThresholdDyMajorantConstant y * (j.natAbs : ℝ)^2 *
        Real.exp (-(2 * Real.pi * y * (j.natAbs : ℝ))) :=
      (summable_norm_eisensteinThresholdDyCoefficient hy0).tsum_le_tsum
        (norm_eisensteinThresholdDyCoefficient_le hy0)
        (summable_eisensteinThresholdDyMajorant hy0)
    _ = eisensteinThresholdDyMajorantConstant y * ∑' j : ℤ, (j.natAbs : ℝ)^2 *
        Real.exp (-(2 * Real.pi * y) * (j.natAbs : ℝ)) := by
      rw [← tsum_mul_left]
      apply tsum_congr
      intro j
      simp only [neg_mul, mul_assoc]
    _ ≤ eisensteinThresholdDyMajorantConstant y * (24 * Real.exp (-(2 * Real.pi * y))) :=
      mul_le_mul_of_nonneg_left (tsum_natAbs_sq_mul_exp_neg_height_le hy)
        (eisensteinThresholdDyMajorantConstant_pos hy0).le
    _ ≤ eisensteinThresholdDyMajorantConstant 1 * (24 * Real.exp (-(2 * Real.pi * y))) :=
      mul_le_mul_of_nonneg_right
        (eisensteinThresholdDyMajorantConstant_antitone zero_lt_one hy) (by positivity)
    _ = _ := by simp only [eisensteinThresholdDyMajorantConstant, div_one, mul_one]; ring

end ConjectureD.Analytic
