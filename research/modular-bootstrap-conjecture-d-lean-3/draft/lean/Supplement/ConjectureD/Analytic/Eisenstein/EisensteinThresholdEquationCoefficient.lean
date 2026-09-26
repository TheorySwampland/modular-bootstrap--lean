import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdDerivativeVertical
import Supplement.ConjectureD.Analytic.Bessel.BesselODE

/-!
# Second height derivatives of the scalar threshold coefficient

The coefficient equation follows by differentiating the established first
derivative and using the proved differential equation of the actual Bessel
integral. Its zero-frequency convention and constant logarithmic channel are
included explicitly.
-/

noncomputable section

namespace ConjectureD.Analytic

open Real Complex

private theorem hasDerivAt_sqrt_ode_derivative
    {f : ℝ → ℝ} {y k : ℝ} (hy : 0 < y) (hk : k ≠ 0)
    (hf : HasDerivAt f (deriv f (k * y)) (k * y))
    (hf' : HasDerivAt (deriv f) (f (k * y) - deriv f (k * y) / (k * y)) (k * y)) :
    HasDerivAt (fun t : ℝ => 1 / (2 * Real.sqrt t) * f (k * t) +
      Real.sqrt t * k * deriv f (k * t))
      ((k ^ 2 - 1 / (4 * y ^ 2)) * Real.sqrt y * f (k * y)) y := by
  have hy0 : y ≠ 0 := hy.ne'
  have hs0 : Real.sqrt y ≠ 0 := (Real.sqrt_pos.mpr hy).ne'
  have hs2 : Real.sqrt y ^ 2 = y := Real.sq_sqrt hy.le
  have hs := Real.hasDerivAt_sqrt hy0
  have hi := (hasDerivAt_const y (1 : ℝ)).div (hs.const_mul 2) (by positivity)
  have hlin : HasDerivAt (fun t : ℝ => k * t) k y := by
    simpa using (hasDerivAt_id y).const_mul k
  have hfcomp := hf.comp y hlin
  have hf'comp := hf'.comp y hlin
  convert (hi.mul hfcomp).add ((hs.mul_const k).mul hf'comp) using 1
  · rfl
  · dsimp only [Function.comp_def, Pi.div_apply]
    generalize hr : Real.sqrt y = r at *
    rw [← hs2]
    field_simp
    ring

/-- The exact second height derivative prescribed by the threshold eigenvalue equation. -/
def eisensteinThresholdDyyCoefficient (y : ℝ) (j : ℤ) : ℂ :=
  (((2 * Real.pi * (j.natAbs : ℝ) : ℝ) : ℂ) ^ 2 - 1 / (4 * (y : ℂ) ^ 2)) *
    eisensteinThresholdCoefficient y j

@[simp] theorem eisensteinThresholdDyyCoefficient_zero (y : ℝ) :
    eisensteinThresholdDyyCoefficient y 0 = 0 := by
  simp [eisensteinThresholdDyyCoefficient]

/-- Genuine second height differentiation of each actual threshold Fourier coefficient. -/
theorem hasDerivAt_eisensteinThresholdDyCoefficient {y : ℝ} (hy : 0 < y) (j : ℤ) :
    HasDerivAt (fun t : ℝ => eisensteinThresholdDyCoefficient t j)
      (eisensteinThresholdDyyCoefficient y j) y := by
  by_cases hj : j = 0
  · subst j
    simpa [eisensteinThresholdDyCoefficient, eisensteinThresholdDyyCoefficient]
      using hasDerivAt_const y (0 : ℂ)
  have hjpos : (0 : ℝ) < (j.natAbs : ℝ) := by
    exact_mod_cast Int.natAbs_pos.mpr hj
  let k : ℝ := 2 * Real.pi * (j.natAbs : ℝ)
  have hk : 0 < k := by dsimp [k]; positivity
  have hky : 0 < k * y := mul_pos hk hy
  have hreal := hasDerivAt_sqrt_ode_derivative hy hk.ne'
    (besselK0_hasDerivAt hky).differentiableAt.hasDerivAt (besselK0_hasDerivAt_deriv hky)
  have heq (t : ℝ) : k * t = 2 * Real.pi * t * (j.natAbs : ℝ) := by dsimp [k]; ring
  simp only [heq] at hreal
  have hc := Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt y hreal
  have hscaled := hc.const_mul (4 * (j.natAbs.divisors.card : ℂ))
  simp only [eisensteinThresholdDyCoefficient, eisensteinThresholdDyyCoefficient,
    eisensteinThresholdCoefficient, ite_eq_right hj]
  convert hscaled using 1
  · ext t
    dsimp only [k, Function.comp_def, Complex.ofRealCLM_apply]
    push_cast
    ring
  · dsimp only [k, Function.comp_def, Complex.ofRealCLM_apply]
    push_cast
    ring

/-- The true second height derivative of the threshold constant channel. -/
theorem hasDerivAt_eisensteinThresholdDyConstant {y : ℝ} (hy : 0 < y) :
    HasDerivAt eisensteinThresholdDyConstant
      (-eisensteinThresholdConstant y / (4 * (y : ℂ) ^ 2)) y := by
  have hsqrt : HasDerivAt (fun t : ℝ => (Real.sqrt t : ℂ))
      ((1 / (2 * Real.sqrt y) : ℝ) : ℂ) y :=
    Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt y (Real.hasDerivAt_sqrt hy.ne')
  have hlog : HasDerivAt (fun t : ℝ => (Real.log t : ℂ)) ((y⁻¹ : ℝ) : ℂ) y :=
    Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt y (Real.hasDerivAt_log hy.ne')
  have hsquare : (Real.sqrt y : ℂ) ^ 2 = (y : ℂ) := by
    exact_mod_cast Real.sq_sqrt hy.le
  have hsqrtnz : (Real.sqrt y : ℂ) ≠ 0 := by
    exact_mod_cast (Real.sqrt_pos.mpr hy).ne'
  unfold eisensteinThresholdDyConstant eisensteinThresholdConstant
  convert ((hlog.add_const (2 : ℂ)).add_const
    (deriv spectralScattering (1 / 2) / 2)).div hsqrt hsqrtnz using 1
  push_cast
  rw [← hsquare]
  field_simp [hsqrtnz]
  ring

end ConjectureD.Analytic
