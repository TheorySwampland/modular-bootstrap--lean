import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdFourier
import Supplement.ConjectureD.Analytic.Bessel.BesselDerivative

/-!
# Height derivatives of the actual threshold Fourier coefficient

The formulas differentiate the already constructed coefficient, including its
zero-frequency convention, rather than a separately chosen model function.
-/

noncomputable section

namespace ConjectureD.Analytic

open Real Complex

private theorem hasDerivAt_complex_ofReal {f : ℝ → ℝ} {f' x : ℝ}
    (hf : HasDerivAt f f' x) :
    HasDerivAt (fun t : ℝ => (f t : ℂ)) (f' : ℂ) x :=
  Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt x hf

/-- The exact height derivative of a nonconstant threshold coefficient; zero mode stays zero. -/
def eisensteinThresholdDyCoefficient (y : ℝ) (j : ℤ) : ℂ :=
  if j = 0 then 0 else
    4 * (j.natAbs.divisors.card : ℂ) *
      (((1 / (2 * Real.sqrt y) : ℝ) : ℂ) *
          (besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℂ) +
        (Real.sqrt y : ℂ) * ((2 * Real.pi * (j.natAbs : ℝ) : ℝ) : ℂ) *
          ((deriv besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) : ℝ) : ℂ))

/-- Genuine differentiability of the actual Fourier coefficient at every positive height. -/
theorem hasDerivAt_eisensteinThresholdCoefficient {y : ℝ} (hy : 0 < y) (j : ℤ) :
    HasDerivAt (fun t : ℝ => eisensteinThresholdCoefficient t j)
      (eisensteinThresholdDyCoefficient y j) y := by
  by_cases hj : j = 0
  · subst j
    simpa [eisensteinThresholdCoefficient, eisensteinThresholdDyCoefficient]
      using hasDerivAt_const y (0 : ℂ)
  have hjpos : (0 : ℝ) < (j.natAbs : ℝ) := by
    exact_mod_cast Int.natAbs_pos.mpr hj
  have hT : 0 < 2 * Real.pi * y * (j.natAbs : ℝ) := by positivity
  have hsqrt : HasDerivAt (fun t : ℝ => (Real.sqrt t : ℂ))
      ((1 / (2 * Real.sqrt y) : ℝ) : ℂ) y :=
    hasDerivAt_complex_ofReal (Real.hasDerivAt_sqrt hy.ne')
  have hlinear : HasDerivAt (fun t : ℝ => 2 * Real.pi * t * (j.natAbs : ℝ))
      (2 * Real.pi * (j.natAbs : ℝ)) y := by
    simpa using ((hasDerivAt_id y).const_mul (2 * Real.pi)).mul_const (j.natAbs : ℝ)
  have hb : HasDerivAt besselK0 (deriv besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)))
      (2 * Real.pi * y * (j.natAbs : ℝ)) :=
    (besselK0_hasDerivAt hT).differentiableAt.hasDerivAt
  have hbessel : HasDerivAt
      (fun t : ℝ => (besselK0 (2 * Real.pi * t * (j.natAbs : ℝ)) : ℂ))
      ((deriv besselK0 (2 * Real.pi * y * (j.natAbs : ℝ)) *
        (2 * Real.pi * (j.natAbs : ℝ)) : ℝ) : ℂ) y := by
    simpa only [Function.comp_def] using hasDerivAt_complex_ofReal (hb.comp y hlinear)
  simp only [eisensteinThresholdCoefficient, eisensteinThresholdDyCoefficient, ite_eq_right hj]
  convert (((hsqrt.const_mul (4 : ℂ)).mul_const (j.natAbs.divisors.card : ℂ)).mul hbessel) using 1
  push_cast
  ring

/-- The exact height derivative of the constant Fourier term, including its logarithmic part. -/
theorem hasDerivAt_eisensteinThresholdConstant {y : ℝ} (hy : 0 < y) :
    HasDerivAt eisensteinThresholdConstant
      (((Real.log y : ℂ) + 2 + deriv spectralScattering (1 / 2) / 2) /
        (Real.sqrt y : ℂ)) y := by
  have hsqrt : HasDerivAt (fun t : ℝ => (Real.sqrt t : ℂ))
      ((1 / (2 * Real.sqrt y) : ℝ) : ℂ) y :=
    hasDerivAt_complex_ofReal (Real.hasDerivAt_sqrt hy.ne')
  have hlog : HasDerivAt (fun t : ℝ => (Real.log t : ℂ)) ((y⁻¹ : ℝ) : ℂ) y :=
    hasDerivAt_complex_ofReal (Real.hasDerivAt_log hy.ne')
  have hsquare : (Real.sqrt y : ℂ) ^ 2 = (y : ℂ) := by
    exact_mod_cast Real.sq_sqrt hy.le
  have hsqrtnz : (Real.sqrt y : ℂ) ≠ 0 := by
    exact_mod_cast (Real.sqrt_pos.mpr hy).ne'
  unfold eisensteinThresholdConstant
  convert hsqrt.mul ((hlog.const_mul (2 : ℂ)).add_const
    (deriv spectralScattering (1 / 2))) using 1
  push_cast
  rw [← hsquare]
  field_simp [hsqrtnz]
  ring

end ConjectureD.Analytic
