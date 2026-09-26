import ConjectureD.Analytic.Foundation.CompactSelfAdjointPencilRegular
import Supplement.ConjectureD.Analytic.Foundation.CompactSelfAdjointPencilProjection
import Supplement.ConjectureD.Analytic.Foundation.CompactSelfAdjointPencilAlgebra

/-!
# Meromorphy of an actual compact selfadjoint pencil

At each possible pole, the actual eigenspace is removed. Compact Fredholm
makes the complementary pencil invertible at that parameter, and analytic
inversion supplies the regular part. The resulting punctured scalar-pole
formula proves meromorphy across every singular parameter.
-/

noncomputable section

namespace ConjectureD.Analytic

open Filter
open scoped Topology

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- The actual polar coefficient at a candidate finite pencil pole. -/
def pencilPoleCoefficient (R : H →L[ℂ] H) (z₀ : ℂ) : H →L[ℂ] H :=
  -(z₀ + 1) • pencilEigenProjection R (z₀ + 1)⁻¹

/-- The complementary inverse, extended by zero on the removed eigenspace. -/
def pencilRegularPart (R : H →L[ℂ] H) (z₀ z : ℂ) : H →L[ℂ] H :=
  Ring.inverse (compactSelfAdjointPencil (pencilDeflated R (z₀ + 1)⁻¹) z) *
    (1 - pencilEigenProjection R (z₀ + 1)⁻¹)

/-- The actual polar coefficient has finite-dimensional range. -/
theorem pencilPoleCoefficient_finiteDimensional_range (R : H →L[ℂ] H)
    (hcompact : IsCompactOperator R) (z₀ : ℂ) (hz₀ : z₀ ≠ -1) :
    FiniteDimensional ℂ (pencilPoleCoefficient R z₀).range := by
  have ha : z₀ + 1 ≠ 0 := by simpa only [ne_eq, add_eq_zero_iff_eq_neg] using hz₀
  exact pencilEigenProjection_smul_finiteDimensional_range R hcompact (z₀ + 1)⁻¹
    (inv_ne_zero ha) (-(z₀ + 1))

/-- Actual Fredholm invertibility at the center after removing its eigenspace. -/
theorem pencilDeflatedPencil_isUnit (R : H →L[ℂ] H) (hcompact : IsCompactOperator R)
    (hself : IsSelfAdjoint R) (z₀ : ℂ) (hz₀ : z₀ ≠ -1) :
    IsUnit (compactSelfAdjointPencil (pencilDeflated R (z₀ + 1)⁻¹) z₀) := by
  have ha : z₀ + 1 ≠ 0 := by simpa only [ne_eq, add_eq_zero_iff_eq_neg] using hz₀
  simpa only [compactSelfAdjointPencil, inv_inv] using
    pencilDeflated_one_sub_isUnit R hself hcompact (z₀ + 1)⁻¹ (inv_ne_zero ha)

theorem pencilRegularPart_analyticAt (R : H →L[ℂ] H) (hcompact : IsCompactOperator R)
    (hself : IsSelfAdjoint R) (z₀ : ℂ) (hz₀ : z₀ ≠ -1) :
    AnalyticAt ℂ (pencilRegularPart R z₀) z₀ := by
  exact (inverse_compactSelfAdjointPencil_analyticAt _ _
    (pencilDeflatedPencil_isUnit R hcompact hself z₀ hz₀)).mul analyticAt_const

private theorem pencil_scalar_factor (z z₀ : ℂ) (hz₀ : z₀ ≠ -1) :
    1 - (z + 1) * (z₀ + 1)⁻¹ = -(z₀ + 1)⁻¹ * (z - z₀) := by
  have ha : z₀ + 1 ≠ 0 := by simpa only [ne_eq, add_eq_zero_iff_eq_neg] using hz₀
  field_simp
  ring

private theorem pencil_scalar_factor_ne_zero (z z₀ : ℂ) (hz₀ : z₀ ≠ -1)
    (hz : z ≠ z₀) : 1 - (z + 1) * (z₀ + 1)⁻¹ ≠ 0 := by
  rw [pencil_scalar_factor z z₀ hz₀]
  exact mul_ne_zero (neg_ne_zero.mpr (inv_ne_zero
    (by simpa only [ne_eq, add_eq_zero_iff_eq_neg] using hz₀))) (sub_ne_zero.mpr hz)

/-- The actual inverse equals a simple polar term plus an analytic complementary inverse
on a punctured neighborhood of every parameter other than minus one. -/
theorem inverse_compactSelfAdjointPencil_eventuallyEq
    (R : H →L[ℂ] H) (hcompact : IsCompactOperator R) (hself : IsSelfAdjoint R)
    (z₀ : ℂ) (hz₀ : z₀ ≠ -1) :
    (fun z => Ring.inverse (compactSelfAdjointPencil R z)) =ᶠ[𝓝[≠] z₀]
      fun z => (z - z₀)⁻¹ • pencilPoleCoefficient R z₀ + pencilRegularPart R z₀ z := by
  have hunit := compactSelfAdjointPencil_eventually_isUnit
    (pencilDeflated R (z₀ + 1)⁻¹) z₀ (pencilDeflatedPencil_isUnit R hcompact hself z₀ hz₀)
  filter_upwards [hunit.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with z hz hne
  have hne' : z ≠ z₀ := hne
  have h := inverse_one_sub_smul_eq_projection_add_deflated R
    (pencilEigenProjection R (z₀ + 1)⁻¹) (z + 1) (z₀ + 1)⁻¹
    (pencilEigenProjection_mul_self R _) (mul_pencilEigenProjection R _)
    (pencilEigenProjection_mul R hself _) hz (pencil_scalar_factor_ne_zero z z₀ hz₀ hne')
  change Ring.inverse (compactSelfAdjointPencil R z) =
    (1 - (z + 1) * (z₀ + 1)⁻¹)⁻¹ • pencilEigenProjection R (z₀ + 1)⁻¹ +
      pencilRegularPart R z₀ z at h
  rw [h]
  congr 1
  rw [pencil_scalar_factor z z₀ hz₀, mul_inv_rev, inv_neg, inv_inv,
    pencilPoleCoefficient, smul_smul]

/-- The punctured operator-norm residue limit equals the actual finite-rank coefficient. -/
theorem inverse_compactSelfAdjointPencil_residue_tendsto
    (R : H →L[ℂ] H) (hcompact : IsCompactOperator R) (hself : IsSelfAdjoint R)
    (z₀ : ℂ) (hz₀ : z₀ ≠ -1) :
    Tendsto (fun z : ℂ => (z - z₀) • Ring.inverse (compactSelfAdjointPencil R z))
      (𝓝[≠] z₀) (𝓝 (pencilPoleCoefficient R z₀)) := by
  have hc : ContinuousAt
      (fun z : ℂ => pencilPoleCoefficient R z₀ + (z - z₀) • pencilRegularPart R z₀ z) z₀ :=
    continuousAt_const.add ((continuousAt_id.sub continuousAt_const).smul
      (pencilRegularPart_analyticAt R hcompact hself z₀ hz₀).continuousAt)
  have ht : Tendsto
      (fun z : ℂ => pencilPoleCoefficient R z₀ + (z - z₀) • pencilRegularPart R z₀ z)
      (𝓝[≠] z₀) (𝓝 (pencilPoleCoefficient R z₀)) := by
    simpa only [sub_self, zero_smul, add_zero] using hc.tendsto.mono_left nhdsWithin_le_nhds
  apply ht.congr'
  filter_upwards [inverse_compactSelfAdjointPencil_eventuallyEq R hcompact hself z₀ hz₀,
    self_mem_nhdsWithin] with z hz hne
  have hne' : z ≠ z₀ := hne
  rw [hz, smul_add, smul_smul, mul_inv_cancel₀ (sub_ne_zero.mpr hne'), one_smul]

/-- A compact selfadjoint pencil has an actual operator-valued meromorphic inverse
on the whole complex parameter plane. No spectral-isolation hypothesis is used. -/
theorem meromorphic_inverse_compactSelfAdjointPencil (R : H →L[ℂ] H)
    (hcompact : IsCompactOperator R) (hself : IsSelfAdjoint R) :
    Meromorphic (fun z : ℂ => Ring.inverse (compactSelfAdjointPencil R z)) := by
  intro z₀
  by_cases hz₀ : z₀ = -1
  · subst z₀
    exact (inverse_compactSelfAdjointPencil_analyticAt R (-1)
      (by simp only [compactSelfAdjointPencil_neg_one]; exact isUnit_one)).meromorphicAt
  · have hscalar : MeromorphicAt (fun z : ℂ => (z - z₀)⁻¹) z₀ :=
      (analyticAt_id.sub analyticAt_const).meromorphicAt.inv
    have hmodel : MeromorphicAt
        (fun z : ℂ => (z - z₀)⁻¹ • pencilPoleCoefficient R z₀ + pencilRegularPart R z₀ z) z₀ :=
      (hscalar.smul (MeromorphicAt.const _ _)).add
        (pencilRegularPart_analyticAt R hcompact hself z₀ hz₀).meromorphicAt
    exact hmodel.congr (inverse_compactSelfAdjointPencil_eventuallyEq R hcompact hself z₀ hz₀).symm

end ConjectureD.Analytic
