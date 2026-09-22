import ConjectureD.Construction.InitialParameter

/-!
# Geometry of the initial reference-cell upper window

The radius enlargement places the upper energy window beyond the reference
threshold, one unit above every processed spin edge, and above three band
widths. All scales remain the actual natural construction parameters.
-/

namespace ConjectureD.Construction

/-- The upper initial-cell window satisfies all exterior reference-density
geometry conditions simultaneously. -/
theorem initialReferenceCell_window_geometry (R0 R s n : ℕ) (j : ℤ) {E : ℝ}
    (hR0 : 3 < R0) (hR : 16 * R0 ≤ R) (hn : 1 ≤ n) (hs : 1 ≤ s)
    (hj : |(j : ℝ)| ≤ ((R0 * n : ℕ) : ℝ))
    (hE : ((R * n : ℕ) : ℝ) / 4 ≤ E) :
    ((R0 * n : ℕ) : ℝ) ≤ E ∧ |(j : ℝ)| + 1 ≤ E ∧
      3 * (n : ℝ) < E ∧ (n : ℝ) ≤ ((R * s ^ 2 * n : ℕ) : ℝ) := by
  have hR0r : (3 : ℝ) < R0 := by exact_mod_cast hR0
  have hRr : 16 * (R0 : ℝ) ≤ R := by exact_mod_cast hR
  have hnr : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hn0 : (0 : ℝ) ≤ n := by positivity
  have hupper : 4 * (R0 : ℝ) * (n : ℝ) ≤ E := by
    have hh := mul_le_mul_of_nonneg_right hRr hn0
    push_cast at hE
    nlinarith
  have hthreshold : 3 * (n : ℝ) < (R0 : ℝ) * (n : ℝ) :=
    mul_lt_mul_of_pos_right hR0r (by linarith)
  have hR1 : 1 ≤ R := by omega
  have hna : n ≤ R * s ^ 2 * n :=
    (Nat.le_mul_of_pos_left n hR1).trans (initialParameter_U_le_a R n hs)
  push_cast at hj ⊢
  refine ⟨?_, ?_, ?_, by exact_mod_cast hna⟩ <;> nlinarith

end ConjectureD.Construction
