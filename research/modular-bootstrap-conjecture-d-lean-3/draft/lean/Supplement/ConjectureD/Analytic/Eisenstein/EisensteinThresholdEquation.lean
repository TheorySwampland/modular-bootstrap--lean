import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdEquationHorizontal
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdEquationVertical

/-!
# The actual scalar threshold eigenvalue equation

The ordinary second coordinate derivatives are the limits of their convergent
Fourier series. Their frequency squares cancel term by term, and the proved
Fourier reconstruction identifies the remaining sum with the derivative of the
canonical scalar Eisenstein continuation at the spectral threshold.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex

/-- The established second derivatives satisfy the exact scalar mode equation. -/
theorem eisensteinThreshold_second_terms (z : UpperHalfPlane) (j : ℤ) :
    eisensteinThresholdDxxTerm j z + eisensteinThresholdDyyTerm j z =
      -(1 / (4 * (z.im : ℂ) ^ 2)) * eisensteinThresholdFourierTerm j z := by
  unfold eisensteinThresholdDxxTerm eisensteinThresholdDyyTerm eisensteinThresholdFourierTerm
  rw [← add_mul, eisensteinThreshold_second_coefficients]
  ring

/-- The sum of genuine second coordinate derivatives retains the exact threshold potential. -/
theorem eisensteinThreshold_second_derivatives (z : UpperHalfPlane) :
    eisensteinThresholdDxx z + eisensteinThresholdDyy z =
      -(1 / (4 * (z.im : ℂ) ^ 2)) * deriv (scalarEisenstein z) (1 / 2) := by
  have hsx := (summable_norm_eisensteinThresholdDxxTerm z).of_norm
  have hsy : Summable (fun j : ℤ => eisensteinThresholdDyyTerm j z) := by
    apply Summable.of_norm
    simpa only [eisensteinThresholdDyyTerm, norm_mul, norm_horizontalFourierPhase, mul_one]
      using summable_norm_eisensteinThresholdDyyCoefficient z.im_pos
  have hseries : (∑' j : ℤ, eisensteinThresholdDxxTerm j z) +
      (∑' j : ℤ, eisensteinThresholdDyyTerm j z) =
        -(1 / (4 * (z.im : ℂ) ^ 2)) * eisensteinThresholdRemainder z := by
    rw [← hsx.tsum_add hsy]
    simp_rw [eisensteinThreshold_second_terms]
    rw [tsum_mul_left, (hasSum_eisensteinThresholdFourier z).tsum_eq]
  rw [eisensteinThresholdDxx_eq_tsum, eisensteinThresholdDyy_eq_constant_add_tsum]
  calc
    _ = -eisensteinThresholdConstant z.im / (4 * (z.im : ℂ) ^ 2) +
        ((∑' j : ℤ, eisensteinThresholdDxxTerm j z) +
          ∑' j : ℤ, eisensteinThresholdDyyTerm j z) := by ring
    _ = -eisensteinThresholdConstant z.im / (4 * (z.im : ℂ) ^ 2) +
        -(1 / (4 * (z.im : ℂ) ^ 2)) * eisensteinThresholdRemainder z := by rw [hseries]
    _ = _ := by unfold eisensteinThresholdRemainder; ring

/-- The canonical scalar threshold derivative is an eigenfunction of the hyperbolic
Laplacian `-y²(∂ₓ² + ∂ᵧ²)` with eigenvalue one quarter. -/
theorem eisensteinThreshold_laplace_eigenvalue (z : UpperHalfPlane) :
    -((z.im : ℂ) ^ 2) * (eisensteinThresholdDxx z + eisensteinThresholdDyy z) =
      (1 / 4 : ℂ) * deriv (scalarEisenstein z) (1 / 2) := by
  have hy : (z.im : ℂ) ≠ 0 := by exact_mod_cast z.im_pos.ne'
  rw [eisensteinThreshold_second_derivatives]
  field_simp

/-- Expanded coordinate form of the threshold equation, using ordinary real derivatives. -/
theorem eisensteinThreshold_laplace_eigenvalue_coordinates (z : UpperHalfPlane) :
    -((z.im : ℂ) ^ 2) *
      (deriv (deriv (eisensteinThreshold z.im_pos)) z.re +
        deriv (deriv (eisensteinThresholdCoordinates z.re)) z.im) =
      (1 / 4 : ℂ) * deriv (scalarEisenstein z) (1 / 2) :=
  eisensteinThreshold_laplace_eigenvalue z

end ConjectureD.Analytic
