import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The fixed positive margin

This module proves only the final arithmetic of the marker family. It does not
assert the existence or admissibility of any spectrum.
-/

namespace ConjectureD

noncomputable section

/-- Chiral central charge of the proposed family. -/
def familyCharge (M n : ℕ) : ℝ := 12 * (M : ℝ) * n + 1

/-- Proposed least nonvacuum dimension, supplied by the marker. -/
def familyGap (M n : ℕ) : ℝ := ((M : ℝ) + 1) * n

/-- A positive margin independent of the family index. -/
def familyMargin (M : ℕ) : ℝ := 1 / (24 * (M : ℝ))

theorem familyMargin_pos {M : ℕ} (hM : 1 ≤ M) : 0 < familyMargin M := by
  have : (0 : ℝ) < M := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hM)
  unfold familyMargin
  positivity

theorem familyCharge_gt_one {M n : ℕ} (hM : 1 ≤ M) (hn : 1 ≤ n) :
    1 < familyCharge M n := by
  have hMr : (0 : ℝ) < M := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hM)
  have hnr : (0 : ℝ) < n := by exact_mod_cast (lt_of_lt_of_le Nat.zero_lt_one hn)
  unfold familyCharge
  have hp : 0 < 12 * (M : ℝ) * n := by positivity
  linarith

theorem family_gap_difference {M n : ℕ} (hM : 1 ≤ M) :
    familyGap M n - (1 / 12 + familyMargin M) * familyCharge M n =
      3 / 8 + ((n : ℝ) - 1) / 2 + ((M : ℝ) - 1) / (24 * (M : ℝ)) := by
  have hMr : (M : ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_zero_of_lt (lt_of_lt_of_le Nat.zero_lt_one hM))
  unfold familyGap familyMargin familyCharge
  field_simp
  ring

theorem family_gap_violation {M n : ℕ} (hM : 1 ≤ M) (hn : 1 ≤ n) :
    (1 / 12 + familyMargin M) * familyCharge M n < familyGap M n := by
  have hMr : (1 : ℝ) ≤ M := by exact_mod_cast hM
  have hnr : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hr : 0 ≤ ((M : ℝ) - 1) / (24 * (M : ℝ)) := by positivity
  have hd := family_gap_difference (n := n) hM
  linarith

/-- Archimedean growth meets any charge cutoff and any lower index cutoff. -/
theorem exists_family_index (M n₀ : ℕ) (hM : 1 ≤ M) (C : ℝ) :
    ∃ n : ℕ, n₀ ≤ n ∧ 1 ≤ n ∧ C ≤ familyCharge M n := by
  obtain ⟨k, hk⟩ := exists_nat_ge C
  refine ⟨max n₀ (max 1 k), le_max_left _ _, ?_, ?_⟩
  · exact le_trans (le_max_left _ _) (le_max_right _ _)
  · have hk' : k ≤ max n₀ (max 1 k) :=
      le_trans (le_max_right _ _) (le_max_right _ _)
    have hkr : (k : ℝ) ≤ (max n₀ (max 1 k) : ℕ) := by exact_mod_cast hk'
    have hMr : (1 : ℝ) ≤ M := by exact_mod_cast hM
    have hn : (0 : ℝ) ≤ (max n₀ (max 1 k) : ℕ) := Nat.cast_nonneg _
    unfold familyCharge
    nlinarith

end

end ConjectureD
