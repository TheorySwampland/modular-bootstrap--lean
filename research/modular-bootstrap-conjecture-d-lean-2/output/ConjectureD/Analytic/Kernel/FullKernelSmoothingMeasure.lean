import ConjectureD.Analytic.Kernel.FullKernelSmoothingOperator
import Mathlib.MeasureTheory.VectorMeasure.WithDensityVec

/-!
# The ordinary measure of the full smoothing response

The density is constructed from its proved ordinary `L¹` equivalence class.
Its total variation is the absolute response integral, and it has no atoms,
including at the scalar origin and nonzero-spin edges.
-/

noncomputable section

open MeasureTheory Set
open scoped ENNReal

namespace ConjectureD.Analytic

/-- The actual ordinary complex output measure on one open physical low band. -/
def correctedKernelSmoothingMeasure {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 ≤ B) (f : LowBandHilbert J B) (j : ℤ) :
    VectorMeasure ℝ ℂ :=
  ((referenceMeasure j).restrict (Ioo |(j : ℝ)| B)).withDensityᵥ
    (correctedKernelSmoothingToL1 J B hB f j)

/-- Every measurable-set value is the ordinary integral of the actual response. -/
theorem correctedKernelSmoothingMeasure_apply {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 ≤ B) (f : LowBandHilbert J B) (j : ℤ)
    (s : Set ℝ) (hs : MeasurableSet s) :
    correctedKernelSmoothingMeasure J B hB f j s =
      ∫ e in s, correctedKernelResponse J B f j e
        ∂(referenceMeasure j).restrict (Ioo |(j : ℝ)| B) := by
  rw [correctedKernelSmoothingMeasure, withDensityᵥ_apply (L1.integrable_coeFn _) hs]
  exact integral_congr_ae (coeFn_correctedKernelSmoothingToL1 J B hB f j).restrict

/-- Total variation is exactly the norm of the ordinary `L¹` response. -/
theorem correctedKernelSmoothingMeasure_variation_univ {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 ≤ B) (f : LowBandHilbert J B) (j : ℤ) :
    (correctedKernelSmoothingMeasure J B hB f j).variation univ =
      ENNReal.ofReal ‖correctedKernelSmoothingToL1 J B hB f j‖ := by
  rw [correctedKernelSmoothingMeasure, Measure.variation_withDensityᵥ (L1.integrable_coeFn _),
    withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ,
    ← ofReal_integral_norm_eq_lintegral_enorm (L1.integrable_coeFn _),
    ← L1.norm_eq_integral_norm]

/-- The measure has genuinely finite variation, including on the scalar row. -/
theorem correctedKernelSmoothingMeasure_finiteVariation {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 ≤ B) (f : LowBandHilbert J B) (j : ℤ) :
    (correctedKernelSmoothingMeasure J B hB f j).variation univ < ∞ := by
  rw [correctedKernelSmoothingMeasure_variation_univ]
  exact ENNReal.ofReal_lt_top

/-- The total variation agrees with the ordinary absolute response integral. -/
theorem correctedKernelSmoothingMeasure_totalVariation {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 ≤ B) (f : LowBandHilbert J B) (j : ℤ) :
    (correctedKernelSmoothingMeasure J B hB f j).variation.real univ =
      ∫ e, ‖correctedKernelResponse J B f j e‖
        ∂(referenceMeasure j).restrict (Ioo |(j : ℝ)| B) := by
  rw [Measure.real, correctedKernelSmoothingMeasure_variation_univ,
    ENNReal.toReal_ofReal (norm_nonneg _), norm_correctedKernelSmoothingToL1_eq_integral]

/-- The measure-level total variation inherits the proved smoothing estimate. -/
theorem correctedKernelSmoothingMeasure_totalVariation_le {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 ≤ B) (f : LowBandHilbert J B) (j : ℤ) :
    (correctedKernelSmoothingMeasure J B hB f j).variation.real univ ≤
      correctedSmoothingBound B * Real.sqrt (Fintype.card ι : ℝ) * ‖f‖ := by
  rw [correctedKernelSmoothingMeasure_totalVariation]
  exact integral_norm_correctedKernelResponse_lowBand_le J B hB f j

/-- No smoothing response creates a threshold atom or an edge atom. -/
@[simp] theorem correctedKernelSmoothingMeasure_singleton {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 ≤ B) (f : LowBandHilbert J B) (j : ℤ) (e : ℝ) :
    correctedKernelSmoothingMeasure J B hB f j {e} = 0 := by
  rw [correctedKernelSmoothingMeasure_apply _ _ _ _ _ _ (measurableSet_singleton e)]
  simp

/-- The ordinary output measure vanishes on measurable sets disjoint from the open band. -/
theorem correctedKernelSmoothingMeasure_eq_zero_of_disjoint
    {ι : Type*} [Fintype ι] (J : ι → ℤ) (B : ℝ) (hB : 0 ≤ B)
    (f : LowBandHilbert J B) (j : ℤ) (s : Set ℝ) (hs : MeasurableSet s)
    (hdis : Disjoint s (Ioo |(j : ℝ)| B)) :
    correctedKernelSmoothingMeasure J B hB f j s = 0 := by
  rw [correctedKernelSmoothingMeasure_apply _ _ _ _ _ _ hs,
    Measure.restrict_restrict hs, hdis.inter_eq, Measure.restrict_empty, integral_zero_measure]

end ConjectureD.Analytic
