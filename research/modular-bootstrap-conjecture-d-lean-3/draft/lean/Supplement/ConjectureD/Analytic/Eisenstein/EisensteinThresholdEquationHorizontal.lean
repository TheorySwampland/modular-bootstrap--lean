import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdDerivativeHorizontal
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdEquationBound

/-!
# Actual second horizontal derivative of the scalar threshold function

The second derivative series has a summable cubic frequency majorant. Its limit
is the ordinary second derivative of the canonical threshold function.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex Set Filter
open scoped Topology

theorem hasDerivAt_eisensteinThresholdDxTerm_x (y : ℝ) (j : ℤ) (x : ℝ) :
    HasDerivAt (fun t : ℝ => eisensteinThresholdDxCoefficient y j * horizontalFourierPhase (-j) t)
      (eisensteinThresholdDxxCoefficient y j * horizontalFourierPhase (-j) x) x := by
  convert (hasDerivAt_horizontalFourierPhase_neg j x).const_mul
    (eisensteinThresholdDxCoefficient y j) using 1
  unfold eisensteinThresholdDxCoefficient eisensteinThresholdDxxCoefficient
  ring_nf
  simp [Complex.I_sq]

/-- Ordinary second horizontal differentiation of the actual threshold function. -/
theorem hasDerivAt_eisensteinThreshold_dx {y : ℝ} (hy : 0 < y) (x : ℝ) :
    HasDerivAt (deriv (eisensteinThreshold hy))
      (∑' j : ℤ, eisensteinThresholdDxxCoefficient y j * horizontalFourierPhase (-j) x) x := by
  have hs0 : Summable (fun j : ℤ =>
      eisensteinThresholdDxCoefficient y j * horizontalFourierPhase (-j) (0 : ℝ)) :=
    (summable_norm_eisensteinThresholdDxCoefficient hy).of_norm_bounded
      (fun j => by simp only [norm_mul, norm_horizontalFourierPhase, mul_one, le_refl])
  have h := hasDerivAt_tsum (summable_eisensteinThresholdDxxMajorant hy)
    (fun j t => hasDerivAt_eisensteinThresholdDxTerm_x y j t)
    (fun j t => by
      simpa only [norm_mul, norm_horizontalFourierPhase, mul_one] using
        norm_eisensteinThresholdDxxCoefficient_le hy j) hs0 x
  have heq : (fun t : ℝ =>
      ∑' j : ℤ, eisensteinThresholdDxCoefficient y j * horizontalFourierPhase (-j) t) =
      deriv (eisensteinThreshold hy) :=
    funext (fun t => (hasDerivAt_eisensteinThreshold_x hy t).deriv.symm)
  rwa [heq] at h

/-- Actual second ordinary horizontal derivative. -/
def eisensteinThresholdDxx (z : UpperHalfPlane) : ℂ :=
  deriv (deriv (eisensteinThreshold z.im_pos)) z.re

def eisensteinThresholdDxxTerm (j : ℤ) (z : UpperHalfPlane) : ℂ :=
  eisensteinThresholdDxxCoefficient z.im j * horizontalFourierPhase (-j) z.re

theorem eisensteinThresholdDxx_eq_tsum (z : UpperHalfPlane) :
    eisensteinThresholdDxx z = ∑' j : ℤ, eisensteinThresholdDxxTerm j z :=
  (hasDerivAt_eisensteinThreshold_dx z.im_pos z.re).deriv

theorem summable_norm_eisensteinThresholdDxxTerm (z : UpperHalfPlane) :
    Summable (fun j : ℤ => ‖eisensteinThresholdDxxTerm j z‖) := by
  simpa only [eisensteinThresholdDxxTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
    using summable_norm_eisensteinThresholdDxxCoefficient z.im_pos

/-- The second horizontal derivative series converges uniformly above every positive height. -/
theorem tendstoUniformlyOn_eisensteinThresholdDxx {Y : ℝ} (hY : 0 < Y) :
    TendstoUniformlyOn
      (fun S : Finset ℤ => fun z : UpperHalfPlane => ∑ j ∈ S, eisensteinThresholdDxxTerm j z)
      eisensteinThresholdDxx atTop {z : UpperHalfPlane | Y ≤ z.im} := by
  have h := tendstoUniformlyOn_tsum (summable_eisensteinThresholdDxxMajorant hY)
    (f := eisensteinThresholdDxxTerm) (s := {z : UpperHalfPlane | Y ≤ z.im})
    (fun j z hz => by
      simpa only [eisensteinThresholdDxxTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
        using norm_eisensteinThresholdDxxCoefficient_le_of_le hY hz j)
  simpa only [← eisensteinThresholdDxx_eq_tsum] using h

/-- Explicit uniform cusp decay of the actual second horizontal derivative. -/
theorem norm_eisensteinThresholdDxx_le {z : UpperHalfPlane} (hz : 1 ≤ z.im) :
    ‖eisensteinThresholdDxx z‖ ≤
      1664 * Real.pi ^ 2 * Real.exp (-(2 * Real.pi * z.im)) := by
  rw [eisensteinThresholdDxx_eq_tsum]
  calc
    _ ≤ ∑' j : ℤ, ‖eisensteinThresholdDxxTerm j z‖ :=
      norm_tsum_le_tsum_norm (summable_norm_eisensteinThresholdDxxTerm z)
    _ = ∑' j : ℤ, ‖eisensteinThresholdDxxCoefficient z.im j‖ := by
      simp only [eisensteinThresholdDxxTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
    _ ≤ _ := tsum_norm_eisensteinThresholdDxxCoefficient_le hz

end ConjectureD.Analytic
