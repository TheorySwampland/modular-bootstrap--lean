import ConjectureD.Analytic.Spatial.SpatialOrbitThresholdEvaluation
import ConjectureD.Analytic.Spatial.SpatialOrbitPhysicalValue
import ConjectureD.Analytic.Cusp.Schur.CuspSchurPhysicalGraphAnalytic
import ConjectureD.Analytic.Foundation.AnalyticBallGlue
import ConjectureD.Analytic.Poincare.Continuation.PoincareContinuationRegion

noncomputable section
namespace ConjectureD.Analytic.SpatialPoint

open Set Filter MeasureTheory ModularGradient UpperHalfPlane CuspSchurLocal Dirichlet
open CuspSchurPhysicalGraphAnalytic PoincareCanonical
open scoped ContDiff Topology

/-- The actual compactly observed spatial graph response at `s = κ + 1/2`.
The input unweights to the literal convergent shifted point source. -/
def spatialOrbitPhysicalEvaluation
    (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hsχ : tsupport χ ⊆ upperHalfPlaneSet)
    (U : Set ℂ) (hU : IsOpen U) (hχU : EqOn χ (fun _ => 1) U)
    (K : Set ℂ) [CompactSpace K] (hKU : K ⊆ U)
    (w : UpperHalfPlane) (κ : ℂ) : C(K, ℂ) :=
  laplacianUpperCompactRestriction χ hχ hc hsχ U hU hχU K hKU
    (actualSchurGraphResolvent κ
      (cuspWeightedInput (1 / 4) (by norm_num)
        (spatialOrbitThresholdInput (κ + 1 / 2) w)))

theorem analyticAt_spatialOrbitPhysicalEvaluation
    (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hsχ : tsupport χ ⊆ upperHalfPlaneSet)
    (U : Set ℂ) (hU : IsOpen U) (hχU : EqOn χ (fun _ => 1) U)
    (K : Set ℂ) [CompactSpace K] (hKU : K ⊆ U)
    (w : UpperHalfPlane) {κ : ℂ} (hκ : 0 < κ.re) (hp : κ ≠ (1 / 2 : ℂ)) :
    AnalyticAt ℂ (spatialOrbitPhysicalEvaluation χ hχ hc hsχ U hU hχU K hKU w) κ := by
  have hshift : AnalyticAt ℂ (fun k : ℂ => k + 1 / 2) κ :=
    analyticAt_id.add analyticAt_const
  have hpos : 0 < (κ + 1 / 2).re := by
    simp only [Complex.add_re, Complex.div_ofNat_re, Complex.one_re]
    linarith
  have hsource := (analyticAt_spatialOrbitThresholdInput w hpos).comp
    (f := fun k : ℂ => k + 1 / 2) (x := κ) hshift
  have hinput := ((cuspWeightedInput (1 / 4) (by norm_num)).analyticAt _).comp hsource
  have hgraph := actualSchurGraphResolvent_analyticAt_physical hκ hp
  have happly := ((ContinuousLinearMap.apply ℂ LaplacianGraphDomain).analyticAt_bilinear _).comp₂
    hinput hgraph
  exact ((laplacianUpperCompactRestriction χ hχ hc hsχ U hU hχU K hKU).analyticAt _).comp
    happly

theorem spatialOrbitPhysicalEvaluation_eq_gradientLift
    (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hsχ : tsupport χ ⊆ upperHalfPlaneSet)
    (U : Set ℂ) (hU : IsOpen U) (hχU : EqOn χ (fun _ => 1) U)
    (K : Set ℂ) [CompactSpace K] (hKU : K ⊆ U)
    (w : UpperHalfPlane) {κ : ℂ} (hκ : 0 < κ.re) (hp : κ ≠ (1 / 2 : ℂ))
    (hu : CuspSchur.actualSchurResolvent ((κ + 1 / 2) * (1 - (κ + 1 / 2)))
      ((κ + 1 / 2) ^ 2 • spatialOrbitPointSource (κ + 1 / 2 + 1) w) ∈ laplacian.domain) :
    spatialOrbitPhysicalEvaluation χ hχ hc hsχ U hU hχU K hKU w κ =
      laplacianUpperCompactRestriction χ hχ hc hsχ U hU hχU K hKU
        (gradientLift laplacian
          ⟨CuspSchur.actualSchurResolvent ((κ + 1 / 2) * (1 - (κ + 1 / 2)))
            ((κ + 1 / 2) ^ 2 • spatialOrbitPointSource (κ + 1 / 2 + 1) w), hu⟩) := by
  unfold spatialOrbitPhysicalEvaluation
  rw [actualSchurGraphResolvent_eq_gradientLift_physical hκ hp]
  apply congrArg (laplacianUpperCompactRestriction χ hχ hc hsχ U hU hχU K hKU)
  apply congrArg (gradientLift laplacian)
  apply Subtype.ext
  change CuspSchur.actualSchurResolvent ((1 / 4 : ℂ) - κ ^ 2)
      (cuspWeightedInput (1 / 4) (by norm_num)
        (spatialOrbitThresholdInput (κ + 1 / 2) w)) =
    CuspSchur.actualSchurResolvent ((κ + 1 / 2) * (1 - (κ + 1 / 2)))
      ((κ + 1 / 2) ^ 2 • spatialOrbitPointSource (κ + 1 / 2 + 1) w)
  have hpos : 0 < (κ + 1 / 2).re := by
    simp only [Complex.add_re, Complex.div_ofNat_re, Complex.one_re]
    linarith
  rw [cuspWeightedInput_spatialOrbitThresholdInput _ hpos]
  rw [show (1 / 4 : ℂ) - κ ^ 2 = (κ + 1 / 2) * (1 - (κ + 1 / 2)) by ring]

/-- In the original convergence half-plane the physical graph family is the
literal orbit kernel, including every point of a thin compact observation. -/
theorem spatialOrbitPhysicalEvaluation_eq_orbitKernel
    (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hsχ : tsupport χ ⊆ upperHalfPlaneSet)
    (U : Set ℂ) (hU : IsOpen U) (hχU : EqOn χ (fun _ => 1) U)
    (K : Set ℂ) [CompactSpace K] (hKU : K ⊆ U)
    (w : UpperHalfPlane) {κ : ℂ} (hs : 1 < (κ + 1 / 2).re)
    (z : UpperHalfPlane) (hz : (z : ℂ) ∈ K) :
    spatialOrbitPhysicalEvaluation χ hχ hc hsχ U hU hχU K hKU w κ
      ⟨(z : ℂ), hz⟩ = spatialOrbitKernel (κ + 1 / 2) z w := by
  have hκ : 0 < κ.re := by
    simp only [Complex.add_re, Complex.div_ofNat_re, Complex.one_re] at hs
    linarith
  have hp : κ ≠ (1 / 2 : ℂ) := by
    intro he
    rw [he] at hs
    norm_num at hs
  obtain ⟨hdom, _⟩ := exists_spatialOrbitPoint_laplacian (κ + 1 / 2) hs w
  have hgraph : actualSchurGraphResolvent κ
      (cuspWeightedInput (1 / 4) (by norm_num)
        (spatialOrbitThresholdInput (κ + 1 / 2) w)) =
      gradientLift laplacian ⟨spatialOrbitPointSource (κ + 1 / 2) w, hdom⟩ := by
    apply gradientEmbedding_injective laplacian
    rw [gradientEmbedding_lift]
    change ((gradientEmbedding laplacian).comp (actualSchurGraphResolvent κ)) _ = _
    rw [actualSchurGraphResolvent_embedding_physical hκ hp,
      cuspWeightedInput_spatialOrbitThresholdInput _ (by linarith : 0 < (κ + 1 / 2).re),
      show (1 / 4 : ℂ) - κ ^ 2 = (κ + 1 / 2) * (1 - (κ + 1 / 2)) by ring]
    exact actualSchurResolvent_spatialOrbitPointSource (κ + 1 / 2) hs w
  unfold spatialOrbitPhysicalEvaluation
  rw [hgraph]
  exact laplacianUpperCompactRestriction_spatialOrbitPointSource
    χ hχ hc hsχ U hU hχU K hKU (κ + 1 / 2) hs w hdom z hz

/-- The threshold evaluator and the global physical graph response glue into
one actual norm-analytic compact-observation family on a connected region. -/
theorem exists_spatialOrbitContinuedEvaluation
    (K : Set ℂ) [CompactSpace K] (hKH : K ⊆ upperHalfPlaneSet) :
    ∃ (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
      (hsχ : tsupport χ ⊆ upperHalfPlaneSet) (U : Set ℂ) (hU : IsOpen U)
      (hχU : EqOn χ (fun _ => 1) U) (hKU : K ⊆ U)
      (G : UpperHalfPlane → ℂ → C(K, ℂ)) (r : ℝ),
      0 < r ∧ r ≤ 1 / 4 ∧ IsOpen (continuationRegion r) ∧
      IsPreconnected (continuationRegion r) ∧
      (∀ w, AnalyticOnNhd ℂ (G w) (continuationRegion r)) ∧
      (∀ w κ, 0 < κ.re → κ ≠ (1 / 2 : ℂ) →
        G w κ = spatialOrbitPhysicalEvaluation χ hχ hc hsχ U hU hχU K hKU w κ) ∧
      ∀ (w z : UpperHalfPlane) (hz : (z : ℂ) ∈ K),
        G w 0 ⟨(z : ℂ), hz⟩ = spatialThresholdKernel z w := by
  classical
  obtain ⟨χ, hχ, hc, hsχ, U, hU, hχU, hKU, F, r, hr, hr4, hF, hhalf, hphysical⟩ :=
    exists_analytic_spatialOrbitThresholdEvaluation K hKH
  let R (w : UpperHalfPlane) (κ : ℂ) : C(K, ℂ) := F (κ + 1 / 2) w
  let A := spatialOrbitPhysicalEvaluation χ hχ hc hsχ U hU hχU K hKU
  let V : Set ℂ := {κ : ℂ | 0 < κ.re ∧ κ ≠ (1 / 2 : ℂ)}
  let G (w : UpperHalfPlane) : ℂ → C(K, ℂ) := analyticBallGlue r (R w) (A w)
  have hV : IsOpen V :=
    (isOpen_lt continuous_const Complex.continuous_re).inter isOpen_ne
  have hR (w : UpperHalfPlane) : AnalyticOnNhd ℂ (R w) (Metric.ball 0 r) := by
    intro κ hκ
    have hmem : κ + 1 / 2 ∈ Metric.ball (1 / 2 : ℂ) r := by
      simpa only [Metric.mem_ball, dist_eq_norm, add_sub_cancel_right, sub_zero] using hκ
    exact ((hF w).1 _ hmem).comp (f := fun k : ℂ => k + 1 / 2) (x := κ)
      (analyticAt_id.add analyticAt_const : AnalyticAt ℂ (fun k : ℂ => k + 1 / 2) κ)
  have hA (w : UpperHalfPlane) : AnalyticOnNhd ℂ (A w) V := fun κ hκ =>
    analyticAt_spatialOrbitPhysicalEvaluation χ hχ hc hsχ U hU hχU K hKU w hκ.1 hκ.2
  have hRA (w : UpperHalfPlane) : EqOn (R w) (A w) (Metric.ball 0 r ∩ V) := by
    intro κ hκ
    have hn : ‖κ + 1 / 2 - (1 / 2 : ℂ)‖ < r := by
      simpa only [add_sub_cancel_right, Metric.mem_ball, dist_zero_right] using hκ.1
    have hp : 1 / 2 < (κ + 1 / 2).re := by
      simp only [Complex.add_re, Complex.div_ofNat_re, Complex.one_re]
      linarith [hκ.2.1]
    obtain ⟨hu, he⟩ := hphysical (κ + 1 / 2) hn hp w
    exact he.trans
      (spatialOrbitPhysicalEvaluation_eq_gradientLift χ hχ hc hsχ U hU hχU K hKU w
        hκ.2.1 hκ.2.2 hu).symm
  refine ⟨χ, hχ, hc, hsχ, U, hU, hχU, hKU, G, r, hr, hr4,
    isOpen_continuationRegion r, isPreconnected_continuationRegion hr, ?_, ?_, ?_⟩
  · intro w
    exact analyticBallGlue_analyticOnNhd r hV (hR w) (hA w) (hRA w)
  · intro w κ hp hh
    exact analyticBallGlue_eqOn_of_eqOn r (R w) (A w) (hRA w) ⟨hp, hh⟩
  · intro w z hz
    have he : G w 0 = R w 0 :=
      analyticBallGlue_eqOn_ball r (R w) (A w) (Metric.mem_ball_self hr)
    rw [he]
    simpa only [R, zero_add] using (hhalf w z hz).1

end ConjectureD.Analytic.SpatialPoint
