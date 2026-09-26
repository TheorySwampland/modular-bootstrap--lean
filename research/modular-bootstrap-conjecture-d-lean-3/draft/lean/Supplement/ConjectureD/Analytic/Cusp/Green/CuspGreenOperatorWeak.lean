import Supplement.ConjectureD.Analytic.Cusp.Green.CuspGreenOperatorWeakSecond
import ConjectureD.Analytic.Cusp.Green.CuspGreenOperatorWeakExterior
import ConjectureD.Analytic.Cusp.Green.CuspGreenOperatorWeakHalfline

/-! Verified weak solution data for the actual collar Green response. -/
noncomputable section
namespace ConjectureD.Analytic
open MeasureTheory Set

/-- The actual all-L² response has ordinary weak-equation pairings and both established traces.
The upper derivative is from the exterior half-line; no upper Dirichlet condition is imposed. -/
theorem cuspGreenCollarResponse_weak_solution (a b : ℝ) (hba : a ≤ b) (κ : ℂ)
    (f : Lp ℂ 2 (cuspGreenCollarMeasure a b)) :
    MemLp (fun t : CuspGreenCollar a b => cuspGreenCollarResponse a b κ f t) 2
        (cuspGreenCollarMeasure a b) ∧
    cuspGreenCollarResponse a b κ f a = 0 ∧
    HasDerivWithinAt (cuspGreenCollarResponse a b κ f)
      (cuspGreenCollarTraceOperator a b κ f) (Ici a) a ∧
    HasDerivWithinAt (cuspGreenCollarResponse a b κ f)
      (-κ * cuspGreenCollarResponse a b κ f b) (Ici b) b ∧
    MemLp (fun t : CuspGreenCollar a b => κ ^ 2 * cuspGreenCollarResponse a b κ f t - f t) 2
        (cuspGreenCollarMeasure a b) ∧
    ∀ (ψ : ℝ → ℂ), ContDiff ℝ 2 ψ → tsupport ψ ⊆ Ioo a b →
      Integrable (fun t : CuspGreenCollar a b => cuspGreenCollarResponse a b κ f t *
        (-deriv (deriv ψ) t + κ ^ 2 * ψ t)) (cuspGreenCollarMeasure a b) ∧
      Integrable (fun t : CuspGreenCollar a b => ψ t * f t) (cuspGreenCollarMeasure a b) ∧
      (∫ t : CuspGreenCollar a b, cuspGreenCollarResponse a b κ f t *
        (-deriv (deriv ψ) t + κ ^ 2 * ψ t) ∂cuspGreenCollarMeasure a b) =
        ∫ t : CuspGreenCollar a b, ψ t * f t ∂cuspGreenCollarMeasure a b := by
  refine ⟨memLp_cuspGreenCollarResponse a b κ f,
    cuspGreenCollarResponse_boundary a b κ f,
    hasDerivWithinAt_cuspGreenCollarResponse_boundary a b hba κ f,
    hasDerivWithinAt_cuspGreenCollarResponse_upper a b κ f,
    memLp_cuspGreenCollarWeakSecondDerivative a b κ f, ?_⟩
  intro ψ hψ hs
  exact ⟨cuspGreenCollarResponse_test_integrable a b κ f
      (cuspGreenCollarTestSource a b κ ψ hψ),
    cuspGreenCollar_sourceTest_integrable a b f
      ⟨fun t => ψ t, hψ.continuous.comp continuous_subtype_val⟩,
    cuspGreenCollarResponse_weakODE a b hba κ f hψ hs⟩

end ConjectureD.Analytic
