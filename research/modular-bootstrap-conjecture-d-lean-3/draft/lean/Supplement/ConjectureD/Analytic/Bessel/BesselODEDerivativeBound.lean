import Supplement.ConjectureD.Analytic.Bessel.BesselDerivativeBound

/-!
# Ordinary second moment of the Bessel integral

The positive second moment is integrable at every positive parameter. Half of
the exponential decay absorbs its extra linear factor, leaving the already
integrable first moment.
-/

noncomputable section

namespace ConjectureD.Analytic

open MeasureTheory Set

/-- The second moment of the actual order-zero Bessel density. -/
def besselK0SecondMomentIntegrand (t v : ℝ) : ℝ :=
  v ^ 2 * Real.exp (-t * v) / Real.sqrt (v ^ 2 - 1)

/-- The second moment is nonnegative, including outside its integration domain. -/
theorem besselK0SecondMomentIntegrand_nonneg (t v : ℝ) :
    0 ≤ besselK0SecondMomentIntegrand t v := by
  unfold besselK0SecondMomentIntegrand
  positivity

/-- Increasing the exponential parameter decreases the second moment on the domain. -/
theorem besselK0SecondMomentIntegrand_antitone {s t v : ℝ}
    (hv : 1 < v) (hst : s ≤ t) :
    besselK0SecondMomentIntegrand t v ≤ besselK0SecondMomentIntegrand s v := by
  unfold besselK0SecondMomentIntegrand
  apply div_le_div_of_nonneg_right _ (Real.sqrt_nonneg _)
  exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by nlinarith)) (sq_nonneg v)

private theorem linear_le_exp_half {t : ℝ} (ht : 0 < t) (v : ℝ) :
    v ≤ (2 / t) * Real.exp (t / 2 * v) := by
  have he := Real.add_one_le_exp (t / 2 * v)
  calc
    v ≤ (2 * Real.exp (t / 2 * v)) / t := (le_div_iff₀ ht).mpr (by nlinarith)
    _ = _ := by ring

/-- Half of the exponential decay absorbs the extra first-moment factor. -/
theorem besselK0SecondMomentIntegrand_le_half {t : ℝ} (ht : 0 < t)
    {v : ℝ} (hv : 1 < v) :
    besselK0SecondMomentIntegrand t v ≤
      (2 / t) * besselK0FirstMomentIntegrand (t / 2) v := by
  have h := mul_le_mul_of_nonneg_right (linear_le_exp_half ht v)
    (show 0 ≤ v * Real.exp (-t * v) by positivity)
  have he : Real.exp (t / 2 * v) * Real.exp (-t * v) =
      Real.exp (-(t / 2) * v) := by
    rw [← Real.exp_add]
    congr 1
    ring
  have h' : v ^ 2 * Real.exp (-t * v) ≤
      (2 / t) * (v * Real.exp (-(t / 2) * v)) := by
    calc
      _ = v * (v * Real.exp (-t * v)) := by ring
      _ ≤ ((2 / t) * Real.exp (t / 2 * v)) * (v * Real.exp (-t * v)) := h
      _ = (2 / t) * (v * (Real.exp (t / 2 * v) * Real.exp (-t * v))) := by ring
      _ = _ := by rw [he]
  unfold besselK0SecondMomentIntegrand besselK0FirstMomentIntegrand
  calc
    _ ≤ ((2 / t) * (v * Real.exp (-(t / 2) * v))) /
        Real.sqrt (v ^ 2 - 1) :=
      div_le_div_of_nonneg_right h' (Real.sqrt_nonneg _)
    _ = _ := by ring

/-- The actual second moment has an ordinary integral at every positive argument. -/
theorem besselK0SecondMomentIntegrand_integrable {t : ℝ} (ht : 0 < t) :
    IntegrableOn (besselK0SecondMomentIntegrand t) (Ioi 1) := by
  apply ((besselK0FirstMomentIntegrand_integrable (half_pos ht)).const_mul (2 / t)).mono_nonneg
  · have hm : Measurable (besselK0SecondMomentIntegrand t) := by
      unfold besselK0SecondMomentIntegrand
      fun_prop
    exact hm.aestronglyMeasurable
  · filter_upwards with v
    exact besselK0SecondMomentIntegrand_nonneg t v
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
    exact besselK0SecondMomentIntegrand_le_half ht hv

end ConjectureD.Analytic
