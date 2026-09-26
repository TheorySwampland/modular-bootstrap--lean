import ConjectureD.Analytic.Foundation.UpperWeightedSchurEvaluation
import ConjectureD.Analytic.Cusp.CuspResidualSpinBound
import ConjectureD.Analytic.Cusp.CuspPoincareResidualWeightedInput

noncomputable section
namespace ConjectureD.Analytic.UpperWeightedJet
open Set ModularGradient UpperHalfPlane CuspSchurLocal Dirichlet
open scoped ContDiff

/-- The actual shifted residual has a continuous response on every compact upper
chart, on one analytic disk independent of spin, with at most quadratic spin growth. -/
theorem exists_analytic_upperPoincareResidualResponse (K : Set ℂ) [CompactSpace K]
    (hKH : K ⊆ upperHalfPlaneSet) :
    ∃ (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
      (hs : tsupport χ ⊆ upperHalfPlaneSet) (U : Set ℂ) (hU : IsOpen U)
      (hχU : EqOn χ (fun _ => 1) U) (hKU : K ⊆ U)
      (R : ℤ → ℂ → C(K, ℂ)) (r C : ℝ),
      0 < r ∧ r ≤ 1 / 8 ∧ 0 < C ∧
      (∀ J : ℤ, AnalyticOnNhd ℂ (R J) (Metric.ball 0 r)) ∧
      (∀ (J : ℤ) (κ : ℂ), ‖κ‖ ≤ r → ‖R J κ‖ ≤ C * (1 + (J : ℝ) ^ 2)) ∧
      ∀ (J : ℤ) (κ : ℂ), ‖κ‖ < r → 0 < κ.re →
        ∃ hu : CuspSchur.actualSchurResolvent (parameter κ)
            (cuspPoincareResidualSource J 0 (by norm_num) κ) ∈ laplacian.domain,
          R J κ = laplacianUpperCompactRestriction χ hχ hc hs U hU hχU K hKU
            (gradientLift laplacian
              ⟨CuspSchur.actualSchurResolvent (parameter κ)
                (cuspPoincareResidualSource J 0 (by norm_num) κ), hu⟩) := by
  obtain ⟨χ, hχ, hc, hs, U, hU, hχU, hKU, E, ε, hε, hE, hphysical⟩ :=
    exists_analytic_upperSchurEvaluation K hKH (by norm_num : (0 : ℝ) < 1 / 4)
  let r : ℝ := min (ε / 2) (1 / 8)
  have hr : 0 < r := lt_min (by positivity) (by norm_num)
  have hr8 : r ≤ 1 / 8 := min_le_right _ _
  have hre : r < ε := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hEcontinuous : ContinuousOn E (Metric.closedBall 0 r) := by
    intro κ hκ
    have hn : ‖κ‖ ≤ r := by simpa only [Metric.mem_closedBall, dist_zero_right] using hκ
    exact (hE κ (by simpa only [Metric.mem_ball, dist_zero_right] using hn.trans_lt hre)).continuousAt.continuousWithinAt
  obtain ⟨B, hB⟩ := (isCompact_closedBall (0 : ℂ) r).exists_bound_of_continuousOn hEcontinuous
  obtain ⟨A, hA, hFbound⟩ := cuspPoincareResidualSource_quarter_uniform_spin_bound
  let F (J : ℤ) : ℂ → ModularHilbert := cuspPoincareResidualSource J (1 / 4) (by norm_num)
  let R (J : ℤ) (κ : ℂ) : C(K, ℂ) := E κ (F J κ)
  have hFanalytic (J : ℤ) {κ : ℂ} (hn : ‖κ‖ ≤ r) : AnalyticAt ℂ (F J) κ := by
    apply cuspPoincareResidualSource_analyticAt
    have hl := (abs_le.mp ((Complex.abs_re_le_norm κ).trans (hn.trans hr8))).1
    linarith
  refine ⟨χ, hχ, hc, hs, U, hU, hχU, hKU, R, r, (|B| + 1) * A,
    hr, hr8, by positivity, ?_, ?_, ?_⟩
  · intro J κ hκ
    have hn : ‖κ‖ < r := by simpa only [Metric.mem_ball, dist_zero_right] using hκ
    have hEk := hE κ (by simpa only [Metric.mem_ball, dist_zero_right] using hn.trans hre)
    exact ((ContinuousLinearMap.apply ℂ C(K, ℂ)).analyticAt_bilinear
      (F J κ, E κ)).comp_of_eq ((hFanalytic J hn.le).prod hEk) rfl
  · intro J κ hn
    have hEn : ‖E κ‖ ≤ |B| + 1 :=
      (hB κ (by simpa only [Metric.mem_closedBall, dist_zero_right] using hn)).trans
        (by linarith [le_abs_self B])
    calc
      ‖R J κ‖ ≤ ‖E κ‖ * ‖F J κ‖ := (E κ).le_opNorm _
      _ ≤ (|B| + 1) * (A * (1 + (J : ℝ) ^ 2)) :=
        mul_le_mul hEn (hFbound J κ (hn.trans hr8)) (norm_nonneg _) (by positivity)
      _ = ((|B| + 1) * A) * (1 + (J : ℝ) ^ 2) := by ring
  · intro J κ hn hp
    have he := hphysical κ (hn.trans hre) hp (F J κ)
    have hw : cuspWeightedInput (1 / 4) (by norm_num) (F J κ) =
        cuspPoincareResidualSource J 0 (by norm_num) κ :=
      cuspWeightedInput_poincareResidualSource J (1 / 4) (by norm_num) (by linarith)
    rw [hw] at he
    exact he

end ConjectureD.Analytic.UpperWeightedJet
