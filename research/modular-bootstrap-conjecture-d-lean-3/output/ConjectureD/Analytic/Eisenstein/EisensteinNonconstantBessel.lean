import ConjectureD.Analytic.Eisenstein.EisensteinNonconstantBesselCosh
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# Mellin Gaussian integral and the actual modified Bessel function

The changes of variable below preserve ordinary integrability as well as the
value of the integral.  The definition of `besselK0` remains the integral over
`(1,∞)` used by the arithmetic estimate.
-/

noncomputable section

namespace ConjectureD.Analytic

open Real MeasureTheory Set

private theorem integrable_of_even_Ioi {f : ℝ → ℝ} (heven : ∀ x, f (-x) = f x)
    (h : IntegrableOn f (Ioi 0)) : Integrable f := by
  have hn : IntegrableOn f (Iio 0) := by
    have hn' : IntegrableOn (fun x ↦ f (-x)) (Iio 0) := by
      exact IntegrableOn.comp_neg_Iio (c := (0 : ℝ)) (f := f) (μ := volume)
        (by simpa only [neg_zero] using h)
    exact hn'.congr_fun (fun x _ ↦ heven x) measurableSet_Iio
  have hc : IntegrableOn f (Iic 0) := (integrableOn_Iic_iff_integrableOn_Iio (μ := volume)).mpr hn
  have hu := hc.union h
  simpa only [Iic_union_Ioi, integrableOn_univ] using hu

private theorem integral_of_even_Ioi {f : ℝ → ℝ} (heven : ∀ x, f (-x) = f x)
    (h : IntegrableOn f (Ioi 0)) : (∫ x, f x) = 2 * ∫ x in Ioi 0, f x := by
  have hn : IntegrableOn f (Iio 0) := by
    have hn' : IntegrableOn (fun x ↦ f (-x)) (Iio 0) := by
      exact IntegrableOn.comp_neg_Iio (c := (0 : ℝ)) (f := f) (μ := volume)
        (by simpa only [neg_zero] using h)
    exact hn'.congr_fun (fun x _ ↦ heven x) measurableSet_Iio
  have hc : IntegrableOn f (Iic 0) := (integrableOn_Iic_iff_integrableOn_Iio (μ := volume)).mpr hn
  have heq : (∫ x in Iic 0, f x) = ∫ x in Ioi 0, f x := by
    calc
      _ = ∫ x in Ioi 0, f (-x) := by
        simpa only [neg_zero] using (integral_comp_neg_Ioi 0 f).symm
      _ = _ := setIntegral_congr_fun measurableSet_Ioi (fun x _ ↦ heven x)
  have hadd := intervalIntegral.integral_Iic_add_Ioi hc h
  rw [heq] at hadd
  linarith

private theorem exp_substitution_integrand (c u : ℝ) :
    Real.exp u * (Real.exp (-c * Real.exp u - c / Real.exp u) / Real.exp u) =
      Real.exp (-(2 * c) * Real.cosh u) := by
  rw [mul_div_cancel₀ _ (Real.exp_ne_zero u)]
  congr 1
  rw [Real.cosh_eq, Real.exp_neg]
  ring

/-- The symmetric Gaussian Mellin integrand is genuinely integrable. -/
theorem integrableOn_exp_neg_mul_sub_self_div {c : ℝ} (hc : 0 < c) :
    IntegrableOn (fun t : ℝ ↦ Real.exp (-c * t - c / t) / t) (Ioi 0) := by
  apply (integrable_comp_exp (fun t : ℝ ↦ Real.exp (-c * t - c / t) / t)).mp
  have h := integrable_of_even_Ioi
    (f := fun u : ℝ ↦ Real.exp (-(2 * c) * Real.cosh u))
    (fun u ↦ by rw [Real.cosh_neg]) (besselK0_coshIntegrable (by positivity))
  simpa only [smul_eq_mul, exp_substitution_integrand] using h

/-- The symmetric Gaussian Mellin integral has exactly twice the Bessel normalization. -/
theorem integral_exp_neg_mul_sub_self_div_eq_besselK0 {c : ℝ} (hc : 0 < c) :
    (∫ t : ℝ in Ioi 0, Real.exp (-c * t - c / t) / t) = 2 * besselK0 (2 * c) := by
  rw [← integral_comp_exp, besselK0_eq_coshIntegral]
  simp only [smul_eq_mul, exp_substitution_integrand]
  exact integral_of_even_Ioi (fun u ↦ by rw [Real.cosh_neg])
    (besselK0_coshIntegrable (by positivity))

private theorem gaussian_mellin_scale_integrand {a b c k : ℝ} (hk : k ≠ 0)
    (ha : a * k = c) (hb : b / k = c) (t : ℝ) :
    k * (Real.exp (-a * (k * t) - b / (k * t)) / (k * t)) =
      Real.exp (-c * t - c / t) / t := by
  have he : -a * (k * t) - b / (k * t) = -c * t - c / t := by
    rw [neg_mul, ← mul_assoc, ha, div_mul_eq_div_div, hb]
    ring
  rw [he]
  field_simp

private theorem gaussian_mellin_scale_data {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    0 < Real.sqrt b / Real.sqrt a ∧
      a * (Real.sqrt b / Real.sqrt a) = Real.sqrt (a * b) ∧
      b / (Real.sqrt b / Real.sqrt a) = Real.sqrt (a * b) := by
  have hsa : 0 < Real.sqrt a := Real.sqrt_pos.mpr ha
  have hsb : 0 < Real.sqrt b := Real.sqrt_pos.mpr hb
  refine ⟨div_pos hsb hsa, ?_, ?_⟩
  · rw [Real.sqrt_mul ha.le]
    field_simp
    nlinarith [Real.sq_sqrt ha.le]
  · rw [Real.sqrt_mul ha.le]
    field_simp
    nlinarith [Real.sq_sqrt hb.le]

/-- Ordinary convergence of the actual reciprocal Gaussian Mellin integral. -/
theorem integrableOn_exp_neg_mul_sub_div_div {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    IntegrableOn (fun t : ℝ ↦ Real.exp (-a * t - b / t) / t) (Ioi 0) := by
  obtain ⟨hk, hka, hkb⟩ := gaussian_mellin_scale_data ha hb
  let k : ℝ := Real.sqrt b / Real.sqrt a
  have hscaled : IntegrableOn
      (fun t : ℝ ↦ k * (Real.exp (-a * (k * t) - b / (k * t)) / (k * t))) (Ioi 0) := by
    have h := integrableOn_exp_neg_mul_sub_self_div
      (Real.sqrt_pos.mpr (mul_pos ha hb))
    exact h.congr_fun (fun t _ ↦
      (gaussian_mellin_scale_integrand hk.ne' hka hkb t).symm) measurableSet_Ioi
  have hscaled' : IntegrableOn
      (fun t : ℝ ↦ Real.exp (-a * (k * t) - b / (k * t)) / (k * t)) (Ioi 0) :=
    (integrable_const_mul_iff (isUnit_iff_ne_zero.mpr hk.ne') _).mp hscaled
  have h := (integrableOn_Ioi_comp_mul_left_iff
    (fun t : ℝ ↦ Real.exp (-a * t - b / t) / t) 0 hk).mp hscaled'
  simpa only [mul_zero] using h

/-- Evaluation of the reciprocal Gaussian Mellin integral in the source's Bessel normalization. -/
theorem integral_exp_neg_mul_sub_div_div_eq_besselK0 {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    (∫ t : ℝ in Ioi 0, Real.exp (-a * t - b / t) / t) =
      2 * besselK0 (2 * Real.sqrt (a * b)) := by
  obtain ⟨hk, hka, hkb⟩ := gaussian_mellin_scale_data ha hb
  let k : ℝ := Real.sqrt b / Real.sqrt a
  calc
    _ = k * ∫ t : ℝ in Ioi 0, Real.exp (-a * (k * t) - b / (k * t)) / (k * t) := by
      simpa only [mul_zero, smul_eq_mul] using
        (integral_comp_mul_left_Ioi' (fun t : ℝ ↦ Real.exp (-a * t - b / t) / t) 0 hk).symm
    _ = ∫ t : ℝ in Ioi 0, k * (Real.exp (-a * (k * t) - b / (k * t)) / (k * t)) :=
      (integral_const_mul _ _).symm
    _ = ∫ t : ℝ in Ioi 0,
        Real.exp (-Real.sqrt (a * b) * t - Real.sqrt (a * b) / t) / t :=
      setIntegral_congr_fun measurableSet_Ioi
        (fun t _ ↦ gaussian_mellin_scale_integrand hk.ne' hka hkb t)
    _ = _ := integral_exp_neg_mul_sub_self_div_eq_besselK0
      (Real.sqrt_pos.mpr (mul_pos ha hb))

end ConjectureD.Analytic
