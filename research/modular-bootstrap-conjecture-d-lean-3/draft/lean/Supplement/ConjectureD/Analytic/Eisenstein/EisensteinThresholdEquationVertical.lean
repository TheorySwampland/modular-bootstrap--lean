import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdEquationVerticalBound

/-!
# Actual second height derivative of the scalar threshold function

The positive-height majorant justifies differentiating the already established
first derivative. Thus the second series represents an ordinary second derivative
of the canonical threshold function, with an explicit constant-channel derivative.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex Set Filter
open scoped Topology

/-- Ordinary second height differentiation of the actual threshold function. -/
theorem hasDerivAt_eisensteinThreshold_dy (x : ℝ) {y : ℝ} (hy : 0 < y) :
    HasDerivAt (deriv (eisensteinThresholdCoordinates x))
      (-eisensteinThresholdConstant y / (4 * (y : ℂ) ^ 2) +
        ∑' j : ℤ, eisensteinThresholdDyyCoefficient y j * horizontalFourierPhase (-j) x) y := by
  have hY : 0 < y / 2 := half_pos hy
  have hyY : y ∈ Ioi (y / 2) := by
    change y / 2 < y
    linarith
  have hs0 : Summable (fun j : ℤ =>
      eisensteinThresholdDyCoefficient y j * horizontalFourierPhase (-j) x) :=
    (summable_norm_eisensteinThresholdDyCoefficient hy).of_norm_bounded
      (fun j => by simp only [norm_mul, norm_horizontalFourierPhase, mul_one, le_refl])
  have hseries := hasDerivAt_tsum_of_isPreconnected
    (summable_eisensteinThresholdDyyMajorant hY) isOpen_Ioi (convex_Ioi (y / 2)).isPreconnected
    (fun j t ht => (hasDerivAt_eisensteinThresholdDyCoefficient (hY.trans ht) j).mul_const
      (horizontalFourierPhase (-j) x))
    (fun j t ht => by
      simpa only [norm_mul, norm_horizontalFourierPhase, mul_one] using
        norm_eisensteinThresholdDyyCoefficient_le_of_le hY (le_of_lt ht) j)
    hyY hs0 hyY
  have h := (hasDerivAt_eisensteinThresholdDyConstant hy).add hseries
  apply h.congr_of_eventuallyEq
  filter_upwards [isOpen_Ioi.mem_nhds hy] with t ht
  change 0 < t at ht
  exact (hasDerivAt_eisensteinThreshold_y x ht).deriv

/-- Actual second ordinary height derivative. -/
def eisensteinThresholdDyy (z : UpperHalfPlane) : ℂ :=
  deriv (deriv (eisensteinThresholdCoordinates z.re)) z.im

/-- Remove the true second derivative of the constant cusp channel. -/
def eisensteinThresholdDyyRemainder (z : UpperHalfPlane) : ℂ :=
  eisensteinThresholdDyy z + eisensteinThresholdConstant z.im / (4 * (z.im : ℂ) ^ 2)

def eisensteinThresholdDyyTerm (j : ℤ) (z : UpperHalfPlane) : ℂ :=
  eisensteinThresholdDyyCoefficient z.im j * horizontalFourierPhase (-j) z.re

theorem eisensteinThresholdDyy_eq_constant_add_tsum (z : UpperHalfPlane) :
    eisensteinThresholdDyy z = -eisensteinThresholdConstant z.im / (4 * (z.im : ℂ) ^ 2) +
      ∑' j : ℤ, eisensteinThresholdDyyTerm j z :=
  (hasDerivAt_eisensteinThreshold_dy z.re z.im_pos).deriv

theorem eisensteinThresholdDyyRemainder_eq_tsum (z : UpperHalfPlane) :
    eisensteinThresholdDyyRemainder z = ∑' j : ℤ, eisensteinThresholdDyyTerm j z := by
  rw [eisensteinThresholdDyyRemainder, eisensteinThresholdDyy_eq_constant_add_tsum]
  ring

theorem summable_norm_eisensteinThresholdDyyTerm (z : UpperHalfPlane) :
    Summable (fun j : ℤ => ‖eisensteinThresholdDyyTerm j z‖) := by
  simpa only [eisensteinThresholdDyyTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
    using summable_norm_eisensteinThresholdDyyCoefficient z.im_pos

/-- Uniform second height differentiation above every strictly positive height. -/
theorem tendstoUniformlyOn_eisensteinThresholdDyy {Y : ℝ} (hY : 0 < Y) :
    TendstoUniformlyOn
      (fun S : Finset ℤ => fun z : UpperHalfPlane => ∑ j ∈ S, eisensteinThresholdDyyTerm j z)
      eisensteinThresholdDyyRemainder atTop {z : UpperHalfPlane | Y ≤ z.im} := by
  have h := tendstoUniformlyOn_tsum (summable_eisensteinThresholdDyyMajorant hY)
    (f := eisensteinThresholdDyyTerm) (s := {z : UpperHalfPlane | Y ≤ z.im})
    (fun j z hz => by
      simpa only [eisensteinThresholdDyyTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
        using norm_eisensteinThresholdDyyCoefficient_le_of_le hY hz j)
  simpa only [← eisensteinThresholdDyyRemainder_eq_tsum] using h

/-- Explicit uniform cusp decay of the actual second height derivative remainder. -/
theorem norm_eisensteinThresholdDyyRemainder_le {z : UpperHalfPlane} (hz : 1 ≤ z.im) :
    ‖eisensteinThresholdDyyRemainder z‖ ≤
      (1664 * Real.pi ^ 2 + 8) * Real.exp (-(2 * Real.pi * z.im)) := by
  rw [eisensteinThresholdDyyRemainder_eq_tsum]
  calc
    _ ≤ ∑' j : ℤ, ‖eisensteinThresholdDyyTerm j z‖ :=
      norm_tsum_le_tsum_norm (summable_norm_eisensteinThresholdDyyTerm z)
    _ = ∑' j : ℤ, ‖eisensteinThresholdDyyCoefficient z.im j‖ := by
      simp only [eisensteinThresholdDyyTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
    _ ≤ _ := tsum_norm_eisensteinThresholdDyyCoefficient_le hz

end ConjectureD.Analytic
