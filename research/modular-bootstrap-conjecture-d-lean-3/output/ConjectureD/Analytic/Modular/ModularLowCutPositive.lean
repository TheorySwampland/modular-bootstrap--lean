import ConjectureD.Analytic.Cusp.Scalar.CuspScalarOrthogonal
import Mathlib.Analysis.InnerProductSpace.Positive

/-!
# Positive finite-height compression

Literal cusp restriction and zero extension are adjoint. Their high-height
projection and its complementary low-height projection are self-adjoint, so
two-sided low-height compression preserves positivity. Positivity also passes
to operator-norm limits through the closed scalar diagonal-pairing condition.
-/

noncomputable section
namespace ConjectureD.Analytic.ModularProjected

open Filter
open scoped Topology

theorem modularHighCut_inner_symm (H : ℝ) (f g : ModularHilbert) :
    inner ℂ (modularHighCut H f) g = inner ℂ f (modularHighCut H g) := by
  rw [modularHighCut_apply, cuspZeroExtend_inner_restrict]
  have h := congrArg (starRingEnd ℂ)
    (cuspZeroExtend_inner_restrict H (cuspRestrict H g) f)
  simp only [inner_conj_symm] at h
  exact h.symm

theorem modularHighCut_isSelfAdjoint (H : ℝ) : IsSelfAdjoint (modularHighCut H) :=
  ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric.mpr (modularHighCut_inner_symm H)

theorem modularLowCut_isSelfAdjoint (H : ℝ) : IsSelfAdjoint (modularLowCut H) := by
  apply ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric.mpr
  intro f g
  change inner ℂ (modularLowCut H f) g = inner ℂ f (modularLowCut H g)
  simp only [modularLowCut_apply, inner_sub_left, inner_sub_right, modularHighCut_inner_symm]

theorem modularLowCut_comp_isPositive (H : ℝ) (A : ModularHilbert →L[ℂ] ModularHilbert)
    (hA : A.IsPositive) :
    (((modularLowCut H).comp A).comp (modularLowCut H)).IsPositive := by
  simpa only [(modularLowCut_isSelfAdjoint H).adjoint_eq, ContinuousLinearMap.comp_assoc]
    using hA.conj_adjoint (modularLowCut H)

theorem modular_isPositive_of_tendsto {ι : Type*} {l : Filter ι} [NeBot l]
    {A : ι → (ModularHilbert →L[ℂ] ModularHilbert)}
    {B : ModularHilbert →L[ℂ] ModularHilbert}
    (hA : ∀ᶠ i in l, (A i).IsPositive) (hlim : Tendsto A l (𝓝 B)) : B.IsPositive := by
  apply (ContinuousLinearMap.isPositive_iff_complex _).mpr
  intro f
  have hpair : Tendsto (fun i => inner ℂ (A i f) f) l (𝓝 (inner ℂ (B f) f)) := by
    have hc : Continuous (fun T : ModularHilbert →L[ℂ] ModularHilbert => inner ℂ (T f) f) := by
      fun_prop
    exact hc.continuousAt.tendsto.comp hlim
  have hreal : IsClosed {z : ℂ | (z.re : ℂ) = z} :=
    isClosed_eq (by fun_prop) continuous_id
  have hnonneg : IsClosed {z : ℂ | 0 ≤ z.re} :=
    isClosed_le continuous_const Complex.continuous_re
  have hclosed : IsClosed {z : ℂ | (z.re : ℂ) = z ∧ 0 ≤ z.re} := hreal.inter hnonneg
  exact hclosed.mem_of_tendsto hpair
    (hA.mono (fun i hi => (ContinuousLinearMap.isPositive_iff_complex _).mp hi f))

end ConjectureD.Analytic.ModularProjected
