import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierUniform

/-!
# The actual scalar Eisenstein family in horizontal uniform norm

The normalized continuous-map Mellin continuation evaluates to the canonical
scalar Eisenstein function. Its parameter derivative therefore has an ordinary,
convergent horizontal integral, obtained by applying the bounded averaging map.
-/

noncomputable section

namespace ConjectureD.Analytic

open MeasureTheory Set
open scoped Topology

/-- The canonical scalar Eisenstein family as a continuous horizontal function. -/
def scalarHorizontalMap {y : ℝ} (hy : 0 < y) (s : ℂ) : C(HorizontalInterval, ℂ) :=
  (spectralZetaReciprocal (2 * s) / 2) • (horizontalThetaFEPair hy).Λ s

@[simp] theorem scalarHorizontalMap_apply {y : ℝ} (hy : 0 < y) (s : ℂ)
    (x : HorizontalInterval) :
    scalarHorizontalMap hy s x = scalarEisenstein (horizontalPoint x hy) s := by
  simp only [scalarHorizontalMap, ContinuousMap.smul_apply, horizontalThetaFEPair_Λ_apply,
    smul_eq_mul, scalarEisenstein]
  ring

/-- Spatial continuity on the actual horizontal interval, at every continuation parameter. -/
theorem continuousOn_scalarEisenstein_horizontal {y : ℝ} (hy : 0 < y) (s : ℂ) :
    ContinuousOn (fun x : ℝ => scalarEisenstein (horizontalPoint x hy) s) (Icc 0 1) := by
  apply continuousOn_iff_continuous_domRestrict.mpr
  exact (scalarHorizontalMap hy s).continuous.congr (scalarHorizontalMap_apply hy s)

/-- The actual scalar Eisenstein function has an ordinary convergent horizontal integral. -/
theorem intervalIntegrable_scalarEisenstein_horizontal {y : ℝ} (hy : 0 < y) (s : ℂ) :
    IntervalIntegrable (fun x : ℝ => scalarEisenstein (horizontalPoint x hy) s) volume 0 1 :=
  (continuousOn_scalarEisenstein_horizontal hy s).intervalIntegrable_of_Icc zero_le_one

/-- Applying the bounded averaging functional gives exactly the ordinary horizontal integral. -/
theorem horizontalAverage_scalarHorizontalMap {y : ℝ} (hy : 0 < y) (s : ℂ) :
    horizontalAverage (scalarHorizontalMap hy s) =
      ∫ x : ℝ in 0..1, scalarEisenstein (horizontalPoint x hy) s :=
  horizontalAverage_eq_intervalIntegral _ _ (scalarHorizontalMap_apply hy s)

/-- The vector-valued completed theta Mellin transform is analytic away from its two poles. -/
theorem horizontalThetaFEPair_Λ_analyticAt {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs0 : s ≠ 0) (hs1 : s ≠ 1) : AnalyticAt ℂ (horizontalThetaFEPair hy).Λ s := by
  change AnalyticAt ℂ (fun w => (horizontalThetaFEPair hy).Λ₀ w -
    (1 / w) • (1 : C(HorizontalInterval, ℂ)) -
      (1 / (1 - w)) • (1 : C(HorizontalInterval, ℂ))) s
  exact (((horizontalThetaFEPair hy).differentiable_Λ₀.analyticAt s).sub
    ((analyticAt_const.div analyticAt_id hs0).smul analyticAt_const)).sub
      ((analyticAt_const.div (analyticAt_const.sub analyticAt_id)
        (sub_ne_zero.mpr hs1.symm)).smul analyticAt_const)

/-- The actual normalized family is complex differentiable in horizontal uniform norm. -/
theorem scalarHorizontalMap_differentiableAt {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) :
    DifferentiableAt ℂ (scalarHorizontalMap hy) s := by
  have hs0 : s ≠ 0 := by intro h; norm_num [h] at hs
  have hz : AnalyticAt ℂ (fun w : ℂ => spectralZetaReciprocal (2 * w)) s :=
    (spectralZetaReciprocal_analyticAt (s := 2 * s) (by
      norm_num [Complex.mul_re]
      linarith)).comp (f := fun w : ℂ => 2 * w) (analyticAt_const.mul analyticAt_id)
  exact (hz.differentiableAt.div_const 2).smul
    ((horizontalThetaFEPair hy).differentiableAt_Λ (Or.inl hs0)
      (Or.inl (by simpa only [horizontalThetaFEPair, Complex.ofReal_one] using hs1)))

/-- Complex analyticity holds in the same horizontal uniform norm. -/
theorem scalarHorizontalMap_analyticAt {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) : AnalyticAt ℂ (scalarHorizontalMap hy) s := by
  have hs0 : s ≠ 0 := by intro h; norm_num [h] at hs
  have hz : AnalyticAt ℂ (fun w : ℂ => spectralZetaReciprocal (2 * w)) s :=
    (spectralZetaReciprocal_analyticAt (s := 2 * s) (by
      norm_num [Complex.mul_re]
      linarith)).comp (f := fun w : ℂ => 2 * w) (analyticAt_const.mul analyticAt_id)
  exact (hz.div analyticAt_const (by norm_num : (2 : ℂ) ≠ 0)).smul
    (horizontalThetaFEPair_Λ_analyticAt hy hs0 hs1)

/-- Evaluating the uniform-norm derivative gives the actual scalar parameter derivative. -/
theorem scalarHorizontalMap_deriv_apply {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) (x : HorizontalInterval) :
    deriv (scalarHorizontalMap hy) s x =
      deriv (scalarEisenstein (horizontalPoint x hy)) s := by
  have h := ((ContinuousMap.evalCLM ℂ x).hasFDerivAt.comp_hasDerivAt s
    (scalarHorizontalMap_differentiableAt hy hs hs1).hasDerivAt).deriv.symm
  change deriv (scalarHorizontalMap hy) s x = deriv (fun w => scalarHorizontalMap hy w x) s at h
  simpa only [scalarHorizontalMap_apply] using h

/-- The scalar parameter derivative is continuous on the full horizontal integration interval. -/
theorem continuousOn_deriv_scalarEisenstein_horizontal {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) :
    ContinuousOn (fun x : ℝ => deriv (scalarEisenstein (horizontalPoint x hy)) s) (Icc 0 1) := by
  apply continuousOn_iff_continuous_domRestrict.mpr
  exact (deriv (scalarHorizontalMap hy) s).continuous.congr
    (scalarHorizontalMap_deriv_apply hy hs hs1)

/-- The actual scalar parameter derivative has a genuinely convergent horizontal integral. -/
theorem intervalIntegrable_deriv_scalarEisenstein_horizontal {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) :
    IntervalIntegrable (fun x : ℝ => deriv (scalarEisenstein (horizontalPoint x hy)) s)
      volume 0 1 :=
  (continuousOn_deriv_scalarEisenstein_horizontal hy hs hs1).intervalIntegrable_of_Icc zero_le_one

/-- Averaging the uniform-norm derivative gives the ordinary integral of the scalar derivative. -/
theorem horizontalAverage_deriv_scalarHorizontalMap {y : ℝ} (hy : 0 < y) {s : ℂ}
    (hs : 1 / 2 ≤ s.re) (hs1 : s ≠ 1) :
    horizontalAverage (deriv (scalarHorizontalMap hy) s) =
      ∫ x : ℝ in 0..1, deriv (scalarEisenstein (horizontalPoint x hy)) s :=
  horizontalAverage_eq_intervalIntegral _ _ (scalarHorizontalMap_deriv_apply hy hs hs1)

end ConjectureD.Analytic
