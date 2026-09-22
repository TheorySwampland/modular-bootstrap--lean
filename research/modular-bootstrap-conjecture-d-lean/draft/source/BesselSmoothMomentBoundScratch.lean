import ConjectureD.Analytic.Bessel

noncomputable section
open Real MeasureTheory Set Filter
open scoped Topology

example (k : ℕ) {δ t v : ℝ} (hδ : 0 < δ) (hδt : δ ≤ t) (hv : 1 < v) :
    v ^ k * Real.exp (-t * v) ≤
      ((k.factorial : ℝ) / (δ / 2) ^ k) * Real.exp (-(t / 2) * v) := by
  have ha : 0 < δ / 2 := half_pos hδ
  have hfac : (k.factorial : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero k)
  have hap : (δ / 2) ^ k ≠ 0 := pow_ne_zero _ ha.ne'
  have hC : 0 ≤ (k.factorial : ℝ) / (δ / 2) ^ k := by positivity
  have hexp := Real.pow_div_factorial_le_exp (δ / 2 * v)
    (show 0 ≤ δ / 2 * v by positivity) k
  calc
    v ^ k * Real.exp (-t * v) =
        ((k.factorial : ℝ) / (δ / 2) ^ k) *
          ((δ / 2 * v) ^ k / (k.factorial : ℝ)) * Real.exp (-t * v) := by
      rw [mul_pow]
      field_simp
    _ ≤ ((k.factorial : ℝ) / (δ / 2) ^ k) *
          Real.exp (δ / 2 * v) * Real.exp (-t * v) :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hexp hC)
        (Real.exp_pos _).le
    _ = ((k.factorial : ℝ) / (δ / 2) ^ k) * Real.exp ((δ / 2 - t) * v) := by
      rw [mul_assoc, ← Real.exp_add]
      congr 2
      ring
    _ ≤ ((k.factorial : ℝ) / (δ / 2) ^ k) * Real.exp (-(t / 2) * v) := by
      apply mul_le_mul_of_nonneg_left _ hC
      apply Real.exp_le_exp.mpr
      nlinarith
