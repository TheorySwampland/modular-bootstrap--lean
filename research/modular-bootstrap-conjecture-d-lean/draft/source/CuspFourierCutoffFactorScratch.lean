import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace ConjectureD.Analytic.CuspFourierCutoff

theorem profile_cpow_factorization_aux {y : ℝ} (hy : 0 < y) (κ U V : ℂ) :
    (y : ℂ) ^ ((1 / 2 : ℂ) + κ + 2) * U +
        2 * ((1 / 2 : ℂ) + κ) * (y : ℂ) ^ ((1 / 2 : ℂ) + κ + 1) * V =
      (y : ℂ) ^ κ * ((y : ℂ) ^ (5 / 2 : ℂ) * U +
        (1 + 2 * κ) * (y : ℂ) ^ (3 / 2 : ℂ) * V) := by
  have hy0 : (y : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hy)
  rw [show (1 / 2 : ℂ) + κ + 2 = κ + (5 / 2 : ℂ) by ring,
    show (1 / 2 : ℂ) + κ + 1 = κ + (3 / 2 : ℂ) by ring,
    Complex.cpow_add _ _ hy0, Complex.cpow_add _ _ hy0]
  ring

/-- The cutoff profile is a scalar exponential times an affine function of the parameter. -/
theorem profile_factorization_aux {y : ℝ} (hy : 0 < y) (κ U V : ℂ) :
    (y : ℂ) ^ ((1 / 2 : ℂ) + κ + 2) * U +
        2 * ((1 / 2 : ℂ) + κ) * (y : ℂ) ^ ((1 / 2 : ℂ) + κ + 1) * V =
      Complex.exp (κ * (Real.log y : ℂ)) *
        ((y : ℂ) ^ (5 / 2 : ℂ) * U + (y : ℂ) ^ (3 / 2 : ℂ) * V +
          κ * (2 * (y : ℂ) ^ (3 / 2 : ℂ) * V)) := by
  rw [profile_cpow_factorization_aux hy κ U V,
    Complex.cpow_def_of_ne_zero (Complex.ofReal_ne_zero.mpr (ne_of_gt hy)),
    ← Complex.ofReal_log hy.le]
  rw [mul_comm (Real.log y : ℂ) κ]
  ring

end ConjectureD.Analytic.CuspFourierCutoff
