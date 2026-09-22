import ConjectureD.Analytic.Cusp.Green.CuspGreenOperatorWeakEquation

/-! The actual collar response has an explicit L² second weak derivative. -/
noncomputable section
namespace ConjectureD.Analytic
open MeasureTheory Set Filter

/-- The actual L² class prescribed by the proved forced equation. -/
def cuspGreenCollarWeakSecondDerivative (a b : ℝ) (κ : ℂ)
    (f : Lp ℂ 2 (cuspGreenCollarMeasure a b)) : Lp ℂ 2 (cuspGreenCollarMeasure a b) :=
  κ ^ 2 • cuspGreenCollarL2Operator a b κ f - f

/-- This class is represented by κ² times the actual response minus the actual source. -/
theorem cuspGreenCollarWeakSecondDerivative_coeFn (a b : ℝ) (κ : ℂ)
    (f : Lp ℂ 2 (cuspGreenCollarMeasure a b)) :
    ⇑(cuspGreenCollarWeakSecondDerivative a b κ f) =ᵐ[cuspGreenCollarMeasure a b]
      (fun t => κ ^ 2 * cuspGreenCollarResponse a b κ f t - f t) := by
  filter_upwards [Lp.coeFn_sub (κ ^ 2 • cuspGreenCollarL2Operator a b κ f) f,
    Lp.coeFn_smul (κ ^ 2) (cuspGreenCollarL2Operator a b κ f),
    cuspGreenCollarL2Operator_coeFn a b κ f] with t hsub hsmul hval
  simpa only [cuspGreenCollarWeakSecondDerivative, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
    hsmul, hval, cuspGreenCollarResponse] using hsub

/-- The literal continuous response is in the actual collar L² space. -/
theorem memLp_cuspGreenCollarResponse (a b : ℝ) (κ : ℂ)
    (f : Lp ℂ 2 (cuspGreenCollarMeasure a b)) :
    MemLp (fun t : CuspGreenCollar a b => cuspGreenCollarResponse a b κ f t) 2
      (cuspGreenCollarMeasure a b) := by
  exact MemLp.ae_eq (cuspGreenCollarL2Operator_coeFn a b κ f)
    (Lp.memLp (cuspGreenCollarL2Operator a b κ f))

/-- The literal second weak-derivative representative has genuine ordinary L² membership. -/
theorem memLp_cuspGreenCollarWeakSecondDerivative (a b : ℝ) (κ : ℂ)
    (f : Lp ℂ 2 (cuspGreenCollarMeasure a b)) :
    MemLp (fun t : CuspGreenCollar a b => κ ^ 2 * cuspGreenCollarResponse a b κ f t - f t) 2
      (cuspGreenCollarMeasure a b) :=
  MemLp.ae_eq (cuspGreenCollarWeakSecondDerivative_coeFn a b κ f)
    (Lp.memLp (cuspGreenCollarWeakSecondDerivative a b κ f))

/-- The weak second-derivative data have an explicit bounded-source estimate. -/
theorem norm_cuspGreenCollarWeakSecondDerivative_le (a b : ℝ) (κ : ℂ)
    (f : Lp ℂ 2 (cuspGreenCollarMeasure a b)) :
    ‖cuspGreenCollarWeakSecondDerivative a b κ f‖ ≤
      (‖κ‖ ^ 2 * ‖cuspGreenCollarL2Operator a b κ‖ + 1) * ‖f‖ := by
  unfold cuspGreenCollarWeakSecondDerivative
  calc
    _ ≤ ‖κ ^ 2 • cuspGreenCollarL2Operator a b κ f‖ + ‖f‖ := norm_sub_le _ _
    _ = ‖κ‖ ^ 2 * ‖cuspGreenCollarL2Operator a b κ f‖ + ‖f‖ := by rw [norm_smul, norm_pow]
    _ ≤ ‖κ‖ ^ 2 * (‖cuspGreenCollarL2Operator a b κ‖ * ‖f‖) + ‖f‖ := by
      gcongr
      exact (cuspGreenCollarL2Operator a b κ).le_opNorm f
    _ = _ := by ring

/-- The second weak-derivative data are supplied by an actual bounded linear operator. -/
def cuspGreenCollarWeakSecondDerivativeOperator (a b : ℝ) (κ : ℂ) :
    Lp ℂ 2 (cuspGreenCollarMeasure a b) →L[ℂ] Lp ℂ 2 (cuspGreenCollarMeasure a b) :=
  κ ^ 2 • cuspGreenCollarL2Operator a b κ - ContinuousLinearMap.id ℂ _

@[simp] theorem cuspGreenCollarWeakSecondDerivativeOperator_apply (a b : ℝ) (κ : ℂ)
    (f : Lp ℂ 2 (cuspGreenCollarMeasure a b)) :
    cuspGreenCollarWeakSecondDerivativeOperator a b κ f =
      cuspGreenCollarWeakSecondDerivative a b κ f := rfl

theorem norm_cuspGreenCollarWeakSecondDerivativeOperator_le (a b : ℝ) (κ : ℂ) :
    ‖cuspGreenCollarWeakSecondDerivativeOperator a b κ‖ ≤
      ‖κ‖ ^ 2 * ‖cuspGreenCollarL2Operator a b κ‖ + 1 := by
  apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
  exact norm_cuspGreenCollarWeakSecondDerivative_le a b κ

/-- Ordinary integrability of a continuous test paired against the literal response. -/
theorem cuspGreenCollarResponse_test_integrable (a b : ℝ) (κ : ℂ)
    (f : Lp ℂ 2 (cuspGreenCollarMeasure a b)) (g : C(CuspGreenCollar a b, ℂ)) :
    Integrable (fun t : CuspGreenCollar a b => cuspGreenCollarResponse a b κ f t * g t) (cuspGreenCollarMeasure a b) := by
  simpa only [cuspGreenCollarResponse_eq_operator] using
    cuspGreenCollar_testPairing_integrable a b κ f g

/-- The actual L² class is the second distributional derivative on the physical collar interior. -/
theorem cuspGreenCollarWeakSecondDerivative_pairing (a b : ℝ) (hba : a ≤ b) (κ : ℂ)
    (f : Lp ℂ 2 (cuspGreenCollarMeasure a b)) {ψ : ℝ → ℂ}
    (hψ : ContDiff ℝ 2 ψ) (hs : tsupport ψ ⊆ Ioo a b) :
    (∫ t : CuspGreenCollar a b,
      cuspGreenCollarResponse a b κ f t * deriv (deriv ψ) t ∂cuspGreenCollarMeasure a b) =
      ∫ t : CuspGreenCollar a b, cuspGreenCollarWeakSecondDerivative a b κ f t * ψ t
        ∂cuspGreenCollarMeasure a b := by
  let ψc : C(CuspGreenCollar a b, ℂ) :=
    ⟨fun t => ψ t, hψ.continuous.comp continuous_subtype_val⟩
  have hψ' : ContDiff ℝ 1 (deriv ψ) := hψ.deriv'
  let ψdd : C(CuspGreenCollar a b, ℂ) :=
    ⟨fun t => deriv (deriv ψ) t, hψ'.continuous_deriv_one.comp continuous_subtype_val⟩
  have hv := cuspGreenCollarResponse_test_integrable a b κ f ψc
  have hd := cuspGreenCollarResponse_test_integrable a b κ f ψdd
  have hfψ := cuspGreenCollar_sourceTest_integrable a b f ψc
  have hsint : Integrable (fun t : CuspGreenCollar a b => ψ t * f t)
      (cuspGreenCollarMeasure a b) := hfψ
  have hi1 : Integrable (fun t : CuspGreenCollar a b =>
      -(cuspGreenCollarResponse a b κ f t * deriv (deriv ψ) t))
      (cuspGreenCollarMeasure a b) := hd.neg
  have hi2 : Integrable (fun t : CuspGreenCollar a b =>
      κ ^ 2 * (cuspGreenCollarResponse a b κ f t * ψ t))
      (cuspGreenCollarMeasure a b) := hv.const_mul (κ ^ 2)
  have he := cuspGreenCollarResponse_weakODE a b hba κ f hψ hs
  have hexp : (∫ t : CuspGreenCollar a b,
      cuspGreenCollarResponse a b κ f t * (-deriv (deriv ψ) t + κ ^ 2 * ψ t)
      ∂cuspGreenCollarMeasure a b) =
      -(∫ t : CuspGreenCollar a b,
        cuspGreenCollarResponse a b κ f t * deriv (deriv ψ) t ∂cuspGreenCollarMeasure a b) +
        κ ^ 2 * (∫ t : CuspGreenCollar a b, cuspGreenCollarResponse a b κ f t * ψ t
          ∂cuspGreenCollarMeasure a b) := by
    calc
      _ = ∫ t : CuspGreenCollar a b,
          -(cuspGreenCollarResponse a b κ f t * deriv (deriv ψ) t) +
            κ ^ 2 * (cuspGreenCollarResponse a b κ f t * ψ t)
          ∂cuspGreenCollarMeasure a b := by
        apply integral_congr_ae
        filter_upwards [] with t
        ring
      _ = _ := by rw [integral_add hi1 hi2, integral_neg, integral_const_mul]
  rw [hexp] at he
  have hrhs : (∫ t : CuspGreenCollar a b,
      cuspGreenCollarWeakSecondDerivative a b κ f t * ψ t ∂cuspGreenCollarMeasure a b) =
      κ ^ 2 * (∫ t : CuspGreenCollar a b, cuspGreenCollarResponse a b κ f t * ψ t
        ∂cuspGreenCollarMeasure a b) -
      ∫ t : CuspGreenCollar a b, ψ t * f t ∂cuspGreenCollarMeasure a b := by
    calc
      _ = ∫ t : CuspGreenCollar a b,
          κ ^ 2 * (cuspGreenCollarResponse a b κ f t * ψ t) - ψ t * f t
          ∂cuspGreenCollarMeasure a b := by
        apply integral_congr_ae
        filter_upwards [cuspGreenCollarWeakSecondDerivative_coeFn a b κ f] with t ht
        rw [ht]
        ring
      _ = _ := by rw [integral_sub hi2 hsint, integral_const_mul]
  rw [hrhs]
  linear_combination -he

end ConjectureD.Analytic
