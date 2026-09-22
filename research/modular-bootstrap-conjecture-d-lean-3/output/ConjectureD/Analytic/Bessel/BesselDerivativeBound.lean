import ConjectureD.Analytic.Bessel.Bessel

/-!
# Ordinary first moment of the Bessel integral

The differentiated order-zero Bessel integrand has a genuine ordinary integral.
Translation by one retains the sharp exponential factor in its uniform bound.
-/

noncomputable section

namespace ConjectureD.Analytic

open MeasureTheory Set

/-- The positive first moment of the actual order-zero Bessel density. -/
def besselK0FirstMomentIntegrand (t v : ℝ) : ℝ :=
  v * Real.exp (-t * v) / Real.sqrt (v ^ 2 - 1)

/-- Positivity on the ordinary integration domain. -/
theorem besselK0FirstMomentIntegrand_nonneg (t : ℝ) {v : ℝ} (hv : 1 < v) :
    0 ≤ besselK0FirstMomentIntegrand t v := by
  unfold besselK0FirstMomentIntegrand
  positivity

private theorem linear_le_exp_half {t : ℝ} (ht : 0 < t) (v : ℝ) :
    v ≤ (2 / t) * Real.exp (t / 2 * v) := by
  have he := Real.add_one_le_exp (t / 2 * v)
  calc
    v ≤ (2 * Real.exp (t / 2 * v)) / t := (le_div_iff₀ ht).mpr (by nlinarith)
    _ = _ := by ring

/-- Half of the exponential decay absorbs the additional first moment. -/
theorem besselK0FirstMomentIntegrand_le_half {t : ℝ} (ht : 0 < t)
    {v : ℝ} (_hv : 1 < v) :
    besselK0FirstMomentIntegrand t v ≤ (2 / t) * besselK0Integrand (t / 2) v := by
  have h := mul_le_mul_of_nonneg_right (linear_le_exp_half ht v)
    (Real.exp_pos (-t * v)).le
  have he : Real.exp (t / 2 * v) * Real.exp (-t * v) =
      Real.exp (-(t / 2) * v) := by
    rw [← Real.exp_add]
    congr 1
    ring
  rw [mul_assoc, he] at h
  unfold besselK0FirstMomentIntegrand besselK0Integrand
  calc
    _ ≤ ((2 / t) * Real.exp (-(t / 2) * v)) / Real.sqrt (v ^ 2 - 1) :=
      div_le_div_of_nonneg_right h (Real.sqrt_nonneg _)
    _ = _ := by ring

/-- The actual first moment is ordinarily integrable at every positive argument. -/
theorem besselK0FirstMomentIntegrand_integrable {t : ℝ} (ht : 0 < t) :
    IntegrableOn (besselK0FirstMomentIntegrand t) (Ioi 1) := by
  apply ((besselK0_integrable (half_pos ht)).const_mul (2 / t)).mono_nonneg
  · have hm : Measurable (besselK0FirstMomentIntegrand t) := by
      unfold besselK0FirstMomentIntegrand
      fun_prop
    exact hm.aestronglyMeasurable
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
    exact besselK0FirstMomentIntegrand_nonneg t hv
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
    exact besselK0FirstMomentIntegrand_le_half ht hv

private theorem firstMoment_add_one (t w : ℝ) :
    besselK0FirstMomentIntegrand t (w + 1) =
      Real.exp (-t) * ((w + 1) * besselK0ShiftIntegrand t w) := by
  calc
    _ = (w + 1) * besselK0Integrand t (w + 1) := by
      unfold besselK0FirstMomentIntegrand besselK0Integrand
      ring
    _ = _ := by rw [besselK0Integrand_add_one]; ring

private theorem shifted_firstMoment_le {t : ℝ} (ht : 0 < t)
    {w : ℝ} (hw : 0 < w) :
    (w + 1) * besselK0ShiftIntegrand t w ≤
      (1 + 2 / t) * besselK0ShiftIntegrand (t / 2) w := by
  have h1 : 1 ≤ Real.exp (t / 2 * w) := by
    have h := Real.add_one_le_exp (t / 2 * w)
    have hp : 0 ≤ t / 2 * w := by positivity
    linarith
  have h2 := linear_le_exp_half ht w
  have h3 : w + 1 ≤ (1 + 2 / t) * Real.exp (t / 2 * w) := by nlinarith
  have h := mul_le_mul_of_nonneg_right h3 (Real.exp_pos (-t * w)).le
  have he : Real.exp (t / 2 * w) * Real.exp (-t * w) =
      Real.exp (-(t / 2) * w) := by
    rw [← Real.exp_add]
    congr 1
    ring
  rw [mul_assoc, he] at h
  unfold besselK0ShiftIntegrand
  calc
    _ = ((w + 1) * Real.exp (-t * w)) / Real.sqrt (w * (w + 2)) := by ring
    _ ≤ ((1 + 2 / t) * Real.exp (-(t / 2) * w)) /
        Real.sqrt (w * (w + 2)) :=
      div_le_div_of_nonneg_right h (Real.sqrt_nonneg _)
    _ = _ := by ring

/-- Translation retains the exact factor `exp(-t)` in the first-moment integral. -/
theorem besselK0FirstMoment_integral_eq_shift (t : ℝ) :
    (∫ v : ℝ in Ioi 1, besselK0FirstMomentIntegrand t v) =
      Real.exp (-t) * ∫ w : ℝ in Ioi 0, (w + 1) * besselK0ShiftIntegrand t w := by
  have h := ((measurePreserving_add_right (volume : Measure ℝ) 1).restrict_preimage_emb
    (MeasurableEquiv.addRight (1 : ℝ)).measurableEmbedding (Ioi 1)).integral_comp
      (MeasurableEquiv.addRight (1 : ℝ)).measurableEmbedding (besselK0FirstMomentIntegrand t)
  have hs : (fun w : ℝ => w + 1) ⁻¹' Ioi 1 = Ioi 0 := by ext w; simp
  rw [hs] at h
  simpa only [firstMoment_add_one, integral_const_mul] using h.symm

private theorem shifted_firstMoment_integrable {t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun w : ℝ => (w + 1) * besselK0ShiftIntegrand t w) (Ioi 0) := by
  apply ((besselK0ShiftIntegrand_integrable (half_pos ht)).const_mul (1 + 2 / t)).mono_nonneg
  · have hm : Measurable (fun w : ℝ => (w + 1) * besselK0ShiftIntegrand t w) := by
      unfold besselK0ShiftIntegrand
      fun_prop
    exact hm.aestronglyMeasurable
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with w hw
    change 0 < w at hw
    unfold besselK0ShiftIntegrand
    positivity
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with w hw
    exact shifted_firstMoment_le ht hw

/-- Uniform first-moment decay, including the correct small-argument loss. -/
theorem besselK0FirstMoment_integral_le {t : ℝ} (ht : 0 < t) :
    (∫ v : ℝ in Ioi 1, besselK0FirstMomentIntegrand t v) ≤
      Real.sqrt Real.pi * (1 + 2 / t) * (Real.exp (-t) / Real.sqrt t) := by
  have hs : Real.sqrt 2 * Real.sqrt (t / 2) = Real.sqrt t := by
    rw [← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2)]
    congr 1
    ring
  rw [besselK0FirstMoment_integral_eq_shift]
  calc
    _ ≤ Real.exp (-t) *
        ∫ w : ℝ in Ioi 0, (1 + 2 / t) * besselK0ShiftIntegrand (t / 2) w := by
      apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
      exact setIntegral_mono_on (shifted_firstMoment_integrable ht)
        ((besselK0ShiftIntegrand_integrable (half_pos ht)).const_mul _)
        measurableSet_Ioi (fun w hw => shifted_firstMoment_le ht hw)
    _ = Real.exp (-t) * ((1 + 2 / t) *
        ∫ w : ℝ in Ioi 0, besselK0ShiftIntegrand (t / 2) w) := by
      rw [integral_const_mul]
    _ ≤ Real.exp (-t) * ((1 + 2 / t) *
        (Real.sqrt Real.pi / (Real.sqrt 2 * Real.sqrt (t / 2)))) := by
      apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
      exact mul_le_mul_of_nonneg_left (besselK0Shift_integral_le (half_pos ht)) (by positivity)
    _ = _ := by rw [hs]; ring

/-- A fixed square-root-exponential first-moment bound above one. -/
theorem besselK0FirstMoment_integral_le_of_one_le {t : ℝ} (ht : 1 ≤ t) :
    (∫ v : ℝ in Ioi 1, besselK0FirstMomentIntegrand t v) ≤
      (3 * Real.sqrt Real.pi) * (Real.exp (-t) / Real.sqrt t) := by
  have ht0 : 0 < t := lt_of_lt_of_le zero_lt_one ht
  have hdiv : 2 / t ≤ 2 := (div_le_iff₀ ht0).mpr (by linarith)
  calc
    _ ≤ Real.sqrt Real.pi * (1 + 2 / t) * (Real.exp (-t) / Real.sqrt t) :=
      besselK0FirstMoment_integral_le ht0
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      nlinarith [Real.sqrt_nonneg Real.pi]

end ConjectureD.Analytic
