import ConjectureD.Analytic.Poincare.Threshold.PoincareThresholdHessian
import ConjectureD.Analytic.Poincare.Threshold.PoincareThresholdChartPoisson
import ConjectureD.Analytic.Elliptic.EllipticChartC1

noncomputable section
namespace ConjectureD.Analytic.PoincareThresholdC1
open Set MeasureTheory Homogenization UpperHalfPlane ModularElliptic
  PoincareCanonical PoincareThresholdJet EllipticChartC1
  PoincareThresholdChartPoisson
open scoped ContDiff

/-- The canonical full threshold seed is genuinely C1 at every upper point.
All H1, Hessian and Poisson-source inputs are constructed from the actual seed. -/
theorem contDiffAt_one_thresholdSeed (J : ℤ) (τ : UpperHalfPlane) :
    ContDiffAt ℝ 1 (fun w : ℂ => thresholdSeed J (ofComplex w)) (τ : ℂ) := by
  obtain ⟨Q, hcenter, hQH, uR, uI, HR, HI, hRv, hIv⟩ :=
    exists_thresholdSeed_openCube_hessian_data J τ
  have hsub : openCubeSet Q ⊆ scaledClosedCubeSet Q 1 := by
    intro v hv
    have hv' : v ∈ scaledOpenCubeSet Q 1 := by
      simpa only [scaledOpenCubeSet_eq_metricBall Q (by norm_num : (0 : ℝ) < 1),
        one_mul, ball_cubeCenter_eq_openCubeSet] using hv
    exact fun i => (hv' i).le
  have hcl : closure (openCubeSet Q) ⊆ scaledClosedCubeSet Q 1 :=
    closure_minimal hsub (isClosed_scaledClosedCubeSet Q 1)
  have hcompact : IsCompact (closure (openCubeSet Q)) :=
    (isCompact_scaledClosedCubeSet Q (by norm_num : (0 : ℝ) ≤ 1)).of_isClosed_subset
      isClosed_closure hcl
  have hclosedH : ellipticChart (τ : ℂ) '' closure (openCubeSet Q) ⊆ upperHalfPlaneSet :=
    (image_mono hcl).trans hQH
  obtain ⟨fR, _hfR, hPR⟩ := exists_thresholdSeed_chart_weakPoisson J Complex.reCLM τ
    (openCubeSet Q) (isOpen_openCubeSet Q) hcompact hclosedH uR hRv
  obtain ⟨fI, _hfI, hPI⟩ := exists_thresholdSeed_chart_weakPoisson J Complex.imCLM τ
    (openCubeSet Q) (isOpen_openCubeSet Q) hcompact hclosedH uI hIv
  apply contDiffAt_one_of_chart_poisson Q hcenter τ uR uI fR fI HR HI hPR hPI
  · have hcont : ContinuousOn ofComplex upperHalfPlaneSet := by
      apply ofComplex.continuousOn.mono
      intro z hz
      simpa [ofComplex] using hz
    exact ((continuous_thresholdSeed J).comp_continuousOn hcont).mono
      ((image_mono hsub).trans hQH)
  · filter_upwards [hRv, hIv] with v hvR hvI
    rw [hvR, hvI]
    exact Complex.re_add_im _

/-- Actual C1 regularity on the entire upper half-plane, including modular seams. -/
theorem contDiffOn_one_thresholdSeed (J : ℤ) :
    ContDiffOn ℝ 1 (fun w : ℂ => thresholdSeed J (ofComplex w)) upperHalfPlaneSet := by
  intro w hw
  exact (contDiffAt_one_thresholdSeed J ⟨w, hw⟩).contDiffWithinAt

end ConjectureD.Analytic.PoincareThresholdC1
