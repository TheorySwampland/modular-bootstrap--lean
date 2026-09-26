import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinNonconstantDivisor

/-!
# The common Gaussian argument of a nonconstant Fourier coefficient

Each integer factor pair has nonzero coordinates. Its two positive Gaussian
parameters have a product depending only on the Fourier frequency, so the
square-root argument of the resulting Bessel integral is independent of the pair.
-/

noncomputable section

namespace ConjectureD.Analytic

open scoped Real

/-- Both Gaussian parameters are strictly positive for every contributing factor pair. -/
theorem nonconstantFactorPairs_gaussian_pos {y : ℝ} (hy : 0 < y)
    {j : ℤ} {p : ℤ × ℤ} (hp : p ∈ nonconstantFactorPairs j) :
    0 < Real.pi * y * (p.1 : ℝ)^2 ∧ 0 < Real.pi * y * (p.2 : ℝ)^2 := by
  have hp0 := nonconstantFactorPairs_factors_ne_zero hp
  have hm : (p.1 : ℝ) ≠ 0 := by exact_mod_cast hp0.1
  have hn : (p.2 : ℝ) ≠ 0 := by exact_mod_cast hp0.2
  exact ⟨mul_pos (mul_pos Real.pi_pos hy) (sq_pos_of_ne_zero hm),
    mul_pos (mul_pos Real.pi_pos hy) (sq_pos_of_ne_zero hn)⟩

/-- The square-root argument is exactly frequency times height, with no divisor dependence. -/
theorem nonconstantFactorPairs_gaussian_argument {y : ℝ} (hy : 0 < y)
    {j : ℤ} {p : ℤ × ℤ} (hp : p ∈ nonconstantFactorPairs j) :
    2 * Real.sqrt ((Real.pi * y * (p.1 : ℝ)^2) *
      (Real.pi * y * (p.2 : ℝ)^2)) = 2 * Real.pi * y * (j.natAbs : ℝ) := by
  have hmul : (p.1 : ℝ) * (p.2 : ℝ) = (j : ℝ) := by
    exact_mod_cast (Int.mem_divisorsAntidiag.mp hp).1
  have hsq : (Real.pi * y * (p.1 : ℝ)^2) *
      (Real.pi * y * (p.2 : ℝ)^2) = (Real.pi * y * (j : ℝ))^2 := by
    rw [← hmul]
    ring
  rw [hsq, Real.sqrt_sq_eq_abs, abs_mul, abs_of_pos (mul_pos Real.pi_pos hy)]
  rw [Nat.cast_natAbs, Int.cast_abs]
  ring

end ConjectureD.Analytic
