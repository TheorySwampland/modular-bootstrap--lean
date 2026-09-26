import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdDerivativeCoefficient
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdDerivativeVerticalBound
import Mathlib.Analysis.Calculus.SmoothSeries

/-!
# The actual height derivative of the scalar threshold function

A local positive-height majorant justifies differentiating the reconstructed
series in height. The target is an ordinary derivative of the canonical function.
The zero extension below only supplies an ambient real-variable function; every
derivative theorem is asserted at a strictly positive height.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex Set Filter
open scoped Topology

/-- Ambient coordinate representative of the actual threshold function. -/
def eisensteinThresholdCoordinates (x y : ℝ) : ℂ :=
  if hy : 0 < y then eisensteinThreshold hy x else 0

theorem eisensteinThresholdCoordinates_of_pos (x : ℝ) {y : ℝ} (hy : 0 < y) :
    eisensteinThresholdCoordinates x y = eisensteinThreshold hy x := by
  simp only [eisensteinThresholdCoordinates, dite_eq_left hy]

/-- The exact derivative of the constant cusp channel. -/
def eisensteinThresholdDyConstant (y : ℝ) : ℂ :=
  ((Real.log y : ℂ) + 2 + deriv spectralScattering (1 / 2) / 2) / (Real.sqrt y : ℂ)

/-- Genuine ordinary height differentiation of the actual threshold function. -/
theorem hasDerivAt_eisensteinThreshold_y (x : ℝ) {y : ℝ} (hy : 0 < y) :
    HasDerivAt (eisensteinThresholdCoordinates x)
      (eisensteinThresholdDyConstant y +
        ∑' j : ℤ, eisensteinThresholdDyCoefficient y j * horizontalFourierPhase (-j) x) y := by
  have hY : 0 < y / 2 := half_pos hy
  have hyY : y ∈ Ioi (y / 2) := by
    change y / 2 < y
    linarith
  have hseries := hasDerivAt_tsum_of_isPreconnected
    (summable_eisensteinThresholdDyMajorant hY) isOpen_Ioi (convex_Ioi (y / 2)).isPreconnected
    (fun j t ht => (hasDerivAt_eisensteinThresholdCoefficient (hY.trans ht) j).mul_const
      (horizontalFourierPhase (-j) x))
    (fun j t ht => by
      simpa only [norm_mul, norm_horizontalFourierPhase, mul_one] using
        norm_eisensteinThresholdDyCoefficient_le_of_le hY (le_of_lt ht) j)
    hyY (hasSum_eisensteinThreshold_horizontal hy x).summable hyY
  have h := (hasDerivAt_eisensteinThresholdConstant hy).add hseries
  apply h.congr_of_eventuallyEq
  filter_upwards [isOpen_Ioi.mem_nhds hy] with t ht
  change 0 < t at ht
  dsimp only [Pi.add_apply]
  rw [eisensteinThresholdCoordinates_of_pos x ht,
    (hasSum_eisensteinThreshold_horizontal ht x).tsum_eq]
  ring

/-- The actual ordinary vertical derivative of the threshold function. -/
def eisensteinThresholdDy (z : UpperHalfPlane) : ℂ :=
  deriv (eisensteinThresholdCoordinates z.re) z.im

/-- Remove the proved derivative of the constant channel from the actual vertical derivative. -/
def eisensteinThresholdDyRemainder (z : UpperHalfPlane) : ℂ :=
  eisensteinThresholdDy z - eisensteinThresholdDyConstant z.im

def eisensteinThresholdDyTerm (j : ℤ) (z : UpperHalfPlane) : ℂ :=
  eisensteinThresholdDyCoefficient z.im j * horizontalFourierPhase (-j) z.re

theorem eisensteinThresholdDy_eq_constant_add_tsum (z : UpperHalfPlane) :
    eisensteinThresholdDy z = eisensteinThresholdDyConstant z.im +
      ∑' j : ℤ, eisensteinThresholdDyTerm j z :=
  (hasDerivAt_eisensteinThreshold_y z.re z.im_pos).deriv

theorem eisensteinThresholdDyRemainder_eq_tsum (z : UpperHalfPlane) :
    eisensteinThresholdDyRemainder z = ∑' j : ℤ, eisensteinThresholdDyTerm j z := by
  rw [eisensteinThresholdDyRemainder, eisensteinThresholdDy_eq_constant_add_tsum]
  abel

theorem summable_norm_eisensteinThresholdDyTerm (z : UpperHalfPlane) :
    Summable (fun j : ℤ => ‖eisensteinThresholdDyTerm j z‖) := by
  simpa only [eisensteinThresholdDyTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
    using summable_norm_eisensteinThresholdDyCoefficient z.im_pos

/-- Uniform convergence of the height derivative series over every positive-height region. -/
theorem tendstoUniformlyOn_eisensteinThresholdDy {Y : ℝ} (hY : 0 < Y) :
    TendstoUniformlyOn
      (fun S : Finset ℤ => fun z : UpperHalfPlane => ∑ j ∈ S, eisensteinThresholdDyTerm j z)
      eisensteinThresholdDyRemainder atTop {z : UpperHalfPlane | Y ≤ z.im} := by
  have h := tendstoUniformlyOn_tsum (summable_eisensteinThresholdDyMajorant hY)
    (f := eisensteinThresholdDyTerm) (s := {z : UpperHalfPlane | Y ≤ z.im})
    (fun j z hz => by
      simpa only [eisensteinThresholdDyTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
        using norm_eisensteinThresholdDyCoefficient_le_of_le hY hz j)
  simpa only [← eisensteinThresholdDyRemainder_eq_tsum] using h

/-- Uniform exponential cusp error for the actual height derivative. -/
theorem norm_eisensteinThresholdDyRemainder_le {z : UpperHalfPlane} (hz : 1 ≤ z.im) :
    ‖eisensteinThresholdDyRemainder z‖ ≤
      24 * eisensteinThresholdDyMajorantConstant 1 * Real.exp (-(2 * Real.pi * z.im)) := by
  rw [eisensteinThresholdDyRemainder_eq_tsum]
  calc
    _ ≤ ∑' j : ℤ, ‖eisensteinThresholdDyTerm j z‖ :=
      norm_tsum_le_tsum_norm (summable_norm_eisensteinThresholdDyTerm z)
    _ = ∑' j : ℤ, ‖eisensteinThresholdDyCoefficient z.im j‖ := by
      simp only [eisensteinThresholdDyTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
    _ ≤ _ := by
      simpa only [eisensteinThresholdDyMajorantConstant, div_one, mul_one] using
        tsum_norm_eisensteinThresholdDyCoefficient_le hz

end ConjectureD.Analytic
