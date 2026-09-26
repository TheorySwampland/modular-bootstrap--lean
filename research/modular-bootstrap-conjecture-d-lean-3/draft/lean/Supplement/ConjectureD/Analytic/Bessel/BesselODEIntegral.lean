import Supplement.ConjectureD.Analytic.Bessel.BesselODEDerivativeBound
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-!
# The ordinary integral identity behind the Bessel equation

The primitive `exp(-t v) sqrt(v²-1)` vanishes at both endpoints. Its actual
integrable derivative identifies the first moment with `t` times the difference
of the second and zeroth moments. No differential equation is assumed.
-/

noncomputable section

namespace ConjectureD.Analytic

open Real MeasureTheory Set Filter
open scoped Topology

/-- The boundary primitive used in the ordinary improper-integral calculation. -/
def besselK0ODEPrimitive (t v : ℝ) : ℝ :=
  Real.exp (-t * v) * Real.sqrt (v ^ 2 - 1)

@[simp] theorem besselK0ODEPrimitive_one (t : ℝ) : besselK0ODEPrimitive t 1 = 0 := by
  simp [besselK0ODEPrimitive]

theorem continuous_besselK0ODEPrimitive (t : ℝ) : Continuous (besselK0ODEPrimitive t) := by
  unfold besselK0ODEPrimitive
  fun_prop

/-- The boundary primitive also tends to zero at the unbounded endpoint. -/
theorem besselK0ODEPrimitive_tendsto_atTop {t : ℝ} (ht : 0 < t) :
    Tendsto (besselK0ODEPrimitive t) atTop (𝓝 0) := by
  have hmajor : Tendsto (fun v : ℝ => v * Real.exp (-t * v)) atTop (𝓝 0) := by
    simpa using tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero 1 t ht
  apply squeeze_zero' _ _ hmajor
  · exact Filter.Eventually.of_forall fun v =>
      mul_nonneg (Real.exp_pos _).le (Real.sqrt_nonneg _)
  · filter_upwards [eventually_ge_atTop (0 : ℝ)] with v hv
    rw [mul_comm v]
    apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
    exact (Real.sqrt_le_left hv).2 (by linarith)

/-- The primitive's actual derivative retains the integrable endpoint singularity. -/
theorem besselK0ODEPrimitive_hasDerivAt (t : ℝ) {v : ℝ} (hv : 1 < v) :
    HasDerivAt (besselK0ODEPrimitive t)
      (besselK0FirstMomentIntegrand t v - t * besselK0ODEPrimitive t v) v := by
  have harg : 0 < v ^ 2 - 1 := by nlinarith
  have hsqrtnz : Real.sqrt (v ^ 2 - 1) ≠ 0 := (Real.sqrt_pos.mpr harg).ne'
  have hroot : HasDerivAt (fun w : ℝ => Real.sqrt (w ^ 2 - 1))
      (v / Real.sqrt (v ^ 2 - 1)) v := by
    convert (((hasDerivAt_id v).pow 2).sub_const 1).sqrt harg.ne' using 1
    · rfl
    · dsimp
      field_simp
  have he : HasDerivAt (fun w : ℝ => Real.exp (-t * w))
      (-t * Real.exp (-t * v)) v := by
    convert (((hasDerivAt_id v).const_mul (-t)).exp) using 1
    · rfl
    · dsimp
      ring
  convert he.mul hroot using 1
  · rfl
  · unfold besselK0FirstMomentIntegrand besselK0ODEPrimitive
    ring

/-- On the integration domain the primitive is the actual second moment minus the zeroth. -/
theorem besselK0ODEPrimitive_eq_secondMoment_sub (t : ℝ) {v : ℝ} (hv : 1 < v) :
    besselK0ODEPrimitive t v =
      besselK0SecondMomentIntegrand t v - besselK0Integrand t v := by
  have harg : 0 < v ^ 2 - 1 := by nlinarith
  have hsqrtnz : Real.sqrt (v ^ 2 - 1) ≠ 0 := (Real.sqrt_pos.mpr harg).ne'
  unfold besselK0ODEPrimitive besselK0SecondMomentIntegrand besselK0Integrand
  rw [← sub_div]
  apply (eq_div_iff hsqrtnz).2
  rw [mul_assoc, Real.mul_self_sqrt harg.le]
  ring

/-- The primitive itself has a genuine ordinary integral. -/
theorem besselK0ODEPrimitive_integrable {t : ℝ} (ht : 0 < t) :
    IntegrableOn (besselK0ODEPrimitive t) (Ioi 1) := by
  apply ((besselK0SecondMomentIntegrand_integrable ht).sub (besselK0_integrable ht)).congr
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
  exact (besselK0ODEPrimitive_eq_secondMoment_sub t hv).symm

/-- The primitive integral is the genuine difference of two convergent moment integrals. -/
theorem integral_besselK0ODEPrimitive {t : ℝ} (ht : 0 < t) :
    (∫ v : ℝ in Ioi 1, besselK0ODEPrimitive t v) =
      (∫ v : ℝ in Ioi 1, besselK0SecondMomentIntegrand t v) - besselK0 t := by
  calc
    _ = ∫ v : ℝ in Ioi 1,
        besselK0SecondMomentIntegrand t v - besselK0Integrand t v :=
      setIntegral_congr_fun measurableSet_Ioi (fun _ hv =>
        besselK0ODEPrimitive_eq_secondMoment_sub t hv)
    _ = _ := integral_sub (besselK0SecondMomentIntegrand_integrable ht) (besselK0_integrable ht)

/-- Improper FTC gives the exact first-moment identity without any assumed Bessel equation. -/
theorem besselK0_firstMoment_eq_mul_secondMoment_sub {t : ℝ} (ht : 0 < t) :
    (∫ v : ℝ in Ioi 1, besselK0FirstMomentIntegrand t v) =
      t * ((∫ v : ℝ in Ioi 1, besselK0SecondMomentIntegrand t v) - besselK0 t) := by
  have hi₁ := besselK0FirstMomentIntegrand_integrable ht
  have hi₂ := (besselK0ODEPrimitive_integrable ht).const_mul t
  have hFTC := integral_Ioi_of_hasDerivAt_of_tendsto
    (a := (1 : ℝ)) (f := besselK0ODEPrimitive t)
    (f' := fun v => besselK0FirstMomentIntegrand t v - t * besselK0ODEPrimitive t v)
    ((continuous_besselK0ODEPrimitive t).continuousAt.continuousWithinAt)
    (fun _ hv => besselK0ODEPrimitive_hasDerivAt t hv)
    (hi₁.sub hi₂) (besselK0ODEPrimitive_tendsto_atTop ht)
  rw [besselK0ODEPrimitive_one, sub_zero, integral_sub hi₁ hi₂,
    integral_const_mul, integral_besselK0ODEPrimitive ht] at hFTC
  exact sub_eq_zero.mp hFTC

end ConjectureD.Analytic
