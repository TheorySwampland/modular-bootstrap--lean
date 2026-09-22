import ConjectureD.Analytic.Modular.Elliptic.ModularInteriorCompactSmooth
import ConjectureD.Analytic.Modular.Elliptic.ModularInteriorCompactWeight

/-!
# Actual norm bounds for interior cutoffs

A fixed smooth compact interior cutoff controls both the ordinary Euclidean
value energy and derivative energy by actual modular Hilbert norms.
-/

noncomputable section

namespace ConjectureD.Analytic.ModularGradient

open Set MeasureTheory
open scoped ContDiff

theorem exists_cutoff_coefficient_bound {χ : ℂ → ℂ} (hχ : ContDiff ℝ ∞ χ)
    (hc : HasCompactSupport χ) :
    ∃ B : ℝ, 0 < B ∧ ∀ z ∈ tsupport χ,
      ‖χ z‖ ≤ B ∧ |z.im| * ‖χ z‖ ≤ B ∧ |z.im| * ‖fderiv ℝ χ z‖ ≤ B := by
  have hD : Continuous (fderiv ℝ χ) := hχ.continuous_fderiv (by simp)
  have hcont : Continuous (fun z : ℂ =>
      ‖χ z‖ + |z.im| * ‖χ z‖ + |z.im| * ‖fderiv ℝ χ z‖) := by fun_prop
  obtain ⟨C, hC⟩ := hc.bddAbove_image hcont.continuousOn
  refine ⟨max 1 C, lt_of_lt_of_le zero_lt_one (le_max_left _ _), ?_⟩
  intro z hz
  have hb := (hC ⟨z, hz, rfl⟩).trans (le_max_right 1 C)
  have h₁ : 0 ≤ |z.im| * ‖χ z‖ := mul_nonneg (abs_nonneg _) (norm_nonneg _)
  have h₂ : 0 ≤ |z.im| * ‖fderiv ℝ χ z‖ := mul_nonneg (abs_nonneg _) (norm_nonneg _)
  exact ⟨by linarith [norm_nonneg (χ z)], by linarith [norm_nonneg (χ z)],
    by linarith [norm_nonneg (χ z)]⟩

theorem cutoff_weighted_value_le {χ : ℂ → ℂ} {B : ℝ} (_hB : 0 ≤ B)
    (hb : ∀ z ∈ tsupport χ, |z.im| * ‖χ z‖ ≤ B) (F : smoothCore) (z : ℂ) :
    z.im ^ 2 * ‖χ z * F.val z‖ ^ 2 ≤ B ^ 2 * ‖F.val z‖ ^ 2 := by
  by_cases hz : z ∈ tsupport χ
  · calc
      _ = (|z.im| * ‖χ z‖) ^ 2 * ‖F.val z‖ ^ 2 := by
        rw [norm_mul]
        simp only [mul_pow, sq_abs]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_right
        (pow_le_pow_left₀ (mul_nonneg (abs_nonneg _) (norm_nonneg _)) (hb z hz) 2)
        (sq_nonneg _)
  · rw [image_eq_zero_of_notMem_tsupport hz]
    simp only [zero_mul, norm_zero, zero_pow (by norm_num : 2 ≠ 0), mul_zero]
    positivity

theorem cutoff_weighted_derivative_le {χ : ℂ → ℂ} (hχ : ContDiff ℝ ∞ χ)
    (hs : tsupport χ ⊆ modularInterior) {B : ℝ} (_hB : 0 ≤ B)
    (hb : ∀ z ∈ tsupport χ, ‖χ z‖ ≤ B ∧ |z.im| * ‖fderiv ℝ χ z‖ ≤ B)
    (F : smoothCore) (z : ℂ) :
    z.im ^ 2 * ‖fderiv ℝ (fun w => χ w * F.val w) z‖ ^ 2 ≤
      4 * B ^ 2 * (‖F.val z‖ ^ 2 +
        ‖(z.im : ℂ) * fderiv ℝ F.val z 1‖ ^ 2 +
        ‖(z.im : ℂ) * fderiv ℝ F.val z Complex.I‖ ^ 2) := by
  by_cases hz : z ∈ tsupport χ
  · obtain ⟨hχB, hDB⟩ := hb z hz
    have hχsq := pow_le_pow_left₀ (norm_nonneg _) hχB 2
    have hDsq := pow_le_pow_left₀ (mul_nonneg (abs_nonneg _) (norm_nonneg _)) hDB 2
    simp only [mul_pow, sq_abs] at hDsq
    have hp := mul_le_mul_of_nonneg_left (cutoff_norm_fderiv_sq_le hχ hs F z)
      (sq_nonneg z.im)
    have h₁ := mul_le_mul_of_nonneg_right hDsq (sq_nonneg ‖F.val z‖)
    have h₂ := mul_le_mul_of_nonneg_right hχsq
      (mul_nonneg (sq_nonneg z.im)
        (add_nonneg (sq_nonneg ‖fderiv ℝ F.val z 1‖)
          (sq_nonneg ‖fderiv ℝ F.val z Complex.I‖)))
    simp only [norm_mul, Complex.norm_real, Real.norm_eq_abs, mul_pow, sq_abs]
    nlinarith [mul_nonneg (sq_nonneg B) (sq_nonneg ‖F.val z‖)]
  · have hnot : z ∉ tsupport (fun w => χ w * F.val w) :=
      fun h => hz (cutoff_tsupport_subset χ F h)
    rw [fderiv_of_notMem_tsupport ℝ hnot]
    simp only [norm_zero, zero_pow (by norm_num : 2 ≠ 0), mul_zero]
    positivity

theorem cutoff_value_energy_le {χ : ℂ → ℂ} (hs : tsupport χ ⊆ modularInterior)
    {B : ℝ} (hB : 0 ≤ B)
    (hb : ∀ z ∈ tsupport χ, |z.im| * ‖χ z‖ ≤ B) (F : smoothCore) :
    (∫ z : ℂ, ‖χ z * F.val z‖ ^ 2) ≤ B ^ 2 * ‖value F‖ ^ 2 := by
  rw [integral_eq_coordinate_weighted _ (by
    intro z hz
    have hnot : z ∉ tsupport χ := fun h => hz (hs h)
    simp [image_eq_zero_of_notMem_tsupport hnot])]
  calc
    _ ≤ ∫ z, B ^ 2 * ‖F.val z‖ ^ 2 ∂modularCoordinateMeasure := by
      apply integral_mono_of_nonneg
        (Filter.Eventually.of_forall fun _ => mul_nonneg (sq_nonneg _) (sq_nonneg _))
        ((coordinate_core_value_integrable F).const_mul _)
      exact Filter.Eventually.of_forall (cutoff_weighted_value_le hB hb F)
    _ = _ := by rw [integral_const_mul, coordinate_core_value_integral]

theorem cutoff_derivative_energy_le {χ : ℂ → ℂ} (hχ : ContDiff ℝ ∞ χ)
    (hs : tsupport χ ⊆ modularInterior) {B : ℝ} (hB : 0 ≤ B)
    (hb : ∀ z ∈ tsupport χ, ‖χ z‖ ≤ B ∧ |z.im| * ‖fderiv ℝ χ z‖ ≤ B)
    (F : smoothCore) :
    (∫ z : ℂ, ‖fderiv ℝ (fun w => χ w * F.val w) z‖ ^ 2) ≤
      4 * B ^ 2 * (‖value F‖ ^ 2 + ‖coreGradient F‖ ^ 2) := by
  have hv := coordinate_core_value_integrable F
  have hx := coordinate_core_component_integrable 1 (fun G => G.property.2.2.2.1) F
  have hy := coordinate_core_component_integrable Complex.I (fun G => G.property.2.2.2.2) F
  rw [integral_eq_coordinate_weighted _ (by
    intro z hz
    have hnot : z ∉ tsupport (fun w => χ w * F.val w) :=
      fun h => hz (hs (cutoff_tsupport_subset χ F h))
    simp [fderiv_of_notMem_tsupport ℝ hnot])]
  calc
    _ ≤ ∫ z, 4 * B ^ 2 * (‖F.val z‖ ^ 2 +
        ‖(z.im : ℂ) * fderiv ℝ F.val z 1‖ ^ 2 +
        ‖(z.im : ℂ) * fderiv ℝ F.val z Complex.I‖ ^ 2)
          ∂modularCoordinateMeasure := by
      apply integral_mono_of_nonneg
        (Filter.Eventually.of_forall fun _ => mul_nonneg (sq_nonneg _) (sq_nonneg _))
        (((hv.add hx).add hy).const_mul _)
      exact Filter.Eventually.of_forall (cutoff_weighted_derivative_le hχ hs hB hb F)
    _ = _ := by
      have hvx : Integrable (fun z => ‖F.val z‖ ^ 2 +
          ‖(z.im : ℂ) * fderiv ℝ F.val z 1‖ ^ 2) modularCoordinateMeasure := hv.add hx
      rw [integral_const_mul, integral_add hvx hy, integral_add hv hx,
        coordinate_core_value_integral,
        coordinate_core_component_integral 1 (fun G => G.property.2.2.2.1) F,
        coordinate_core_component_integral Complex.I (fun G => G.property.2.2.2.2) F,
        coreGradient_norm_sq]
      simp only [xComponent, yComponent]
      ring

/-- Every fixed actual smooth compact interior cutoff has finite value and
derivative-energy constants, uniform over the genuine smooth core. -/
theorem exists_cutoff_energy_bound {χ : ℂ → ℂ} (hχ : ContDiff ℝ ∞ χ)
    (hc : HasCompactSupport χ) (hs : tsupport χ ⊆ modularInterior) :
    ∃ B : ℝ, 0 < B ∧ ∀ F : smoothCore,
      (∫ z : ℂ, ‖χ z * F.val z‖ ^ 2) ≤ B ^ 2 * ‖value F‖ ^ 2 ∧
      (∫ z : ℂ, ‖fderiv ℝ (fun w => χ w * F.val w) z‖ ^ 2) ≤
        (2 * B) ^ 2 * (‖value F‖ ^ 2 + ‖coreGradient F‖ ^ 2) := by
  obtain ⟨B, hB, hb⟩ := exists_cutoff_coefficient_bound hχ hc
  refine ⟨B, hB, fun F => ⟨cutoff_value_energy_le hs hB.le (fun z hz => (hb z hz).2.1) F, ?_⟩⟩
  convert cutoff_derivative_energy_le hχ hs hB.le
    (fun z hz => ⟨(hb z hz).1, (hb z hz).2.2⟩) F using 1; ring

end ConjectureD.Analytic.ModularGradient
