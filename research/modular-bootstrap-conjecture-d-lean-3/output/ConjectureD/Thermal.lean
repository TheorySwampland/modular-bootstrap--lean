import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Thermal domination of square-root exponential growth

The constants may depend on the fixed charge. Every strictly positive thermal
tilt nevertheless absorbs polynomial growth times `exp (K * sqrt E)`.
-/

namespace ConjectureD.Thermal

theorem sqrt_growth_le (K : ℝ) {t x : ℝ} (ht : 0 < t) (hx : 0 ≤ x) :
    K * Real.sqrt x ≤ t * x / 2 + K ^ 2 / (2 * t) := by
  apply (mul_le_mul_iff_right₀ (show 0 < 2 * t by positivity)).mp
  calc
    (2 * t) * (K * Real.sqrt x) ≤ (t * Real.sqrt x) ^ 2 + K ^ 2 := by
      nlinarith [sq_nonneg (t * Real.sqrt x - K)]
    _ = (2 * t) * (t * x / 2 + K ^ 2 / (2 * t)) := by
      rw [mul_pow, Real.sq_sqrt hx]
      field_simp

theorem exp_sqrt_thermal_le (K : ℝ) {t x : ℝ} (ht : 0 < t) (hx : 0 ≤ x) :
    Real.exp (K * Real.sqrt x - t * x) ≤
      Real.exp (K ^ 2 / (2 * t)) * Real.exp (-(t / 2) * x) := by
  rw [← Real.exp_add]
  apply Real.exp_le_exp.mpr
  linarith [sqrt_growth_le K ht hx]

/-- Polynomial layer growth of any fixed degree is thermally summable. -/
theorem summable_pow_exp_sqrt (p : ℕ) (K : ℝ) {t : ℝ} (ht : 0 < t) :
    Summable (fun n : ℕ => (n : ℝ) ^ p *
      Real.exp (K * Real.sqrt n - t * n)) := by
  have hsum := (Real.summable_pow_mul_exp_neg_nat_mul p
    (show 0 < t / 2 by positivity)).mul_left (Real.exp (K ^ 2 / (2 * t)))
  apply hsum.of_nonneg_of_le (fun n => by positivity)
  intro n
  calc
    (n : ℝ) ^ p * Real.exp (K * Real.sqrt n - t * n) ≤
        (n : ℝ) ^ p * (Real.exp (K ^ 2 / (2 * t)) *
          Real.exp (-(t / 2) * n)) :=
      mul_le_mul_of_nonneg_left (exp_sqrt_thermal_le K ht (Nat.cast_nonneg n))
        (by positivity)
    _ = _ := by ring

/-- A constant plus a fixed polynomial also permits nonzero zeroth-layer mass. -/
theorem summable_one_add_pow_exp_sqrt (p : ℕ) (K : ℝ) {t : ℝ} (ht : 0 < t) :
    Summable (fun n : ℕ => (1 + (n : ℝ) ^ p) *
      Real.exp (K * Real.sqrt n - t * n)) := by
  have hzero := summable_pow_exp_sqrt 0 K ht
  simp only [pow_zero, one_mul] at hzero
  simpa only [add_mul, one_mul] using hzero.add (summable_pow_exp_sqrt p K ht)

/-- Summable layer masses control the actual sum of all finite unit-node blocks. -/
theorem summable_layer_nodes {count : ℕ → ℕ}
    (E : ∀ m, Fin (count m) → ℝ) (hlower : ∀ (m : ℕ) i, (m : ℝ) ≤ E m i)
    {t : ℝ} (ht : 0 < t)
    (hcount : Summable (fun m : ℕ => (count m : ℝ) * Real.exp (-t * m))) :
    Summable (fun i : Σ m, Fin (count m) => Real.exp (-t * E i.1 i.2)) := by
  apply (summable_sigma_of_nonneg (fun _ => (Real.exp_pos _).le)).mpr
  refine ⟨fun _ => (hasSum_fintype _).summable, ?_⟩
  apply hcount.of_nonneg_of_le (fun m => tsum_nonneg (fun _ => (Real.exp_pos _).le))
  intro m
  rw [tsum_fintype]
  calc
    ∑ i : Fin (count m), Real.exp (-t * E m i) ≤
        ∑ _i : Fin (count m), Real.exp (-t * (m : ℝ)) := by
      apply Finset.sum_le_sum
      intro i _
      apply Real.exp_le_exp.mpr
      exact mul_le_mul_of_nonpos_left (hlower m i) (neg_nonpos.mpr ht.le)
    _ = _ := by simp

/-- The sufficient count bound uses a fixed charge-dependent polynomial and square-root rate. -/
theorem summable_layer_nodes_of_growth {count : ℕ → ℕ}
    (E : ∀ m, Fin (count m) → ℝ) (hlower : ∀ (m : ℕ) i, (m : ℝ) ≤ E m i)
    (p : ℕ) (C K : ℝ)
    (hcount : ∀ m : ℕ, (count m : ℝ) ≤
      C * (1 + (m : ℝ) ^ p) * Real.exp (K * Real.sqrt m))
    {t : ℝ} (ht : 0 < t) :
    Summable (fun i : Σ m, Fin (count m) => Real.exp (-t * E i.1 i.2)) := by
  apply summable_layer_nodes E hlower ht
  have hsum := (summable_one_add_pow_exp_sqrt p K ht).mul_left C
  apply hsum.of_nonneg_of_le (fun m => by positivity)
  intro m
  calc
    (count m : ℝ) * Real.exp (-t * m) ≤
        (C * (1 + (m : ℝ) ^ p) * Real.exp (K * Real.sqrt m)) *
          Real.exp (-t * m) :=
      mul_le_mul_of_nonneg_right (hcount m) (Real.exp_pos _).le
    _ = _ := by simp only [mul_assoc, ← Real.exp_add, sub_eq_add_neg, neg_mul]

end ConjectureD.Thermal
