import ConjectureD.Analytic.Elliptic.EllipticGradientBootstrap
import ConjectureD.Analytic.Elliptic.WeakHessianContinuousGradient
import ConjectureD.Analytic.Elliptic.ChartWeakGradientC1

noncomputable section
namespace ConjectureD.Analytic.EllipticChartC1
open Set MeasureTheory Homogenization ModularElliptic LocalWeakHessian
  EllipticGradientBootstrap WeakHessianContinuousGradient
  ChartWeakGradientC1
open scoped ContDiff

/-- One genuine differentiated interior estimate gives C1 of a continuous
complex value whose real and imaginary parts solve the supplied H1-source equations. -/
theorem contDiffAt_one_of_chart_poisson (Q : TriadicCube 2) (hcenter : cubeCenter Q = 0)
    (z : ℂ) (uR uI fR fI : H1Function (openCubeSet Q))
    (HR : HasWeakHessianOn (openCubeSet Q) uR)
    (HI : HasWeakHessianOn (openCubeSet Q) uI)
    (hPR : WeakPoissonEquationOn (openCubeSet Q) uR fR)
    (hPI : WeakPoissonEquationOn (openCubeSet Q) uI fI)
    (f : ℂ → ℂ) (hf : ContinuousOn f (ellipticChart z '' openCubeSet Q))
    (hfa : (fun v => (uR v : ℂ) + (uI v : ℂ) * Complex.I) =ᵐ[volume.restrict (openCubeSet Q)]
      (fun v => f (ellipticChart z v))) : ContDiffAt ℝ 1 f z := by
  have hex (i : Fin 2) :
      ∃ W : Set (Vec 2), IsOpen W ∧ (0 : Vec 2) ∈ W ∧
        W ⊆ scaledOpenCubeSet Q (1 / 2) ∧
        ∃ g : Vec 2 → ℂ, ContinuousOn g W ∧
          g =ᵐ[volume.restrict W]
            (fun v => (uR.grad v i : ℂ) + (uI.grad v i : ℂ) * Complex.I) := by
    obtain ⟨vR, hvR, _hvRg, ⟨HvR⟩⟩ := halfCube_gradient_weakHessian Q uR fR HR hPR i
    obtain ⟨vI, hvI, _hvIg, ⟨HvI⟩⟩ := halfCube_gradient_weakHessian Q uI fI HI hPI i
    obtain ⟨W, hWo, hzero, _hWc, hWU, g, hgc, hga⟩ :=
      exists_local_continuous_pair_halfCube Q hcenter vR vI HvR HvI
    refine ⟨W, hWo, hzero, subset_closure.trans hWU, g, hgc, ?_⟩
    filter_upwards [hga] with v hv
    simpa only [combinedValue, hvR, hvI] using hv
  choose W hWo hzero hWU g hgc hga using hex
  let V := W 0 ∩ W 1
  have hV : IsOpen V := (hWo 0).inter (hWo 1)
  have hVWi (i : Fin 2) : V ⊆ W i := by
    fin_cases i
    · exact inter_subset_left
    · exact inter_subset_right
  have hhalf : scaledOpenCubeSet Q (1 / 2) ⊆ openCubeSet Q := by
    intro v hv
    have hv' : v ∈ scaledOpenCubeSet Q 1 := by
      intro i
      exact (hv i).trans_le (mul_le_mul_of_nonneg_right
        (by norm_num : (1 / 2 : ℝ) ≤ 1) (cubeRadius_pos Q).le)
    simpa only [scaledOpenCubeSet_eq_metricBall Q (by norm_num : (0 : ℝ) < 1),
      one_mul, ball_cubeCenter_eq_openCubeSet] using hv'
  have hVQ : V ⊆ openCubeSet Q := (hVWi 0).trans ((hWU 0).trans hhalf)
  have hzeroV : (0 : Vec 2) ∈ V := ⟨hzero 0, hzero 1⟩
  have hC : ContDiffOn ℝ 1 f (ellipticChart z '' V) :=
    contDiffOn_one_of_chart_h1 z V hV (uR.restrict hV hVQ) (uI.restrict hV hVQ) f
      (hf.mono (image_mono hVQ))
      (ae_restrict_of_ae_restrict_of_subset hVQ hfa) g
      (fun i => (hgc i).mono (hVWi i))
      (fun i => ae_restrict_of_ae_restrict_of_subset (hVWi i) (hga i))
  exact hC.contDiffAt (((ellipticChart z).isOpenMap V hV).mem_nhds
    ⟨0, hzeroV, ellipticChart_zero z⟩)

end ConjectureD.Analytic.EllipticChartC1
