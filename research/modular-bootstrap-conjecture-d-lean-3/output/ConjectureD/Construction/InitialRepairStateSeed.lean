import ConjectureD.Construction.InitialRepairStateOutput

/-! The initial state's ordinary atom-and-continuum representation belongs to
the literal reference plus the finite sum of its canonical modular repairs. -/

noncomputable section

open MeasureTheory Set UpperHalfPlane
open scoped BigOperators MatrixGroups

namespace ConjectureD.Construction

open Analytic PoincareEnergyContinuation PoincareEnergyFourier PoincareFourier

variable (S : Finset ℤ) (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b) (U : ℝ) (k : ℕ)
  (cells : ∀ J : S, InitialReferenceCell J (max b |(J : ℝ)|) U k
    (canonicalMarkerReferenceDensity a b ha hb J))
  (B0 : ℝ) (hB0 : 1 ≤ B0) (hcut : ∀ J, (cells J).right < B0)

/-- The actual initial seed is the constructed reference plus exactly its finite cell repairs. -/
theorem initialRepairState_seed_eq_sum (τ : UpperHalfPlane) :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).seed a b ha hb τ =
      canonicalMarkerReferenceSeed a b ha hb τ +
        ∑ J : S, (cells J).repairSeed B0 hB0 (le_max_right _ _) (hcut J) τ := by
  change canonicalMarkerReferenceSeed a b ha hb τ +
    repairHistorySeed (initialRepairHistory S a b ha hb U k cells B0 hB0 hcut) τ = _
  rw [repairHistorySeed_initialRepairHistory]

theorem initialRepairState_seed_smul (τ : UpperHalfPlane) (g : SL(2, ℤ)) :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).seed a b ha hb (g • τ) =
      (initialRepairState S a b ha hb U k cells B0 hB0 hcut).seed a b ha hb τ :=
  FiniteRepairState.seed_smul _ a b ha hb τ g

theorem continuous_initialRepairState_seed :
    Continuous ((initialRepairState S a b ha hb U k cells B0 hB0 hcut).seed a b ha hb) :=
  FiniteRepairState.continuous_seed _ a b ha hb

/-- The same initial output is absolutely summable in actual thermal total variation. -/
theorem summable_initialRepairState_thermalVariation {t : ℝ} (ht : 0 < t) :
    Summable (fun j : ℤ =>
      ((initialRepairState S a b ha hb U k cells B0 hB0 hcut).thermalOutput
        a b ha hb j t).variation.real univ) :=
  FiniteRepairState.summable_thermalOutput_totalVariation _ a b ha hb ht

/-- The exact initial marker, chosen unit nodes, and cleared ordinary density
give the convergent Fourier output of that literal modular seed. -/
theorem hasSum_initialRepairState_seed_output (y : ℝ) (hy : 0 < y) (x : ℝ) :
    HasSum (fun j : ℤ => (Real.sqrt y : ℂ) *
      (((initialRepairState S a b ha hb U k cells B0 hB0 hcut).atomicThermalOutput
          b j (2 * Real.pi * y) univ +
        (initialRepairState S a b ha hb U k cells B0 hB0 hcut).continuumThermalOutput
          j (2 * Real.pi * y) univ : ℝ) : ℂ) * cuspFourierMode j x)
      ((initialRepairState S a b ha hb U k cells B0 hB0 hcut).seed
        a b ha hb (rowPoint y hy x) - vacuumDirectRow a y x) :=
  FiniteRepairState.hasSum_seed_atomic_continuum _ a b ha hb
    (initialRepairState_hasThermalOutput S a b ha hb U k cells B0 hB0 hcut) y hy x

end ConjectureD.Construction
