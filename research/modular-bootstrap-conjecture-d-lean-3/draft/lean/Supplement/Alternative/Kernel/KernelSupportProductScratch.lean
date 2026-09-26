import ConjectureD.Analytic.Foundation.SupportAverage
import Mathlib.MeasureTheory.Integral.Prod

noncomputable section
namespace ConjectureD.Analytic.KernelSupportScratch
open MeasureTheory Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] [MeasurableSpace X]
  (μ : Measure X) [IsFiniteMeasure μ]

/-- The pair of two measure-support points belongs to the genuine product-measure support. -/
theorem mem_support_prod_of_mem_support {x y : X}
    (hx : x ∈ μ.support) (hy : y ∈ μ.support) :
    (x, y) ∈ (μ.prod μ).support := by
  rw [Metric.nhds_basis_ball.mem_measureSupport]
  intro r hr
  rw [← ball_prod_same, Measure.prod_prod]
  exact pos_iff_ne_zero.mpr (mul_ne_zero
    ((Measure.mem_support_iff_forall x).mp hx _ (Metric.ball_mem_nhds x hr)).ne'
    ((Measure.mem_support_iff_forall y).mp hy _ (Metric.ball_mem_nhds y hr)).ne')

/-- Bounded jointly continuous kernels have genuinely integrable product values. -/
theorem integrable_continuous_bounded_kernel [BorelSpace X] [SecondCountableTopology X]
    {K : X → X → ℂ} (hK : Continuous (Function.uncurry K))
    {B : ℝ} (hB : ∀ x y, ‖K x y‖ ≤ B) :
    Integrable (Function.uncurry K) (μ.prod μ) :=
  ⟨hK.aestronglyMeasurable, HasFiniteIntegral.of_bounded
    (Filter.Eventually.of_forall (fun p => hB p.1 p.2))⟩

/-- Normalized rectangle tests recover each actual continuous kernel value at
support points. Positive masses are obtained from support, not assumed limits. -/
theorem tendsto_kernel_setAverage_rectangles [BorelSpace X] [SecondCountableTopology X]
    {K : X → X → ℂ} (hK : Continuous (Function.uncurry K))
    {B : ℝ} (hB : ∀ x y, ‖K x y‖ ≤ B)
    {x y : X} (hx : x ∈ μ.support) (hy : y ∈ μ.support) :
    Tendsto (fun r : ℝ =>
      ⨍ p in Metric.ball x r ×ˢ Metric.ball y r, K p.1 p.2 ∂μ.prod μ)
      (𝓝[>] (0 : ℝ)) (𝓝 (K x y)) := by
  simpa only [ball_prod_same, Function.uncurry] using
    (SupportAverage.tendsto_setAverage_ball_of_integrable (μ.prod μ)
      (integrable_continuous_bounded_kernel μ hK hB) hK.continuousAt
      (mem_support_prod_of_mem_support μ hx hy))

end ConjectureD.Analytic.KernelSupportScratch
