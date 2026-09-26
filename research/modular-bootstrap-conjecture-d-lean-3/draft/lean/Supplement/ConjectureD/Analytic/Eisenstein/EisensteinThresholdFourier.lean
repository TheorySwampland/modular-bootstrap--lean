import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdFourierPeriodic
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdFourierBound
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierConstant

/-!
# Actual Fourier reconstruction of the scalar threshold derivative

The coefficients already proved by ordinary theta Mellin integrals reconstruct
the canonical threshold derivative, by the pinned circle Fourier theorem.
The nonconstant series converges uniformly above every positive height and
gives an explicit uniform cusp error.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex MeasureTheory Set Filter
open scoped Topology

/-- The exact constant coefficient of the actual threshold derivative. -/
def eisensteinThresholdConstant (y : ℝ) : ℂ :=
  (Real.sqrt y : ℂ) * (2 * (Real.log y : ℂ) + deriv spectralScattering (1 / 2))

/-- The actual threshold derivative after subtracting its proved constant channel. -/
def eisensteinThresholdRemainder (z : UpperHalfPlane) : ℂ :=
  deriv (scalarEisenstein z) (1 / 2) - eisensteinThresholdConstant z.im

/-- The signed integer Fourier terms, with zero assigned to the removed constant mode. -/
def eisensteinThresholdFourierTerm (j : ℤ) (z : UpperHalfPlane) : ℂ :=
  eisensteinThresholdCoefficient z.im j * horizontalFourierPhase (-j) z.re

/-- The actual circle coefficients include both the proved constant and Bessel channels. -/
theorem fourierCoeff_eisensteinThresholdCircle_eq {y : ℝ} (hy : 0 < y) (j : ℤ) :
    fourierCoeff (eisensteinThresholdCircle hy) j =
      (if j = 0 then eisensteinThresholdConstant y else 0) +
        eisensteinThresholdCoefficient y j := by
  rw [fourierCoeff_eisensteinThresholdCircle]
  by_cases hj : j = 0
  · subst j
    simp only [eisensteinThreshold, horizontalFourierPhase_zero, mul_one]
    rw [integral_deriv_scalarEisenstein_horizontal_half hy]
    simp [eisensteinThresholdConstant]
  · simp only [eisensteinThreshold]
    rw [integral_deriv_scalarEisenstein_fourier_half hy hj]
    simp [eisensteinThresholdCoefficient, hj]

/-- The Fourier coefficients of the actual threshold function are absolutely summable. -/
theorem summable_fourierCoeff_eisensteinThresholdCircle {y : ℝ} (hy : 0 < y) :
    Summable (fourierCoeff (eisensteinThresholdCircle hy)) := by
  have h := (hasSum_ite_eq (0 : ℤ) (eisensteinThresholdConstant y)).summable.add
    (summable_eisensteinThresholdCoefficient hy)
  exact h.congr (fun j => (fourierCoeff_eisensteinThresholdCircle_eq hy j).symm)

/-- Uniform-norm reconstruction of the actual continuous circle function. -/
theorem hasSum_eisensteinThresholdCircle {y : ℝ} (hy : 0 < y) :
    HasSum (fun j : ℤ =>
      ((if j = 0 then eisensteinThresholdConstant y else 0) +
        eisensteinThresholdCoefficient y j) • (fourier j : C(AddCircle (1 : ℝ), ℂ)))
      (eisensteinThresholdCircle hy) := by
  simpa only [fourierCoeff_eisensteinThresholdCircle_eq hy] using
    hasSum_fourier_series_of_summable (summable_fourierCoeff_eisensteinThresholdCircle hy)

/-- Pointwise reconstruction at every real horizontal coordinate, with its constant term removed. -/
theorem hasSum_eisensteinThreshold_horizontal {y : ℝ} (hy : 0 < y) (x : ℝ) :
    HasSum (fun j : ℤ => eisensteinThresholdCoefficient y j * horizontalFourierPhase (-j) x)
      (eisensteinThreshold hy x - eisensteinThresholdConstant y) := by
  have hfull := has_pointwise_sum_fourier_series_of_summable
    (summable_fourierCoeff_eisensteinThresholdCircle hy) (x : AddCircle (1 : ℝ))
  have hzero := hasSum_ite_eq (0 : ℤ) (eisensteinThresholdConstant y)
  have h := hfull.sub hzero
  convert h using 1
  · funext j
    rw [fourierCoeff_eisensteinThresholdCircle_eq hy]
    have hphase : fourier j (x : AddCircle (1 : ℝ)) = horizontalFourierPhase (-j) x := by
      simpa only [neg_neg] using fourier_neg_coe_eq_horizontalFourierPhase (-j) x
    rw [hphase, smul_eq_mul]
    by_cases hj : j = 0
    · subst j
      simp
    · simp [hj]
  · rw [eisensteinThresholdCircle_coe]

/-- The genuine Fourier series equals the actual automorphic threshold remainder everywhere. -/
theorem hasSum_eisensteinThresholdFourier (z : UpperHalfPlane) :
    HasSum (fun j : ℤ => eisensteinThresholdFourierTerm j z) (eisensteinThresholdRemainder z) := by
  have hz : horizontalPoint z.re z.im_pos = z := by ext; rfl
  simpa only [eisensteinThresholdFourierTerm, eisensteinThresholdRemainder,
    eisensteinThreshold, hz] using hasSum_eisensteinThreshold_horizontal z.im_pos z.re

theorem eisensteinThresholdRemainder_eq_tsum (z : UpperHalfPlane) :
    eisensteinThresholdRemainder z = ∑' j : ℤ, eisensteinThresholdFourierTerm j z :=
  (hasSum_eisensteinThresholdFourier z).tsum_eq.symm

/-- Absolute summability of the actual reconstructed series. -/
theorem summable_norm_eisensteinThresholdFourierTerm (z : UpperHalfPlane) :
    Summable (fun j : ℤ => ‖eisensteinThresholdFourierTerm j z‖) := by
  simpa only [eisensteinThresholdFourierTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
    using summable_norm_eisensteinThresholdCoefficient z.im_pos

/-- Convergence is uniform in both horizontal position and all heights above any positive floor. -/
theorem tendstoUniformlyOn_eisensteinThresholdFourier {Y : ℝ} (hY : 0 < Y) :
    TendstoUniformlyOn
      (fun S : Finset ℤ => fun z : UpperHalfPlane => ∑ j ∈ S, eisensteinThresholdFourierTerm j z)
      eisensteinThresholdRemainder atTop {z : UpperHalfPlane | Y ≤ z.im} := by
  have h := tendstoUniformlyOn_tsum (summable_eisensteinThresholdMajorant hY)
    (f := eisensteinThresholdFourierTerm) (s := {z : UpperHalfPlane | Y ≤ z.im})
    (fun j z hz => by
      simpa only [eisensteinThresholdFourierTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
        using norm_eisensteinThresholdCoefficient_le_of_le hY hz j)
  simpa only [← eisensteinThresholdRemainder_eq_tsum] using h

/-- Explicit cusp error, uniform in horizontal position throughout heights at least one. -/
theorem norm_eisensteinThresholdRemainder_le {z : UpperHalfPlane} (hz : 1 ≤ z.im) :
    ‖eisensteinThresholdRemainder z‖ ≤ 32 * Real.exp (-(2 * Real.pi * z.im)) := by
  rw [eisensteinThresholdRemainder_eq_tsum]
  calc
    _ ≤ ∑' j : ℤ, ‖eisensteinThresholdFourierTerm j z‖ :=
      norm_tsum_le_tsum_norm (summable_norm_eisensteinThresholdFourierTerm z)
    _ = ∑' j : ℤ, ‖eisensteinThresholdCoefficient z.im j‖ := by
      simp only [eisensteinThresholdFourierTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
    _ ≤ _ := tsum_norm_eisensteinThresholdCoefficient_le hz

/-- Actual threshold cusp asymptotics in ordinary upper-half-plane coordinates. -/
theorem scalarEisenstein_deriv_half_cusp_bound {z : UpperHalfPlane} (hz : 1 ≤ z.im) :
    ‖deriv (scalarEisenstein z) (1 / 2) -
      (Real.sqrt z.im : ℂ) *
        (2 * (Real.log z.im : ℂ) + deriv spectralScattering (1 / 2))‖ ≤
      32 * Real.exp (-(2 * Real.pi * z.im)) :=
  norm_eisensteinThresholdRemainder_le hz

end ConjectureD.Analytic
