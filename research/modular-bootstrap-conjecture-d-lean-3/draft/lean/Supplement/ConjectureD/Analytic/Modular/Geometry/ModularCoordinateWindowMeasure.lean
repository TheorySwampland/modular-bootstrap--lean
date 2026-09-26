import ConjectureD.Analytic.Modular.Elliptic.ModularEllipticLocalL2

noncomputable section
namespace ConjectureD.Analytic.ModularCoordinateWindowMeasure
open Set MeasureTheory
open scoped ENNReal

/-- On an actual fundamental-domain window below height `Y`, ordinary area is
bounded by `Y²` times the actual inverse-square hyperbolic coordinate measure. -/
theorem volume_restrict_le_height_sq_modularCoordinateMeasure {K : Set ℂ}
    (hK : MeasurableSet K) (hKU : K ⊆ modularInterior) {Y : ℝ} (hY : 0 ≤ Y)
    (hheight : ∀ z ∈ K, z.im ≤ Y) :
    (volume : Measure ℂ).restrict K ≤ ENNReal.ofReal (Y^2) • modularCoordinateMeasure := by
  let ρ : ℂ → ℝ≥0∞ := fun z => ENNReal.ofReal (1 / z.im^2)
  have hpoint : (1 : ℂ → ℝ≥0∞) ≤ᵐ[volume.restrict K] ENNReal.ofReal (Y^2) • ρ := by
    filter_upwards [ae_restrict_mem hK] with z hz
    have hy : 0 < z.im := im_pos_of_mem_modularInterior (hKU hz)
    have hsq : z.im^2 ≤ Y^2 := sq_le_sq₀ hy.le hY |>.mpr (hheight z hz)
    have hratio : 1 ≤ Y^2 * (1 / z.im^2) := by
      rw [mul_one_div, le_div_iff₀ (sq_pos_of_pos hy)]
      simpa only [one_mul] using hsq
    change 1 ≤ ENNReal.ofReal (Y^2) * ENNReal.ofReal (1 / z.im^2)
    rw [← ENNReal.ofReal_mul (sq_nonneg Y)]
    exact_mod_cast ENNReal.ofReal_le_ofReal hratio
  calc
    (volume : Measure ℂ).restrict K = (volume.restrict K).withDensity 1 :=
      withDensity_one.symm
    _ ≤ (volume.restrict K).withDensity (ENNReal.ofReal (Y^2) • ρ) :=
      withDensity_mono hpoint
    _ = ENNReal.ofReal (Y^2) • (volume.restrict K).withDensity ρ :=
      withDensity_smul _ (by fun_prop)
    _ = ENNReal.ofReal (Y^2) • modularCoordinateMeasure.restrict K := by
      rw [restrict_modularCoordinateMeasure hK hKU]
      rfl
    _ ≤ ENNReal.ofReal (Y^2) • modularCoordinateMeasure := by
      gcongr
      exact Measure.restrict_le_self

/-- The mass transferred to the window is a genuinely integrable ordinary function. -/
theorem modularCoordinate_window_integrable_norm_sq (f : ModularCoordinateHilbert)
    {K : Set ℂ} (hK : MeasurableSet K) (hKU : K ⊆ modularInterior)
    {Y : ℝ} (hY : 0 ≤ Y) (hheight : ∀ z ∈ K, z.im ≤ Y) :
    IntegrableOn (fun z => ‖f z‖^2) K volume := by
  have hf : Integrable (fun z => ‖f z‖^2) modularCoordinateMeasure :=
    (memLp_two_iff_integrable_sq_norm (Lp.memLp f).aestronglyMeasurable).mp (Lp.memLp f)
  exact hf.of_measure_le_smul ENNReal.ofReal_ne_top
    (volume_restrict_le_height_sq_modularCoordinateMeasure hK hKU hY hheight)

/-- Quantitative ordinary mass transfer on the actual fundamental-domain window. -/
theorem modularCoordinate_window_integral_norm_sq_le (f : ModularCoordinateHilbert)
    {K : Set ℂ} (hK : MeasurableSet K) (hKU : K ⊆ modularInterior)
    {Y : ℝ} (hY : 0 ≤ Y) (hheight : ∀ z ∈ K, z.im ≤ Y) :
    (∫ z in K, ‖f z‖^2) ≤ Y^2 * ∫ z, ‖f z‖^2 ∂modularCoordinateMeasure := by
  have hf : Integrable (fun z => ‖f z‖^2) modularCoordinateMeasure :=
    (memLp_two_iff_integrable_sq_norm (Lp.memLp f).aestronglyMeasurable).mp (Lp.memLp f)
  have h := integral_mono_measure
    (volume_restrict_le_height_sq_modularCoordinateMeasure hK hKU hY hheight)
    (Filter.Eventually.of_forall (fun z => sq_nonneg ‖f z‖))
    (hf.smul_measure ENNReal.ofReal_ne_top)
  simpa only [integral_smul_measure, ENNReal.toReal_ofReal (sq_nonneg Y), smul_eq_mul] using h

end ConjectureD.Analytic.ModularCoordinateWindowMeasure
