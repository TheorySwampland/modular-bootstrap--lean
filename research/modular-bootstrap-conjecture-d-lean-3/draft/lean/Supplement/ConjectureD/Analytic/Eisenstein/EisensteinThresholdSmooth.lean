import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdSmoothSeries
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdSmoothRecursion
import Supplement.ConjectureD.Analytic.Bessel.BesselSmooth

/-!
# Genuine joint smoothness of the canonical scalar threshold function

Normal convergence gives a closed joint Fréchet derivative system for the
actual Fourier families. The Bessel ODE then upgrades that system to every
finite order. The established Fourier reconstruction identifies its zeroth
member with the canonical Eisenstein threshold derivative.

The order `∞` denotes all finite differentiability orders. In the pinned
`ℕ∞ω` order type, the stronger value `ω` denotes analytic regularity.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex Set
open scoped Topology ContDiff

/-- Every weighted Fourier family is jointly smooth in the two real coordinates. -/
theorem contDiffOn_eisensteinThresholdSmoothSumF (p : ℕ) :
    ContDiffOn ℝ ∞ (eisensteinThresholdSmoothSumF p) {z : ℝ × ℝ | 0 < z.2} :=
  (contDiffOn_threshold_coupled_system eisensteinThresholdSmoothSumF
    eisensteinThresholdSmoothSumG
    (fun p _ hz => eisensteinThresholdSmoothSumF_hasFDerivAt p hz)
    (fun p _ hz => eisensteinThresholdSmoothSumG_hasFDerivAt p hz)).1 p

theorem contDiffOn_eisensteinThresholdSmoothSumG (p : ℕ) :
    ContDiffOn ℝ ∞ (eisensteinThresholdSmoothSumG p) {z : ℝ × ℝ | 0 < z.2} :=
  (contDiffOn_threshold_coupled_system eisensteinThresholdSmoothSumF
    eisensteinThresholdSmoothSumG
    (fun p _ hz => eisensteinThresholdSmoothSumF_hasFDerivAt p hz)
    (fun p _ hz => eisensteinThresholdSmoothSumG_hasFDerivAt p hz)).2 p

theorem contDiffOn_eisensteinThresholdConstant_joint :
    ContDiffOn ℝ ∞ (fun z : ℝ × ℝ => eisensteinThresholdConstant z.2)
      {z : ℝ × ℝ | 0 < z.2} := by
  have hn : ∀ z ∈ {z : ℝ × ℝ | 0 < z.2}, z.2 ≠ 0 := fun z hz => hz.ne'
  have hs : ContDiffOn ℝ ∞ (fun z : ℝ × ℝ => Real.sqrt z.2) {z : ℝ × ℝ | 0 < z.2} :=
    contDiffOn_snd.sqrt hn
  have hl : ContDiffOn ℝ ∞ (fun z : ℝ × ℝ => Real.log z.2) {z : ℝ × ℝ | 0 < z.2} :=
    contDiffOn_snd.log hn
  have hsc := Complex.ofRealCLM.contDiff.comp_contDiffOn hs
  have hlc := Complex.ofRealCLM.contDiff.comp_contDiffOn hl
  exact hsc.mul ((contDiffOn_const.mul hlc).add contDiffOn_const)

/-- The zeroth coupled family is the actual threshold remainder, by proved reconstruction. -/
theorem eisensteinThresholdCoordinates_eq_constant_add_smoothSum
    {z : ℝ × ℝ} (hz : 0 < z.2) :
    eisensteinThresholdCoordinates z.1 z.2 = eisensteinThresholdConstant z.2 +
      eisensteinThresholdSmoothSumF 0 z := by
  rw [eisensteinThresholdCoordinates_of_pos z.1 hz]
  have h := (hasSum_eisensteinThreshold_horizontal hz z.1).tsum_eq
  simpa only [eisensteinThresholdSmoothSumF, eisensteinThresholdSmoothF, pow_zero,
    one_mul, add_comm] using (eq_add_of_sub_eq h.symm)

/-- Joint all-order real smoothness of the actual scalar Eisenstein threshold derivative. -/
theorem contDiffOn_eisensteinThresholdCoordinates :
    ContDiffOn ℝ ∞ (fun z : ℝ × ℝ => eisensteinThresholdCoordinates z.1 z.2)
      {z : ℝ × ℝ | 0 < z.2} := by
  apply (contDiffOn_eisensteinThresholdConstant_joint.add
    (contDiffOn_eisensteinThresholdSmoothSumF 0)).congr
  exact fun z hz => eisensteinThresholdCoordinates_eq_constant_add_smoothSum hz

theorem contDiffAt_eisensteinThresholdCoordinates {z : ℝ × ℝ} (hz : 0 < z.2) :
    ContDiffAt ℝ ∞ (fun w : ℝ × ℝ => eisensteinThresholdCoordinates w.1 w.2) z :=
  contDiffOn_eisensteinThresholdCoordinates.contDiffAt
    ((isOpen_lt continuous_const continuous_snd).mem_nhds hz)

/-- The same joint smoothness in the ambient complex-plane coordinates. -/
theorem contDiffOn_eisensteinThresholdComplexCoordinates :
    ContDiffOn ℝ ∞ (fun z : ℂ => eisensteinThresholdCoordinates z.re z.im)
      {z : ℂ | 0 < z.im} := by
  exact contDiffOn_eisensteinThresholdCoordinates.comp
    (Complex.reCLM.contDiff.contDiffOn.prodMk Complex.imCLM.contDiff.contDiffOn)
    (fun z hz => hz)

/-- Pointwise identification of the smooth coordinate representative with the canonical function. -/
theorem eisensteinThresholdCoordinates_eq_scalarEisenstein (z : UpperHalfPlane) :
    eisensteinThresholdCoordinates z.re z.im = deriv (scalarEisenstein z) (1 / 2) := by
  rw [eisensteinThresholdCoordinates_of_pos z.re z.im_pos]
  unfold eisensteinThreshold
  congr 2

/-- Direct canonical form of joint threshold smoothness; the extension outside the domain
only provides an ambient real normed-space function. -/
theorem contDiffOn_scalarEisenstein_threshold :
    ContDiffOn ℝ ∞
      (fun z : ℂ => if hz : 0 < z.im then
        deriv (scalarEisenstein (⟨z, hz⟩ : UpperHalfPlane)) (1 / 2) else 0)
      {z : ℂ | 0 < z.im} := by
  apply contDiffOn_eisensteinThresholdComplexCoordinates.congr
  intro z hz
  change 0 < z.im at hz
  rw [dite_eq_left hz]
  exact (eisensteinThresholdCoordinates_eq_scalarEisenstein (⟨z, hz⟩ : UpperHalfPlane)).symm

theorem contDiffAt_scalarEisenstein_threshold {z : ℂ} (hz : 0 < z.im) :
    ContDiffAt ℝ ∞
      (fun w : ℂ => if hw : 0 < w.im then
        deriv (scalarEisenstein (⟨w, hw⟩ : UpperHalfPlane)) (1 / 2) else 0) z :=
  contDiffOn_scalarEisenstein_threshold.contDiffAt
    ((isOpen_lt continuous_const Complex.continuous_im).mem_nhds hz)

end ConjectureD.Analytic
