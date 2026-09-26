import ConjectureD.Analytic.Cusp.MeanZero.CuspMeanZeroPencilWeak
import Supplement.ConjectureD.Analytic.Cusp.MeanZero.CuspMeanZeroPencilNull
import ConjectureD.Analytic.Cusp.MeanZero.CuspMeanZeroPencilRegular
import ConjectureD.Analytic.Cusp.MeanZero.CuspMeanZeroPencilAnalytic
import Supplement.ConjectureD.Analytic.Foundation.CompactSelfAdjointPencil

/-!
# Genuine all-parameter meromorphy of the constrained cusp solution

The generic compact selfadjoint pencil theorem applies to the actual response.
Bounded postcomposition by the genuine Riesz source solution gives a meromorphic
family in the actual source-to-form operator norm. Its weak equation and
uniqueness hold on the actual regular domain, and its local pole formula is
asserted on punctured neighborhoods, respecting totalized inversion at the center.
-/

noncomputable section

namespace ConjectureD.Analytic

open Filter
open scoped Topology

/-- The inverse of the genuine constrained pencil is meromorphic on all of ℂ. -/
theorem cuspMeanZeroPencilInverse_meromorphic :
    Meromorphic (fun z : ℂ => Ring.inverse (cuspMeanZeroPencil z)) :=
  meromorphic_inverse_compactSelfAdjointPencil cuspMeanZeroWeakResolvent
    cuspMeanZeroWeakResolvent_isCompact cuspMeanZeroWeakResolvent_isSelfAdjoint

/-- The actual constrained source solution is genuinely meromorphic at every parameter. -/
theorem cuspMeanZeroPencilSolution_meromorphic : Meromorphic cuspMeanZeroPencilSolution := by
  intro z₀
  obtain ⟨n, hn⟩ := cuspMeanZeroPencilInverse_meromorphic z₀
  refine ⟨n, ?_⟩
  have hL := ContinuousLinearMap.analyticAt (𝕜 := ℂ)
    (E := ModularHilbert →L[ℂ] ModularHilbert)
    (F := ModularHilbert →L[ℂ] cuspMeanZeroForm) cuspMeanZeroSolutionPostcompose
    ((z₀ - z₀) ^ n • Ring.inverse (cuspMeanZeroPencil z₀))
  have h := hL.comp_of_eq hn rfl
  simpa only [Function.comp_def, map_smul, RingHom.id_apply,
    ← cuspMeanZeroPencilSolution_eq_postcompose] using h

/-- Actual polar coefficient of the source-to-form solution family. -/
def cuspMeanZeroPencilPoleCoefficient (z₀ : ℂ) : ModularHilbert →L[ℂ] cuspMeanZeroForm :=
  cuspMeanZeroSolutionPostcompose (pencilPoleCoefficient cuspMeanZeroWeakResolvent z₀)

/-- The genuine analytic complementary solution near a chosen parameter. -/
def cuspMeanZeroPencilRegularPart (z₀ z : ℂ) : ModularHilbert →L[ℂ] cuspMeanZeroForm :=
  cuspMeanZeroSolutionPostcompose (pencilRegularPart cuspMeanZeroWeakResolvent z₀ z)

theorem cuspMeanZeroPencilRegularPart_analyticAt (z₀ : ℂ) (hz₀ : z₀ ≠ -1) :
    AnalyticAt ℂ (cuspMeanZeroPencilRegularPart z₀) z₀ := by
  have h := pencilRegularPart_analyticAt cuspMeanZeroWeakResolvent
    cuspMeanZeroWeakResolvent_isCompact cuspMeanZeroWeakResolvent_isSelfAdjoint z₀ hz₀
  have hL := ContinuousLinearMap.analyticAt (𝕜 := ℂ)
    (E := ModularHilbert →L[ℂ] ModularHilbert)
    (F := ModularHilbert →L[ℂ] cuspMeanZeroForm) cuspMeanZeroSolutionPostcompose
    (pencilRegularPart cuspMeanZeroWeakResolvent z₀ z₀)
  exact hL.comp_of_eq h rfl

/-- The actual polar decomposition is a punctured-neighborhood identity, including
when the totalized inverse at its center is zero. -/
theorem cuspMeanZeroPencilSolution_eventuallyEq (z₀ : ℂ) (hz₀ : z₀ ≠ -1) :
    cuspMeanZeroPencilSolution =ᶠ[𝓝[≠] z₀]
      fun z => (z - z₀)⁻¹ • cuspMeanZeroPencilPoleCoefficient z₀ +
        cuspMeanZeroPencilRegularPart z₀ z := by
  filter_upwards [inverse_compactSelfAdjointPencil_eventuallyEq cuspMeanZeroWeakResolvent
    cuspMeanZeroWeakResolvent_isCompact cuspMeanZeroWeakResolvent_isSelfAdjoint z₀ hz₀]
    with z hz
  rw [cuspMeanZeroPencilSolution_eq_postcompose]
  have hz' : Ring.inverse (cuspMeanZeroPencil z) =
      (z - z₀)⁻¹ • pencilPoleCoefficient cuspMeanZeroWeakResolvent z₀ +
        pencilRegularPart cuspMeanZeroWeakResolvent z₀ z := hz
  have hmap := congrArg cuspMeanZeroSolutionPostcompose hz'
  simpa only [map_add, map_smul, RingHom.id_apply,
    cuspMeanZeroPencilPoleCoefficient, cuspMeanZeroPencilRegularPart] using hmap

/-- Every nonreal parameter is a regular analytic source-solution parameter. -/
theorem cuspMeanZeroPencilSolution_analyticAt_of_im_ne_zero (z : ℂ) (hz : z.im ≠ 0) :
    AnalyticAt ℂ cuspMeanZeroPencilSolution z :=
  cuspMeanZeroPencilSolution_analyticAt (cuspMeanZeroPencil_isUnit_of_im_ne_zero z hz)

/-- The whole closed left half-plane is regular for the actual constrained family. -/
theorem cuspMeanZeroPencilSolution_analyticAt_of_re_nonpos (z : ℂ) (hz : z.re ≤ 0) :
    AnalyticAt ℂ cuspMeanZeroPencilSolution z :=
  cuspMeanZeroPencilSolution_analyticAt (cuspMeanZeroPencil_isUnit_of_re_nonpos z hz)

end ConjectureD.Analytic
