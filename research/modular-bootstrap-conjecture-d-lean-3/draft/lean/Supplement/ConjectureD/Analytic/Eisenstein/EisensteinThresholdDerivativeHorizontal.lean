import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdFourier
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdDerivativeBound
import Mathlib.Analysis.Calculus.SmoothSeries

/-!
# The actual horizontal derivative of the scalar threshold function

The derivative Fourier series has a summable majorant, so differentiating the
proved reconstruction gives the ordinary derivative of the canonical function.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex Set Filter
open scoped Topology

theorem hasDerivAt_horizontalFourierPhase_neg (j : ℤ) (x : ℝ) :
    HasDerivAt (horizontalFourierPhase (-j))
      ((2 * Real.pi * Complex.I * (j : ℂ)) * horizontalFourierPhase (-j) x) x := by
  let c : ℂ := 2 * Real.pi * Complex.I * (j : ℂ)
  have heq : horizontalFourierPhase (-j) = fun t : ℝ => Complex.exp (c * (t : ℂ)) := by
    funext t
    unfold horizontalFourierPhase
    congr 1
    dsimp [c]
    push_cast
    ring
  have ho : HasDerivAt (fun t : ℝ => (t : ℂ)) 1 x := by
    simpa using! Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt x (hasDerivAt_id x)
  rw [heq]
  convert (ho.const_mul c).cexp using 1; ring

theorem hasDerivAt_eisensteinThresholdFourierTerm_x (y : ℝ)
    (j : ℤ) (x : ℝ) :
    HasDerivAt (fun t : ℝ => eisensteinThresholdCoefficient y j * horizontalFourierPhase (-j) t)
      (eisensteinThresholdDxCoefficient y j * horizontalFourierPhase (-j) x) x := by
  convert (hasDerivAt_horizontalFourierPhase_neg j x).const_mul
    (eisensteinThresholdCoefficient y j) using 1
  unfold eisensteinThresholdDxCoefficient
  ring

/-- The ordinary horizontal derivative of the actual reconstructed threshold function. -/
theorem hasDerivAt_eisensteinThreshold_x {y : ℝ} (hy : 0 < y) (x : ℝ) :
    HasDerivAt (eisensteinThreshold hy)
      (∑' j : ℤ, eisensteinThresholdDxCoefficient y j * horizontalFourierPhase (-j) x) x := by
  have h := hasDerivAt_tsum (summable_eisensteinThresholdDxMajorant hy)
    (fun j t => hasDerivAt_eisensteinThresholdFourierTerm_x y j t)
    (fun j t => by
      simpa only [norm_mul, norm_horizontalFourierPhase, mul_one] using
        norm_eisensteinThresholdDxCoefficient_le hy j)
    ((hasSum_eisensteinThreshold_horizontal hy 0).summable) x
  have heq : (fun t : ℝ =>
      ∑' j : ℤ, eisensteinThresholdCoefficient y j * horizontalFourierPhase (-j) t) =
      fun t => eisensteinThreshold hy t - eisensteinThresholdConstant y :=
    funext (fun t => (hasSum_eisensteinThreshold_horizontal hy t).tsum_eq)
  rw [heq] at h
  simpa only [sub_add_cancel] using h.add_const (eisensteinThresholdConstant y)

/-- The actual ordinary horizontal derivative at an upper-half-plane point. -/
def eisensteinThresholdDx (z : UpperHalfPlane) : ℂ :=
  deriv (eisensteinThreshold z.im_pos) z.re

def eisensteinThresholdDxTerm (j : ℤ) (z : UpperHalfPlane) : ℂ :=
  eisensteinThresholdDxCoefficient z.im j * horizontalFourierPhase (-j) z.re

theorem eisensteinThresholdDx_eq_tsum (z : UpperHalfPlane) :
    eisensteinThresholdDx z = ∑' j : ℤ, eisensteinThresholdDxTerm j z :=
  (hasDerivAt_eisensteinThreshold_x z.im_pos z.re).deriv

theorem summable_norm_eisensteinThresholdDxTerm (z : UpperHalfPlane) :
    Summable (fun j : ℤ => ‖eisensteinThresholdDxTerm j z‖) := by
  simpa only [eisensteinThresholdDxTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
    using summable_norm_eisensteinThresholdDxCoefficient z.im_pos

/-- The derivative series converges uniformly on every positive-height region. -/
theorem tendstoUniformlyOn_eisensteinThresholdDx {Y : ℝ} (hY : 0 < Y) :
    TendstoUniformlyOn
      (fun S : Finset ℤ => fun z : UpperHalfPlane => ∑ j ∈ S, eisensteinThresholdDxTerm j z)
      eisensteinThresholdDx atTop {z : UpperHalfPlane | Y ≤ z.im} := by
  have h := tendstoUniformlyOn_tsum (summable_eisensteinThresholdDxMajorant hY)
    (f := eisensteinThresholdDxTerm) (s := {z : UpperHalfPlane | Y ≤ z.im})
    (fun j z hz => by
      simpa only [eisensteinThresholdDxTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
        using norm_eisensteinThresholdDxCoefficient_le_of_le hY hz j)
  simpa only [← eisensteinThresholdDx_eq_tsum] using h

/-- The actual horizontal derivative is uniformly exponentially small in the cusp. -/
theorem norm_eisensteinThresholdDx_le {z : UpperHalfPlane} (hz : 1 ≤ z.im) :
    ‖eisensteinThresholdDx z‖ ≤ 192 * Real.pi * Real.exp (-(2 * Real.pi * z.im)) := by
  rw [eisensteinThresholdDx_eq_tsum]
  calc
    _ ≤ ∑' j : ℤ, ‖eisensteinThresholdDxTerm j z‖ :=
      norm_tsum_le_tsum_norm (summable_norm_eisensteinThresholdDxTerm z)
    _ = ∑' j : ℤ, ‖eisensteinThresholdDxCoefficient z.im j‖ := by
      simp only [eisensteinThresholdDxTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
    _ ≤ _ := tsum_norm_eisensteinThresholdDxCoefficient_le hz

end ConjectureD.Analytic
