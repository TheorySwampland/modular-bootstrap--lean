import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierScalar

/-!
# Exact scalar Eisenstein derivative at the threshold

The reciprocal completed zeta has a simple zero with derivative one at one.
Together with the factor two in its argument and the lattice Mellin normalization,
this identifies the actual threshold derivative in the horizontal uniform norm.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex

/-- The normalized reciprocal-zeta factor has derivative one at the threshold. -/
theorem scalarReciprocalFactor_hasDerivAt_half :
    HasDerivAt (fun s : ℂ => spectralZetaReciprocal (2 * s) / 2) 1 (1 / 2) := by
  have hrec : HasDerivAt spectralZetaReciprocal 1 (2 * (1 / 2 : ℂ)) := by
    norm_num
    exact spectralZetaReciprocal_hasDerivAt_one
  have harg : HasDerivAt (fun s : ℂ => 2 * s) 2 (1 / 2) := by
    simpa using (hasDerivAt_id (1 / 2 : ℂ)).const_mul 2
  convert (hrec.comp (1 / 2 : ℂ) harg).div_const 2 using 1 <;> norm_num

/-- The threshold derivative is exactly the completed theta Mellin function,
as an equality in the uniform norm on the horizontal interval. -/
theorem scalarHorizontalMap_hasDerivAt_half {y : ℝ} (hy : 0 < y) :
    HasDerivAt (scalarHorizontalMap hy) ((horizontalThetaFEPair hy).Λ (1 / 2))
      (1 / 2) := by
  have hΛ := (horizontalThetaFEPair_Λ_analyticAt hy
    (by norm_num : (1 / 2 : ℂ) ≠ 0) (by norm_num : (1 / 2 : ℂ) ≠ 1)).differentiableAt.hasDerivAt
  convert scalarReciprocalFactor_hasDerivAt_half.smul hΛ using 1
  · rfl
  · norm_num

theorem scalarHorizontalMap_deriv_half {y : ℝ} (hy : 0 < y) :
    deriv (scalarHorizontalMap hy) (1 / 2) = (horizontalThetaFEPair hy).Λ (1 / 2) :=
  (scalarHorizontalMap_hasDerivAt_half hy).deriv

/-- Evaluation gives the actual scalar threshold derivative with its exact factor two. -/
theorem scalarEisenstein_horizontal_deriv_half {y : ℝ} (hy : 0 < y)
    (x : HorizontalInterval) :
    deriv (scalarEisenstein (horizontalPoint x hy)) (1 / 2) =
      2 * completedLatticeEisenstein (horizontalPoint x hy) (1 / 2) := by
  rw [← scalarHorizontalMap_deriv_apply hy (by norm_num) (by norm_num) x,
    scalarHorizontalMap_deriv_half, horizontalThetaFEPair_Λ_apply]

end ConjectureD.Analytic
