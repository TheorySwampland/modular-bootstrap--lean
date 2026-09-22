import ConjectureD.Analytic.Cusp.Green.CuspGreenTrace

/-! The actual solution obeys a first-order flux identity and a derivative trace limit. -/
noncomputable section
namespace ConjectureD.Analytic
open MeasureTheory Filter Set
open scoped Topology

/-- The boundary trace is an exponential times the ordinary tail primitive. -/
theorem cuspGreenBoundaryTrace_eq_exp_interval (t T : ℝ) (hT : t ≤ T)
    (κ : ℂ) {f : ℝ → ℂ} (hfT : ∀ u : ℝ, T < u → f u = 0) :
    cuspGreenBoundaryTrace t κ f = Complex.exp (κ * t) *
      ∫ u : ℝ in t..T, Complex.exp (-κ * u) * f u := by
  rw [cuspGreenBoundaryTrace_eq_interval t T hT κ hfT,
    ← intervalIntegral.integral_const_mul]
  apply intervalIntegral.integral_congr
  intro u hu
  dsimp only
  rw [← mul_assoc, ← Complex.exp_add]
  push_cast
  congr 2
  ring

/-- Varying the cut in the actual trace integral gives its forced first-order equation. -/
theorem hasDerivAt_cuspGreenBoundaryTrace_position {f : ℝ → ℂ}
    (hf : Continuous f) (hfc : HasCompactSupport f) (κ : ℂ) (t : ℝ) :
    HasDerivAt (fun v => cuspGreenBoundaryTrace v κ f)
      (κ * cuspGreenBoundaryTrace t κ f - f t) t := by
  obtain ⟨T, htT, hfT⟩ := exists_cuspSource_cutoff hfc t
  have heq : (fun v => cuspGreenBoundaryTrace v κ f) =ᶠ[𝓝 t]
      (fun v => Complex.exp (κ * v) * ∫ u : ℝ in v..T, Complex.exp (-κ * u) * f u) := by
    filter_upwards [Iio_mem_nhds htT] with v hv
    exact cuspGreenBoundaryTrace_eq_exp_interval v T hv.le κ hfT
  have hF : Continuous (fun u : ℝ => Complex.exp (-κ * u) * f u) := by fun_prop
  have hi := intervalIntegral.integral_hasDerivAt_left
    (hF.intervalIntegrable t T) (hF.stronglyMeasurableAtFilter volume (𝓝 t)) hF.continuousAt
  have he : HasDerivAt (fun v : ℝ => Complex.exp (κ * v))
      (κ * Complex.exp (κ * t)) t := by
    simpa only [mul_one, mul_comm, id_eq] using
      (((hasDerivAt_id (t : ℂ)).const_mul κ).cexp).comp_ofReal
  apply ((he.mul hi).congr_of_eventuallyEq heq).congr_deriv
  rw [cuspGreenBoundaryTrace_eq_exp_interval t T htT.le κ hfT]
  have hc : Complex.exp (κ * t) * Complex.exp (-κ * t) = 1 := by
    rw [← Complex.exp_add, show κ * (t : ℂ) + -κ * t = 0 by ring, Complex.exp_zero]
  calc
    _ = κ * (Complex.exp (κ * t) * ∫ u : ℝ in t..T, Complex.exp (-κ * u) * f u) -
        (Complex.exp (κ * t) * Complex.exp (-κ * t)) * f t := by ring
    _ = _ := by rw [hc, one_mul]

/-- The trace is continuous as the actual boundary height moves. -/
theorem continuous_cuspGreenBoundaryTrace_position {f : ℝ → ℂ}
    (hf : Continuous f) (hfc : HasCompactSupport f) (κ : ℂ) :
    Continuous (fun t => cuspGreenBoundaryTrace t κ f) :=
  continuous_iff_continuousAt.mpr fun t =>
    (hasDerivAt_cuspGreenBoundaryTrace_position hf hfc κ t).continuousAt

/-- Algebra in the finite formula yields the ordinary tail-flux identity. -/
theorem cuspGreenSolutionFormula_flux (t₀ T t : ℝ) (htT : t ≤ T)
    {κ : ℂ} (hκ : κ ≠ 0) {f : ℝ → ℂ} (hfT : ∀ u : ℝ, T < u → f u = 0) :
    cuspGreenSolutionFormulaDeriv t₀ T κ f t + κ * cuspGreenSolutionFormula t₀ T κ f t =
      cuspGreenBoundaryTrace t κ f := by
  rw [cuspGreenBoundaryTrace_eq_exp_interval t T htT κ hfT]
  unfold cuspGreenSolutionFormulaDeriv cuspGreenSolutionFormula
  field_simp [hκ]
  ring

/-- The actual first derivative plus κ times the solution is the actual remaining source trace. -/
theorem cuspGreenSolution_flux {f : ℝ → ℂ} (hf : Continuous f)
    (hfc : HasCompactSupport f) (t₀ : ℝ) (κ : ℂ) {t : ℝ} (ht : t₀ < t) :
    deriv (cuspGreenSolution t₀ κ f) t + κ * cuspGreenSolution t₀ κ f t =
      cuspGreenBoundaryTrace t κ f := by
  obtain ⟨T, htT, hfT⟩ := exists_cuspSource_cutoff hfc t
  by_cases hκ : κ = 0
  · subst κ
    simp only [zero_mul, add_zero]
    have heq : cuspGreenSolution t₀ 0 f =ᶠ[𝓝 t] cuspGreenThresholdFormula t₀ T f := by
      filter_upwards [Ioo_mem_nhds ht htT] with v hv
      exact cuspGreenSolution_zero_eq_formula t₀ T v hv.1.le hv.2.le hf hfT
    rw [heq.deriv.eq_of_nhds, (hasDerivAt_cuspGreenThresholdFormula t₀ T hf t).deriv,
      cuspGreenBoundaryTrace_eq_interval t T htT.le 0 hfT]
    simp
  · have heq : cuspGreenSolution t₀ κ f =ᶠ[𝓝 t] cuspGreenSolutionFormula t₀ T κ f := by
      filter_upwards [Ioo_mem_nhds ht htT] with v hv
      exact cuspGreenSolution_eq_formula t₀ T v hv.1.le hv.2.le hκ hf hfT
    rw [heq.deriv.eq_of_nhds, heq.eq_of_nhds, deriv_cuspGreenSolutionFormula t₀ T hκ hf t]
    exact cuspGreenSolutionFormula_flux t₀ T t htT.le hκ hfT

/-- The ordinary interior derivative tends to the certified one-sided boundary trace. -/
theorem cuspGreenSolution_deriv_tendsto_boundary {f : ℝ → ℂ} (hf : Continuous f)
    (hfc : HasCompactSupport f) (t₀ : ℝ) (κ : ℂ) :
    Tendsto (deriv (cuspGreenSolution t₀ κ f)) (𝓝[>] t₀)
      (𝓝 (cuspGreenBoundaryTrace t₀ κ f)) := by
  have htr : Tendsto (fun t => cuspGreenBoundaryTrace t κ f) (𝓝[>] t₀)
      (𝓝 (cuspGreenBoundaryTrace t₀ κ f)) :=
    ((continuous_cuspGreenBoundaryTrace_position hf hfc κ).tendsto t₀).mono_left
      nhdsWithin_le_nhds
  have hs := (cuspGreenSolution_tendsto_boundary_all hf hfc t₀ κ).const_mul κ
  have hh := htr.sub hs
  simp only [mul_zero, sub_zero] at hh
  apply hh.congr'
  filter_upwards [self_mem_nhdsWithin] with t ht
  have he := cuspGreenSolution_flux hf hfc t₀ κ ht
  linear_combination -he

end ConjectureD.Analytic
