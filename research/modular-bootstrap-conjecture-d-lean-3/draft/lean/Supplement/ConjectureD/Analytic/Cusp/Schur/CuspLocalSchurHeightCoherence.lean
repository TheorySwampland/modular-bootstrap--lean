import ConjectureD.Analytic.Cusp.Schur.CuspLocalSchurCoherence

noncomputable section
namespace ConjectureD.Analytic

open Set Filter MeasureTheory ModularGradient CuspSchurLocal Dirichlet
open scoped Topology ContDiff

/-- Literal nested low-height indicators on the actual modular Hilbert space. -/
theorem modularLowCut_lowCut_of_le {H₁ H₂ : ℝ} (hH : H₁ ≤ H₂)
    (f : ModularHilbert) :
    modularLowCut H₂ (modularLowCut H₁ f) = modularLowCut H₁ f := by
  apply Lp.ext
  filter_upwards [modularLowCut_ae H₂ (modularLowCut H₁ f),
    modularLowCut_ae H₁ f] with τ h₂ h₁
  rw [h₂]
  by_cases hτ : τ.im ≤ H₂
  · simp [hτ]
  · have hτ₁ : ¬τ.im ≤ H₁ := fun h => hτ (h.trans hH)
    rw [h₁]
    simp [hτ, hτ₁]

theorem modularLowCut_comp_of_le {H₁ H₂ : ℝ} (hH : H₁ ≤ H₂) :
    (modularLowCut H₂).comp (modularLowCut H₁) = modularLowCut H₁ := by
  apply ContinuousLinearMap.ext
  intro f
  exact modularLowCut_lowCut_of_le hH f

namespace CuspSchurCoherence

/-- Enlarging the source cap gives the same local germ on the smaller source space. -/
theorem continuedLocalEvaluation_height_eventuallyEq
    (K : Set ℂ) [CompactSpace K]
    (hKU : K ⊆ modularInterior) (hreg : K ⊆ closure (interior K))
    (χ₁ : ℂ → ℝ) (hχ₁ : ContDiff ℝ ∞ χ₁) (hc₁ : HasCompactSupport χ₁)
    (hs₁ : tsupport χ₁ ⊆ modularInterior) (hK₁ : EqOn χ₁ (fun _ => 1) K)
    (χ₂ : ℂ → ℝ) (hχ₂ : ContDiff ℝ ∞ χ₂) (hc₂ : HasCompactSupport χ₂)
    (hs₂ : tsupport χ₂ ⊆ modularInterior) (hK₂ : EqOn χ₂ (fun _ => 1) K)
    {L₁ L₂ T₁ T₂ : ℝ} (hL₁ : 0 ≤ L₁) (hL₂ : 0 ≤ L₂)
    (hT₁ : 0 ≤ T₁) (hT : T₁ ≤ T₂)
    (hH₁ : tsupport χ₁ ⊆ {z : ℂ | z.im ≤ Real.exp L₁})
    (hH₂ : tsupport χ₂ ⊆ {z : ℂ | z.im ≤ Real.exp L₂}) :
    continuedLocalEvaluation K hKU hreg χ₁ hχ₁ hc₁ L₁ T₁ =ᶠ[𝓝 (0 : ℂ)]
      (fun κ => (continuedLocalEvaluation K hKU hreg χ₂ hχ₂ hc₂ L₂ T₂ κ).comp
        (modularLowCut (Real.exp T₁))) := by
  have h₂analytic : AnalyticAt ℂ
      (fun κ => (continuedLocalEvaluation K hKU hreg χ₂ hχ₂ hc₂ L₂ T₂ κ).comp
        (modularLowCut (Real.exp T₁))) 0 := by
    let Q : (ModularHilbert →L[ℂ] C(K, ℂ)) →L[ℂ]
        (ModularHilbert →L[ℂ] C(K, ℂ)) :=
      (ContinuousLinearMap.compL ℂ ModularHilbert ModularHilbert C(K, ℂ)).flip
        (modularLowCut (Real.exp T₁))
    have hQ := ContinuousLinearMap.analyticAt (𝕜 := ℂ)
      (E := ModularHilbert →L[ℂ] C(K, ℂ)) (F := ModularHilbert →L[ℂ] C(K, ℂ)) Q
      (continuedLocalEvaluation K hKU hreg χ₂ hχ₂ hc₂ L₂ T₂ 0)
    exact hQ.comp_of_eq
      (continuedLocalEvaluation_analyticAt_zero K hKU hreg χ₂ hχ₂ hc₂ L₂ T₂) rfl
  apply analyticAt_eventuallyEq_of_physical
    (continuedLocalEvaluation_analyticAt_zero K hKU hreg χ₁ hχ₁ hc₁ L₁ T₁)
    h₂analytic
  obtain ⟨ε₁, hε₁, h₁⟩ := exists_radius_continuedLocalEvaluation_eq_physical
    K hKU hreg χ₁ hχ₁ hc₁ hs₁ hK₁ hL₁ hT₁ hH₁
  obtain ⟨ε₂, hε₂, h₂⟩ := exists_radius_continuedLocalEvaluation_eq_physical
    K hKU hreg χ₂ hχ₂ hc₂ hs₂ hK₂ hL₂ (hT₁.trans hT) hH₂
  refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂, ?_⟩
  intro κ hn hp
  apply ContinuousLinearMap.ext
  intro f
  obtain ⟨hu₁, he₁⟩ := h₁ κ (hn.trans_le (min_le_left _ _)) hp f
  obtain ⟨hu₂, he₂⟩ := h₂ κ (hn.trans_le (min_le_right _ _)) hp
    (modularLowCut (Real.exp T₁) f)
  have hdom :
      (⟨CuspSchur.actualSchurResolvent (parameter κ)
        (modularLowCut (Real.exp T₂) (modularLowCut (Real.exp T₁) f)), hu₂⟩ : laplacian.domain) =
      ⟨CuspSchur.actualSchurResolvent (parameter κ) (modularLowCut (Real.exp T₁) f), hu₁⟩ := by
    apply Subtype.ext
    exact congrArg (CuspSchur.actualSchurResolvent (parameter κ))
      (modularLowCut_lowCut_of_le (Real.exp_le_exp.mpr hT) f)
  rw [hdom] at he₂
  exact he₁.trans he₂.symm

/-- The actual threshold evaluation respects enlargement of the source cap. -/
theorem continuedLocalEvaluation_height_zero_eq
    (K : Set ℂ) [CompactSpace K]
    (hKU : K ⊆ modularInterior) (hreg : K ⊆ closure (interior K))
    (χ₁ : ℂ → ℝ) (hχ₁ : ContDiff ℝ ∞ χ₁) (hc₁ : HasCompactSupport χ₁)
    (hs₁ : tsupport χ₁ ⊆ modularInterior) (hK₁ : EqOn χ₁ (fun _ => 1) K)
    (χ₂ : ℂ → ℝ) (hχ₂ : ContDiff ℝ ∞ χ₂) (hc₂ : HasCompactSupport χ₂)
    (hs₂ : tsupport χ₂ ⊆ modularInterior) (hK₂ : EqOn χ₂ (fun _ => 1) K)
    {L₁ L₂ T₁ T₂ : ℝ} (hL₁ : 0 ≤ L₁) (hL₂ : 0 ≤ L₂)
    (hT₁ : 0 ≤ T₁) (hT : T₁ ≤ T₂)
    (hH₁ : tsupport χ₁ ⊆ {z : ℂ | z.im ≤ Real.exp L₁})
    (hH₂ : tsupport χ₂ ⊆ {z : ℂ | z.im ≤ Real.exp L₂}) :
    continuedLocalEvaluation K hKU hreg χ₁ hχ₁ hc₁ L₁ T₁ 0 =
      (continuedLocalEvaluation K hKU hreg χ₂ hχ₂ hc₂ L₂ T₂ 0).comp
        (modularLowCut (Real.exp T₁)) :=
  (continuedLocalEvaluation_height_eventuallyEq K hKU hreg χ₁ hχ₁ hc₁ hs₁ hK₁
    χ₂ hχ₂ hc₂ hs₂ hK₂ hL₁ hL₂ hT₁ hT hH₁ hH₂).self_of_nhds

end CuspSchurCoherence
end ConjectureD.Analytic
