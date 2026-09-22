import ConjectureD.Analytic.Poincare.PoincareHighCuspLift

/-!
Entire parameter dependence of the actual high-cusp lift at each observation
point. A single modular transformation is fixed independently of the parameter.
-/

noncomputable section
namespace ConjectureD.Analytic.PoincareHighCuspAnalytic

open PoincareHighCusp CuspFourierCutoff
open scoped MatrixGroups

/-- The actual high-cusp value at a fixed upper-half-plane point is entire in κ. -/
theorem differentiable_continuedHighCusp_point (J : ℤ) (τ : UpperHalfPlane) :
    Differentiable ℂ (fun κ : ℂ => continuedHighCusp J κ (τ : ℂ)) := by
  obtain ⟨γ, hγ⟩ := ModularGroup.exists_smul_mem_fd τ
  have heq : (fun κ : ℂ => continuedHighCusp J κ (τ : ℂ)) =
      (fun κ : ℂ => (cutoff (γ • τ : UpperHalfPlane).im : ℂ) *
        complexPointSeed 0 J (exponent κ) (γ • τ)) := by
    funext κ
    exact (continuedHighCusp_smul J κ τ γ).symm.trans
      (continuedHighCusp_eq_on_fd J κ hγ)
  rw [heq]
  have hexponent : Differentiable ℂ exponent := by
    unfold exponent
    fun_prop
  exact ((differentiable_complexPointSeed_exponent 0 J (γ • τ)).comp hexponent).const_mul _

/-- Pointwise analyticity holds at every complex parameter, including zero. -/
theorem analyticAt_continuedHighCusp_point (J : ℤ) (τ : UpperHalfPlane) (κ : ℂ) :
    AnalyticAt ℂ (fun z : ℂ => continuedHighCusp J z (τ : ℂ)) κ :=
  (differentiable_continuedHighCusp_point J τ).analyticAt κ

end ConjectureD.Analytic.PoincareHighCuspAnalytic
