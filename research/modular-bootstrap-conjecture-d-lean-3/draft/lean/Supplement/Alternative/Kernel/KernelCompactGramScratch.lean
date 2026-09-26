import Supplement.Alternative.Kernel.KernelIntegralGramScratch
import Mathlib.Topology.UrysohnsLemma

/-! Compact localization removes the global boundedness hypothesis from the
integral-to-Gram theorem on locally compact metric spaces. -/
noncomputable section
namespace ConjectureD.Analytic.KernelSupportScratch
open MeasureTheory Set Filter
open scoped Topology ComplexOrder

variable {X : Type*} [MetricSpace X]

/-- The same real cutoff is applied in both kernel variables. -/
def cutoffKernel (χ : X → ℝ) (K : X → X → ℂ) (x y : X) : ℂ :=
  (χ x : ℂ) * K x y * (χ y : ℂ)

theorem continuous_cutoffKernel {χ : X → ℝ} (hχ : Continuous χ)
    {K : X → X → ℂ} (hK : Continuous (Function.uncurry K)) :
    Continuous (Function.uncurry (cutoffKernel χ K)) := by
  exact (((Complex.continuous_ofReal.comp hχ).comp continuous_fst).mul hK).mul
    ((Complex.continuous_ofReal.comp hχ).comp continuous_snd)

/-- Compact support in both variables, rather than a bound for the original
kernel on the whole space, gives a genuine global cutoff-kernel bound. -/
theorem exists_bound_cutoffKernel {χ : X → ℝ} (hc : HasCompactSupport χ)
    (hχ : ∀ x, χ x ∈ Icc 0 1) {K : X → X → ℂ}
    (hK : Continuous (Function.uncurry K)) :
    ∃ M : ℝ, ∀ x y, ‖cutoffKernel χ K x y‖ ≤ M := by
  obtain ⟨M, hM⟩ := (hc.prod hc).exists_bound_of_continuousOn hK.continuousOn
  refine ⟨max M 0, ?_⟩
  intro x y
  have hnorm (x : X) : ‖(χ x : ℂ)‖ ≤ 1 := by
    simpa only [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hχ x).1] using (hχ x).2
  by_cases hx : x ∈ tsupport χ
  · by_cases hy : y ∈ tsupport χ
    · calc
        ‖cutoffKernel χ K x y‖ = ‖(χ x : ℂ)‖ * ‖K x y‖ * ‖(χ y : ℂ)‖ := by
          simp only [cutoffKernel, norm_mul]
        _ ≤ 1 * ‖K x y‖ * 1 := by gcongr <;> exact hnorm _
        _ ≤ max M 0 := by simpa only [one_mul, mul_one] using (show ‖K x y‖ ≤ M from hM (x, y) ⟨hx, hy⟩).trans (le_max_left M 0)
    · simp only [cutoffKernel, image_eq_zero_of_notMem_tsupport hy, Complex.ofReal_zero,
        mul_zero, norm_zero]
      exact le_max_right M 0
  · simp only [cutoffKernel, image_eq_zero_of_notMem_tsupport hx, Complex.ofReal_zero,
      zero_mul, norm_zero]
    exact le_max_right M 0

omit [MetricSpace X] in
/-- Cutoff multiplication of a test is the literal quadratic form for the
cutoff kernel; no interchange of nonintegrable expressions is involved. -/
theorem integral_cutoffKernel_eq [MeasurableSpace X] (μ : Measure X) (χ : X → ℝ)
    (K : X → X → ℂ) (f : X → ℂ) :
    (∫ x, ∫ y, star (f x) * cutoffKernel χ K x y * f y ∂μ ∂μ) =
      ∫ x, ∫ y, star ((χ x : ℂ) * f x) * K x y * ((χ y : ℂ) * f y) ∂μ ∂μ := by
  apply integral_congr_ae
  filter_upwards with x
  apply integral_congr_ae
  filter_upwards with y
  simp only [cutoffKernel, star_mul, Complex.star_def, Complex.conj_ofReal]
  ring

variable [MeasurableSpace X] [BorelSpace X] [SecondCountableTopology X]

/-- Operator-style integral positivity gives actual finite Gram positivity
for continuous Hermitian kernels without a global bounded-kernel assumption. -/
theorem gram_posSemidef_of_integral_nonneg_locallyCompact [LocallyCompactSpace X]
    (μ : Measure X) [IsFiniteMeasure μ] {K : X → X → ℂ}
    (hK : Continuous (Function.uncurry K))
    (hherm : ∀ x y, star (K y x) = K x y)
    (hpos : ∀ f : X → ℂ, Measurable f →
      (∃ B : ℝ, 0 ≤ B ∧ ∀ x, ‖f x‖ ≤ B) →
      0 ≤ (∫ x, ∫ y, star (f x) * K x y * f y ∂μ ∂μ).re)
    {n : ℕ} (p : Fin n → X) (hp : ∀ i, p i ∈ μ.support) :
    Matrix.PosSemidef (fun i j : Fin n => K (p i) (p j)) := by
  obtain ⟨χ, hone, _, hcompact, hχ⟩ :=
    exists_continuous_one_zero_of_isCompact (Set.finite_range p).isCompact
      isClosed_empty (disjoint_empty (Set.range p))
  obtain ⟨M, hM⟩ := exists_bound_cutoffKernel hcompact hχ hK
  have hherm' : ∀ x y, star (cutoffKernel χ K y x) = cutoffKernel χ K x y := by
    intro x y
    simp only [cutoffKernel, star_mul, Complex.star_def, Complex.conj_ofReal]
    have h := hherm x y
    change (starRingEnd ℂ) (K y x) = K x y at h
    rw [h]
    ring
  have hpos' : ∀ f : X → ℂ, Measurable f →
      (∃ B : ℝ, 0 ≤ B ∧ ∀ x, ‖f x‖ ≤ B) →
      0 ≤ (∫ x, ∫ y, star (f x) * cutoffKernel χ K x y * f y ∂μ ∂μ).re := by
    intro f hf hbound
    rw [integral_cutoffKernel_eq]
    apply hpos _ ((Complex.continuous_ofReal.comp χ.continuous).measurable.mul hf)
    obtain ⟨B, hB, hb⟩ := hbound
    refine ⟨B, hB, fun x => ?_⟩
    change ‖(χ x : ℂ) * f x‖ ≤ B
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hχ x).1]
    exact (mul_le_mul_of_nonneg_right (hχ x).2 (norm_nonneg _)).trans (by simpa using hb x)
  have hgram := gram_posSemidef_of_integral_nonneg μ
    (continuous_cutoffKernel χ.continuous hK) hM hherm' hpos' p hp
  have hχp (i : Fin n) : χ (p i) = 1 := by
    simpa only [Pi.one_apply] using hone (Set.mem_range_self i)
  simpa only [cutoffKernel, hχp, Complex.ofReal_one, one_mul, mul_one] using hgram

end ConjectureD.Analytic.KernelSupportScratch
