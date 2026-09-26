import ConjectureD.Analytic.Cusp.Green.CuspGreenBoundaryData
import ConjectureD.Analytic.Cusp.Green.CuspGreenBoundaryHeight
import Supplement.ConjectureD.Analytic.Cusp.Green.CuspGreenTraceFlux

/-! Scalar boundary identities for the actual Green solution and outgoing mode. -/
noncomputable section
namespace ConjectureD.Analytic
open MeasureTheory Filter Set
open scoped Topology

/-- The outgoing mode times the actual remaining source trace. -/
def cuspGreenWeightedFlux (t₀ : ℝ) (κ : ℂ) (f : ℝ → ℂ) (t : ℝ) : ℂ :=
  cuspBoundaryMode t₀ κ 1 t * cuspGreenBoundaryTrace t κ f

/-- Its derivative is the negative weighted source, by ordinary differentiation. -/
theorem hasDerivAt_cuspGreenWeightedFlux {f : ℝ → ℂ} (hf : Continuous f)
    (hfc : HasCompactSupport f) (t₀ : ℝ) (κ : ℂ) (t : ℝ) :
    HasDerivAt (cuspGreenWeightedFlux t₀ κ f)
      (-(cuspBoundaryMode t₀ κ 1 t * f t)) t := by
  apply ((hasDerivAt_cuspBoundaryMode t₀ κ 1 t).mul
    (hasDerivAt_cuspGreenBoundaryTrace_position hf hfc κ t)).congr_deriv
  ring

/-- On the physical interior the flux is the actual bilinear Wronskian. -/
theorem cuspGreenWeightedFlux_eq_wronskian {f : ℝ → ℂ} (hf : Continuous f)
    (hfc : HasCompactSupport f) (t₀ : ℝ) (κ : ℂ) {t : ℝ} (ht : t₀ < t) :
    cuspGreenWeightedFlux t₀ κ f t =
      cuspBoundaryMode t₀ κ 1 t * deriv (cuspGreenSolution t₀ κ f) t -
        deriv (cuspBoundaryMode t₀ κ 1) t * cuspGreenSolution t₀ κ f t := by
  rw [(hasDerivAt_cuspBoundaryMode t₀ κ 1 t).deriv]
  unfold cuspGreenWeightedFlux
  rw [← cuspGreenSolution_flux hf hfc t₀ κ ht]
  ring

/-- The ordinary Green boundary identity, valid through the threshold parameter. -/
theorem cuspGreenWeightedFlux_integral_identity {f : ℝ → ℂ} (hf : Continuous f)
    (hfc : HasCompactSupport f) (t₀ a b : ℝ) (κ : ℂ) :
    (∫ t : ℝ in a..b, cuspBoundaryMode t₀ κ 1 t * f t) =
      cuspGreenWeightedFlux t₀ κ f a - cuspGreenWeightedFlux t₀ κ f b := by
  have hc : Continuous (fun t : ℝ => -(cuspBoundaryMode t₀ κ 1 t * f t)) :=
    ((cuspBoundaryMode_continuous t₀ κ 1).mul hf).neg
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun t _ => hasDerivAt_cuspGreenWeightedFlux hf hfc t₀ κ t)
    (hc.intervalIntegrable a b)
  rw [intervalIntegral.integral_neg] at h
  linear_combination -h

@[simp] theorem cuspGreenWeightedFlux_boundary (t₀ : ℝ) (κ : ℂ) (f : ℝ → ℂ) :
    cuspGreenWeightedFlux t₀ κ f t₀ = cuspGreenBoundaryTrace t₀ κ f := by
  simp [cuspGreenWeightedFlux]

/-- The remaining trace vanishes once the source has ended. -/
theorem cuspGreenBoundaryTrace_eq_zero_above (B t : ℝ) (ht : B ≤ t) (κ : ℂ)
    {f : ℝ → ℂ} (hfB : ∀ u : ℝ, B < u → f u = 0) :
    cuspGreenBoundaryTrace t κ f = 0 := by
  unfold cuspGreenBoundaryTrace
  apply setIntegral_eq_zero_of_forall_eq_zero
  intro u hu
  rw [hfB u (ht.trans_lt hu), mul_zero]

/-- Beyond a support cutoff the actual solution is one outgoing mode, for all κ. -/
theorem cuspGreenSolution_eq_outgoing_at_cutoff {f : ℝ → ℂ} (hf : Continuous f)
    (hfc : HasCompactSupport f) (t₀ B t : ℝ) (hB : t₀ ≤ B) (ht : B ≤ t)
    (κ : ℂ) (hfB : ∀ u : ℝ, B < u → f u = 0) :
    cuspGreenSolution t₀ κ f t =
      Complex.exp (-κ * ((t - B : ℝ) : ℂ)) * cuspGreenSolution t₀ κ f B := by
  rw [cuspGreenSolution_boundaryHeight t₀ B t hB ht κ hf hfc]
  have hz : cuspGreenSolution B κ f t = 0 := by
    unfold cuspGreenSolution
    apply setIntegral_eq_zero_of_forall_eq_zero
    intro u hu
    rw [hfB u hu, mul_zero]
  rw [hz, zero_add]

/-- The actual first derivative is also outgoing beyond the compact source. -/
theorem cuspGreenSolution_deriv_eq_neg_mul_above {f : ℝ → ℂ} (hf : Continuous f)
    (hfc : HasCompactSupport f) (t₀ B : ℝ) (κ : ℂ) {t : ℝ}
    (ht₀ : t₀ < t) (ht : B ≤ t) (hfB : ∀ u : ℝ, B < u → f u = 0) :
    deriv (cuspGreenSolution t₀ κ f) t = -κ * cuspGreenSolution t₀ κ f t := by
  have h := cuspGreenSolution_flux hf hfc t₀ κ ht₀
  rw [cuspGreenBoundaryTrace_eq_zero_above B t ht κ hfB] at h
  linear_combination h

end ConjectureD.Analytic
