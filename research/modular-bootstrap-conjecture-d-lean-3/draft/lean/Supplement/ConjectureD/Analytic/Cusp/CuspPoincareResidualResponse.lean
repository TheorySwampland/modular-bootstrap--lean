import ConjectureD.Analytic.Cusp.CuspPoincareResidualWeightedInput
import Supplement.ConjectureD.Analytic.Cusp.Profile.CuspWeightedSchurEvaluation

/-! The actual shifted Poincaré residual has a local continuous response
analytic through threshold. This does not yet identify that response with the
unshifted Poincaré seed: its full weak residual equation remains separate. -/

noncomputable section
namespace ConjectureD.Analytic
open Set ModularGradient CuspSchurLocal Dirichlet

/-- A genuine local analytic response to the complete ordinary shifted
Poincaré residual, with actual physical domain and representative identification. -/
theorem exists_analytic_localPoincareResidualResponse (J : ℤ)
    (K : Set ℂ) [CompactSpace K]
    (hKU : K ⊆ modularInterior) (hreg : K ⊆ closure (interior K)) :
    ∃ (R : ℂ → C(K, ℂ)) (ε : ℝ), 0 < ε ∧ AnalyticAt ℂ R 0 ∧
      ∀ κ : ℂ, ‖κ‖ < ε → 0 < κ.re →
        ∃ hu : CuspSchur.actualSchurResolvent (parameter κ)
            (cuspPoincareResidualSource J 0 (by norm_num) κ) ∈ laplacian.domain,
          R κ = laplacianLocalRestriction K hKU hreg (gradientLift laplacian
            ⟨CuspSchur.actualSchurResolvent (parameter κ)
              (cuspPoincareResidualSource J 0 (by norm_num) κ), hu⟩) := by
  obtain ⟨E, ε, hε, hE, hphysical⟩ :=
    CuspSchurWeighted.exists_analytic_localSchurEvaluation
      (by norm_num : (0 : ℝ) < 1 / 4) K hKU hreg
  let F : ℂ → ModularHilbert := cuspPoincareResidualSource J (1 / 4) (by norm_num)
  have hF : AnalyticAt ℂ F 0 := cuspPoincareResidualSource_quarter_analyticAt_zero J
  refine ⟨fun κ => E κ (F κ), ε, hε, ?_, ?_⟩
  · exact ((ContinuousLinearMap.apply ℂ C(K, ℂ)).analyticAt_bilinear
      (F 0, E 0)).comp_of_eq (hF.prod hE) rfl
  · intro κ hκ hκre
    have hresponse := hphysical κ hκ hκre (F κ)
    have hsource : cuspWeightedInput (1 / 4) (by norm_num) (F κ) =
        cuspPoincareResidualSource J 0 (by norm_num) κ :=
      cuspWeightedInput_poincareResidualSource J (1 / 4) (by norm_num) (by linarith)
    rw [hsource] at hresponse
    exact hresponse

end ConjectureD.Analytic
