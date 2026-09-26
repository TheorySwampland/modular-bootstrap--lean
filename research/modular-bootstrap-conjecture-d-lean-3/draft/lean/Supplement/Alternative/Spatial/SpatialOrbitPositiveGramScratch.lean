import Supplement.Alternative.Spatial.SpatialOrbitGramScratch
import ConjectureD.Analytic.Spatial.SpatialOrbitPositive

/-! Unconditional positive semidefiniteness of the actual spatial orbit kernel
in its real convergence half-plane. -/
noncomputable section
namespace ConjectureD.Analytic.SpatialPointScratch
open UpperHalfPlane SpatialPoint
open scoped ComplexOrder

/-- Every finite matrix of the actual spatial kernel is positive semidefinite
for every real s>1 and arbitrary upper-half-plane points. -/
theorem spatialOrbitGram_posSemidef (s : ℝ) (hs : 1 < s)
    {n : ℕ} (p : Fin n → UpperHalfPlane) :
    Matrix.PosSemidef (fun i j : Fin n => spatialOrbitKernel (s : ℂ) (p i) (p j)) :=
  spatialOrbitGram_posSemidef_of_operator_positive s hs
    (spatialOrbitIntegralOperator_isPositive s hs) p

/-- Literal finite quadratic-form positivity, with no adopted operator
positivity or kernel estimate premise. -/
theorem spatialOrbitKernel_gram_nonneg (s : ℝ) (hs : 1 < s)
    {n : ℕ} (p : Fin n → UpperHalfPlane) (c : Fin n → ℂ) :
    0 ≤ ∑ i, ∑ j, star (c i) * spatialOrbitKernel (s : ℂ) (p i) (p j) * c j := by
  simpa only [dotProduct, Matrix.mulVec, Pi.star_apply, Finset.mul_sum, mul_assoc] using
    (spatialOrbitGram_posSemidef s hs p).dotProduct_mulVec_nonneg c

end ConjectureD.Analytic.SpatialPointScratch
