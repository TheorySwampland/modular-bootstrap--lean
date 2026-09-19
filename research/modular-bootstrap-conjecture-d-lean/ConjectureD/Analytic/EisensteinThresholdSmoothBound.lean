import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Arbitrary polynomial frequency majorants for threshold smoothness

Every natural power of the absolute integer frequency is summable against a
strictly decaying exponential. The zero frequency is included, even at power
zero, so these bounds require no exceptional-frequency convention.
-/

noncomputable section

namespace ConjectureD.Analytic

/-- An arbitrary polynomial integer-frequency weight is summable at every positive decay rate. -/
theorem summable_natAbs_pow_mul_exp_neg (k : ℕ) {A : ℝ} (hA : 0 < A) :
    Summable (fun j : ℤ => (j.natAbs : ℝ)^k * Real.exp (-A * (j.natAbs : ℝ))) := by
  have hr : ‖Real.exp (-A)‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    exact Real.exp_lt_one_iff.mpr (neg_lt_zero.mpr hA)
  have hn : Summable (fun n : ℕ => (n : ℝ)^k * Real.exp (-A * (n : ℝ))) := by
    convert summable_pow_mul_geometric_of_norm_lt_one k hr using 1
    ext n
    rw [← Real.exp_nat_mul]
    congr 2
    ring
  have hp : Summable (fun n : ℕ => ((n : ℤ).natAbs : ℝ)^k *
      Real.exp (-A * ((n : ℤ).natAbs : ℝ))) := by simpa using hn
  have hm : Summable (fun n : ℕ => ((-(n : ℤ)).natAbs : ℝ)^k *
      Real.exp (-A * ((-(n : ℤ)).natAbs : ℝ))) := by simpa using hn
  exact Summable.of_nat_of_neg
    (f := fun j : ℤ => (j.natAbs : ℝ)^k * Real.exp (-A * (j.natAbs : ℝ))) hp hm

/-- The exact polynomial/exponential shape used for arbitrary mixed spatial derivative bounds. -/
theorem summable_thresholdMixedMajorant (C : ℝ) (p q : ℕ) {Y : ℝ} (hY : 0 < Y) :
    Summable (fun j : ℤ => C * (j.natAbs : ℝ)^(p + q + 1) *
      Real.exp (-(Real.pi * Y * (j.natAbs : ℝ)))) := by
  have hA : 0 < Real.pi * Y := mul_pos Real.pi_pos hY
  have h := (summable_natAbs_pow_mul_exp_neg (p + q + 1) hA).mul_left C
  apply h.congr
  intro j
  simp only [mul_assoc, neg_mul]

end ConjectureD.Analytic
