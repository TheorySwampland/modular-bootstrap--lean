import ConjectureD.Analytic.Cusp.Green.CuspGreenSolutionAnalytic
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-! The first threshold parameter derivative is a genuine rank-one source moment. -/
noncomputable section
namespace ConjectureD.Analytic
open MeasureTheory Filter Set Metric
open scoped Topology

/-- Differentiating the actual finite kernel integral at the removable point. -/
theorem hasDerivAt_cuspGreen_parameter_zero (t₀ t u : ℝ) :
    HasDerivAt (cuspGreen t₀ t u)
      (-((t - t₀ : ℝ) : ℂ) * ((u - t₀ : ℝ) : ℂ)) 0 := by
  have hF (κ : ℂ) : Continuous (fun v : ℝ => Complex.exp (-κ * v)) := by fun_prop
  have hF' (κ : ℂ) : Continuous (fun v : ℝ => -(v : ℂ) * Complex.exp (-κ * v)) := by fun_prop
  have hB : Continuous (fun v : ℝ => ‖v‖ * Real.exp ‖v‖) := by fun_prop
  have hd := intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (μ := volume) (a := |t - u|) (b := t + u - 2 * t₀)
    (F := fun κ : ℂ => fun v : ℝ => Complex.exp (-κ * v))
    (F' := fun κ : ℂ => fun v : ℝ => -(v : ℂ) * Complex.exp (-κ * v))
    (bound := fun v : ℝ => ‖v‖ * Real.exp ‖v‖)
    (ball_mem_nhds (0 : ℂ) (by norm_num : (0 : ℝ) < 1))
    (Eventually.of_forall fun κ => (hF κ).aestronglyMeasurable)
    ((hF 0).intervalIntegrable _ _) (hF' 0).aestronglyMeasurable
    (Eventually.of_forall fun v _ κ hκ => by
      have hk : ‖κ‖ ≤ 1 := (by simpa using hκ : ‖κ‖ < 1).le
      rw [norm_mul, norm_neg, Complex.norm_real]
      apply mul_le_mul_of_nonneg_left _ (norm_nonneg v)
      calc
        ‖Complex.exp (-κ * (v : ℂ))‖ ≤ Real.exp ‖-κ * (v : ℂ)‖ :=
          Complex.norm_exp_le_exp_norm _
        _ ≤ Real.exp ‖v‖ := by
          apply Real.exp_le_exp.mpr
          simpa using mul_le_mul_of_nonneg_right hk (norm_nonneg v))
    (hB.intervalIntegrable _ _)
    (Eventually.of_forall fun v _ κ _ => by
      apply (((hasDerivAt_id κ).neg.mul_const (v : ℂ)).cexp).congr_deriv
      dsimp only [Pi.neg_apply, id_eq]
      ring)
  apply (hd.2.div_const (2 : ℂ)).congr_deriv
  simp only [neg_zero, zero_mul, Complex.exp_zero, mul_one, intervalIntegral.integral_neg]
  rw [intervalIntegral.integral_ofReal, integral_id]
  rcases le_total t u with h | h
  · rw [abs_of_nonpos (sub_nonpos.mpr h)]
    push_cast
    ring
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]
    push_cast
    ring

/-- The source moment appearing at the threshold is an ordinary convergent integral. -/
theorem cuspSourceMoment_integrable (t₀ : ℝ) {f : ℝ → ℂ}
    (hf : Continuous f) (hfc : HasCompactSupport f) :
    Integrable (fun u : ℝ => ((u - t₀ : ℝ) : ℂ) * f u) := by
  apply Continuous.integrable_of_hasCompactSupport _ hfc.mul_left
  fun_prop

/-- The threshold parameter derivative of the genuine response is an explicit source moment. -/
theorem hasDerivAt_cuspGreenSolution_parameter_zero (t₀ t : ℝ) (ht : t₀ ≤ t)
    {f : ℝ → ℂ} (hf : Continuous f) (hfc : HasCompactSupport f) :
    HasDerivAt (fun κ : ℂ => cuspGreenSolution t₀ κ f t)
      (-((t - t₀ : ℝ) : ℂ) *
        ∫ u : ℝ in Ioi t₀, ((u - t₀ : ℝ) : ℂ) * f u) 0 := by
  have hd := (hasDerivAt_cuspGreenSolution_parameter t₀ t ht hf hfc 0).2
  apply hd.congr_deriv
  simp_rw [((hasDerivAt_cuspGreen_parameter_zero t₀ t _).mul_const _).deriv]
  simp_rw [mul_assoc]
  exact integral_const_mul _ _

/-- Past the compact source, the threshold response is exactly its first source moment. -/
theorem cuspGreenSolution_zero_eq_sourceMoment (t₀ T t : ℝ)
    (ht : T ≤ t) {f : ℝ → ℂ}
    (hfT : ∀ u : ℝ, T < u → f u = 0) :
    cuspGreenSolution t₀ 0 f t =
      ∫ u : ℝ in Ioi t₀, ((u - t₀ : ℝ) : ℂ) * f u := by
  simp only [cuspGreenSolution_zero]
  apply setIntegral_congr_fun measurableSet_Ioi
  intro u hu
  dsimp only
  by_cases huT : u ≤ T
  · rw [min_eq_right (huT.trans ht)]
  · simp [hfT u (lt_of_not_ge huT)]

/-- The threshold response tends to the actual first source moment at infinity. -/
theorem cuspGreenSolution_zero_tendsto_sourceMoment (t₀ : ℝ) {f : ℝ → ℂ}
    (hfc : HasCompactSupport f) :
    Tendsto (cuspGreenSolution t₀ 0 f) atTop
      (𝓝 (∫ u : ℝ in Ioi t₀, ((u - t₀ : ℝ) : ℂ) * f u)) := by
  obtain ⟨T, _, hfT⟩ := exists_cuspSource_cutoff hfc t₀
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop T] with t ht
  exact (cuspGreenSolution_zero_eq_sourceMoment t₀ T t ht hfT).symm

/-- A threshold response decays precisely when its actual source moment vanishes. -/
theorem cuspGreenSolution_zero_tendsto_zero_iff (t₀ : ℝ) {f : ℝ → ℂ}
    (hfc : HasCompactSupport f) :
    Tendsto (cuspGreenSolution t₀ 0 f) atTop (𝓝 0) ↔
      (∫ u : ℝ in Ioi t₀, ((u - t₀ : ℝ) : ℂ) * f u) = 0 := by
  constructor
  · intro h
    exact tendsto_nhds_unique (cuspGreenSolution_zero_tendsto_sourceMoment t₀ hfc) h
  · intro h
    simpa only [h] using cuspGreenSolution_zero_tendsto_sourceMoment t₀ hfc

/-- The threshold source moment has an explicit half-line L¹ norm bound. -/
theorem norm_cuspSourceMoment_le (t₀ U : ℝ) (hU : t₀ ≤ U)
    {f : ℝ → ℂ} (hf : Continuous f) (hfc : HasCompactSupport f)
    (hfU : ∀ u : ℝ, U < u → f u = 0) :
    ‖∫ u : ℝ in Ioi t₀, ((u - t₀ : ℝ) : ℂ) * f u‖ ≤
      (U - t₀) * ∫ u : ℝ in Ioi t₀, ‖f u‖ := by
  have h := norm_cuspGreenSolution_on_collar_le t₀ U U 0 U 0 hU le_rfl
    (by simp) hf hfc hfU
  rw [cuspGreenSolution_zero_eq_sourceMoment t₀ U U le_rfl hfU] at h
  simpa only [zero_mul, Real.exp_zero, mul_one] using h

end ConjectureD.Analytic
