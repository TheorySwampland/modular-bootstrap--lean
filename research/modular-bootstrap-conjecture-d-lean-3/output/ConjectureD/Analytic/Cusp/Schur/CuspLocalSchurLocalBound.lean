import ConjectureD.Analytic.Cusp.Schur.CuspLocalSchurEvaluation

/-!
# A uniform bound for the actual analytic local evaluation

The existing cutoff-free construction supplies the actual evaluation map and
its physical identity. One smaller radius simultaneously preserves that
identity, analyticity on a whole ball, and an operator-norm bound.
-/

noncomputable section
namespace ConjectureD.Analytic.CuspSchurLocalBound
open Set Filter ModularGradient Dirichlet CuspSchurLocal
open scoped Topology

/-- An actual analytic local evaluation has one uniform operator and output
bound, with the same radius for every Hilbert source and the physical identity. -/
theorem exists_analytic_bounded_localSchurEvaluation (K : Set ℂ) [CompactSpace K]
    (hKU : K ⊆ modularInterior) (hreg : K ⊆ closure (interior K))
    {T : ℝ} (hT : 0 ≤ T) :
    ∃ (E : ℂ → ModularHilbert →L[ℂ] C(K, ℂ)) (ε C : ℝ),
      0 < ε ∧ 0 < C ∧ AnalyticOnNhd ℂ E (Metric.ball 0 ε) ∧
      (∀ κ : ℂ, ‖κ‖ < ε → ‖E κ‖ ≤ C) ∧
      (∀ κ : ℂ, ‖κ‖ < ε → ∀ f : ModularHilbert, ‖E κ f‖ ≤ C * ‖f‖) ∧
      ∀ κ : ℂ, ‖κ‖ < ε → 0 < κ.re → ∀ f : ModularHilbert,
        ∃ hu : CuspSchur.actualSchurResolvent (parameter κ)
            (modularLowCut (Real.exp T) f) ∈ laplacian.domain,
          E κ f = laplacianLocalRestriction K hKU hreg (gradientLift laplacian
            ⟨CuspSchur.actualSchurResolvent (parameter κ)
              (modularLowCut (Real.exp T) f), hu⟩) := by
  obtain ⟨E, ε₀, hε₀, hE, hphysical⟩ :=
    exists_analytic_localSchurEvaluation K hKU hreg hT
  obtain ⟨r, hr, hEr⟩ := hE.exists_ball_analyticOnNhd
  have hnear : ∀ᶠ κ : ℂ in 𝓝 0, ‖E κ‖ < ‖E 0‖ + 1 := by
    have hb : ∀ᶠ x : ℝ in 𝓝 ‖E 0‖, x < ‖E 0‖ + 1 :=
      isOpen_Iio.mem_nhds (by
        change ‖E 0‖ < ‖E 0‖ + 1
        linarith)
    exact hE.continuousAt.norm.tendsto.eventually hb
  obtain ⟨δ, hδ, hδbound⟩ := Metric.eventually_nhds_iff.mp hnear
  let ε := min ε₀ (min r δ)
  let C := ‖E 0‖ + 1
  have hε : 0 < ε := lt_min hε₀ (lt_min hr hδ)
  have hε₀' : ε ≤ ε₀ := min_le_left _ _
  have hεr : ε ≤ r := (min_le_right _ _).trans (min_le_left _ _)
  have hεδ : ε ≤ δ := (min_le_right _ _).trans (min_le_right _ _)
  have hC : 0 < C := by dsimp [C]; positivity
  have hbound : ∀ κ : ℂ, ‖κ‖ < ε → ‖E κ‖ ≤ C := by
    intro κ hκ
    exact (hδbound (by simpa only [dist_zero_right] using hκ.trans_le hεδ)).le
  refine ⟨E, ε, C, hε, hC, hEr.mono (Metric.ball_subset_ball hεr), hbound, ?_, ?_⟩
  · intro κ hκ f
    exact ((E κ).le_opNorm f).trans
      (mul_le_mul_of_nonneg_right (hbound κ hκ) (norm_nonneg f))
  · intro κ hκ hκre f
    exact hphysical κ (hκ.trans_le hε₀') hκre f

end ConjectureD.Analytic.CuspSchurLocalBound
