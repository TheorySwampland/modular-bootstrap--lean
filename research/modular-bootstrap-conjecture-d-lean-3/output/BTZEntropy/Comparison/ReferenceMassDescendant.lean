import BTZEntropy.Comparison.ReferenceBoltzmann
import BTZEntropy.Comparison.ReferenceMass
import BTZEntropy.Comparison.InitialPacketPartition
import BTZEntropy.Descendant

/-!
# The leading reference mass with every descendant level

The exact square-root exponential rate survives the sum over both chiral
partition multiplicities. The resulting constant is a convergent thermal
partition function at a fixed positive inverse temperature.
-/

noncomputable section

open Real
open scoped BigOperators

namespace BTZEntropy.Comparison

set_option autoImplicit false

theorem leadingMass_eq_zero_of_nonpos {a T X : ℝ} (hX : X ≤ 0) :
    leadingMass a T X = 0 := by
  have hz (j : ℤ) : leadingRowMass a T X j = 0 :=
    leadingRowMass_eq_zero j (hX.trans (abs_nonneg (j : ℝ)))
  simp only [leadingMass, hz, tsum_zero]

theorem leadingMass_nonneg {a T X : ℝ} (ha : 2 ≤ a) :
    0 ≤ leadingMass a T X :=
  tsum_nonneg fun j => leadingRowMass_nonneg j ha

/-- The mass estimate retains a fixed Boltzmann loss even when the removed
energy exceeds the available energy, since that contribution then vanishes. -/
theorem leadingMass_sub_le_boltzmann {a T X U q : ℝ}
    (ha : 2 ≤ a) (hT : 1 ≤ T) (hX : 0 < X) (hU : 0 < U)
    (hXU : X ≤ U * a) (hq : 0 ≤ q) :
    leadingMass a T (X - q) ≤
      (6 * (1 + X) ^ 2 * exp (4 * Real.pi * sqrt (a * X))) *
        exp (-(2 * Real.pi / sqrt U) * q) := by
  by_cases hqX : q ≤ X
  · have hp : 6 * (1 + (X - q)) ^ 2 ≤ 6 * (1 + X) ^ 2 := by
      gcongr
      linarith
    calc
      _ ≤ 6 * (1 + (X - q)) ^ 2 * exp (4 * Real.pi * sqrt (a * (X - q))) :=
        leadingMass_le ha hT (sub_nonneg.mpr hqX)
      _ ≤ (6 * (1 + X) ^ 2) *
          (exp (4 * Real.pi * sqrt (a * X)) *
            exp (-(2 * Real.pi / sqrt U) * q)) :=
        mul_le_mul hp (referenceExp_sub_le_uniform (by linarith) hX hU hXU hq hqX)
          (exp_pos _).le (by positivity)
      _ = _ := by ring
  · rw [leadingMass_eq_zero_of_nonpos (by linarith)]
    positivity

/-- One actual left-right descendant contribution to the finite-energy mass. -/
def leadingDescendantMassTerm (a T X : ℝ) (p : ℕ × ℕ) : ℝ :=
  (partitionCount p.1 : ℝ) * (partitionCount p.2 : ℝ) *
    leadingMass a T (X - ((p.1 : ℝ) + (p.2 : ℝ)))

theorem leadingDescendantMassTerm_nonneg {a T X : ℝ} (ha : 2 ≤ a) (p : ℕ × ℕ) :
    0 ≤ leadingDescendantMassTerm a T X p := by
  exact mul_nonneg (by positivity) (leadingMass_nonneg ha)

theorem leadingDescendantMassTerm_le {a T X U : ℝ}
    (ha : 2 ≤ a) (hT : 1 ≤ T) (hX : 0 < X) (hU : 0 < U)
    (hXU : X ≤ U * a) (p : ℕ × ℕ) :
    leadingDescendantMassTerm a T X p ≤
      (6 * (1 + X) ^ 2 * exp (4 * Real.pi * sqrt (a * X))) *
        (partitionThermalTerm (2 * Real.pi / sqrt U) p.1 *
          partitionThermalTerm (2 * Real.pi / sqrt U) p.2) := by
  dsimp only [leadingDescendantMassTerm]
  have h := mul_le_mul_of_nonneg_left
    (leadingMass_sub_le_boltzmann ha hT hX hU hXU
      (show 0 ≤ (p.1 : ℝ) + (p.2 : ℝ) by positivity))
    (show 0 ≤ (partitionCount p.1 : ℝ) * (partitionCount p.2 : ℝ) by positivity)
  convert h using 1
  dsimp only [partitionThermalTerm]
  rw [show -(2 * Real.pi / sqrt U) * ((p.1 : ℝ) + (p.2 : ℝ)) =
    -(2 * Real.pi / sqrt U) * (p.1 : ℝ) +
      -(2 * Real.pi / sqrt U) * (p.2 : ℝ) by ring, exp_add]
  ring

/-- Summability of the actual descendant-weighted reference mass. -/
theorem leadingMass_descendant_summable {a T X U : ℝ}
    (ha : 2 ≤ a) (hT : 1 ≤ T) (hX : 0 < X) (hU : 0 < U)
    (hXU : X ≤ U * a) : Summable (leadingDescendantMassTerm a T X) := by
  have hs := summable_partitionThermalTerm
    (show 0 < 2 * Real.pi / sqrt U by positivity)
  have hprod := hs.mul_of_nonneg hs (partitionThermalTerm_nonneg _)
    (partitionThermalTerm_nonneg _)
  have hmajor := hprod.mul_left (6 * (1 + X) ^ 2 * exp (4 * Real.pi * sqrt (a * X)))
  exact hmajor.of_nonneg_of_le (leadingDescendantMassTerm_nonneg ha)
    (leadingDescendantMassTerm_le ha hT hX hU hXU)

/-- Every descendant and spin is included, at the unchanged BTZ exponential
rate and a charge-independent thermal factor. -/
theorem leadingMass_descendant_le {a T X U : ℝ}
    (ha : 2 ≤ a) (hT : 1 ≤ T) (hX : 0 < X) (hU : 0 < U)
    (hXU : X ≤ U * a) :
    (∑' p : ℕ × ℕ, (partitionCount p.1 : ℝ) * (partitionCount p.2 : ℝ) *
      leadingMass a T (X - ((p.1 : ℝ) + (p.2 : ℝ)))) ≤
        6 * (1 + X) ^ 2 * exp (4 * Real.pi * sqrt (a * X)) *
          partitionThermal (2 * Real.pi / sqrt U) ^ 2 := by
  have hs := summable_partitionThermalTerm
    (show 0 < 2 * Real.pi / sqrt U by positivity)
  have hprod := hs.mul_of_nonneg hs (partitionThermalTerm_nonneg _)
    (partitionThermalTerm_nonneg _)
  have hmajor := hprod.mul_left (6 * (1 + X) ^ 2 * exp (4 * Real.pi * sqrt (a * X)))
  have h := (leadingMass_descendant_summable ha hT hX hU hXU).tsum_le_tsum
    (leadingDescendantMassTerm_le ha hT hX hU hXU) hmajor
  simpa only [leadingDescendantMassTerm, tsum_mul_left,
    ← hs.tsum_mul_tsum hs hprod, ← pow_two, partitionThermal] using h

/-- An explicit constant can replace the convergent partition thermal factor. -/
theorem leadingMass_descendant_le_exp {a T X U : ℝ}
    (ha : 2 ≤ a) (hT : 1 ≤ T) (hX : 0 < X) (hU : 0 < U)
    (hXU : X ≤ U * a) :
    (∑' p : ℕ × ℕ, (partitionCount p.1 : ℝ) * (partitionCount p.2 : ℝ) *
      leadingMass a T (X - ((p.1 : ℝ) + (p.2 : ℝ)))) ≤
        6 * (1 + X) ^ 2 * exp (4 * Real.pi * sqrt (a * X)) *
          exp (4 / (2 * Real.pi / sqrt U)) := by
  apply (leadingMass_descendant_le ha hT hX hU hXU).trans
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have hb := partitionThermal_le_exp (show 0 < 2 * Real.pi / sqrt U by positivity)
  have hn : 0 ≤ partitionThermal (2 * Real.pi / sqrt U) :=
    tsum_nonneg (partitionThermalTerm_nonneg _)
  calc
    _ ≤ exp (2 / (2 * Real.pi / sqrt U)) ^ 2 := by gcongr
    _ = _ := by rw [← exp_nat_mul]; congr 1; ring

end BTZEntropy.Comparison
