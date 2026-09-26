import ConjectureD.Construction.FiniteRepairStateOutput
import Supplement.ConjectureD.Construction.FiniteRepairStateThermalFormula

/-! Ordinary finite-stage Fourier reconstruction in terms of the literal unit
nodes and the continuum beyond the actual moving front. -/

noncomputable section
namespace ConjectureD.Construction.FiniteRepairState

open Set MeasureTheory UpperHalfPlane
open Analytic PoincareEnergyContinuation PoincareEnergyFourier PoincareFourier

/-- Exact row reconstruction uses the actual node multiplicities and an
ordinary continuum integral. Its convergence comes from the canonical history. -/
theorem hasSum_seed_node_integral (s : FiniteRepairState)
    (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b) (ho : s.HasThermalOutput a b ha hb)
    (hi : s.ThermalIntegrable) (y : ℝ) (hy : 0 < y) (x : ℝ) :
    HasSum (fun j : ℤ => (Real.sqrt y : ℂ) *
      (((if j = 0 then Real.exp (-(2 * Real.pi * y) * b) else 0) +
        ((s.nodes.filter (fun p => p.2 = j)).map
          (fun p => Real.exp (-(2 * Real.pi * y) * p.1))).sum +
        ∫ E, Real.exp (-(2 * Real.pi * y) * E) * s.numerator j E ∂referenceMeasure j : ℝ) : ℂ) *
        cuspFourierMode j x)
      (s.seed a b ha hb (rowPoint y hy x) - vacuumDirectRow a y x) := by
  have ht : 0 < 2 * Real.pi * y := mul_pos (mul_pos (by norm_num) Real.pi_pos) hy
  simpa only [s.atomicThermalOutput_univ, s.continuumThermalOutput_univ hi _ ht] using
    s.hasSum_seed_atomic_continuum a b ha hb ho y hy x

/-- The cleared invariant makes the continuum's lower cutoff precisely the
current row front, without changing either the seed or its Fourier output. -/
theorem hasSum_seed_node_unprocessed_integral (s : FiniteRepairState)
    (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b) (ho : s.HasThermalOutput a b ha hb)
    (hi : s.ThermalIntegrable) (hc : s.Cleared) (y : ℝ) (hy : 0 < y) (x : ℝ) :
    HasSum (fun j : ℤ => (Real.sqrt y : ℂ) *
      (((if j = 0 then Real.exp (-(2 * Real.pi * y) * b) else 0) +
        ((s.nodes.filter (fun p => p.2 = j)).map
          (fun p => Real.exp (-(2 * Real.pi * y) * p.1))).sum +
        ∫ E in Ici (s.front j), Real.exp (-(2 * Real.pi * y) * E) *
          s.numerator j E ∂referenceMeasure j : ℝ) : ℂ) * cuspFourierMode j x)
      (s.seed a b ha hb (rowPoint y hy x) - vacuumDirectRow a y x) := by
  have ht : 0 < 2 * Real.pi * y := mul_pos (mul_pos (by norm_num) Real.pi_pos) hy
  simpa only [s.atomicThermalOutput_univ,
    s.continuumThermalOutput_univ_eq_integral_unprocessed hi hc _ ht] using
    s.hasSum_seed_atomic_continuum a b ha hb ho y hy x

end ConjectureD.Construction.FiniteRepairState
