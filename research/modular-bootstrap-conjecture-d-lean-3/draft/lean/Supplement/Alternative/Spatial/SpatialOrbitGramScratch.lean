import Supplement.Alternative.Kernel.KernelCompactGramScratch
import ConjectureD.Analytic.Modular.ModularMeasureSupport
import Supplement.Alternative.Spatial.SpatialOrbitQuadraticPositiveScratch

/-! Actual modular-kernel finite Gram positivity, conditional only on positivity
of its genuine integral operator in the real convergence half-plane. -/
noncomputable section
namespace ConjectureD.Analytic.SpatialPointScratch
open MeasureTheory UpperHalfPlane KernelSupportScratch SpatialPoint
open scoped ComplexOrder MatrixGroups

/-- On the complete closed fundamental domain, the actual kernel inherits
finite Gram positivity from its actual integral operator. -/
theorem spatialOrbitGram_posSemidef_on_fd_of_operator_positive
    (s : ℝ) (hs : 1 < s) (hpos : (spatialOrbitIntegralOperator s hs).IsPositive)
    {n : ℕ} (p : Fin n → UpperHalfPlane) (hp : ∀ i, p i ∈ ModularGroup.fd) :
    Matrix.PosSemidef (fun i j : Fin n => spatialOrbitKernel (s : ℂ) (p i) (p j)) := by
  let : MetricSpace UpperHalfPlane :=
    UpperHalfPlane.isEmbedding_coe.comapMetricSpace UpperHalfPlane.coe
  have hcont : Continuous (Function.uncurry (spatialOrbitKernel (s : ℂ))) := by
    change Continuous (fun q : UpperHalfPlane × UpperHalfPlane =>
      spatialOrbitKernel (s : ℂ) q.1 q.2)
    exact continuous_spatialOrbitKernel (s : ℂ) (by simpa using hs)
  apply gram_posSemidef_of_integral_nonneg_locallyCompact modularMeasure hcont
  · intro x y
    rw [spatialOrbitKernel_symm (s : ℂ) y x]
    apply Complex.ext <;> simp [spatialOrbitKernel_im_eq_zero s hs]
  · exact spatialOrbit_quadratic_nonneg_of_operator_positive s hs hpos
  · intro i
    rw [modularMeasure_support]
    exact hp i

/-- Independent modular reduction in each kernel variable transports the
finite Gram inequality to arbitrary upper-half-plane points. No global kernel
bound, global H1 claim, or adopted pointwise positivity assumption is used. -/
theorem spatialOrbitGram_posSemidef_of_operator_positive
    (s : ℝ) (hs : 1 < s) (hpos : (spatialOrbitIntegralOperator s hs).IsPositive)
    {n : ℕ} (p : Fin n → UpperHalfPlane) :
    Matrix.PosSemidef (fun i j : Fin n => spatialOrbitKernel (s : ℂ) (p i) (p j)) := by
  classical
  choose γ hγ using fun i : Fin n => ModularGroup.exists_smul_mem_fd (p i)
  have h := spatialOrbitGram_posSemidef_on_fd_of_operator_positive s hs hpos
    (fun i => γ i • p i) hγ
  simpa only [spatialOrbitKernel_modular_left, spatialOrbitKernel_modular_right] using h

end ConjectureD.Analytic.SpatialPointScratch
