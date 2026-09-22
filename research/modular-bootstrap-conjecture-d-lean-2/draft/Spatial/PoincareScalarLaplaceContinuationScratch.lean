import ConjectureD.Analytic.Poincare.Continuation.PoincarePhysicalEnergyGrowth
import ConjectureD.Analytic.Poincare.Continuation.PoincareCompactSuperposition
import ConjectureD.Analytic.Transform.LaplaceDifferenceMajorant

/-!
# Ordinary scalar Laplace differences through threshold

The literal same-parameter scalar energy integral of the actual continued seed
is norm analytic throughout its constructed connected continuation region.
The input height difference supplies the scalar endpoint gain, and the physical
energy growth theorem supplies domination at infinity.
-/

noncomputable section
namespace ConjectureD.Analytic.PoincareEnergyContinuation
open Set Filter MeasureTheory UpperHalfPlane CuspFourierCutoff PoincareCanonical
open DominatedAnalytic
open scoped Topology

/-- The scalar input height difference of the actual compact continued seed. -/
def scalarLaplaceDifferenceOn (K : Set ℂ) [CompactSpace K]
    (hKH : K ⊆ upperHalfPlaneSet) (t d : ℝ) (κ : ℂ) : C(K, ℂ) :=
  ∫ E : ℝ in Ioi 0,
    scalarLaplaceDifferenceWeight (exponent κ) t d E • continuedSeedOn K hKH E 0 κ

private theorem scalar_weight_analytic {E : ℝ} (hE : 0 < E) (t d : ℝ) (κ : ℂ) :
    AnalyticAt ℂ (fun ξ => scalarLaplaceDifferenceWeight (exponent ξ) t d E) κ := by
  exact ((differentiable_scalarLaplaceDifferenceWeight t d hE).analyticAt (exponent κ)).comp
    (by unfold exponent; fun_prop)

private theorem scalar_integrand_measurable (K : Set ℂ) [CompactSpace K]
    (hKH : K ⊆ upperHalfPlaneSet) (t d : ℝ) {κ : ℂ}
    (hκ : κ ∈ continuationRegion (chosenContinuation K hKH).radius) :
    AEStronglyMeasurable
      (fun E : ℝ => scalarLaplaceDifferenceWeight (exponent κ) t d E •
        continuedSeedOn K hKH E 0 κ) (volume.restrict (Ioi 0)) := by
  exact ((continuousOn_scalarLaplaceDifferenceWeight (exponent κ) t d).smul
    (continuous_continuedSeedOn_realEnergy K hKH 0
      (re_gt_neg_half_of_mem_continuation (chosenContinuation K hKH) hκ)).continuousOn).aestronglyMeasurable
        measurableSet_Ioi

/-- Ordinary absolute integrability of the actual scalar energy-side finite difference. -/
theorem integrableOn_scalarLaplaceDifferenceOn (K : Set ℂ) [CompactSpace K]
    (hKH : K ⊆ upperHalfPlaneSet) {t d : ℝ} (ht : 0 < t) (hd : 0 ≤ d) {κ : ℂ}
    (hκ : κ ∈ continuationRegion (chosenContinuation K hKH).radius) :
    IntegrableOn
      (fun E : ℝ => scalarLaplaceDifferenceWeight (exponent κ) t d E •
        continuedSeedOn K hKH E 0 κ) (Ioi 0) := by
  have hs : 0 < (exponent κ).re := by
    have h := re_gt_neg_half_of_mem_continuation (chosenContinuation K hKH) hκ
    norm_num [exponent, Complex.add_re]
    linarith
  obtain ⟨C, hC, hb⟩ := exists_continuedSeedOn_physical_compact_norm_bound K hKH 0
    (isCompact_singleton : IsCompact ({κ} : Set ℂ)) (singleton_subset_iff.mpr hκ)
  apply ((integrableOn_scalarLaplaceDifferenceMajorant hs le_rfl ht d).const_mul C).mono'
  · exact scalar_integrand_measurable K hKH t d hκ
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with E hE
    change 0 < E at hE
    rw [norm_smul]
    calc
      _ ≤ ‖scalarLaplaceDifferenceWeight (exponent κ) t d E‖ * (C * (1 + E)) :=
        mul_le_mul_of_nonneg_left (hb E hE.le κ (mem_singleton κ)) (norm_nonneg _)
      _ = C * (‖scalarLaplaceDifferenceWeight (exponent κ) t d E‖ * (1 + E)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (norm_scalarLaplaceDifferenceWeight_mul_linear_le le_rfl le_rfl hd hE) hC.le

/-- Actual dominated analytic continuation of the scalar finite height difference. -/
theorem analyticOnNhd_scalarLaplaceDifferenceOn (K : Set ℂ) [CompactSpace K]
    (hKH : K ⊆ upperHalfPlaneSet) {t d : ℝ} (ht : 0 < t) (hd : 0 ≤ d) :
    AnalyticOnNhd ℂ (scalarLaplaceDifferenceOn K hKH t d)
      (continuationRegion (chosenContinuation K hKH).radius) := by
  intro κ₀ hκ₀
  obtain ⟨r₀, C, hr₀, hC, hsub₀, hb⟩ :=
    exists_continuedSeedOn_physical_local_norm_bound K hKH 0 hκ₀
  have hs : 0 < (exponent κ₀).re := by
    have h := re_gt_neg_half_of_mem_continuation (chosenContinuation K hKH) hκ₀
    norm_num [exponent, Complex.add_re]
    linarith
  let a : ℝ := (exponent κ₀).re / 2
  let b : ℝ := (exponent κ₀).re + 1
  have ha : 0 < a := half_pos hs
  have hab : a ≤ b := by dsimp [a, b]; linarith
  have hc : Continuous (fun κ : ℂ => (exponent κ).re) :=
    Complex.continuous_re.comp (continuous_const.add continuous_id)
  have hstrip : ∀ᶠ κ in 𝓝 κ₀, a < (exponent κ).re ∧ (exponent κ).re < b :=
    ((isOpen_lt continuous_const hc).inter (isOpen_lt hc continuous_const)).mem_nhds
      (show a < (exponent κ₀).re ∧ (exponent κ₀).re < b from
        ⟨half_lt_self hs, lt_add_one _⟩)
  obtain ⟨r₁, hr₁, hstrip⟩ := Metric.eventually_nhds_iff_ball.mp hstrip
  let r : ℝ := min r₀ r₁
  have hr : 0 < r := lt_min hr₀ hr₁
  have hball₀ : Metric.ball κ₀ r ⊆ Metric.ball κ₀ r₀ :=
    Metric.ball_subset_ball (min_le_left _ _)
  have hball₁ : Metric.ball κ₀ r ⊆ Metric.ball κ₀ r₁ :=
    Metric.ball_subset_ball (min_le_right _ _)
  apply analyticAt_integral_of_dominated (r := r)
    (bound := fun E => C * scalarLaplaceDifferenceMajorant a b t d E) hr
  · intro κ hκ
    exact scalar_integrand_measurable K hKH t d (hsub₀ (hball₀ hκ))
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with E hE
    intro κ hκ
    exact (scalar_weight_analytic hE t d κ).smul
      (analyticOnNhd_continuedSeedOn K hKH E 0 κ (hsub₀ (hball₀ hκ)))
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with E hE
    intro κ hκ
    change 0 < E at hE
    obtain ⟨hka, hkb⟩ := hstrip κ (hball₁ hκ)
    rw [norm_smul]
    calc
      _ ≤ ‖scalarLaplaceDifferenceWeight (exponent κ) t d E‖ * (C * (1 + E)) :=
        mul_le_mul_of_nonneg_left (hb E hE.le κ (hball₀ hκ)) (norm_nonneg _)
      _ = C * (‖scalarLaplaceDifferenceWeight (exponent κ) t d E‖ * (1 + E)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (norm_scalarLaplaceDifferenceWeight_mul_linear_le hka.le hkb.le hd hE) hC.le
  · exact (integrableOn_scalarLaplaceDifferenceMajorant ha hab ht d).const_mul C

end ConjectureD.Analytic.PoincareEnergyContinuation
