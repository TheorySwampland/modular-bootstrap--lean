import ConjectureD.Analytic.Cusp.Schur.CuspLocalSchurCoherence

noncomputable section

namespace ConjectureD.Analytic.CuspSchurRestriction

open Set Filter ModularGradient CuspSchurLocal
open scoped Topology ContDiff

/-- Actual continuous linear restriction along inclusion of compact observation sets. -/
def compactObservationRestriction {K₁ K₂ : Set ℂ}
    [CompactSpace K₁] [CompactSpace K₂] (h₁₂ : K₁ ⊆ K₂) :
    C(K₂, ℂ) →L[ℂ] C(K₁, ℂ) :=
  ContinuousMap.compCLM ℂ ℂ (ContinuousMap.inclusion h₁₂)

@[simp] theorem compactObservationRestriction_apply {K₁ K₂ : Set ℂ}
    [CompactSpace K₁] [CompactSpace K₂] (h₁₂ : K₁ ⊆ K₂)
    (f : C(K₂, ℂ)) (z : K₁) :
    compactObservationRestriction h₁₂ f z = f ⟨z, h₁₂ z.property⟩ := rfl

/-- The actual graph-domain restrictions use the same proved continuous
representative, so restricting the larger output gives the smaller output. -/
theorem compactObservationRestriction_laplacianLocalRestriction
    (K₁ K₂ : Set ℂ) [CompactSpace K₁] [CompactSpace K₂]
    (h₁₂ : K₁ ⊆ K₂)
    (hKU₁ : K₁ ⊆ modularInterior) (hreg₁ : K₁ ⊆ closure (interior K₁))
    (hKU₂ : K₂ ⊆ modularInterior) (hreg₂ : K₂ ⊆ closure (interior K₂)) :
    (compactObservationRestriction h₁₂).comp (laplacianLocalRestriction K₂ hKU₂ hreg₂) =
      laplacianLocalRestriction K₁ hKU₁ hreg₁ := by
  apply ContinuousLinearMap.ext
  intro u
  apply ContinuousMap.ext
  intro z
  rfl

/-- With the same cutoff and heights, observation restriction commutes with
the actual continued evaluation for every complex parameter. -/
theorem compactObservationRestriction_continuedLocalEvaluation
    (K₁ K₂ : Set ℂ) [CompactSpace K₁] [CompactSpace K₂]
    (h₁₂ : K₁ ⊆ K₂)
    (hKU₁ : K₁ ⊆ modularInterior) (hreg₁ : K₁ ⊆ closure (interior K₁))
    (hKU₂ : K₂ ⊆ modularInterior) (hreg₂ : K₂ ⊆ closure (interior K₂))
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (L T : ℝ) (κ : ℂ) :
    (compactObservationRestriction h₁₂).comp
        (continuedLocalEvaluation K₂ hKU₂ hreg₂ χ hχ hc L T κ) =
      continuedLocalEvaluation K₁ hKU₁ hreg₁ χ hχ hc L T κ := by
  change ((compactObservationRestriction h₁₂).comp
    (laplacianLocalRestriction K₂ hKU₂ hreg₂)).comp
      (continuedCutoffGraph χ hχ hc L T κ) = _
  rw [compactObservationRestriction_laplacianLocalRestriction K₁ K₂ h₁₂
    hKU₁ hreg₁ hKU₂ hreg₂]
  rfl

/-- Different admissible cutoffs and output heights give the same operator
germ after restricting the larger observation set to the smaller one. -/
theorem continuedLocalEvaluation_restrict_eventuallyEq
    (K₁ K₂ : Set ℂ) [CompactSpace K₁] [CompactSpace K₂]
    (h₁₂ : K₁ ⊆ K₂)
    (hKU₁ : K₁ ⊆ modularInterior) (hreg₁ : K₁ ⊆ closure (interior K₁))
    (hKU₂ : K₂ ⊆ modularInterior) (hreg₂ : K₂ ⊆ closure (interior K₂))
    (χ₁ : ℂ → ℝ) (hχ₁ : ContDiff ℝ ∞ χ₁) (hc₁ : HasCompactSupport χ₁)
    (hs₁ : tsupport χ₁ ⊆ modularInterior) (hK₁ : EqOn χ₁ (fun _ => 1) K₁)
    (χ₂ : ℂ → ℝ) (hχ₂ : ContDiff ℝ ∞ χ₂) (hc₂ : HasCompactSupport χ₂)
    (hs₂ : tsupport χ₂ ⊆ modularInterior) (hK₂ : EqOn χ₂ (fun _ => 1) K₂)
    {L₁ L₂ T : ℝ} (hL₁ : 0 ≤ L₁) (hL₂ : 0 ≤ L₂) (hT : 0 ≤ T)
    (hH₁ : tsupport χ₁ ⊆ {z : ℂ | z.im ≤ Real.exp L₁})
    (hH₂ : tsupport χ₂ ⊆ {z : ℂ | z.im ≤ Real.exp L₂}) :
    (fun κ => (compactObservationRestriction h₁₂).comp
      (continuedLocalEvaluation K₂ hKU₂ hreg₂ χ₂ hχ₂ hc₂ L₂ T κ)) =ᶠ[𝓝 (0 : ℂ)]
      continuedLocalEvaluation K₁ hKU₁ hreg₁ χ₁ hχ₁ hc₁ L₁ T := by
  have hχ₂K₁ : EqOn χ₂ (fun _ => 1) K₁ := fun _ hz => hK₂ (h₁₂ hz)
  have hcoherence := CuspSchurCoherence.continuedLocalEvaluation_eventuallyEq
    K₁ hKU₁ hreg₁ χ₂ hχ₂ hc₂ hs₂ hχ₂K₁ χ₁ hχ₁ hc₁ hs₁ hK₁
      hL₂ hL₁ hT hH₂ hH₁
  filter_upwards [hcoherence] with κ hκ
  exact (compactObservationRestriction_continuedLocalEvaluation K₁ K₂ h₁₂
    hKU₁ hreg₁ hKU₂ hreg₂ χ₂ hχ₂ hc₂ L₂ T κ).trans hκ

/-- The actual threshold output is coherent under restriction of observation sets. -/
theorem continuedLocalEvaluation_restrict_zero_eq
    (K₁ K₂ : Set ℂ) [CompactSpace K₁] [CompactSpace K₂]
    (h₁₂ : K₁ ⊆ K₂)
    (hKU₁ : K₁ ⊆ modularInterior) (hreg₁ : K₁ ⊆ closure (interior K₁))
    (hKU₂ : K₂ ⊆ modularInterior) (hreg₂ : K₂ ⊆ closure (interior K₂))
    (χ₁ : ℂ → ℝ) (hχ₁ : ContDiff ℝ ∞ χ₁) (hc₁ : HasCompactSupport χ₁)
    (hs₁ : tsupport χ₁ ⊆ modularInterior) (hK₁ : EqOn χ₁ (fun _ => 1) K₁)
    (χ₂ : ℂ → ℝ) (hχ₂ : ContDiff ℝ ∞ χ₂) (hc₂ : HasCompactSupport χ₂)
    (hs₂ : tsupport χ₂ ⊆ modularInterior) (hK₂ : EqOn χ₂ (fun _ => 1) K₂)
    {L₁ L₂ T : ℝ} (hL₁ : 0 ≤ L₁) (hL₂ : 0 ≤ L₂) (hT : 0 ≤ T)
    (hH₁ : tsupport χ₁ ⊆ {z : ℂ | z.im ≤ Real.exp L₁})
    (hH₂ : tsupport χ₂ ⊆ {z : ℂ | z.im ≤ Real.exp L₂}) :
    (compactObservationRestriction h₁₂).comp
        (continuedLocalEvaluation K₂ hKU₂ hreg₂ χ₂ hχ₂ hc₂ L₂ T 0) =
      continuedLocalEvaluation K₁ hKU₁ hreg₁ χ₁ hχ₁ hc₁ L₁ T 0 :=
  (continuedLocalEvaluation_restrict_eventuallyEq K₁ K₂ h₁₂ hKU₁ hreg₁ hKU₂ hreg₂
    χ₁ hχ₁ hc₁ hs₁ hK₁ χ₂ hχ₂ hc₂ hs₂ hK₂ hL₁ hL₂ hT hH₁ hH₂).self_of_nhds

end ConjectureD.Analytic.CuspSchurRestriction
