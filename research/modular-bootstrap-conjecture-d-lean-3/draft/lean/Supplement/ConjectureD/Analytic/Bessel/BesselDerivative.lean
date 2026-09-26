import Supplement.ConjectureD.Analytic.Bessel.BesselDerivativeBound
import Mathlib.Analysis.Calculus.ParametricIntegral

/-!
# Differentiation of the actual order-zero Bessel integral

The first-moment integral supplies an integrable bound on a neighborhood of
every positive parameter. Differentiation therefore concerns the convergent
ordinary integral defining `besselK0`.
-/

noncomputable section

namespace ConjectureD.Analytic

open Real MeasureTheory Set Filter
open scoped Topology

/-- Differentiate the actual integrand with its fixed endpoint denominator. -/
theorem besselK0Integrand_hasDerivAt (t v : ℝ) :
    HasDerivAt (fun s ↦ besselK0Integrand s v)
      (-besselK0FirstMomentIntegrand t v) t := by
  have h := (((hasDerivAt_id t).neg.mul_const v).exp).div_const (Real.sqrt (v ^ 2 - 1))
  convert h using 1
  · rfl
  · dsimp only [besselK0FirstMomentIntegrand, id_eq, Pi.neg_apply]
    ring

/-- The positive first moment decreases as the positive exponential parameter increases. -/
theorem besselK0FirstMomentIntegrand_antitone {s t v : ℝ}
    (hv : 1 < v) (hst : s ≤ t) :
    besselK0FirstMomentIntegrand t v ≤ besselK0FirstMomentIntegrand s v := by
  unfold besselK0FirstMomentIntegrand
  apply div_le_div_of_nonneg_right _ (Real.sqrt_nonneg _)
  exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by nlinarith)) (by linarith)

/-- The defining ordinary Bessel integral can be differentiated at every positive argument. -/
theorem besselK0_hasDerivAt {t : ℝ} (ht : 0 < t) :
    HasDerivAt besselK0
      (-(∫ v : ℝ in Ioi 1, besselK0FirstMomentIntegrand t v)) t := by
  have h := hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (𝕜 := ℝ) (E := ℝ) (μ := volume.restrict (Ioi (1 : ℝ))) (F := besselK0Integrand)
    (F' := fun s v ↦ -besselK0FirstMomentIntegrand s v)
    (bound := besselK0FirstMomentIntegrand (t / 2))
    (s := Ioi (t / 2)) (x₀ := t)
    (Ioi_mem_nhds (by linarith : t / 2 < t))
    (Filter.Eventually.of_forall (fun s ↦ by
      have hm : Measurable (besselK0Integrand s) := by
        unfold besselK0Integrand
        fun_prop
      exact hm.aestronglyMeasurable))
    (besselK0_integrable ht)
    (by
      have hm : Measurable (fun v ↦ -besselK0FirstMomentIntegrand t v) := by
        unfold besselK0FirstMomentIntegrand
        fun_prop
      exact hm.aestronglyMeasurable)
    (by
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
      intro s hs
      rw [norm_neg, Real.norm_eq_abs,
        abs_of_nonneg (besselK0FirstMomentIntegrand_nonneg s hv)]
      exact besselK0FirstMomentIntegrand_antitone hv hs.le)
    (besselK0FirstMomentIntegrand_integrable (half_pos ht))
    (by
      filter_upwards with v
      intro s _
      exact besselK0Integrand_hasDerivAt s v)
  convert h.2 using 1
  · rfl
  · rw [integral_neg]

theorem deriv_besselK0 {t : ℝ} (ht : 0 < t) :
    deriv besselK0 t = -(∫ v : ℝ in Ioi 1, besselK0FirstMomentIntegrand t v) :=
  (besselK0_hasDerivAt ht).deriv

theorem differentiableOn_besselK0 : DifferentiableOn ℝ besselK0 (Ioi 0) :=
  fun _ ht ↦ (besselK0_hasDerivAt ht).differentiableAt.differentiableWithinAt

theorem continuousOn_besselK0 : ContinuousOn besselK0 (Ioi 0) :=
  differentiableOn_besselK0.continuousOn

/-- The same integrable first-moment bound proves continuity of the derivative integral. -/
theorem continuousAt_besselK0FirstMoment_integral {t : ℝ} (ht : 0 < t) :
    ContinuousAt (fun s ↦ ∫ v : ℝ in Ioi 1, besselK0FirstMomentIntegrand s v) t := by
  apply continuousAt_of_dominated
    (bound := besselK0FirstMomentIntegrand (t / 2))
  · exact Filter.Eventually.of_forall fun s ↦ by
      have hm : Measurable (besselK0FirstMomentIntegrand s) := by
        unfold besselK0FirstMomentIntegrand
        fun_prop
      exact hm.aestronglyMeasurable
  · filter_upwards [Ioi_mem_nhds (by linarith : t / 2 < t)] with s hs
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
    rw [Real.norm_eq_abs, abs_of_nonneg (besselK0FirstMomentIntegrand_nonneg s hv)]
    exact besselK0FirstMomentIntegrand_antitone hv hs.le
  · exact besselK0FirstMomentIntegrand_integrable (half_pos ht)
  · filter_upwards with v
    unfold besselK0FirstMomentIntegrand
    fun_prop

theorem continuousAt_deriv_besselK0 {t : ℝ} (ht : 0 < t) :
    ContinuousAt (deriv besselK0) t := by
  apply (continuousAt_besselK0FirstMoment_integral ht).neg.congr_of_eventuallyEq
  filter_upwards [Ioi_mem_nhds ht] with s hs
  exact deriv_besselK0 hs

theorem continuousOn_deriv_besselK0 : ContinuousOn (deriv besselK0) (Ioi 0) :=
  fun _ ht ↦ (continuousAt_deriv_besselK0 ht).continuousWithinAt

/-- The derivative norm is the actual nonnegative first-moment integral. -/
theorem norm_deriv_besselK0 {t : ℝ} (ht : 0 < t) :
    ‖deriv besselK0 t‖ = ∫ v : ℝ in Ioi 1, besselK0FirstMomentIntegrand t v := by
  rw [deriv_besselK0 ht, norm_neg, Real.norm_eq_abs, abs_of_nonneg]
  apply integral_nonneg_of_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
  exact besselK0FirstMomentIntegrand_nonneg t hv

/-- A uniform positive-argument derivative bound, including the small-argument factor. -/
theorem norm_deriv_besselK0_le {t : ℝ} (ht : 0 < t) :
    ‖deriv besselK0 t‖ ≤ Real.sqrt Real.pi * (1 + 2 / t) *
      (Real.exp (-t) / Real.sqrt t) := by
  rw [norm_deriv_besselK0 ht]
  exact besselK0FirstMoment_integral_le ht

/-- On arguments at least one, the derivative has the same square-root exponential scale. -/
theorem norm_deriv_besselK0_le_of_one_le {t : ℝ} (ht : 1 ≤ t) :
    ‖deriv besselK0 t‖ ≤ 3 * Real.sqrt Real.pi * (Real.exp (-t) / Real.sqrt t) := by
  rw [norm_deriv_besselK0 (lt_of_lt_of_le zero_lt_one ht)]
  exact besselK0FirstMoment_integral_le_of_one_le ht

end ConjectureD.Analytic
