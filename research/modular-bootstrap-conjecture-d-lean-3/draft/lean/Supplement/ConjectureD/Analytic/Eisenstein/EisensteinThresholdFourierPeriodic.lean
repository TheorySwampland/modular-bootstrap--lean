import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinNonconstantCoefficient
import Mathlib.Analysis.Fourier.AddCircle

/-!
# Periodic threshold derivative and its actual circle Fourier coefficient

Modular translation invariance supplies periodicity of the canonical scalar
threshold derivative. The continuous circle function is obtained from its actual
values on the closed horizontal unit interval.
-/

noncomputable section

namespace ConjectureD.Analytic

open Set MeasureTheory
open scoped Topology

/-- The actual parameter derivative of the scalar Eisenstein family at the threshold. -/
def eisensteinThreshold {y : ℝ} (hy : 0 < y) (x : ℝ) : ℂ :=
  deriv (scalarEisenstein (horizontalPoint x hy)) (1 / 2)

/-- The modular translation is the ordinary horizontal unit translation. -/
theorem horizontalPoint_add_one {y : ℝ} (hy : 0 < y) (x : ℝ) :
    horizontalPoint (x + 1) hy = ModularGroup.T • horizontalPoint x hy := by
  rw [UpperHalfPlane.modular_T_smul]
  apply UpperHalfPlane.ext
  apply Complex.ext <;> simp [horizontalPoint, UpperHalfPlane.coe_vadd, add_comm]

/-- Actual modular invariance implies periodicity at every continuation parameter. -/
theorem periodic_scalarEisenstein_horizontal {y : ℝ} (hy : 0 < y) (s : ℂ) :
    Function.Periodic (fun x => scalarEisenstein (horizontalPoint x hy) s) 1 := by
  intro x
  change scalarEisenstein (horizontalPoint (x + 1) hy) s =
    scalarEisenstein (horizontalPoint x hy) s
  rw [horizontalPoint_add_one, scalarEisenstein_smul]

/-- Differentiation in the spectral parameter preserves the actual modular periodicity. -/
theorem periodic_eisensteinThreshold {y : ℝ} (hy : 0 < y) :
    Function.Periodic (eisensteinThreshold hy) 1 := by
  intro x
  apply congrArg (fun f : ℂ → ℂ => deriv f (1 / 2))
  exact funext (fun s => periodic_scalarEisenstein_horizontal hy s x)

/-- The already constructed uniform derivative gives continuity through both interval endpoints. -/
theorem continuousOn_eisensteinThreshold {y : ℝ} (hy : 0 < y) :
    ContinuousOn (eisensteinThreshold hy) (Icc 0 1) :=
  continuousOn_deriv_scalarEisenstein_horizontal hy (by norm_num) (by norm_num)

/-- The actual continuous threshold derivative on the horizontal circle. -/
def eisensteinThresholdCircle {y : ℝ} (hy : 0 < y) : C(AddCircle (1 : ℝ), ℂ) where
  toFun := AddCircle.liftIco 1 0 (eisensteinThreshold hy)
  continuous_toFun := AddCircle.liftIco_zero_continuous
    (by simpa using (periodic_eisensteinThreshold hy 0).symm)
    (continuousOn_eisensteinThreshold hy)

theorem eisensteinThresholdCircle_coe_of_mem {y : ℝ} (hy : 0 < y) {x : ℝ}
    (hx : x ∈ Ico (0 : ℝ) 1) :
    eisensteinThresholdCircle hy (x : AddCircle (1 : ℝ)) = eisensteinThreshold hy x := by
  change AddCircle.liftIco (1 : ℝ) 0 (eisensteinThreshold hy) (x : AddCircle (1 : ℝ)) = _
  exact AddCircle.liftIco_zero_coe_apply (f := eisensteinThreshold hy) hx

/-- The continuous interval lift agrees with the actual periodic quotient lift. -/
theorem eisensteinThresholdCircle_eq_lift {y : ℝ} (hy : 0 < y) :
    (eisensteinThresholdCircle hy : AddCircle (1 : ℝ) → ℂ) =
      (periodic_eisensteinThreshold hy).lift := by
  funext z
  symm
  calc
    (periodic_eisensteinThreshold hy).lift z =
        (periodic_eisensteinThreshold hy).lift
          ((AddCircle.equivIco (1 : ℝ) 0 z : ℝ) : AddCircle (1 : ℝ)) :=
      congrArg (periodic_eisensteinThreshold hy).lift
        (AddCircle.coe_equivIco (p := (1 : ℝ)) (a := 0) (y := z)).symm
    _ = eisensteinThreshold hy (AddCircle.equivIco (1 : ℝ) 0 z) :=
      (periodic_eisensteinThreshold hy).lift_coe _
    _ = eisensteinThresholdCircle hy z := rfl

/-- Evaluation of the circle function is the actual threshold derivative at every real coordinate. -/
@[simp] theorem eisensteinThresholdCircle_coe {y : ℝ} (hy : 0 < y) (x : ℝ) :
    eisensteinThresholdCircle hy (x : AddCircle (1 : ℝ)) = eisensteinThreshold hy x := by
  rw [eisensteinThresholdCircle_eq_lift]
  exact (periodic_eisensteinThreshold hy).lift_coe x

/-- Actual continuity on the whole horizontal line follows from the continuous periodic lift. -/
theorem continuous_eisensteinThreshold {y : ℝ} (hy : 0 < y) :
    Continuous (eisensteinThreshold hy) := by
  have h : eisensteinThreshold hy =
      fun x : ℝ => eisensteinThresholdCircle hy (x : AddCircle (1 : ℝ)) :=
    funext (fun x => (eisensteinThresholdCircle_coe hy x).symm)
  rw [h]
  exact (eisensteinThresholdCircle hy).continuous.comp (AddCircle.continuous_mk' (1 : ℝ))

/-- The pinned circle Fourier character has exactly the existing negative-phase convention. -/
theorem fourier_neg_coe_eq_horizontalFourierPhase (j : ℤ) (x : ℝ) :
    fourier (-j) (x : AddCircle (1 : ℝ)) = horizontalFourierPhase j x := by
  rw [fourier_coe_apply]
  unfold horizontalFourierPhase
  congr 1
  push_cast
  ring

/-- Circle Fourier extraction is the actual ordinary horizontal Fourier integral. -/
theorem fourierCoeff_eisensteinThresholdCircle {y : ℝ} (hy : 0 < y) (j : ℤ) :
    fourierCoeff (eisensteinThresholdCircle hy) j =
      ∫ x : ℝ in 0..1, eisensteinThreshold hy x * horizontalFourierPhase j x := by
  rw [fourierCoeff_eq_intervalIntegral _ _ 0]
  simp only [one_div, inv_one, one_smul, zero_add, smul_eq_mul]
  apply intervalIntegral.integral_congr
  intro x hx
  dsimp only
  rw [fourier_neg_coe_eq_horizontalFourierPhase, eisensteinThresholdCircle_coe]
  exact mul_comm _ _

end ConjectureD.Analytic
