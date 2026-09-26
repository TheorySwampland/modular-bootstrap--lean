import Supplement.ConjectureD.Analytic.Bessel.BesselODEDerivative
import Supplement.ConjectureD.Analytic.Bessel.BesselODEIntegral

/-!
# The actual order-zero modified Bessel differential equation

The equation follows from twice differentiating the convergent defining
integral and integrating its spatial primitive by parts. No differential
equation or special-function identification is assumed.
-/

noncomputable section

namespace ConjectureD.Analytic

open MeasureTheory Set

/-- The true second derivative in the form needed for the radial Fourier equation. -/
theorem besselK0_hasDerivAt_deriv {t : ℝ} (ht : 0 < t) :
    HasDerivAt (deriv besselK0) (besselK0 t - deriv besselK0 t / t) t := by
  have hm := besselK0_firstMoment_eq_mul_secondMoment_sub ht
  have hv : (∫ v : ℝ in Ioi 1, besselK0SecondMomentIntegrand t v) =
      besselK0 t - deriv besselK0 t / t := by
    rw [deriv_besselK0 ht, hm]
    field_simp
    ring
  rw [← hv]
  exact besselK0_deriv_hasDerivAt ht

theorem deriv_deriv_besselK0 {t : ℝ} (ht : 0 < t) :
    deriv (deriv besselK0) t = besselK0 t - deriv besselK0 t / t :=
  (besselK0_hasDerivAt_deriv ht).deriv

/-- The defining Bessel function satisfies the ordinary modified Bessel equation on `(0,∞)`. -/
theorem besselK0_ode {t : ℝ} (ht : 0 < t) :
    t ^ 2 * deriv (deriv besselK0) t + t * deriv besselK0 t - t ^ 2 * besselK0 t = 0 := by
  rw [deriv_deriv_besselK0 ht]
  field_simp
  ring

end ConjectureD.Analytic
