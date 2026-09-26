import ConjectureD.Analytic.Poincare.Continuation.PoincareCompactSuperposition
import ConjectureD.Analytic.Poincare.Continuation.PoincareCompactSeedLocalBound

/-! Full-region norm analyticity of the actual ordinary signed compact row. -/
noncomputable section
namespace ConjectureD.Analytic.PoincareEnergyContinuation
open Set Filter MeasureTheory UpperHalfPlane PoincareCanonical DominatedAnalytic
open scoped Topology

/-- Every bounded physical signed row gives a genuine norm-analytic C(K) family
on the whole constructed continuation region. All domination and slice
regularity are proved for the literal seed before the signed integral is used. -/
theorem analyticOnNhd_rowContinuationOn (K : Set ℂ) [CompactSpace K]
    (hKH : K ⊆ upperHalfPlaneSet) (ν : SignedMeasure ℝ) (J : ℤ) (B : ℝ)
    (hs : ∀ᵐ E ∂ν.variation, |(J : ℝ)| ≤ E ∧ E ≤ B) :
    AnalyticOnNhd ℂ (rowContinuationOn K hKH ν J)
      (continuationRegion (chosenContinuation K hKH).radius) := by
  intro κ0 hκ0
  let := signedMeasure_isFiniteMeasure_variation ν
  obtain ⟨r, C, hr, _hC, hsub, hbound⟩ :=
    exists_continuedSeedOn_local_norm_bound K hKH B J hκ0
  apply analyticAt_signedIntegral_of_dominated (r := r) (bound := fun _ : ℝ => C) hr
  · intro κ hκ
    exact (continuous_continuedSeedOn_realEnergy K hKH J
      (re_gt_neg_half_of_mem_continuation (chosenContinuation K hKH) (hsub hκ))).aestronglyMeasurable
  · exact Eventually.of_forall fun E =>
      (analyticOnNhd_continuedSeedOn K hKH E J).mono hsub
  · filter_upwards [hs] with E hE
    have hE0 : 0 ≤ E := (abs_nonneg (J : ℝ)).trans hE.1
    have hnorm : ‖(E : ℂ)‖ ≤ B := by
      simpa only [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hE0] using hE.2
    exact hbound E hnorm
  · exact integrable_const _

end ConjectureD.Analytic.PoincareEnergyContinuation
