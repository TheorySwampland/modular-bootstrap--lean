import ConjectureD.Analytic.Cusp.Profile.CuspWeightedSchurGradient
import ConjectureD.Analytic.Modular.Geometry.ModularCutoffHeight

noncomputable section
namespace ConjectureD.Analytic.CuspSchurWeighted
open ModularGradient.InteriorCutoff CuspSchurLocal
open scoped ContDiff

def continuedCutoffSchur (α : ℝ) (hα : 0 ≤ α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ) (L : ℝ) (κ : ℂ) :
    ModularHilbert →L[ℂ] ModularHilbert :=
  (valueMultiplier χ hχ hc).comp (continuedLocalSchur α hα L L κ)

/-- The actual cutoff commutator with the untruncated weighted source. -/
def continuedCutoffLaplacian (α : ℝ) (hα : 0 ≤ α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ) (L : ℝ) (κ : ℂ) :
    ModularHilbert →L[ℂ] ModularHilbert :=
  (valueMultiplier χ hχ hc).comp (cuspWeightedInput α hα) +
    parameter κ • continuedCutoffSchur α hα χ hχ hc L κ +
    (secondMultiplier χ hχ hc 1 + secondMultiplier χ hχ hc Complex.I).comp
      (continuedLocalSchur α hα L L κ) -
    (2 : ℂ) •
      ((derivativeMultiplier χ hχ hc 1).comp
        (continuedLocalSchurGradientX α hα L L κ) +
       (derivativeMultiplier χ hχ hc Complex.I).comp
        (continuedLocalSchurGradientY α hα L L κ))

private theorem analyticAt_postcompose
    (A : ModularHilbert →L[ℂ] ModularHilbert)
    {F : ℂ → (ModularHilbert →L[ℂ] ModularHilbert)} (hF : AnalyticAt ℂ F 0) :
    AnalyticAt ℂ (fun κ => A.comp (F κ)) 0 :=
  ((ContinuousLinearMap.compL ℂ ModularHilbert ModularHilbert ModularHilbert A).analyticAt
    (F 0)).comp hF

theorem continuedCutoffSchur_analyticAt_zero {α : ℝ} (hα : 0 < α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ) (L : ℝ) :
    AnalyticAt ℂ (continuedCutoffSchur α hα.le χ hχ hc L) 0 :=
  analyticAt_postcompose _ (continuedLocalSchur_analyticAt_zero hα L L)

theorem continuedCutoffLaplacian_analyticAt_zero {α : ℝ} (hα : 0 < α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ) (L : ℝ) :
    AnalyticAt ℂ (continuedCutoffLaplacian α hα.le χ hχ hc L) 0 := by
  exact ((analyticAt_const.add ((parameter_analyticAt 0).smul
    (continuedCutoffSchur_analyticAt_zero hα χ hχ hc L))).add
      (analyticAt_postcompose _ (continuedLocalSchur_analyticAt_zero hα L L))).sub
    ((analyticAt_const (v := (2 : ℂ))).smul
      ((analyticAt_postcompose (derivativeMultiplier χ hχ hc 1)
        (continuedLocalSchurGradientX_analyticAt_zero hα L L)).add
       (analyticAt_postcompose (derivativeMultiplier χ hχ hc Complex.I)
        (continuedLocalSchurGradientY_analyticAt_zero hα L L))))

end ConjectureD.Analytic.CuspSchurWeighted
