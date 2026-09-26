import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierUniform
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierMellin
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierScalar
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierDerivative
import Mathlib.Analysis.Analytic.Uniqueness
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# The actual scalar Eisenstein constant Fourier coefficient

The horizontal average commutes with the convergent continuous-function-valued
Mellin transform. Multiplication by the known pole factors produces an entire
identity, which supplies continuation of the coefficient without an assumed
Fourier expansion or an unjustified interchange at the spectral threshold.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex Filter Set MeasureTheory
open scoped Topology

/-- The entire xi normalization of the horizontal averaged lattice completion. -/
def horizontalLatticeXi {y : ℝ} (hy : 0 < y) (s : ℂ) : ℂ :=
  s * (s - 1) * horizontalAverage ((horizontalThetaFEPair hy).Λ₀ s) + 1

/-- The actual continuous-function theta averages to its proved scalar kernel. -/
theorem horizontalAverage_horizontalTheta {y t : ℝ} (hy : 0 < y) (ht : 0 < t) :
    horizontalAverage (horizontalTheta hy t) = (scalarThetaAverage y t : ℂ) := by
  rw [horizontalAverage_eq_intervalIntegral _
    (fun x => (latticeTheta (horizontalPoint x hy) t : ℂ))
    (fun x => horizontalTheta_apply hy ht x)]
  rw [intervalIntegral.integral_ofReal, integral_latticeTheta_horizontal hy ht]

/-- The averaged completion has its actual two completed-zeta channels in the initial half-plane. -/
theorem horizontalAverage_mellinCompletion {y : ℝ} (hy : 0 < y) {s : ℂ} (hs : 1 < s.re) :
    horizontalAverage ((horizontalThetaFEPair hy).Λ s) =
      2 * ((y : ℂ) ^ s * completedRiemannZeta (2 * s) +
        (y : ℂ) ^ (1 - s) * completedRiemannZeta (2 * s - 1)) := by
  have h := horizontalAverage_hasMellin ((horizontalThetaFEPair hy).hasMellin hs)
  have h' : HasMellin (fun t => (scalarThetaAverage y t : ℂ) - 1) s
      (horizontalAverage ((horizontalThetaFEPair hy).Λ s)) := by
    apply hasMellin_congr_Ioi h
    intro t ht
    change horizontalAverage (horizontalTheta hy t - 1) = _
    rw [map_sub, horizontalAverage_one, horizontalAverage_horizontalTheta hy ht]
  exact h'.2.symm.trans (hasMellin_scalarThetaAverage hy hs).2

/-- The pole subtraction commutes with the actual horizontal integral. -/
theorem horizontalAverage_completion_eq {y : ℝ} (hy : 0 < y) (s : ℂ) :
    horizontalAverage ((horizontalThetaFEPair hy).Λ s) =
      horizontalAverage ((horizontalThetaFEPair hy).Λ₀ s) - 1 / s - 1 / (1 - s) := by
  simp only [WeakFEPair.Λ, horizontalThetaFEPair, Complex.ofReal_one, map_sub,
    map_smul, horizontalAverage_one, smul_eq_mul, mul_one]

/-- Away from zero and one the entire normalization equals the pole factors times the Mellin value. -/
theorem horizontalLatticeXi_eq_completion {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs0 : s ≠ 0) (hs1 : s ≠ 1) :
    horizontalLatticeXi hy s = s * (s - 1) * horizontalAverage ((horizontalThetaFEPair hy).Λ s) := by
  rw [horizontalAverage_completion_eq, horizontalLatticeXi]
  have h1 : 1 - s ≠ 0 := sub_ne_zero.mpr hs1.symm
  field_simp
  ring

theorem differentiable_horizontalLatticeXi {y : ℝ} (hy : 0 < y) :
    Differentiable ℂ (horizontalLatticeXi hy) := by
  have ha : Differentiable ℂ (fun s => horizontalAverage ((horizontalThetaFEPair hy).Λ₀ s)) :=
    horizontalAverage.differentiable.comp (horizontalThetaFEPair hy).differentiable_Λ₀
  exact ((differentiable_id.mul (differentiable_id.sub_const 1)).mul ha).add_const 1

private theorem horizontalLatticeXi_identity_initial {y : ℝ} (hy : 0 < y)
    {s : ℂ} (hs : 1 < s.re) :
    (2 * s - 1) * horizontalLatticeXi hy s =
      (s - 1) * (y : ℂ) ^ s * spectralXi (2 * s) +
        s * (y : ℂ) ^ (1 - s) * spectralXi (2 * s - 1) := by
  have hs0 : s ≠ 0 := Complex.ne_zero_of_one_lt_re hs
  have hs1 : s ≠ 1 := by intro h; norm_num [h] at hs
  have h20 : 2 * s ≠ 0 := mul_ne_zero (by norm_num) hs0
  have h21 : 2 * s ≠ 1 := by
    intro h
    have hh := congrArg Complex.re h
    norm_num [Complex.mul_re] at hh
    linarith
  have hm0 : 2 * s - 1 ≠ 0 := sub_ne_zero.mpr h21
  have hm1 : 2 * s - 1 ≠ 1 := by intro h; apply hs1; linear_combination h / 2
  rw [horizontalLatticeXi_eq_completion hy hs0 hs1, horizontalAverage_mellinCompletion hy hs,
    spectralXi_eq_mul_completedZeta h20 h21, spectralXi_eq_mul_completedZeta hm0 hm1]
  ring

/-- The exact entire identity continuing the actual constant Fourier coefficient. -/
theorem horizontalLatticeXi_identity {y : ℝ} (hy : 0 < y) (s : ℂ) :
    (2 * s - 1) * horizontalLatticeXi hy s =
      (s - 1) * (y : ℂ) ^ s * spectralXi (2 * s) +
        s * (y : ℂ) ^ (1 - s) * spectralXi (2 * s - 1) := by
  have hyc : (y : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hy.ne'
  have hpow : Differentiable ℂ (fun w : ℂ => (y : ℂ) ^ w) :=
    differentiable_id.const_cpow (Or.inl hyc)
  have hpow' : Differentiable ℂ (fun w : ℂ => (y : ℂ) ^ (1 - w)) :=
    (differentiable_const 1 |>.sub differentiable_id).const_cpow (Or.inl hyc)
  have hf : Differentiable ℂ (fun w : ℂ => (2 * w - 1) * horizontalLatticeXi hy w) :=
    ((differentiable_id.const_mul 2).sub_const 1).mul (differentiable_horizontalLatticeXi hy)
  have hxi : Differentiable ℂ (fun w : ℂ => spectralXi (2 * w)) :=
    differentiable_spectralXi.comp (differentiable_id.const_mul 2)
  have hxi' : Differentiable ℂ (fun w : ℂ => spectralXi (2 * w - 1)) :=
    differentiable_spectralXi.comp ((differentiable_id.const_mul 2).sub_const 1)
  have hg : Differentiable ℂ (fun w : ℂ => (w - 1) * (y : ℂ) ^ w * spectralXi (2 * w) +
      w * (y : ℂ) ^ (1 - w) * spectralXi (2 * w - 1)) :=
    (((differentiable_id.sub_const 1).mul hpow).mul hxi).add
      ((differentiable_id.mul hpow').mul hxi')
  have heq : (fun w : ℂ => (2 * w - 1) * horizontalLatticeXi hy w) =ᶠ[𝓝 (2 : ℂ)]
      (fun w : ℂ => (w - 1) * (y : ℂ) ^ w * spectralXi (2 * w) +
        w * (y : ℂ) ^ (1 - w) * spectralXi (2 * w - 1)) := by
    filter_upwards [(isOpen_lt continuous_const Complex.continuous_re).mem_nhds
      (show (1 : ℝ) < (2 : ℂ).re by norm_num)] with w hw
    exact horizontalLatticeXi_identity_initial hy hw
  have hfa : AnalyticOnNhd ℂ (fun w : ℂ => (2 * w - 1) * horizontalLatticeXi hy w) univ :=
    fun w _ => hf.analyticAt w
  have hga : AnalyticOnNhd ℂ (fun w : ℂ =>
      (w - 1) * (y : ℂ) ^ w * spectralXi (2 * w) +
        w * (y : ℂ) ^ (1 - w) * spectralXi (2 * w - 1)) univ :=
    fun w _ => hg.analyticAt w
  exact congrFun (hfa.eq_of_eventuallyEq hga heq) s

/-- Exact normalization of the continued, genuinely integrated constant channel. -/
theorem horizontalAverage_normalized_completion {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs0 : s ≠ 0) (hs1 : s ≠ 1) (hxi : spectralXi (2 * s) ≠ 0) :
    (spectralZetaReciprocal (2 * s) / 2) *
        horizontalAverage ((horizontalThetaFEPair hy).Λ s) =
      (y : ℂ) ^ s + spectralScattering s * (y : ℂ) ^ (1 - s) := by
  have hnormalized :
      (spectralZetaReciprocal (2 * s) / 2) *
          horizontalAverage ((horizontalThetaFEPair hy).Λ s) =
        (2 * s - 1) * horizontalLatticeXi hy s / ((s - 1) * spectralXi (2 * s)) := by
    rw [horizontalLatticeXi_eq_completion hy hs0 hs1]
    unfold spectralZetaReciprocal
    field_simp
  rw [hnormalized, horizontalLatticeXi_identity]
  unfold spectralScattering
  generalize spectralXi (2 * s) = X at hxi ⊢
  field_simp [hxi, sub_ne_zero.mpr hs1]

/-- The actual ordinary horizontal Fourier coefficient, throughout its algebraic regular domain. -/
theorem integral_scalarEisenstein_horizontal_of_ne {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs0 : s ≠ 0) (hs1 : s ≠ 1) (hxi : spectralXi (2 * s) ≠ 0) :
    (∫ x : ℝ in 0..1, scalarEisenstein (horizontalPoint x hy) s) =
      scalarCuspChannel y s := by
  rw [← horizontalAverage_scalarHorizontalMap hy s]
  simp only [scalarHorizontalMap, map_smul, smul_eq_mul]
  exact horizontalAverage_normalized_completion hy hs0 hs1 hxi

/-- The scalar Eisenstein constant Fourier coefficient in the closed physical half-plane. -/
theorem integral_scalarEisenstein_horizontal {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) :
    (∫ x : ℝ in 0..1, scalarEisenstein (horizontalPoint x hy) s) =
      (y : ℂ) ^ s + spectralScattering s * (y : ℂ) ^ (1 - s) := by
  have hs0 : s ≠ 0 := by intro h; norm_num [h] at hs
  exact integral_scalarEisenstein_horizontal_of_ne hy hs0 hs1
    (spectralXi_two_mul_ne_zero hs)

/-- In the initial half-plane this is the ordinary coefficient of the original Poincaré sum. -/
theorem integral_complexPoincareSeries_zero_zero_horizontal {y : ℝ} (hy : 0 < y)
    {s : ℂ} (hs : 1 < s.re) :
    (∫ x : ℝ in 0..1, complexPoincareSeries 0 0 s (horizontalPoint x hy)) =
      (y : ℂ) ^ s + spectralScattering s * (y : ℂ) ^ (1 - s) := by
  simp_rw [← scalarEisenstein_eq_complexPoincareSeries _ hs]
  exact integral_scalarEisenstein_horizontal hy (by linarith)
    (by intro h; norm_num [h] at hs)

/-- The actual integrated coefficient is analytic throughout the stated physical region. -/
theorem integral_scalarEisenstein_horizontal_analyticAt {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) :
    AnalyticAt ℂ
      (fun w : ℂ => ∫ x : ℝ in 0..1, scalarEisenstein (horizontalPoint x hy) w) s := by
  have h := (horizontalAverage.analyticAt (scalarHorizontalMap hy s)).comp
    (scalarHorizontalMap_analyticAt hy hs hs1)
  simpa only [Function.comp_def, horizontalAverage_scalarHorizontalMap] using h

/-- The coefficient identity holds on a full complex neighborhood of the spectral threshold. -/
theorem integral_scalarEisenstein_horizontal_eventuallyEq_half {y : ℝ} (hy : 0 < y) :
    (fun s : ℂ => ∫ x : ℝ in 0..1, scalarEisenstein (horizontalPoint x hy) s)
      =ᶠ[𝓝 (1 / 2 : ℂ)] scalarCuspChannel y := by
  have hxi : ContinuousAt (fun s : ℂ => spectralXi (2 * s)) (1 / 2) :=
    (differentiable_spectralXi.comp (differentiable_id.const_mul 2)).continuous.continuousAt
  filter_upwards [eventually_ne_nhds (by norm_num : (1 / 2 : ℂ) ≠ 0),
    eventually_ne_nhds (by norm_num : (1 / 2 : ℂ) ≠ 1),
    hxi.eventually_ne (by norm_num : spectralXi (2 * (1 / 2 : ℂ)) ≠ 0)] with s hs0 hs1 hsxi
  exact integral_scalarEisenstein_horizontal_of_ne hy hs0 hs1 hsxi

/-- The parameter derivative of the actual constant coefficient at the threshold. -/
theorem integral_scalarEisenstein_horizontal_hasDerivAt_half {y : ℝ} (hy : 0 < y) :
    HasDerivAt
      (fun s : ℂ => ∫ x : ℝ in 0..1, scalarEisenstein (horizontalPoint x hy) s)
      ((Real.sqrt y : ℂ) *
        (2 * (Real.log y : ℂ) + deriv spectralScattering (1 / 2))) (1 / 2) :=
  (scalarCuspChannel_hasDerivAt_half_sqrt hy).congr_of_eventuallyEq
    (integral_scalarEisenstein_horizontal_eventuallyEq_half hy)

/-- Differentiation commutes with the actual horizontal integral in the physical half-plane. -/
theorem integral_scalarEisenstein_horizontal_hasDerivAt {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) :
    HasDerivAt
      (fun w : ℂ => ∫ x : ℝ in 0..1, scalarEisenstein (horizontalPoint x hy) w)
      (∫ x : ℝ in 0..1, deriv (scalarEisenstein (horizontalPoint x hy)) s) s := by
  have h := horizontalAverage.hasFDerivAt.comp_hasDerivAt s
    (scalarHorizontalMap_differentiableAt hy hs hs1).hasDerivAt
  simpa only [Function.comp_def, horizontalAverage_scalarHorizontalMap,
    horizontalAverage_deriv_scalarHorizontalMap hy hs hs1] using h

/-- The ordinary constant Fourier coefficient of the threshold derivative has its exact cusp term. -/
theorem integral_deriv_scalarEisenstein_horizontal_half {y : ℝ} (hy : 0 < y) :
    (∫ x : ℝ in 0..1, deriv (scalarEisenstein (horizontalPoint x hy)) (1 / 2)) =
      (Real.sqrt y : ℂ) *
        (2 * (Real.log y : ℂ) + deriv spectralScattering (1 / 2)) := by
  exact (integral_scalarEisenstein_horizontal_hasDerivAt hy (by norm_num) (by norm_num)).unique
    (integral_scalarEisenstein_horizontal_hasDerivAt_half hy)

end ConjectureD.Analytic
