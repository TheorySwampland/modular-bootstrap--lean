import SpatialOrbitOperatorWeakScratch
import SpatialTestMeasureScratch

noncomputable section
namespace ConjectureD.Analytic.SpatialPointScratch
open Set Filter MeasureTheory UpperHalfPlane LaplacianCovarianceScratch PoincareWeakScratch
open scoped ContDiff

private theorem spatialOrbit_test_output_zero {ψ : ℂ → ℂ}
    (hs : tsupport ψ ⊆ upperHalfPlaneSet) (g : ℂ → ℂ) :
    ∀ z ∉ upperHalfPlaneSet, star (ψ z) * g z = 0 := by
  intro z hz
  have hzero : ψ z = 0 := image_eq_zero_of_notMem_tsupport (fun h => hz (hs h))
  simp [hzero]

/-- All literal inverse-height-square coordinate pairings of the actual operator
outputs are genuinely integrable, including tests crossing modular seams. -/
theorem spatialOrbitIntegralFunction_weak_integrable_density (s : ℝ) (hs : 1 < s)
    (f : ModularHilbert) (ψ : ℂ → ℂ) (hψ : ContDiff ℝ ∞ ψ)
    (hc : HasCompactSupport ψ) (hupper : tsupport ψ ⊆ upperHalfPlaneSet) :
    Integrable (fun z : ℂ => star (ordinaryHyperbolicLaplacian ψ z) *
        spatialOrbitIntegralFunction s f z / (z.im : ℂ)^2) volume ∧
      Integrable (fun z : ℂ => star (ψ z) * spatialOrbitIntegralFunction s f z /
        (z.im : ℂ)^2) volume ∧
      Integrable (fun z : ℂ => star (ψ z) * spatialOrbitIntegralFunction (s + 1) f z /
        (z.im : ℂ)^2) volume := by
  obtain ⟨ha, hb, hc'⟩ := spatialOrbitIntegralFunction_weak_integrable s hs f ψ hψ hc hupper
  exact ⟨(integrable_upperHalfPlane_iff_complex_density _
      (spatialOrbit_test_output_zero ((ordinaryHyperbolicLaplacian_tsupport_subset ψ).trans hupper)
        (spatialOrbitIntegralFunction s f))).mp ha,
    (integrable_upperHalfPlane_iff_complex_density _
      (spatialOrbit_test_output_zero hupper (spatialOrbitIntegralFunction s f))).mp hb,
    (integrable_upperHalfPlane_iff_complex_density _
      (spatialOrbit_test_output_zero hupper (spatialOrbitIntegralFunction (s + 1) f))).mp hc'⟩

/-- The weak recurrence for actual integral-operator outputs in ordinary plane
coordinates, with the exact hyperbolic density and only the test conjugated. -/
theorem integral_spatialOrbitIntegralFunction_weak_recurrence_density (s : ℝ) (hs : 1 < s)
    (f : ModularHilbert) (ψ : ℂ → ℂ) (hψ : ContDiff ℝ ∞ ψ)
    (hc : HasCompactSupport ψ) (hupper : tsupport ψ ⊆ upperHalfPlaneSet) :
    (∫ z : ℂ, star (ordinaryHyperbolicLaplacian ψ z) *
        spatialOrbitIntegralFunction s f z / (z.im : ℂ)^2) -
      (s : ℂ) * (1 - (s : ℂ)) *
        (∫ z : ℂ, star (ψ z) * spatialOrbitIntegralFunction s f z / (z.im : ℂ)^2) =
      (s : ℂ)^2 * (∫ z : ℂ, star (ψ z) * spatialOrbitIntegralFunction (s + 1) f z /
        (z.im : ℂ)^2) := by
  have he := integral_spatialOrbitIntegralFunction_weak_recurrence s hs f ψ hψ hc hupper
  rw [integral_upperHalfPlane_eq_complex_density _
      (spatialOrbit_test_output_zero ((ordinaryHyperbolicLaplacian_tsupport_subset ψ).trans hupper)
        (spatialOrbitIntegralFunction s f)),
    integral_upperHalfPlane_eq_complex_density _
      (spatialOrbit_test_output_zero hupper (spatialOrbitIntegralFunction s f)),
    integral_upperHalfPlane_eq_complex_density _
      (spatialOrbit_test_output_zero hupper (spatialOrbitIntegralFunction (s + 1) f))] at he
  exact he

end ConjectureD.Analytic.SpatialPointScratch
