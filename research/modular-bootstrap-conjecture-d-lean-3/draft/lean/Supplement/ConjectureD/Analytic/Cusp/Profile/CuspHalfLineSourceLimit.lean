import ConjectureD.Analytic.Cusp.Profile.CuspHalfLineSourceTruncation
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! The literal logarithmic source cutoffs converge in the original half-line
Hilbert norm. The argument uses ordinary dominated convergence of the squared
tail and does not assume any additional source decay. -/

noncomputable section

namespace ConjectureD.Analytic

open Set MeasureTheory Filter
open scoped Topology

theorem cuspHalfLineSourceTruncation_sub_norm_sq (T : ℝ)
    (f : cuspHalfLineSourceHilbert) :
    ‖cuspHalfLineSourceTruncation T f - f‖ ^ 2 =
      ∫ t : ℝ in Ioi 0, (Ioi T).indicator (fun t => ‖f t‖ ^ 2) t := by
  rw [← real_inner_self_eq_norm_sq, L2.inner_def]
  apply integral_congr_ae
  filter_upwards [Lp.coeFn_sub (cuspHalfLineSourceTruncation T f) f,
    cuspHalfLineSourceTruncation_ae T f] with t hsub hcut
  rw [real_inner_self_eq_norm_sq, hsub, Pi.sub_apply, hcut]
  by_cases ht : t ≤ T
  · simp [Set.indicator, ht, not_lt.mpr ht]
  · simp [Set.indicator, ht, lt_of_not_ge ht]

/-- Every actual half-line L² source is the norm limit of its finite-height
literal truncations. -/
theorem cuspHalfLineSourceTruncation_tendsto (f : cuspHalfLineSourceHilbert) :
    Tendsto (fun T : ℝ => cuspHalfLineSourceTruncation T f) atTop (𝓝 f) := by
  have hint : Integrable (fun t : ℝ => ‖f t‖ ^ 2) (volume.restrict (Ioi 0)) :=
    (Lp.memLp f).norm.integrable_sq
  have hsq : Tendsto (fun T : ℝ => ‖cuspHalfLineSourceTruncation T f - f‖ ^ 2)
      atTop (𝓝 (0 : ℝ)) := by
    simp_rw [cuspHalfLineSourceTruncation_sub_norm_sq]
    have h := tendsto_integral_filter_of_dominated_convergence
      (μ := volume.restrict (Ioi (0 : ℝ))) (l := (atTop : Filter ℝ))
      (F := fun T => (Ioi T).indicator (fun t : ℝ => ‖f t‖ ^ 2))
      (f := fun _ : ℝ => (0 : ℝ)) (fun t : ℝ => ‖f t‖ ^ 2)
      (Eventually.of_forall (fun T => hint.aestronglyMeasurable.indicator measurableSet_Ioi))
      (Eventually.of_forall (fun T => ae_of_all _ (fun t => by
        by_cases ht : T < t
        · simp [Set.indicator, ht]
        · simp [Set.indicator, ht, sq_nonneg (‖f t‖)]))) hint
      (ae_of_all _ (fun t => by
        apply tendsto_const_nhds.congr'
        filter_upwards [eventually_ge_atTop t] with T hT
        simp [Set.indicator, not_lt.mpr hT]))
    simpa only [integral_zero] using h
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have hroot := Real.continuous_sqrt.continuousAt.tendsto.comp hsq
  simpa only [Function.comp_def, Real.sqrt_sq (norm_nonneg _), Real.sqrt_zero] using hroot

end ConjectureD.Analytic
