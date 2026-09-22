import SpatialPointFirstBoundScratch

noncomputable section
namespace ConjectureD.Analytic.SpatialPointScratch
open scoped ContDiff

/-- Actual ordinary x derivative, scaled by hyperbolic height. -/
theorem pointKernel_frame_horizontal_deriv_norm_le (s : ℂ) {z w : ℂ}
    (hz : 0 < z.im) (hw : 0 < w.im) :
    ‖z.im • deriv (fun x : ℝ => pointKernel s (Complex.mk x z.im) w) z.re‖ ≤
      ‖s‖ * ‖pointKernel s z w‖ := by
  have hc : HasDerivAt (fun x : ℝ => Complex.mk x z.im) 1 z.re := by
    simpa only [Complex.mk_eq_add_mul_I, Complex.ofRealCLM_apply, Complex.ofReal_one] using
      (Complex.ofRealCLM.hasDerivAt (x := z.re)).add_const ((z.im : ℂ) * Complex.I)
  have hk := ((pointKernel_contDiffAt_left s hz hw).differentiableAt (by simp)).hasFDerivAt
  have he := (hk.comp_hasDerivAt_of_eq z.re hc (by simp)).deriv
  simp only [Function.comp_def] at he
  rw [he, norm_smul, Real.norm_of_nonneg hz.le]
  calc
    _ ≤ z.im * (‖fderiv ℝ (fun v : ℂ => pointKernel s v w) z‖ * ‖(1 : ℂ)‖) :=
      mul_le_mul_of_nonneg_left ((fderiv ℝ (fun v : ℂ => pointKernel s v w) z).le_opNorm 1) hz.le
    _ ≤ _ := by simpa only [norm_one, mul_one] using pointKernel_frame_fderiv_norm_le_sharp s hz hw

/-- Actual ordinary y derivative, scaled by hyperbolic height. -/
theorem pointKernel_frame_vertical_deriv_norm_le (s : ℂ) {z w : ℂ}
    (hz : 0 < z.im) (hw : 0 < w.im) :
    ‖z.im • deriv (fun y : ℝ => pointKernel s (Complex.mk z.re y) w) z.im‖ ≤
      ‖s‖ * ‖pointKernel s z w‖ := by
  have hc : HasDerivAt (fun y : ℝ => Complex.mk z.re y) Complex.I z.im := by
    simpa only [Complex.mk_eq_add_mul_I, Complex.ofRealCLM_apply, Complex.ofReal_one, one_mul] using
      ((Complex.ofRealCLM.hasDerivAt (x := z.im)).mul_const Complex.I).const_add (z.re : ℂ)
  have hk := ((pointKernel_contDiffAt_left s hz hw).differentiableAt (by simp)).hasFDerivAt
  have he := (hk.comp_hasDerivAt_of_eq z.im hc (by simp)).deriv
  simp only [Function.comp_def] at he
  rw [he, norm_smul, Real.norm_of_nonneg hz.le]
  calc
    _ ≤ z.im * (‖fderiv ℝ (fun v : ℂ => pointKernel s v w) z‖ * ‖Complex.I‖) :=
      mul_le_mul_of_nonneg_left ((fderiv ℝ (fun v : ℂ => pointKernel s v w) z).le_opNorm Complex.I) hz.le
    _ ≤ _ := by simpa only [Complex.norm_I, mul_one] using pointKernel_frame_fderiv_norm_le_sharp s hz hw

end ConjectureD.Analytic.SpatialPointScratch
