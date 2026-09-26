import Supplement.ConjectureD.Analytic.Modular.Elliptic.ModularInteriorCompactOperator
import Supplement.ConjectureD.Analytic.Modular.Elliptic.ModularInteriorCompactRellich

/-!
# Compactness of actual interior cutoffs on the modular form domain

The actual graph-core approximation transfers the proved Euclidean Rellich
compactness to the completed modular form domain. No local Sobolev or
compactness hypothesis is assumed.
-/

noncomputable section

namespace ConjectureD.Analytic.ModularGradient

open Set MeasureTheory Filter
open scoped ContDiff Topology

/-- A smooth compact interior cutoff gives an actual compact operator from the
completed modular form domain into the literal local Euclidean L² space. -/
theorem isCompactOperator_cutoffOperator (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ)
    (hc : HasCompactSupport χ) (hs : tsupport χ ⊆ modularInterior)
    (T : Set ℂ) [CompactSpace T] :
    IsCompactOperator (cutoffOperator χ hχ hc hs T) := by
  let S : Set (Lp ℂ 2 (LocalSobolev.restrictedVolume T)) :=
    range (fun F : {F : smoothCore // ‖coreForm F‖ ≤ 2} =>
      cutoffCoreMap χ hχ hs T F.val)
  have hS : TotallyBounded S := totallyBounded_cutoff_core hχ hc hs T (by norm_num)
  refine ⟨closure S, hS.closure.isCompact_of_isClosed isClosed_closure, ?_⟩
  apply mem_of_superset (Metric.ball_mem_nhds (0 : FormDomain) (by norm_num : 0 < (1 : ℝ)))
  intro u hu
  change cutoffOperator χ hχ hc hs T u ∈ closure S
  have hun : ‖u‖ < 1 := by simpa only [Metric.mem_ball, dist_zero_right] using hu
  obtain ⟨F, hF, hb⟩ := exists_coreForm_tendsto_bounded u
  have hlim := (cutoffOperator χ hχ hc hs T).continuous.continuousAt.tendsto.comp hF
  apply mem_closure_of_tendsto hlim
  refine Eventually.of_forall fun n => ?_
  change cutoffOperator χ hχ hc hs T (coreForm (F n)) ∈ S
  rw [cutoffOperator_coreForm]
  exact ⟨⟨F n, by have h := hb n; linarith⟩, rfl⟩

/-- Every form-norm bounded ball has relatively compact actual cutoff image. -/
theorem cutoffOperator_isCompact_closure_image_closedBall
    (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ modularInterior) (T : Set ℂ) [CompactSpace T] (R : ℝ) :
    IsCompact (closure ((cutoffOperator χ hχ hc hs T) '' Metric.closedBall 0 R)) :=
  (isCompactOperator_cutoffOperator χ hχ hc hs T).isCompact_closure_image_closedBall R

end ConjectureD.Analytic.ModularGradient
