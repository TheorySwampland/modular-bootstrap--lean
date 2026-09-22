import ConjectureD.Analytic.Spatial.SpatialOrbitOperator
import Mathlib.Analysis.InnerProductSpace.Positive

/-! Literal spatial-kernel quadratic tests of the actual positive Hilbert operator. -/
noncomputable section
namespace ConjectureD.Analytic.SpatialPointScratch

open Set Filter MeasureTheory UpperHalfPlane
open SpatialPoint SchurIntegralOperator SchurKernelPairing

/-- Every actual L² test gives an ordinarily integrable product pairing with
the literal spatial orbit kernel. -/
theorem spatialOrbit_quadratic_integrable_of_memLp (s : ℝ) (hs : 1 < s)
    {f : UpperHalfPlane → ℂ} (hf : MemLp f 2 modularMeasure) :
    Integrable (fun p : UpperHalfPlane × UpperHalfPlane =>
      star (f p.1) * spatialOrbitKernel (s : ℂ) p.1 p.2 * f p.2)
      (modularMeasure.prod modularMeasure) := by
  let F : ModularHilbert := hf.toLp f
  let h := spatialOrbitKernelData s hs
  have hi := integrable_pairing h.measurable h.nonneg h.row_integrable h.row_bound
    h.column_integrable h.column_bound F F
  apply hi.congr
  filter_upwards [Measure.quasiMeasurePreserving_fst.ae_eq_comp hf.coeFn_toLp,
    Measure.quasiMeasurePreserving_snd.ae_eq_comp hf.coeFn_toLp] with p h1 h2
  change F p.1 = f p.1 at h1
  change F p.2 = f p.2 at h2
  change star (F p.1) * spatialOrbitKernel (s : ℂ) p.1 p.2 * F p.2 = _
  rw [h1, h2]

/-- The actual Hilbert quadratic form is the ordinary iterated integral of
the supplied L² representative, not merely of the library's chosen representative. -/
theorem spatialOrbit_quadratic_eq_inner (s : ℝ) (hs : 1 < s)
    {f : UpperHalfPlane → ℂ} (hf : MemLp f 2 modularMeasure) :
    (∫ x : UpperHalfPlane, ∫ y : UpperHalfPlane,
      star (f x) * spatialOrbitKernel (s : ℂ) x y * f y ∂modularMeasure ∂modularMeasure) =
      inner ℂ (hf.toLp f) (spatialOrbitIntegralOperator s hs (hf.toLp f)) := by
  rw [spatialOrbitIntegralOperator, inner_integralOperator]
  symm
  calc
    (∫ x : UpperHalfPlane, star (hf.toLp f x) *
        (∫ y : UpperHalfPlane, spatialOrbitKernel (s : ℂ) x y * hf.toLp f y
          ∂modularMeasure) ∂modularMeasure) =
        ∫ x : UpperHalfPlane, star (f x) *
          (∫ y : UpperHalfPlane, spatialOrbitKernel (s : ℂ) x y * f y
            ∂modularMeasure) ∂modularMeasure := by
      apply integral_congr_ae
      filter_upwards [hf.coeFn_toLp] with x hx
      rw [hx]
      congr 1
      apply integral_congr_ae
      filter_upwards [hf.coeFn_toLp] with y hy
      rw [hy]
    _ = _ := by simp only [mul_assoc, integral_const_mul]

/-- Positivity of the actual operator implies positivity for every actual L²
representative in its literal spatial double integral. -/
theorem spatialOrbit_quadratic_nonneg_of_memLp (s : ℝ) (hs : 1 < s)
    (hpos : (spatialOrbitIntegralOperator s hs).IsPositive)
    {f : UpperHalfPlane → ℂ} (hf : MemLp f 2 modularMeasure) :
    0 ≤ (∫ x : UpperHalfPlane, ∫ y : UpperHalfPlane,
      star (f x) * spatialOrbitKernel (s : ℂ) x y * f y ∂modularMeasure ∂modularMeasure).re := by
  rw [spatialOrbit_quadratic_eq_inner s hs hf]
  exact hpos.re_inner_nonneg_right (hf.toLp f)

/-- Measurable bounded tests belong to the actual finite-measure modular L² space. -/
theorem spatialOrbit_test_memLp_of_bounded (f : UpperHalfPlane → ℂ)
    (hf : Measurable f) (hb : ∃ B : ℝ, 0 ≤ B ∧ ∀ x, ‖f x‖ ≤ B) :
    MemLp f 2 modularMeasure := by
  obtain ⟨B, _, hB⟩ := hb
  exact MemLp.of_bound hf.aestronglyMeasurable B (Eventually.of_forall hB)

/-- The operator-to-test bridge keeps positivity as the sole explicit
mathematical input beyond the actual real-parameter spatial operator. -/
theorem spatialOrbit_quadratic_nonneg_of_operator_positive (s : ℝ) (hs : 1 < s)
    (hpos : (spatialOrbitIntegralOperator s hs).IsPositive)
    (f : UpperHalfPlane → ℂ) (hf : Measurable f)
    (hb : ∃ B : ℝ, 0 ≤ B ∧ ∀ x, ‖f x‖ ≤ B) :
    0 ≤ (∫ x : UpperHalfPlane, ∫ y : UpperHalfPlane,
      star (f x) * spatialOrbitKernel (s : ℂ) x y * f y ∂modularMeasure ∂modularMeasure).re :=
  spatialOrbit_quadratic_nonneg_of_memLp s hs hpos (spatialOrbit_test_memLp_of_bounded f hf hb)

end ConjectureD.Analytic.SpatialPointScratch
