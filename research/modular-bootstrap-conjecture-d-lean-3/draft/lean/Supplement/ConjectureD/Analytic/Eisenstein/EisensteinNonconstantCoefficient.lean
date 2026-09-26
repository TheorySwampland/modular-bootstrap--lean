import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinNonconstantAverage
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinNonconstantThreshold
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinNonconstantMellin

/-!
# The actual nonconstant scalar Eisenstein coefficient

The coefficient is the ordinary horizontal integral of the canonical continued
Eisenstein function. Its completed part is an entire, genuinely convergent
Mellin integral of the actual theta Fourier coefficient.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex MeasureTheory Set
open scoped Topology

/-- The ordinary Fourier coefficient with the negative-frequency convention. -/
def scalarEisensteinFourier {y : ℝ} (hy : 0 < y) (j : ℤ) (s : ℂ) : ℂ :=
  ∫ x : ℝ in 0..1, scalarEisenstein (horizontalPoint x hy) s * horizontalFourierPhase j x

/-- The actual Mellin integral of the horizontal theta coefficient. -/
def scalarThetaFourierMellin {y : ℝ} (hy : 0 < y) (j : ℤ) (s : ℂ) : ℂ :=
  mellin (fun t => ∫ x : ℝ in 0..1,
    (latticeTheta (horizontalPoint x hy) t : ℂ) * horizontalFourierPhase j x) s

/-- The coefficient's horizontal integral genuinely converges. -/
theorem intervalIntegrable_scalarEisenstein_fourier {y : ℝ} (hy : 0 < y) (j : ℤ) (s : ℂ) :
    IntervalIntegrable
      (fun x : ℝ => scalarEisenstein (horizontalPoint x hy) s * horizontalFourierPhase j x)
      volume 0 1 :=
  ((continuousOn_scalarEisenstein_horizontal hy s).mul
    (continuous_horizontalFourierPhase j).continuousOn).intervalIntegrable_of_Icc zero_le_one

theorem horizontalFourier_scalarHorizontalMap {y : ℝ} (hy : 0 < y) (j : ℤ) (s : ℂ) :
    horizontalFourier j (scalarHorizontalMap hy s) = scalarEisensteinFourier hy j s :=
  horizontalFourier_eq_intervalIntegral j _ _ (scalarHorizontalMap_apply hy s)

theorem scalarThetaFourierMellin_eq_completion {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) (s : ℂ) :
    scalarThetaFourierMellin hy j s = horizontalFourier j ((horizontalThetaFEPair hy).Λ s) :=
  (hasMellin_latticeTheta_horizontal_fourier hy hj s).2

/-- The nonconstant theta Mellin integral is entire; its convergence is separately certified. -/
theorem differentiable_scalarThetaFourierMellin {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) : Differentiable ℂ (scalarThetaFourierMellin hy j) := by
  have heq : scalarThetaFourierMellin hy j =
      fun s => horizontalFourier j ((horizontalThetaFEPair hy).Λ₀ s) := by
    funext s
    rw [scalarThetaFourierMellin_eq_completion hy hj, horizontalFourier_Λ_eq_Λ₀ hy hj]
  rw [heq]
  exact (horizontalFourier j).differentiable.comp (horizontalThetaFEPair hy).differentiable_Λ₀

/-- Exact reciprocal-zeta normalization of the actual ordinary nonconstant coefficient. -/
theorem scalarEisensteinFourier_eq_mellin {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) (s : ℂ) :
    scalarEisensteinFourier hy j s =
      (spectralZetaReciprocal (2 * s) / 2) * scalarThetaFourierMellin hy j s := by
  rw [← horizontalFourier_scalarHorizontalMap, scalarHorizontalMap, map_smul,
    smul_eq_mul, scalarThetaFourierMellin_eq_completion hy hj]

/-- In the initial half-plane the same formula is the coefficient of the original cusp sum. -/
theorem integral_complexPoincareSeries_nonconstant_eq_mellin {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) {s : ℂ} (hs : 1 < s.re) :
    (∫ x : ℝ in 0..1, complexPoincareSeries 0 0 s (horizontalPoint x hy) *
      horizontalFourierPhase j x) =
        (spectralZetaReciprocal (2 * s) / 2) * scalarThetaFourierMellin hy j s := by
  simp_rw [← scalarEisenstein_eq_complexPoincareSeries _ hs]
  exact scalarEisensteinFourier_eq_mellin hy hj s

/-- The ordinary coefficient is analytic, including the removable nonconstant channel at one. -/
theorem scalarEisensteinFourier_analyticAt {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) {s : ℂ} (hs : 1 / 2 ≤ s.re) :
    AnalyticAt ℂ (scalarEisensteinFourier hy j) s := by
  have hz : AnalyticAt ℂ (fun w : ℂ => spectralZetaReciprocal (2 * w)) s :=
    (spectralZetaReciprocal_analyticAt (s := 2 * s) (by
      norm_num [Complex.mul_re]
      linarith)).comp (f := fun w : ℂ => 2 * w) (analyticAt_const.mul analyticAt_id)
  have h := (hz.div analyticAt_const (by norm_num : (2 : ℂ) ≠ 0)).mul
    ((differentiable_scalarThetaFourierMellin hy hj).analyticAt s)
  change AnalyticAt ℂ (fun w => (spectralZetaReciprocal (2 * w) / 2) *
    scalarThetaFourierMellin hy j w) s at h
  simpa only [← scalarEisensteinFourier_eq_mellin hy hj] using h

/-- The scalar threshold vanishes pointwise, hence in every ordinary Fourier coefficient. -/
@[simp] theorem scalarEisensteinFourier_half {y : ℝ} (hy : 0 < y) (j : ℤ) :
    scalarEisensteinFourier hy j (1 / 2) = 0 := by
  simp only [scalarEisensteinFourier, scalarEisenstein_half, zero_mul, intervalIntegral.integral_zero]

theorem intervalIntegrable_deriv_scalarEisenstein_fourier {y : ℝ} (hy : 0 < y)
    (j : ℤ) {s : ℂ} (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) :
    IntervalIntegrable
      (fun x : ℝ => deriv (scalarEisenstein (horizontalPoint x hy)) s *
        horizontalFourierPhase j x) volume 0 1 :=
  ((continuousOn_deriv_scalarEisenstein_horizontal hy hs hs1).mul
    (continuous_horizontalFourierPhase j).continuousOn).intervalIntegrable_of_Icc zero_le_one

theorem horizontalFourier_deriv_scalarHorizontalMap {y : ℝ} (hy : 0 < y)
    (j : ℤ) {s : ℂ} (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) :
    horizontalFourier j (deriv (scalarHorizontalMap hy) s) =
      ∫ x : ℝ in 0..1, deriv (scalarEisenstein (horizontalPoint x hy)) s *
        horizontalFourierPhase j x :=
  horizontalFourier_eq_intervalIntegral j _ _ (scalarHorizontalMap_deriv_apply hy hs hs1)

/-- The parameter derivative commutes with the genuine ordinary Fourier integral. -/
theorem scalarEisensteinFourier_hasDerivAt {y : ℝ} (hy : 0 < y)
    (j : ℤ) {s : ℂ} (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) :
    HasDerivAt (scalarEisensteinFourier hy j)
      (∫ x : ℝ in 0..1, deriv (scalarEisenstein (horizontalPoint x hy)) s *
        horizontalFourierPhase j x) s := by
  have h := (horizontalFourier j).hasFDerivAt.comp_hasDerivAt s
    (scalarHorizontalMap_differentiableAt hy hs hs1).hasDerivAt
  simpa only [Function.comp_def, horizontalFourier_scalarHorizontalMap,
    horizontalFourier_deriv_scalarHorizontalMap hy j hs hs1] using h

/-- The exact threshold derivative is the convergent theta coefficient Mellin integral. -/
theorem scalarEisensteinFourier_hasDerivAt_half_mellin {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) :
    HasDerivAt (scalarEisensteinFourier hy j) (scalarThetaFourierMellin hy j (1 / 2))
      (1 / 2) := by
  have h := (horizontalFourier j).hasFDerivAt.comp_hasDerivAt (1 / 2)
    (scalarHorizontalMap_hasDerivAt_half hy)
  simpa only [Function.comp_def, horizontalFourier_scalarHorizontalMap,
    ← scalarThetaFourierMellin_eq_completion hy hj] using h

/-- Actual ordinary nonconstant coefficient of the pointwise threshold derivative. -/
theorem integral_deriv_scalarEisenstein_fourier_half_eq_mellin {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) :
    (∫ x : ℝ in 0..1, deriv (scalarEisenstein (horizontalPoint x hy)) (1 / 2) *
      horizontalFourierPhase j x) = scalarThetaFourierMellin hy j (1 / 2) :=
  (scalarEisensteinFourier_hasDerivAt hy j (by norm_num) (by norm_num)).unique
    (scalarEisensteinFourier_hasDerivAt_half_mellin hy hj)


/-- The actual nonconstant theta Mellin integral has its exact Bessel value at the threshold. -/
theorem scalarThetaFourierMellin_half {y : ℝ} (hy : 0 < y) {j : ℤ} (hj : j ≠ 0) :
    scalarThetaFourierMellin hy j (1 / 2) =
      4 * (Real.sqrt y : ℂ) * (j.natAbs.divisors.card : ℂ) *
        (besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℂ) :=
  (hasMellin_latticeTheta_horizontal_fourier_half hy hj).2

/-- Exact derivative of the ordinary nonconstant scalar Eisenstein Fourier coefficient. -/
theorem scalarEisensteinFourier_hasDerivAt_half {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) :
    HasDerivAt (scalarEisensteinFourier hy j)
      (4 * (Real.sqrt y : ℂ) * (j.natAbs.divisors.card : ℂ) *
        (besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℂ)) (1 / 2) := by
  simpa only [scalarThetaFourierMellin_half hy hj] using
    scalarEisensteinFourier_hasDerivAt_half_mellin hy hj

/-- The actual ordinary Fourier coefficient of the pointwise threshold derivative:
the factor four includes the reciprocal-zeta zero and both signs of each divisor. -/
theorem integral_deriv_scalarEisenstein_fourier_half {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) :
    (∫ x : ℝ in 0..1, deriv (scalarEisenstein (horizontalPoint x hy)) (1 / 2) *
      horizontalFourierPhase j x) =
      4 * (Real.sqrt y : ℂ) * (j.natAbs.divisors.card : ℂ) *
        (besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℂ) := by
  rw [integral_deriv_scalarEisenstein_fourier_half_eq_mellin hy hj,
    scalarThetaFourierMellin_half hy hj]

end ConjectureD.Analytic
