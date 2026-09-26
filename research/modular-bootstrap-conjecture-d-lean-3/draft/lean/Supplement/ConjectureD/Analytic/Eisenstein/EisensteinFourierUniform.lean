import ConjectureD.Analytic.Foundation.ThetaContinuation
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierBound
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierTheta
import ConjectureD.Analytic.Eisenstein.EisensteinFourierAverage
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-!
# Uniform horizontal theta continuation

The horizontal theta function takes values in the Banach space of continuous
functions on the closed unit interval. Uniform Gaussian estimates supply genuine
Bochner convergence and the entire Mellin continuation in that space.
-/

noncomputable section

namespace ConjectureD.Analytic

open Filter Set MeasureTheory Asymptotics
open scoped Topology

/-- One actual lattice Gaussian as a continuous horizontal function. -/
def horizontalThetaTerm {y : ℝ} (hy : 0 < y) (t : ℝ) (v : Fin 2 → ℤ) :
    C(HorizontalInterval, ℂ) where
  toFun x := (latticeThetaTerm (⟨⟨x, y⟩, hy⟩ : UpperHalfPlane) t v : ℂ)
  continuous_toFun := by
    unfold latticeThetaTerm latticeEnergy
    simp only [UpperHalfPlane.im, Complex.normSq_apply, Complex.add_re, Complex.add_im,
      Complex.mul_re, Complex.mul_im, Complex.intCast_re, Complex.intCast_im,
      zero_mul, sub_zero]
    fun_prop

@[simp] theorem horizontalThetaTerm_apply {y : ℝ} (hy : 0 < y) (t : ℝ)
    (v : Fin 2 → ℤ) (x : HorizontalInterval) :
    horizontalThetaTerm hy t v x =
      (latticeThetaTerm (⟨⟨x, y⟩, hy⟩ : UpperHalfPlane) t v : ℂ) := rfl

/-- Each Gaussian is continuous in time in the actual uniform norm. -/
theorem continuous_horizontalThetaTerm {y : ℝ} (hy : 0 < y) (v : Fin 2 → ℤ) :
    Continuous (fun t : ℝ => horizontalThetaTerm hy t v) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : ℝ × HorizontalInterval =>
    (latticeThetaTerm (⟨⟨p.2, y⟩, hy⟩ : UpperHalfPlane) p.1 v : ℂ))
  unfold latticeThetaTerm latticeEnergy
  simp only [UpperHalfPlane.im, Complex.normSq_apply, Complex.add_re, Complex.add_im,
      Complex.mul_re, Complex.mul_im, Complex.intCast_re, Complex.intCast_im,
      zero_mul, sub_zero]
  fun_prop

/-- The continuous-map theta sum. Its convergence and pointwise identification
are proved for every positive time below. -/
def horizontalTheta {y : ℝ} (hy : 0 < y) (t : ℝ) : C(HorizontalInterval, ℂ) :=
  ∑' v : Fin 2 → ℤ, horizontalThetaTerm hy t v

/-- A summable Gaussian bounds each term in the uniform norm. -/
theorem norm_horizontalThetaTerm_le {y : ℝ} (hy : 0 < y) {t : ℝ} (ht : 0 ≤ t)
    (v : Fin 2 → ℤ) :
    ‖horizontalThetaTerm hy t v‖ ≤
      Real.exp (-Real.pi * horizontalLatticeEnergy y hy v * t) := by
  apply (ContinuousMap.norm_le _ (Real.exp_pos _).le).mpr
  intro x
  simpa only [horizontalThetaTerm_apply, Complex.norm_real,
    Real.norm_of_nonneg (latticeThetaTerm_pos _ _ _).le] using
    latticeThetaTerm_le_horizontalLatticeGaussian y hy x.property ht v

theorem summable_norm_horizontalThetaTerm {y : ℝ} (hy : 0 < y) {t : ℝ} (ht : 0 < t) :
    Summable (fun v : Fin 2 → ℤ => ‖horizontalThetaTerm hy t v‖) := by
  exact (summable_horizontalLatticeGaussian y hy ht).of_nonneg_of_le
    (fun _ => norm_nonneg _) (norm_horizontalThetaTerm_le hy ht.le)

theorem summable_horizontalThetaTerm {y : ℝ} (hy : 0 < y) {t : ℝ} (ht : 0 < t) :
    Summable (horizontalThetaTerm hy t) :=
  (summable_norm_horizontalThetaTerm hy ht).of_norm

/-- Evaluation of the uniformly convergent sum is exactly the actual scalar theta. -/
theorem horizontalTheta_apply {y : ℝ} (hy : 0 < y) {t : ℝ} (ht : 0 < t)
    (x : HorizontalInterval) :
    horizontalTheta hy t x = (latticeTheta (horizontalPoint x hy) t : ℂ) := by
  have h := (ContinuousMap.evalCLM ℂ x).hasSum
    (summable_horizontalThetaTerm hy ht).hasSum
  exact h.unique (Complex.hasSum_ofReal.mpr (latticeTheta_hasSum (horizontalPoint x hy) ht))

/-- One Gaussian majorant works for every time bounded below by a positive number. -/
theorem horizontalTheta_tendstoUniformlyOn_Ici {y : ℝ} (hy : 0 < y)
    {a : ℝ} (ha : 0 < a) :
    TendstoUniformlyOn
      (fun F : Finset (Fin 2 → ℤ) => fun t => ∑ v ∈ F, horizontalThetaTerm hy t v)
      (horizontalTheta hy) atTop (Ici a) := by
  apply tendstoUniformlyOn_tsum (summable_horizontalLatticeGaussian y hy ha)
  intro v t ht
  apply (norm_horizontalThetaTerm_le hy (ha.le.trans ht) v).trans
  apply Real.exp_le_exp.mpr
  have hq := horizontalLatticeEnergy_nonneg y hy v
  nlinarith [mul_nonneg Real.pi_pos.le hq,
    mul_nonneg (mul_nonneg Real.pi_pos.le hq) (sub_nonneg.mpr ht)]

/-- The actual theta depends continuously on positive time in the uniform spatial norm. -/
theorem continuousOn_horizontalTheta {y : ℝ} (hy : 0 < y) :
    ContinuousOn (horizontalTheta hy) (Ioi 0) := by
  intro t ht
  change 0 < t at ht
  have hc : ContinuousOn (horizontalTheta hy) (Ici (t / 2)) := by
    apply (horizontalTheta_tendstoUniformlyOn_Ici hy (half_pos ht)).continuousOn
    exact Filter.Frequently.of_forall fun F =>
      (continuous_finsetSum _ fun v _ => continuous_horizontalThetaTerm hy v).continuousOn
  exact (hc.continuousAt (Ici_mem_nhds (by linarith))).continuousWithinAt

/-- The zero row supplies one in the genuine nonnegative theta sum. -/
theorem one_le_latticeTheta {z : UpperHalfPlane} {t : ℝ} (ht : 0 < t) :
    1 ≤ latticeTheta z t := by
  simpa only [latticeThetaTerm_zero, latticeTheta] using
    (summable_latticeThetaTerm z ht).le_tsum (0 : Fin 2 → ℤ)
      (fun _ _ => (latticeThetaTerm_pos _ _ _).le)

/-- Removing the zero row leaves a uniformly rapidly decaying continuous function. -/
theorem norm_horizontalTheta_sub_one_le {y : ℝ} (hy : 0 < y) {t : ℝ} (ht : 0 < t) :
    ‖horizontalTheta hy t - 1‖ ≤
      ∑' v : {v : Fin 2 → ℤ // v ≠ 0},
        Real.exp (-Real.pi * horizontalLatticeEnergy y hy v * t) := by
  apply (ContinuousMap.norm_le _ (tsum_nonneg fun _ => (Real.exp_pos _).le)).mpr
  intro x
  simp only [ContinuousMap.sub_apply, ContinuousMap.one_apply, horizontalTheta_apply hy ht,
    ← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real,
    Real.norm_of_nonneg (sub_nonneg.mpr (one_le_latticeTheta ht))]
  exact latticeTheta_sub_one_le_horizontalLatticeGaussian y hy x.property ht

/-- The theta tail decays faster than every power in the uniform spatial norm. -/
theorem isBigO_horizontalTheta_sub_one_rpow {y : ℝ} (hy : 0 < y) (r : ℝ) :
    (fun t => horizontalTheta hy t - 1) =O[atTop] (fun t : ℝ => t ^ r) := by
  have h : (fun t => horizontalTheta hy t - 1) =O[atTop]
      (fun t => ∑' v : {v : Fin 2 → ℤ // v ≠ 0},
        Real.exp (-Real.pi * horizontalLatticeEnergy y hy v * t)) := by
    apply IsBigO.of_bound 1
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
    simpa only [one_mul, Real.norm_of_nonneg (tsum_nonneg fun _ => (Real.exp_pos _).le)] using
      norm_horizontalTheta_sub_one_le hy ht
  exact h.trans (isBigO_horizontalLatticeGaussian_tail_rpow y hy r)

/-- Theta inversion holds in the continuous-function Banach space. -/
theorem horizontalTheta_functional_equation {y : ℝ} (hy : 0 < y) {t : ℝ} (ht : 0 < t) :
    horizontalTheta hy (1 / t) = (t : ℂ) • horizontalTheta hy t := by
  ext x
  simp only [ContinuousMap.smul_apply, horizontalTheta_apply hy ht,
    horizontalTheta_apply hy (one_div_pos.mpr ht), smul_eq_mul, ← Complex.ofReal_mul]
  exact congrArg (fun r : ℝ => (r : ℂ)) (latticeTheta_functional_equation _ ht)

/-- A genuine weight-one FE pair of continuous horizontal theta functions. -/
def horizontalThetaFEPair {y : ℝ} (hy : 0 < y) : WeakFEPair C(HorizontalInterval, ℂ) where
  f := horizontalTheta hy
  g := horizontalTheta hy
  k := 1
  ε := 1
  f₀ := 1
  g₀ := 1
  hf_int := (continuousOn_horizontalTheta hy).locallyIntegrableOn measurableSet_Ioi
  hg_int := (continuousOn_horizontalTheta hy).locallyIntegrableOn measurableSet_Ioi
  hk := zero_lt_one
  hε := one_ne_zero
  h_feq t ht := by
    simpa only [Real.rpow_one, one_mul] using horizontalTheta_functional_equation hy ht
  hf_top := isBigO_horizontalTheta_sub_one_rpow hy
  hg_top := isBigO_horizontalTheta_sub_one_rpow hy

/-- The modified Banach-valued integrand evaluates to the actual scalar modified theta. -/
theorem horizontalThetaFEPair_f_modif_apply {y : ℝ} (hy : 0 < y)
    {t : ℝ} (ht : 0 < t) (x : HorizontalInterval) :
    (horizontalThetaFEPair hy).f_modif t x =
      (latticeThetaFEPair (horizontalPoint x hy)).f_modif t := by
  by_cases h₁ : t ∈ Ioi (1 : ℝ) <;> by_cases h₂ : t ∈ Ioo (0 : ℝ) 1 <;>
    simp [WeakFEPair.f_modif, h₁, h₂, horizontalThetaFEPair, latticeThetaFEPair,
      horizontalTheta_apply hy ht]

/-- Evaluation commutes with the genuinely convergent entire modified Mellin transform. -/
theorem horizontalThetaFEPair_Λ₀_apply {y : ℝ} (hy : 0 < y) (s : ℂ)
    (x : HorizontalInterval) :
    (horizontalThetaFEPair hy).Λ₀ s x =
      2 * completedLatticeEisenstein₀ (horizontalPoint x hy) s := by
  have hi : MellinConvergent (horizontalThetaFEPair hy).f_modif s :=
    ((horizontalThetaFEPair hy).isStrongFEPair_toStrongFEPair.hasMellin s).1
  have heval : (horizontalThetaFEPair hy).Λ₀ s x =
      (latticeThetaFEPair (horizontalPoint x hy)).Λ₀ s := by
    change (∫ t : ℝ in Ioi 0,
      (t : ℂ) ^ (s - 1) • (horizontalThetaFEPair hy).f_modif t) x = _
    rw [ContinuousMap.integral_apply hi]
    change (∫ t : ℝ in Ioi 0,
      ((t : ℂ) ^ (s - 1) • (horizontalThetaFEPair hy).f_modif t) x) =
        ∫ t : ℝ in Ioi 0,
          (t : ℂ) ^ (s - 1) • (latticeThetaFEPair (horizontalPoint x hy)).f_modif t
    apply setIntegral_congr_fun measurableSet_Ioi
    intro t ht
    simp only [ContinuousMap.smul_apply, horizontalThetaFEPair_f_modif_apply hy ht]
  simpa only [completedLatticeEisenstein₀, mul_div_cancel₀ _ (by norm_num : (2 : ℂ) ≠ 0)]
    using heval

/-- The continuous-map completion evaluates to the canonical scalar completion. -/
theorem horizontalThetaFEPair_Λ_apply {y : ℝ} (hy : 0 < y) (s : ℂ)
    (x : HorizontalInterval) :
    (horizontalThetaFEPair hy).Λ s x =
      2 * completedLatticeEisenstein (horizontalPoint x hy) s := by
  simp only [WeakFEPair.Λ, ContinuousMap.sub_apply, ContinuousMap.smul_apply,
    horizontalThetaFEPair_Λ₀_apply]
  simp only [horizontalThetaFEPair, Complex.ofReal_one,
    ContinuousMap.one_apply, smul_eq_mul, mul_one,
    completedLatticeEisenstein_eq, one_div, mul_inv_rev]
  ring

/-- Entire dependence in the exponent holds in the uniform spatial Banach space. -/
theorem differentiable_horizontalThetaFEPair_Λ₀ {y : ℝ} (hy : 0 < y) :
    Differentiable ℂ (horizontalThetaFEPair hy).Λ₀ :=
  (horizontalThetaFEPair hy).differentiable_Λ₀

/-- The actual positive-time horizontal theta tail has the claimed vector Mellin transform. -/
theorem horizontalThetaFEPair_hasMellin {y : ℝ} (hy : 0 < y) {s : ℂ} (hs : 1 < s.re) :
    HasMellin (fun t => horizontalTheta hy t - 1) s ((horizontalThetaFEPair hy).Λ s) :=
  (horizontalThetaFEPair hy).hasMellin hs

end ConjectureD.Analytic
