import Mathlib.Analysis.Calculus.ContDiff.Comp
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.FDeriv.CompCLM

noncomputable section
namespace ConjectureD.Analytic.EllipticTestDerivativeScratch
open scoped ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A constant-direction derivative of a smooth test is smooth. -/
theorem contDiff_directional_test {φ : E → F} (hφ : ContDiff ℝ ∞ φ) (v : E) :
    ContDiff ℝ ∞ (fun x => fderiv ℝ φ x v) :=
  (hφ.fderiv_right (by simp)).clm_apply contDiff_const

/-- Differentiation does not enlarge the closed support of a test. -/
theorem tsupport_directional_test {φ : E → F} (v : E) :
    tsupport (fun x => fderiv ℝ φ x v) ⊆ tsupport φ :=
  tsupport_fderiv_apply_subset ℝ v

/-- A constant-direction derivative retains actual compact support. -/
theorem hasCompactSupport_directional_test {φ : E → F} (hφ : HasCompactSupport φ) (v : E) :
    HasCompactSupport (fun x => fderiv ℝ φ x v) :=
  hφ.fderiv_apply ℝ v

/-- The differentiated function satisfies all three literal test-function requirements. -/
theorem directional_test_admissible {φ : E → F} {U : Set E}
    (hφ : ContDiff ℝ ∞ φ) (hc : HasCompactSupport φ) (hU : tsupport φ ⊆ U) (v : E) :
    ContDiff ℝ ∞ (fun x => fderiv ℝ φ x v) ∧
      HasCompactSupport (fun x => fderiv ℝ φ x v) ∧
      tsupport (fun x => fderiv ℝ φ x v) ⊆ U :=
  ⟨contDiff_directional_test hφ v, hasCompactSupport_directional_test hc v,
    (tsupport_directional_test v).trans hU⟩

/-- The two actual second directional derivatives commute for a real C² field. -/
theorem mixed_directional_test_eq {φ : E → F} {x : E}
    (hφ : ContDiffAt ℝ 2 φ x) (v w : E) :
    fderiv ℝ (fun y => fderiv ℝ φ y v) x w =
      fderiv ℝ (fun y => fderiv ℝ φ y w) x v := by
  have hd : DifferentiableAt ℝ (fderiv ℝ φ) x :=
    (hφ.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  rw [fderiv_clm_apply hd (differentiableAt_const v),
    fderiv_clm_apply hd (differentiableAt_const w)]
  simpa using (hφ.isSymmSndFDerivAt (by simp)) w v

/-- Function-level mixed commutation for actual smooth compact-test calculations. -/
theorem mixed_directional_test_fun_eq {φ : E → F} (hφ : ContDiff ℝ ∞ φ) (v w : E) :
    (fun x => fderiv ℝ (fun y => fderiv ℝ φ y v) x w) =
      (fun x => fderiv ℝ (fun y => fderiv ℝ φ y w) x v) := by
  funext x
  exact mixed_directional_test_eq (hφ.contDiffAt.of_le (by simp)) v w

end ConjectureD.Analytic.EllipticTestDerivativeScratch
