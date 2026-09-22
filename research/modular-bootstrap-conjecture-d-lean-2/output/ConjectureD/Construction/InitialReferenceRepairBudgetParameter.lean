import ConjectureD.Construction.CanonicalInitialRepairBudget
import ConjectureD.Construction.InitialReferenceCellMass
import ConjectureD.Construction.InitialRepairBudget

/-!
# Ordered parameter choice for the total actual initial repair budget

The radius is fixed before this choice. Its actual compact-mass exponent
may therefore enter the ratio threshold. A degree-eleven polynomial includes
the actual cell mass, the kernel prefactor, and the finite number of rows.
-/

noncomputable section

open Real
open ConjectureD.Analytic

namespace ConjectureD.Construction

/-- The common repair band for every initial cell. -/
def initialReferenceRepairBand (R n : ℕ) : ℝ :=
  2 * ((R * n : ℕ) : ℝ) + 4

theorem initialReferenceRepairBand_one (R n : ℕ) :
    1 ≤ initialReferenceRepairBand R n := by
  unfold initialReferenceRepairBand
  have := Nat.cast_nonneg (α := ℝ) (R * n)
  linarith

/-- The fixed coefficient after the cell mass and row-count estimates. -/
def initialReferenceRepairBudgetCoefficient (R : ℕ) : ℝ :=
  20 * canonicalRepairCellCoefficient * markerReferenceCompactMassCoefficient ((R : ℝ) + 1)

theorem initialReferenceRepairBudgetCoefficient_pos (R : ℕ) :
    0 < initialReferenceRepairBudgetCoefficient R := by
  unfold initialReferenceRepairBudgetCoefficient
  have := canonicalRepairCellCoefficient_pos
  have := markerReferenceCompactMassCoefficient_pos ((R : ℝ) + 1) (by positivity)
  positivity

/-- The full normalized finite-row initial repair error majorant. -/
def initialReferenceRepairBudget (R s n : ℕ) (B : ℝ) : ℝ :=
  initialReferenceRepairBudgetCoefficient R *
    (1 + ((R * s ^ 2 * n : ℕ) : ℝ) + B) ^ 11 *
    exp (markerReferenceCompactMassExponent ((R : ℝ) + 1) * ((R * s * n : ℕ) : ℝ) +
      canonicalRepairKernelExponent * B) / (initialRepairRatio s) ^ (R * s * n)

/-- After fixing the actual radius, every sufficiently large integer ratio
has a proved later band threshold making the total initial repair majorant
at most one eighth. -/
theorem exists_initialReferenceRepair_budget_ratio (R : ℕ) (hR : 1 ≤ R) :
    ∃ s₀ : ℕ, 11 ≤ s₀ ∧ ∀ s : ℕ, s₀ ≤ s →
      2 ≤ initialRepairRatio s ∧ ∃ n₀ : ℕ, 1 ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n →
        initialReferenceRepairBudget R s n (2 * ((R * n : ℕ) : ℝ) + 4) ≤ 1 / 8 := by
  obtain ⟨s₁, _, hratio⟩ := exists_initialRepair_budget_ratio
    (markerReferenceCompactMassExponent_pos ((R : ℝ) + 1)).le
    (show (0 : ℝ) ≤ 0 by rfl) canonicalRepairKernelExponent_pos.le
  refine ⟨max 11 s₁, le_max_left _ _, ?_⟩
  intro s hs
  obtain ⟨hρ, hbudget⟩ := hratio s ((le_max_right _ _).trans hs)
  obtain ⟨n₀, hn₀, hn⟩ := hbudget R hR (initialReferenceRepairBudgetCoefficient R)
    (initialReferenceRepairBudgetCoefficient_pos R).le 11
  refine ⟨hρ, n₀, hn₀, ?_⟩
  intro n hlarge
  simpa only [initialReferenceRepairBudget, Nat.cast_mul, Nat.cast_pow,
    zero_mul, add_zero] using hn n hlarge

end ConjectureD.Construction
