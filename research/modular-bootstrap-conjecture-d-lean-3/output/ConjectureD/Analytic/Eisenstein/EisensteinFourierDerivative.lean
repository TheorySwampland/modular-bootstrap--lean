import ConjectureD.Analytic.Foundation.SpectralScattering
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# Scalar cusp channel at the spectral threshold

The incoming and outgoing scalar powers cancel at one half.  Their derivative
retains both the logarithmic height term and the derivative of the actual
completed-zeta scattering coefficient.  Identification with an automorphic
Fourier coefficient is a separate theorem.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex

/-- The scalar incoming and outgoing channel with the regularized actual scattering coefficient. -/
def scalarCuspChannel (y : ℝ) (s : ℂ) : ℂ :=
  (y : ℂ) ^ s + spectralScattering s * (y : ℂ) ^ (1 - s)

@[simp] theorem scalarCuspChannel_half (y : ℝ) : scalarCuspChannel y (1 / 2) = 0 := by
  norm_num [scalarCuspChannel]

theorem scalarCuspChannel_analyticAt {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) : AnalyticAt ℂ (scalarCuspChannel y) s := by
  have hyc : (y : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hy.ne'
  have hpow : Differentiable ℂ (fun w : ℂ ↦ (y : ℂ) ^ w) :=
    differentiable_id.const_cpow (Or.inl hyc)
  exact (hpow.analyticAt s).add ((spectralScattering_analyticAt hs hs1).mul
    ((hpow.comp ((differentiable_const (1 : ℂ)).sub differentiable_id)).analyticAt s))

/-- The threshold derivative includes the exact logarithmic height coefficient two. -/
theorem scalarCuspChannel_hasDerivAt_half {y : ℝ} (hy : 0 < y) :
    HasDerivAt (scalarCuspChannel y)
      ((y : ℂ) ^ (1 / 2 : ℂ) *
        (2 * Complex.log (y : ℂ) + deriv spectralScattering (1 / 2))) (1 / 2) := by
  have hyc : (y : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hy.ne'
  have hin := ((hasDerivAt_id (1 / 2 : ℂ)).const_cpow (c := (y : ℂ)) (Or.inl hyc))
  have hout := (((hasDerivAt_const (1 / 2 : ℂ) (1 : ℂ)).sub
    (hasDerivAt_id (1 / 2 : ℂ))).const_cpow (c := (y : ℂ)) (Or.inl hyc))
  have h := hin.add (spectralScattering_analyticAt_half.differentiableAt.hasDerivAt.mul hout)
  convert h using 1
  · rfl
  · dsimp only [id_eq, Pi.sub_apply]
    norm_num only [spectralScattering_half, show (1 : ℂ) - 1 / 2 = 1 / 2 by norm_num]
    ring

theorem scalarCuspChannel_deriv_half {y : ℝ} (hy : 0 < y) :
    deriv (scalarCuspChannel y) (1 / 2) =
      ((y : ℂ) ^ (1 / 2 : ℂ) *
        (2 * Complex.log (y : ℂ) + deriv spectralScattering (1 / 2))) :=
  (scalarCuspChannel_hasDerivAt_half hy).deriv

/-- The same derivative in real height notation. -/
theorem scalarCuspChannel_hasDerivAt_half_sqrt {y : ℝ} (hy : 0 < y) :
    HasDerivAt (scalarCuspChannel y)
      ((Real.sqrt y : ℂ) *
        (2 * (Real.log y : ℂ) + deriv spectralScattering (1 / 2))) (1 / 2) := by
  convert scalarCuspChannel_hasDerivAt_half hy using 1
  rw [Real.sqrt_eq_rpow y, Complex.ofReal_cpow hy.le, Complex.ofReal_log hy.le]
  norm_num

end ConjectureD.Analytic
