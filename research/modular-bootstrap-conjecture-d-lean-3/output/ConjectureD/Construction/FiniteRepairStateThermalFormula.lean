import ConjectureD.Construction.FiniteRepairState

/-! Literal thermal sums and ordinary integrals for a finite repair state. -/

noncomputable section
namespace ConjectureD.Construction
open Set MeasureTheory Analytic

/-- The row measure retains each occurrence of each unit node. -/
theorem unitNodeRowThermalMeasure_univ (nodes : List (ℝ × ℤ)) (j : ℤ) (t : ℝ) :
    unitNodeRowThermalMeasure nodes j t univ =
      ((nodes.filter (fun p => p.2 = j)).map (fun p => Real.exp (-t * p.1))).sum := by
  induction nodes with
  | nil => simp [unitNodeRowThermalMeasure]
  | cons p nodes ih =>
    change ((if p.2 = j then VectorMeasure.dirac p.1 (Real.exp (-t * p.1)) else 0) +
      unitNodeRowThermalMeasure nodes j t) univ = _
    rw [_root_.add_apply, ih]
    by_cases hp : p.2 = j <;> simp [hp]

namespace FiniteRepairState

/-- The atomic coefficient is the fixed marker plus the literal finite sum
of the retained nodes on this spin row, counting repeated occurrences. -/
theorem atomicThermalOutput_univ (s : FiniteRepairState) (b : ℝ) (j : ℤ) (t : ℝ) :
    s.atomicThermalOutput b j t univ = (if j = 0 then Real.exp (-t * b) else 0) +
      ((s.nodes.filter (fun p => p.2 = j)).map (fun p => Real.exp (-t * p.1))).sum := by
  rw [atomicThermalOutput, _root_.add_apply, unitNodeRowThermalMeasure_univ]
  by_cases hj : j = 0 <;> simp [unitMarkerThermalMeasure, hj]

/-- Genuine row integrability identifies the continuum coefficient with its
ordinary integral against the physical reference measure. -/
theorem continuumThermalOutput_univ (s : FiniteRepairState) (hi : s.ThermalIntegrable)
    (j : ℤ) {t : ℝ} (ht : 0 < t) :
    s.continuumThermalOutput j t univ =
      ∫ E, Real.exp (-t * E) * s.numerator j E ∂referenceMeasure j := by
  rw [continuumThermalOutput, withDensityᵥ_apply (hi j t ht) MeasurableSet.univ,
    Measure.restrict_univ]

/-- The actual thermal density is unchanged by imposing the moving front. -/
theorem thermalDensity_eq_unprocessed_ae (s : FiniteRepairState) (hc : s.Cleared)
    (j : ℤ) (t : ℝ) :
    (fun E => Real.exp (-t * E) * s.numerator j E) =ᵐ[referenceMeasure j]
      (Ici (s.front j)).indicator (fun E => Real.exp (-t * E) * s.numerator j E) := by
  filter_upwards [s.numerator_eq_unprocessed_ae hc j] with E hE
  by_cases hfront : E ∈ Ici (s.front j)
  · simp only [Set.indicator_of_mem hfront]
  · simp only [Set.indicator_of_notMem hfront] at hE ⊢
    rw [hE, mul_zero]

theorem integrable_unprocessedThermalDensity (s : FiniteRepairState)
    (hi : s.ThermalIntegrable) (hc : s.Cleared) (j : ℤ) {t : ℝ} (ht : 0 < t) :
    Integrable ((Ici (s.front j)).indicator
      (fun E => Real.exp (-t * E) * s.numerator j E)) (referenceMeasure j) :=
  (hi j t ht).congr (s.thermalDensity_eq_unprocessed_ae hc j t)

/-- Removing the cleared region preserves the actual ordinary signed measure. -/
theorem continuumThermalOutput_eq_unprocessed (s : FiniteRepairState) (hc : s.Cleared)
    (j : ℤ) (t : ℝ) :
    s.continuumThermalOutput j t = (referenceMeasure j).withDensityᵥ
      ((Ici (s.front j)).indicator (fun E => Real.exp (-t * E) * s.numerator j E)) :=
  WithDensityᵥEq.congr_ae (s.thermalDensity_eq_unprocessed_ae hc j t)

/-- The ordinary integral has exactly the moving unprocessed lower cutoff. -/
theorem integral_thermalDensity_eq_unprocessed (s : FiniteRepairState) (hc : s.Cleared)
    (j : ℤ) (t : ℝ) :
    (∫ E, Real.exp (-t * E) * s.numerator j E ∂referenceMeasure j) =
      ∫ E in Ici (s.front j), Real.exp (-t * E) * s.numerator j E ∂referenceMeasure j := by
  rw [integral_congr_ae (s.thermalDensity_eq_unprocessed_ae hc j t),
    integral_indicator measurableSet_Ici]

theorem continuumThermalOutput_univ_eq_integral_unprocessed
    (s : FiniteRepairState) (hi : s.ThermalIntegrable) (hc : s.Cleared)
    (j : ℤ) {t : ℝ} (ht : 0 < t) :
    s.continuumThermalOutput j t univ =
      ∫ E in Ici (s.front j), Real.exp (-t * E) * s.numerator j E ∂referenceMeasure j :=
  (s.continuumThermalOutput_univ hi j ht).trans
    (s.integral_thermalDensity_eq_unprocessed hc j t)

end FiniteRepairState
end ConjectureD.Construction
