import Supplement.ConjectureD.Analytic.Bessel.BesselODEDerivativeBound
import Supplement.ConjectureD.Analytic.Bessel.BesselDerivative

/-!
# Second derivative of the actual order-zero Bessel integral

The genuine second-moment integral dominates the parameter derivative locally.
This proves twice differentiability before the separate integration-by-parts
identity identifies the resulting ordinary integral with the Bessel ODE.
-/

noncomputable section

namespace ConjectureD.Analytic

open Real MeasureTheory Set Filter
open scoped Topology

/-- The derivative of the negative first-moment integrand is the actual second moment. -/
theorem neg_besselK0FirstMomentIntegrand_hasDerivAt (t v : ℝ) :
    HasDerivAt (fun s ↦ -besselK0FirstMomentIntegrand s v)
      (besselK0SecondMomentIntegrand t v) t := by
  have h := (((((hasDerivAt_id t).neg.mul_const v).exp).const_mul v).div_const
    (Real.sqrt (v ^ 2 - 1))).neg
  convert h using 1
  · rfl
  · dsimp only [besselK0SecondMomentIntegrand, id_eq, Pi.neg_apply]
    ring

/-- Twice differentiation of the actual Bessel integral, with genuine second-moment convergence. -/
theorem besselK0_deriv_hasDerivAt {t : ℝ} (ht : 0 < t) :
    HasDerivAt (deriv besselK0)
      (∫ v : ℝ in Ioi 1, besselK0SecondMomentIntegrand t v) t := by
  have h := hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (𝕜 := ℝ) (E := ℝ) (μ := volume.restrict (Ioi (1 : ℝ)))
    (F := fun s v ↦ -besselK0FirstMomentIntegrand s v)
    (F' := besselK0SecondMomentIntegrand)
    (bound := besselK0SecondMomentIntegrand (t / 2))
    (s := Ioi (t / 2)) (x₀ := t)
    (Ioi_mem_nhds (by linarith : t / 2 < t))
    (Filter.Eventually.of_forall (fun s ↦ by
      have hm : Measurable (fun v ↦ -besselK0FirstMomentIntegrand s v) := by
        unfold besselK0FirstMomentIntegrand
        fun_prop
      exact hm.aestronglyMeasurable))
    ((besselK0FirstMomentIntegrand_integrable ht).neg)
    (by
      have hm : Measurable (besselK0SecondMomentIntegrand t) := by
        unfold besselK0SecondMomentIntegrand
        fun_prop
      exact hm.aestronglyMeasurable)
    (by
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
      intro s hs
      rw [Real.norm_eq_abs, abs_of_nonneg (besselK0SecondMomentIntegrand_nonneg s v)]
      exact besselK0SecondMomentIntegrand_antitone hv hs.le)
    (besselK0SecondMomentIntegrand_integrable (half_pos ht))
    (by
      filter_upwards with v
      intro s _
      exact neg_besselK0FirstMomentIntegrand_hasDerivAt s v)
  have h' : HasDerivAt
      (fun s ↦ -(∫ v : ℝ in Ioi 1, besselK0FirstMomentIntegrand s v))
      (∫ v : ℝ in Ioi 1, besselK0SecondMomentIntegrand t v) t := by
    convert h.2 using 1
    funext s
    rw [integral_neg]
  apply h'.congr_of_eventuallyEq
  filter_upwards [Ioi_mem_nhds ht] with s hs
  exact deriv_besselK0 hs

theorem deriv_deriv_besselK0_eq_integral {t : ℝ} (ht : 0 < t) :
    deriv (deriv besselK0) t = ∫ v : ℝ in Ioi 1, besselK0SecondMomentIntegrand t v :=
  (besselK0_deriv_hasDerivAt ht).deriv

theorem differentiableOn_deriv_besselK0 : DifferentiableOn ℝ (deriv besselK0) (Ioi 0) :=
  fun _ ht ↦ (besselK0_deriv_hasDerivAt ht).differentiableAt.differentiableWithinAt

/-- Continuity of the actual second-moment integral on the positive parameter axis. -/
theorem continuousAt_besselK0SecondMoment_integral {t : ℝ} (ht : 0 < t) :
    ContinuousAt (fun s ↦ ∫ v : ℝ in Ioi 1, besselK0SecondMomentIntegrand s v) t := by
  apply continuousAt_of_dominated
    (bound := besselK0SecondMomentIntegrand (t / 2))
  · exact Filter.Eventually.of_forall fun s ↦ by
      have hm : Measurable (besselK0SecondMomentIntegrand s) := by
        unfold besselK0SecondMomentIntegrand
        fun_prop
      exact hm.aestronglyMeasurable
  · filter_upwards [Ioi_mem_nhds (by linarith : t / 2 < t)] with s hs
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
    rw [Real.norm_eq_abs, abs_of_nonneg (besselK0SecondMomentIntegrand_nonneg s v)]
    exact besselK0SecondMomentIntegrand_antitone hv hs.le
  · exact besselK0SecondMomentIntegrand_integrable (half_pos ht)
  · filter_upwards with v
    unfold besselK0SecondMomentIntegrand
    fun_prop

theorem continuousAt_deriv_deriv_besselK0 {t : ℝ} (ht : 0 < t) :
    ContinuousAt (deriv (deriv besselK0)) t := by
  apply (continuousAt_besselK0SecondMoment_integral ht).congr_of_eventuallyEq
  filter_upwards [Ioi_mem_nhds ht] with s hs
  exact deriv_deriv_besselK0_eq_integral hs

theorem continuousOn_deriv_deriv_besselK0 :
    ContinuousOn (deriv (deriv besselK0)) (Ioi 0) :=
  fun _ ht ↦ (continuousAt_deriv_deriv_besselK0 ht).continuousWithinAt

end ConjectureD.Analytic
