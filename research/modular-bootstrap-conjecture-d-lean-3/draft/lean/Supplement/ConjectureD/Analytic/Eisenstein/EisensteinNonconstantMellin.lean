import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinNonconstantAverage
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinNonconstantGaussian
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinNonconstantArgument
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinNonconstantBessel

/-!
# The actual nonconstant theta Mellin coefficient at one half

The convergent horizontal Fourier integral is a finite sum of Gaussian factor
pairs. Every pair has the same order-zero Bessel integral at the threshold;
the two signs and the integral normalization give the coefficient four.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex MeasureTheory Set
open scoped Real

/-- The actual nonconstant theta Fourier coefficient has a genuinely convergent
Mellin integral at one half with the exact divisor and Bessel normalization. -/
theorem hasMellin_latticeTheta_horizontal_fourier_half {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) :
    HasMellin (fun t => ∫ x : ℝ in 0..1,
      (latticeTheta (horizontalPoint x hy) t : ℂ) * horizontalFourierPhase j x)
      (1 / 2 : ℂ)
      (4 * (Real.sqrt y : ℂ) * (j.natAbs.divisors.card : ℂ) *
        (besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℂ)) := by
  refine ⟨(hasMellin_latticeTheta_horizontal_fourier hy hj (1 / 2)).1, ?_⟩
  let F : (ℤ × ℤ) → ℝ → ℂ := fun p t =>
    (Real.sqrt y : ℂ) * ((Real.exp (-(Real.pi * y * (p.1 : ℝ)^2) * t -
      (Real.pi * y * (p.2 : ℝ)^2) / t) / t : ℝ) : ℂ)
  have hF (p : ℤ × ℤ) (hp : p ∈ nonconstantFactorPairs j) :
      IntegrableOn (F p) (Ioi 0) := by
    obtain ⟨ha, hb⟩ := nonconstantFactorPairs_gaussian_pos hy hp
    exact (integrableOn_exp_neg_mul_sub_div_div ha hb).ofReal.const_mul _
  have hI (p : ℤ × ℤ) (hp : p ∈ nonconstantFactorPairs j) :
      (∫ t : ℝ in Ioi 0, F p t) =
        2 * (Real.sqrt y : ℂ) * (besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℂ) := by
    obtain ⟨ha, hb⟩ := nonconstantFactorPairs_gaussian_pos hy hp
    dsimp only [F]
    rw [integral_const_mul, integral_complex_ofReal,
      integral_exp_neg_mul_sub_div_div_eq_besselK0 ha hb,
      nonconstantFactorPairs_gaussian_argument hy hp]
    push_cast
    ring
  change (∫ t : ℝ in Ioi 0, (t : ℂ) ^ ((1 / 2 : ℂ) - 1) •
    (∫ x : ℝ in 0..1,
      (latticeTheta (horizontalPoint x hy) t : ℂ) * horizontalFourierPhase j x)) = _
  calc
    _ = ∫ t : ℝ in Ioi 0, ∑ p ∈ nonconstantFactorPairs j, F p t := by
      apply setIntegral_congr_fun measurableSet_Ioi
      intro t ht
      dsimp only
      rw [latticeTheta_horizontal_fourier_finite hy ht hj, smul_eq_mul]
      simp only [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro p hp
      exact mellin_half_rectangularGaussian hy ht p
    _ = ∑ p ∈ nonconstantFactorPairs j, ∫ t : ℝ in Ioi 0, F p t := by
      exact integral_finsetSum _ hF
    _ = ∑ _p ∈ nonconstantFactorPairs j,
        2 * (Real.sqrt y : ℂ) * (besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℂ) :=
      Finset.sum_congr rfl hI
    _ = _ := by
      rw [Finset.sum_const, nsmul_eq_mul, card_nonconstantFactorPairs]
      push_cast
      ring


/-- The same actual coefficient, expressed through the continuous horizontal theta family. -/
theorem horizontalFourier_thetaLambda_half {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) :
    horizontalFourier j ((horizontalThetaFEPair hy).Λ (1 / 2 : ℂ)) =
      4 * (Real.sqrt y : ℂ) * (j.natAbs.divisors.card : ℂ) *
        (besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℂ) :=
  (hasMellin_latticeTheta_horizontal_fourier hy hj (1 / 2)).2.symm.trans
    (hasMellin_latticeTheta_horizontal_fourier_half hy hj).2

end ConjectureD.Analytic
