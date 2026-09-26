import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinNonconstantMellin
import ConjectureD.Analytic.Bessel.Bessel
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdFourierGeometric

/-!
# Uniform bounds for the actual threshold Fourier coefficients

The square-root height prefactor cancels the inverse-square-root Bessel bound.
The divisor count is then bounded by the integer frequency, leaving a geometric
majorant uniformly above every positive height.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex MeasureTheory
open scoped Real

/-- The nonconstant coefficient, extended by zero at frequency zero. -/
def eisensteinThresholdCoefficient (y : ℝ) (j : ℤ) : ℂ :=
  if j = 0 then 0 else
    4 * (Real.sqrt y : ℂ) * (j.natAbs.divisors.card : ℂ) *
      (besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℂ)

@[simp] theorem eisensteinThresholdCoefficient_zero (y : ℝ) :
    eisensteinThresholdCoefficient y 0 = 0 := by simp [eisensteinThresholdCoefficient]

/-- The actual Bessel integral is nonnegative, including its totalized values. -/
theorem besselK0_nonneg (t : ℝ) : 0 ≤ besselK0 t := by
  unfold besselK0 besselK0Integrand
  exact integral_nonneg (fun _ => div_nonneg (Real.exp_pos _).le (Real.sqrt_nonneg _))

/-- A simple height-cancelled bound, valid at every positive height and frequency at least one. -/
theorem sqrt_mul_besselK0_le_exp {y n : ℝ} (hy : 0 < y) (hn : 1 ≤ n) :
    Real.sqrt y * besselK0 (2 * Real.pi * y * n) ≤ Real.exp (-(2 * Real.pi * y * n)) := by
  have hn0 : 0 < n := lt_of_lt_of_le zero_lt_one hn
  have ht : 0 < 2 * Real.pi * y * n := by positivity
  have hd : 0 < Real.sqrt 2 * Real.sqrt (2 * Real.pi * y * n) := by positivity
  have hnum : Real.sqrt y * Real.sqrt Real.pi ≤
      Real.sqrt 2 * Real.sqrt (2 * Real.pi * y * n) := by
    rw [← Real.sqrt_mul hy.le, ← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2)]
    apply Real.sqrt_le_sqrt
    have h : Real.pi * y ≤ Real.pi * y * n := by
      simpa using mul_le_mul_of_nonneg_left hn (mul_pos Real.pi_pos hy).le
    nlinarith [mul_pos Real.pi_pos hy]
  have hratio : (Real.sqrt y * Real.sqrt Real.pi) /
      (Real.sqrt 2 * Real.sqrt (2 * Real.pi * y * n)) ≤ 1 := (div_le_one hd).mpr hnum
  calc
    _ ≤ Real.sqrt y * ((Real.sqrt Real.pi / Real.sqrt 2) *
        (Real.exp (-(2 * Real.pi * y * n)) / Real.sqrt (2 * Real.pi * y * n))) :=
      mul_le_mul_of_nonneg_left (besselK0_le ht) (Real.sqrt_nonneg y)
    _ = ((Real.sqrt y * Real.sqrt Real.pi) /
        (Real.sqrt 2 * Real.sqrt (2 * Real.pi * y * n))) *
        Real.exp (-(2 * Real.pi * y * n)) := by ring
    _ ≤ 1 * Real.exp (-(2 * Real.pi * y * n)) :=
      mul_le_mul_of_nonneg_right hratio (Real.exp_pos _).le
    _ = _ := one_mul _

/-- The actual nonconstant coefficient is bounded by an elementary weighted exponential. -/
theorem norm_eisensteinThresholdCoefficient_le {y : ℝ} (hy : 0 < y) (j : ℤ) :
    ‖eisensteinThresholdCoefficient y j‖ ≤
      4 * (j.natAbs : ℝ) * Real.exp (-(2 * Real.pi * y * (j.natAbs : ℝ))) := by
  by_cases hj : j = 0
  · subst j
    simp
  have hn : (1 : ℝ) ≤ (j.natAbs : ℝ) := by
    exact_mod_cast Nat.one_le_iff_ne_zero.mpr (Int.natAbs_ne_zero.mpr hj)
  have hc : (j.natAbs.divisors.card : ℝ) ≤ (j.natAbs : ℝ) := by
    exact_mod_cast Nat.card_divisors_le_self j.natAbs
  rw [eisensteinThresholdCoefficient, ite_eq_right hj]
  simp only [norm_mul, norm_ofNat, Complex.norm_real,
    Real.norm_of_nonneg (Real.sqrt_nonneg y),
    Complex.norm_natCast, Real.norm_of_nonneg (besselK0_nonneg _)]
  calc
    _ = 4 * (j.natAbs.divisors.card : ℝ) *
        (Real.sqrt y * besselK0 (2 * Real.pi * y * (j.natAbs : ℝ))) := by ring
    _ ≤ 4 * (j.natAbs.divisors.card : ℝ) *
        Real.exp (-(2 * Real.pi * y * (j.natAbs : ℝ))) :=
      mul_le_mul_of_nonneg_left (sqrt_mul_besselK0_le_exp hy hn) (by positivity)
    _ ≤ _ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hc (by norm_num))
      (Real.exp_pos _).le

/-- The same summable-shaped bound is uniform throughout a closed range of positive heights. -/
theorem norm_eisensteinThresholdCoefficient_le_of_le {Y y : ℝ}
    (hY : 0 < Y) (hYy : Y ≤ y) (j : ℤ) :
    ‖eisensteinThresholdCoefficient y j‖ ≤
      4 * (j.natAbs : ℝ) * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) := by
  apply (norm_eisensteinThresholdCoefficient_le (hY.trans_le hYy) j).trans
  gcongr

/-- The bounded coefficient is the already constructed nonconstant theta-Mellin coefficient. -/
theorem horizontalFourier_thetaLambda_eq_thresholdCoefficient {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) :
    horizontalFourier j ((horizontalThetaFEPair hy).Λ (1 / 2 : ℂ)) =
      eisensteinThresholdCoefficient y j := by
  rw [horizontalFourier_thetaLambda_half hy hj, eisensteinThresholdCoefficient, ite_eq_right hj]


/-- The elementary majorant is summable at every positive reference height. -/
theorem summable_eisensteinThresholdMajorant {Y : ℝ} (hY : 0 < Y) :
    Summable (fun j : ℤ => 4 * (j.natAbs : ℝ) *
      Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))) := by
  simpa only [mul_assoc, neg_mul] using
    (summable_natAbs_mul_exp_neg (A := 2 * Real.pi * Y) (by positivity)).mul_left 4

/-- Absolute convergence of the actual nonconstant threshold Fourier coefficients. -/
theorem summable_eisensteinThresholdCoefficient {y : ℝ} (hy : 0 < y) :
    Summable (eisensteinThresholdCoefficient y) :=
  (summable_eisensteinThresholdMajorant hy).of_norm_bounded
    (norm_eisensteinThresholdCoefficient_le hy)

theorem summable_norm_eisensteinThresholdCoefficient {y : ℝ} (hy : 0 < y) :
    Summable (fun j : ℤ => ‖eisensteinThresholdCoefficient y j‖) :=
  (summable_eisensteinThresholdCoefficient hy).norm

/-- A uniform summable majorant for every height above a fixed positive height. -/
theorem eisensteinThresholdCoefficient_uniform_majorant {Y : ℝ} (hY : 0 < Y) :
    Summable (fun j : ℤ => 4 * (j.natAbs : ℝ) *
      Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))) ∧
    ∀ y : ℝ, Y ≤ y → ∀ j : ℤ,
      ‖eisensteinThresholdCoefficient y j‖ ≤
        4 * (j.natAbs : ℝ) * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ))) :=
  ⟨summable_eisensteinThresholdMajorant hY,
    fun _ hYy j => norm_eisensteinThresholdCoefficient_le_of_le hY hYy j⟩

/-- The entire nonconstant Fourier mass decays exponentially in the cusp. -/
theorem tsum_norm_eisensteinThresholdCoefficient_le {y : ℝ} (hy : 1 ≤ y) :
    (∑' j : ℤ, ‖eisensteinThresholdCoefficient y j‖) ≤
      32 * Real.exp (-(2 * Real.pi * y)) := by
  have hy0 : 0 < y := zero_lt_one.trans_le hy
  calc
    _ ≤ ∑' j : ℤ, 4 * (j.natAbs : ℝ) *
        Real.exp (-(2 * Real.pi * y * (j.natAbs : ℝ))) :=
      (summable_norm_eisensteinThresholdCoefficient hy0).tsum_le_tsum
        (norm_eisensteinThresholdCoefficient_le hy0)
        (summable_eisensteinThresholdMajorant hy0)
    _ = 4 * ∑' j : ℤ, (j.natAbs : ℝ) *
        Real.exp (-(2 * Real.pi * y) * (j.natAbs : ℝ)) := by
      rw [← tsum_mul_left]
      apply tsum_congr
      intro j
      simp only [neg_mul, mul_assoc]
    _ ≤ 4 * (8 * Real.exp (-(2 * Real.pi * y))) :=
      mul_le_mul_of_nonneg_left (tsum_natAbs_mul_exp_neg_height_le hy) (by norm_num)
    _ = _ := by ring

end ConjectureD.Analytic
