import ConjectureD.Analytic.Cusp.Profile.CuspWeightedSchurPhysical
import ConjectureD.Analytic.Cusp.Schur.CuspSchurNearThreshold

/-!
# A uniform bound for the actual weighted local Schur response

For a positive source weight and a fixed finite output window, one neighborhood
has analytic dependence and a uniform operator bound. On its physical side the
same family is the low-height restriction of the actual resolvent, whose value
belongs to the operator domain and satisfies the actual shifted equation.
The threshold conclusion concerns the local output, not a global inverse.
-/

noncomputable section
namespace ConjectureD.Analytic.CuspSchurWeighted
open Set Filter ModularGradient CuspSchurLocal
open scoped Topology

/-- One radius controls the actual weighted local family for every Hilbert
source, including analyticity at zero and the physical equation away from zero. -/
theorem exists_analytic_bounded_continuedLocalSchur {α : ℝ} (hα : 0 < α)
    {L : ℝ} (hL : 0 ≤ L) :
    ∃ ε C : ℝ, 0 < ε ∧ 0 < C ∧
      AnalyticOnNhd ℂ (continuedLocalSchur α hα.le L L) (Metric.ball 0 ε) ∧
      (∀ κ : ℂ, ‖κ‖ < ε → ‖continuedLocalSchur α hα.le L L κ‖ ≤ C) ∧
      (∀ κ : ℂ, ‖κ‖ < ε → ∀ f : ModularHilbert,
        ‖continuedLocalSchur α hα.le L L κ f‖ ≤ C * ‖f‖) ∧
      ∀ κ : ℂ, ‖κ‖ < ε → 0 < κ.re → ∀ f : ModularHilbert,
        ∃ hu : CuspSchur.actualSchurResolvent (parameter κ)
            (cuspWeightedInput α hα.le f) ∈ laplacian.domain,
          continuedLocalSchur α hα.le L L κ f = modularLowCut (Real.exp L)
            (CuspSchur.actualSchurResolvent (parameter κ) (cuspWeightedInput α hα.le f)) ∧
          laplacian ⟨CuspSchur.actualSchurResolvent (parameter κ)
              (cuspWeightedInput α hα.le f), hu⟩ -
            parameter κ • CuspSchur.actualSchurResolvent (parameter κ)
              (cuspWeightedInput α hα.le f) = cuspWeightedInput α hα.le f := by
  let E := continuedLocalSchur α hα.le L L
  have hE : AnalyticAt ℂ E 0 := continuedLocalSchur_analyticAt_zero hα L L
  obtain ⟨ε₀, hε₀, hphysical⟩ := CuspSchur.exists_radius_actualSchur_inverse_physical
  obtain ⟨r, hr, hEr⟩ := hE.exists_ball_analyticOnNhd
  have hnear : ∀ᶠ κ : ℂ in 𝓝 0, ‖E κ‖ < ‖E 0‖ + 1 := by
    have hb : ∀ᶠ x : ℝ in 𝓝 ‖E 0‖, x < ‖E 0‖ + 1 :=
      isOpen_Iio.mem_nhds (by
        change ‖E 0‖ < ‖E 0‖ + 1
        linarith)
    exact hE.continuousAt.norm.tendsto.eventually hb
  obtain ⟨δ, hδ, hδbound⟩ := Metric.eventually_nhds_iff.mp hnear
  let ε := min (1 / 2 : ℝ) (min ε₀ (min r δ))
  let C := ‖E 0‖ + 1
  have hε : 0 < ε := lt_min (by norm_num) (lt_min hε₀ (lt_min hr hδ))
  have hεhalf : ε ≤ 1 / 2 := min_le_left _ _
  have hε₀' : ε ≤ ε₀ := (min_le_right _ _).trans (min_le_left _ _)
  have hεr : ε ≤ r :=
    (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
  have hεδ : ε ≤ δ :=
    (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
  have hC : 0 < C := by dsimp [C]; positivity
  have hbound : ∀ κ : ℂ, ‖κ‖ < ε → ‖E κ‖ ≤ C := by
    intro κ hκ
    exact (hδbound (by simpa only [dist_zero_right] using hκ.trans_le hεδ)).le
  refine ⟨ε, C, hε, hC, hEr.mono (Metric.ball_subset_ball hεr), hbound, ?_, ?_⟩
  · intro κ hκ f
    exact ((E κ).le_opNorm f).trans
      (mul_le_mul_of_nonneg_right (hbound κ hκ) (norm_nonneg f))
  · intro κ hκ hκre f
    have hp : κ ≠ (1 / 2 : ℂ) := by
      intro heq
      have hh := hκ.trans_le hεhalf
      rw [heq] at hh
      norm_num at hh
    obtain ⟨hu, hAu⟩ :=
      (hphysical κ (hκ.trans_le hε₀') hκre).1 (cuspWeightedInput α hα.le f)
    refine ⟨hu, ?_, hAu⟩
    rw [continuedLocalSchur_eq_physical hα hL hL le_rfl hκre hp]
    rfl

end ConjectureD.Analytic.CuspSchurWeighted
