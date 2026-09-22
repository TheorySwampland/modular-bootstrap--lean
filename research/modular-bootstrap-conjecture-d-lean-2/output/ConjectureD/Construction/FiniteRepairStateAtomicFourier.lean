import ConjectureD.Construction.FiniteRepairState

/-! The ordinary Fourier sum of the literal finite atom list of a repair
state, including the fixed scalar marker and every repeated node. -/

noncomputable section
namespace ConjectureD.Construction

open Set MeasureTheory Analytic

/-- The finite node list reconstructs its literal Fourier polynomial. -/
theorem hasSum_unitNodeRowThermalMeasure_fourier (nodes : List (ℝ × ℤ)) (t x : ℝ) :
    HasSum (fun j : ℤ => (unitNodeRowThermalMeasure nodes j t univ : ℂ) *
      cuspFourierMode j x)
      ((nodes.map (fun p => (Real.exp (-t * p.1) : ℂ) * cuspFourierMode p.2 x)).sum) := by
  induction nodes with
  | nil => simpa using (hasSum_zero : HasSum (fun _ : ℤ => (0 : ℂ)) 0)
  | cons p nodes ih =>
    have hp := hasSum_ite_eq p.2 ((Real.exp (-t * p.1) : ℂ) * cuspFourierMode p.2 x)
    convert hp.add ih using 1
    · funext j
      change (((if p.2 = j then VectorMeasure.dirac p.1 (Real.exp (-t * p.1)) else 0) +
        unitNodeRowThermalMeasure nodes j t) univ : ℂ) * cuspFourierMode j x = _
      rw [_root_.add_apply, Complex.ofReal_add, add_mul]
      by_cases hj : p.2 = j
      · subst j
        simp
      · simp [hj, Ne.symm hj]
    · simp

/-- The fixed marker contributes only the zero Fourier mode. -/
theorem hasSum_unitMarkerThermalMeasure_fourier (b t x : ℝ) :
    HasSum (fun j : ℤ => (unitMarkerThermalMeasure b j t univ : ℂ) *
      cuspFourierMode j x) (Real.exp (-t * b) : ℂ) := by
  convert hasSum_ite_eq (0 : ℤ) (Real.exp (-t * b) : ℂ) using 1
  funext j
  by_cases hj : j = 0 <;> simp [unitMarkerThermalMeasure, hj]

namespace FiniteRepairState

/-- The retained atomic output has an ordinary all-spin Fourier sum equal
to the marker plus the literal list sum, with unit multiplicity preserved. -/
theorem hasSum_atomicThermalOutput_fourier (s : FiniteRepairState) (b t y x : ℝ) :
    HasSum (fun j : ℤ => (Real.sqrt y : ℂ) *
      (s.atomicThermalOutput b j t univ : ℂ) * cuspFourierMode j x)
      ((Real.sqrt y : ℂ) * ((Real.exp (-t * b) : ℂ) +
        (s.nodes.map (fun p => (Real.exp (-t * p.1) : ℂ) * cuspFourierMode p.2 x)).sum)) := by
  convert ((hasSum_unitMarkerThermalMeasure_fourier b t x).add
    (hasSum_unitNodeRowThermalMeasure_fourier s.nodes t x)).mul_left (Real.sqrt y : ℂ) using 1
  funext j
  simp only [atomicThermalOutput, _root_.add_apply, Complex.ofReal_add]
  ring

theorem tsum_atomicThermalOutput_fourier (s : FiniteRepairState) (b t y x : ℝ) :
    (∑' j : ℤ, (Real.sqrt y : ℂ) *
      (s.atomicThermalOutput b j t univ : ℂ) * cuspFourierMode j x) =
      (Real.sqrt y : ℂ) * ((Real.exp (-t * b) : ℂ) +
        (s.nodes.map (fun p => (Real.exp (-t * p.1) : ℂ) * cuspFourierMode p.2 x)).sum) :=
  (s.hasSum_atomicThermalOutput_fourier b t y x).tsum_eq

end FiniteRepairState
end ConjectureD.Construction
