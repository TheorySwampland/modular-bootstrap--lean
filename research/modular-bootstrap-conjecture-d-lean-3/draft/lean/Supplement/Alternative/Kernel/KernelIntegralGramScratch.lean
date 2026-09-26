import Supplement.Alternative.Kernel.KernelSupportProductScratch
import Supplement.Alternative.Kernel.KernelLocalizedQuadraticScratch
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Analysis.Complex.Order

/-! Finite Gram positivity at actual measure-support points, derived from
positivity of genuine localized integral quadratic forms. -/
noncomputable section
namespace ConjectureD.Analytic.KernelSupportScratch
open MeasureTheory Set Filter KernelLocalizedQuadraticScratch
open scoped Topology ComplexOrder

variable {X : Type*} [MetricSpace X] [MeasurableSpace X] [BorelSpace X]
  [SecondCountableTopology X] (μ : Measure X) [IsFiniteMeasure μ]

/-- Positivity on bounded measurable tests forces the actual finite Gram
quadratic inequality at all measure-support points. No approximation or
pointwise positivity premise is supplied. -/
theorem gram_re_nonneg_of_integral_nonneg {K : X → X → ℂ}
    (hK : Continuous (Function.uncurry K)) {M : ℝ}
    (hbound : ∀ x y, ‖K x y‖ ≤ M)
    (hpos : ∀ f : X → ℂ, Measurable f →
      (∃ B : ℝ, 0 ≤ B ∧ ∀ x, ‖f x‖ ≤ B) →
      0 ≤ (∫ x, ∫ y, star (f x) * K x y * f y ∂μ ∂μ).re)
    {n : ℕ} (p : Fin n → X) (hp : ∀ i, p i ∈ μ.support) (c : Fin n → ℂ) :
    0 ≤ (∑ i, ∑ j, star (c i) * K (p i) (p j) * c j).re := by
  have hlim : Tendsto
      (fun r : ℝ => ∑ i, ∑ j, star (c i) *
        (⨍ q in Metric.ball (p i) r ×ˢ Metric.ball (p j) r,
          K q.1 q.2 ∂μ.prod μ) * c j)
      (𝓝[>] (0 : ℝ))
      (𝓝 (∑ i, ∑ j, star (c i) * K (p i) (p j) * c j)) := by
    apply tendsto_finsetSum
    intro i _
    apply tendsto_finsetSum
    intro j _
    exact (tendsto_const_nhds.mul
      (tendsto_kernel_setAverage_rectangles μ hK hbound (hp i) (hp j))).mul
        tendsto_const_nhds
  apply ge_of_tendsto (Complex.continuous_re.tendsto _ |>.comp hlim)
  apply Filter.Eventually.of_forall
  intro r
  have htest := hpos (localizedTest μ (fun i => Metric.ball (p i) r) c)
    (measurable_localizedTest μ (fun _ => Metric.isOpen_ball.measurableSet) c)
    (bounded_localizedTest μ _ c)
  rw [localizedTest_quadratic_eq_sum_setAverage μ
    (fun _ => Metric.isOpen_ball.measurableSet) c hK hbound] at htest
  exact htest

/-- For a Hermitian kernel the preceding real quadratic inequality is genuine
positive semidefiniteness of every finite kernel matrix on measure support. -/
theorem gram_posSemidef_of_integral_nonneg {K : X → X → ℂ}
    (hK : Continuous (Function.uncurry K)) {M : ℝ}
    (hbound : ∀ x y, ‖K x y‖ ≤ M)
    (hherm : ∀ x y, star (K y x) = K x y)
    (hpos : ∀ f : X → ℂ, Measurable f →
      (∃ B : ℝ, 0 ≤ B ∧ ∀ x, ‖f x‖ ≤ B) →
      0 ≤ (∫ x, ∫ y, star (f x) * K x y * f y ∂μ ∂μ).re)
    {n : ℕ} (p : Fin n → X) (hp : ∀ i, p i ∈ μ.support) :
    Matrix.PosSemidef (fun i j : Fin n => K (p i) (p j)) := by
  let A : Matrix (Fin n) (Fin n) ℂ := fun i j => K (p i) (p j)
  have hA : A.IsHermitian := Matrix.IsHermitian.ext (fun i j => hherm (p i) (p j))
  apply Matrix.PosSemidef.of_dotProduct_mulVec_nonneg hA
  intro c
  apply Complex.nonneg_iff.mpr
  constructor
  · simpa only [dotProduct, Matrix.mulVec, Finset.mul_sum, mul_assoc,
      Pi.star_apply, A] using gram_re_nonneg_of_integral_nonneg μ hK hbound hpos p hp c
  · have hs := congrArg Complex.im (hA.star_dotProduct_mulVec_comm c c)
    simp only [Complex.star_def, Complex.conj_im] at hs
    linarith

end ConjectureD.Analytic.KernelSupportScratch
