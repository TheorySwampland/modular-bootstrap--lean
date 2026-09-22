import ConjectureD.Construction.TailCellStateUpdate
import ConjectureD.Construction.FiniteRepairStateOutput

/-! The actual one-cell state transition preserves its complete ordinary
spectral output identity. The canonical modular repair is added once, and
the direct cell residual is accounted for by that repair's proved output. -/

noncomputable section
namespace ConjectureD.Construction
open Set MeasureTheory Analytic

namespace FiniteRepairState

variable (s : FiniteRepairState) {J : ℤ} {k : ℕ}
  (cell : TailCell J (s.front J) k (s.numerator J))
  (B : ℝ) (hB : 1 ≤ B) (hJ : |(J : ℝ)| ≤ s.front J) (hcut : cell.right < B)

/-- The actual modular function changes by exactly one canonical cell repair. -/
theorem addTailCell_seed (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b) (τ : UpperHalfPlane) :
    (s.addTailCell cell B hB hJ hcut).seed a b ha hb τ =
      s.seed a b ha hb τ + cell.repairSeed B hB hJ hcut τ := by
  change finiteRepairHistorySeed a b ha hb
    (s.history ++ [cell.repairDatum B hB hJ hcut]) τ = _
  rw [finiteRepairHistorySeed_append_singleton]
  rfl

/-- The same literal update adds the actual ordinary thermal output measure. -/
theorem addTailCell_thermalOutput (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (j : ℤ) (t : ℝ) :
    (s.addTailCell cell B hB hJ hcut).thermalOutput a b ha hb j t =
      s.thermalOutput a b ha hb j t + cell.repairOutput B hB hJ hcut j t := by
  change finiteRepairHistoryThermalMeasure a b ha hb
    (s.history ++ [cell.repairDatum B hB hJ hcut]) j t = _
  rw [finiteRepairHistoryThermalMeasure_append_singleton]
  rfl

/-- The output identity is preserved by the concrete update. Ordinary
integrability and the exact C1 exterior identity are already proved. -/
theorem addTailCell_hasThermalOutput (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (ho : s.HasThermalOutput a b ha hb) (hi : s.ThermalIntegrable) :
    (s.addTailCell cell B hB hJ hcut).HasThermalOutput a b ha hb := by
  intro j t ht
  rw [addTailCell_thermalOutput, ho j t ht, addTailCell_atomicThermalOutput]
  exact cell.thermalReplacement_preserves_old B hB hJ hcut
    (s.atomicThermalOutput b j t) j ht (hi j t ht)

/-- Ordinary output integrability, exact retained atoms, and pointwise
clearance therefore persist together after one actual finite repair. -/
theorem addTailCell_output_invariant (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b)
    (ho : s.HasThermalOutput a b ha hb) (hi : s.ThermalIntegrable) (hc : s.Cleared)
    (hf : ∀ j : ℤ, s.front j ≤ max B |(j : ℝ)|) :
    (s.addTailCell cell B hB hJ hcut).HasThermalOutput a b ha hb ∧
      (s.addTailCell cell B hB hJ hcut).ThermalIntegrable ∧
      (s.addTailCell cell B hB hJ hcut).Cleared :=
  ⟨s.addTailCell_hasThermalOutput cell B hB hJ hcut a b ha hb ho hi,
    s.addTailCell_thermalIntegrable cell B hB hJ hcut hi,
    s.addTailCell_cleared cell B hB hJ hcut hc hf⟩

end FiniteRepairState
end ConjectureD.Construction
