import ConjectureD.Analytic.Cusp.MeanZero.CuspMeanZeroPencilBasic
import Supplement.ConjectureD.Analytic.Foundation.CompactFormSpectralCusp

/-!
# The actual constrained pencil null channel

The ambient kernel of the compact response is exactly the orthogonal complement
of the actual constrained form range. Every pencil solution annihilates this
channel. At unit parameters it is precisely the kernel of the solution map;
at nonunits the totalized algebra inverse, and hence this totalized source map,
is zero. No constrained-range density or singular-parameter inverse is asserted.
-/

noncomputable section

namespace ConjectureD.Analytic

open Module End

/-- Injectivity of the actual form embedding identifies the two source kernels. -/
theorem cuspMeanZeroWeakSolution_eq_zero_iff (f : ModularHilbert) :
    cuspMeanZeroWeakSolution f = 0 ↔ cuspMeanZeroWeakResolvent f = 0 := by
  constructor
  · intro hf
    rw [cuspMeanZeroWeakResolvent_apply, hf, map_zero]
  · intro hf
    apply meanZeroCuspEmbedding_injective
    simpa only [cuspMeanZeroWeakResolvent_apply, map_zero] using hf

/-- The null channel is the orthogonal complement of the actual embedding range. -/
theorem cuspMeanZeroWeakResolvent_eq_zero_iff_mem_orthogonal (f : ModularHilbert) :
    cuspMeanZeroWeakResolvent f = 0 ↔ f ∈ meanZeroCuspEmbedding.rangeᗮ := by
  rw [← cuspMeanZeroWeakResolvent_eigenspace_zero, eigenspace_zero]
  rfl

theorem cuspMeanZeroWeakSolution_eq_zero_iff_mem_orthogonal (f : ModularHilbert) :
    cuspMeanZeroWeakSolution f = 0 ↔ f ∈ meanZeroCuspEmbedding.rangeᗮ :=
  (cuspMeanZeroWeakSolution_eq_zero_iff f).trans
    (cuspMeanZeroWeakResolvent_eq_zero_iff_mem_orthogonal f)

/-- The affine pencil acts identically on its response's null channel. -/
theorem cuspMeanZeroPencil_eq_self_of_resolvent_eq_zero (z : ℂ)
    {f : ModularHilbert} (hf : cuspMeanZeroWeakResolvent f = 0) :
    cuspMeanZeroPencil z f = f := by
  simp only [cuspMeanZeroPencil_apply, hf, smul_zero, sub_zero]

/-- At a unit parameter, its actual inverse also fixes the response null channel. -/
theorem cuspMeanZeroPencil_inverse_eq_self_of_resolvent_eq_zero {z : ℂ}
    (hz : IsUnit (cuspMeanZeroPencil z)) {f : ModularHilbert}
    (hf : cuspMeanZeroWeakResolvent f = 0) :
    Ring.inverse (cuspMeanZeroPencil z) f = f := by
  have h := cuspMeanZeroPencil_inverse_apply hz f
  rw [cuspMeanZeroPencil_eq_self_of_resolvent_eq_zero z hf] at h
  exact h

/-- This is the algebra inverse's totalization at nonunits, not an inverse equation. -/
theorem cuspMeanZeroPencilSolution_eq_zero_of_not_isUnit {z : ℂ}
    (hz : ¬ IsUnit (cuspMeanZeroPencil z)) : cuspMeanZeroPencilSolution z = 0 := by
  apply ContinuousLinearMap.ext
  intro f
  rw [cuspMeanZeroPencilSolution_apply, Ring.inverse_non_unit _ hz]
  simp

/-- The solution family annihilates the actual ambient null channel at every parameter. -/
theorem cuspMeanZeroPencilSolution_eq_zero_of_resolvent_eq_zero (z : ℂ)
    {f : ModularHilbert} (hf : cuspMeanZeroWeakResolvent f = 0) :
    cuspMeanZeroPencilSolution z f = 0 := by
  by_cases hz : IsUnit (cuspMeanZeroPencil z)
  · rw [cuspMeanZeroPencilSolution_apply,
      cuspMeanZeroPencil_inverse_eq_self_of_resolvent_eq_zero hz hf]
    exact (cuspMeanZeroWeakSolution_eq_zero_iff f).mpr hf
  · rw [cuspMeanZeroPencilSolution_eq_zero_of_not_isUnit hz]
    rfl

theorem cuspMeanZeroPencilSolution_eq_zero_of_mem_orthogonal (z : ℂ)
    {f : ModularHilbert} (hf : f ∈ meanZeroCuspEmbedding.rangeᗮ) :
    cuspMeanZeroPencilSolution z f = 0 :=
  cuspMeanZeroPencilSolution_eq_zero_of_resolvent_eq_zero z
    ((cuspMeanZeroWeakResolvent_eq_zero_iff_mem_orthogonal f).mpr hf)

/-- At actual unit parameters no additional source vector is annihilated. -/
theorem cuspMeanZeroPencilSolution_eq_zero_iff {z : ℂ}
    (hz : IsUnit (cuspMeanZeroPencil z)) (f : ModularHilbert) :
    cuspMeanZeroPencilSolution z f = 0 ↔ cuspMeanZeroWeakResolvent f = 0 := by
  constructor
  · intro hf
    rw [cuspMeanZeroPencilSolution_apply] at hf
    have hg := (cuspMeanZeroWeakSolution_eq_zero_iff
      (Ring.inverse (cuspMeanZeroPencil z) f)).mp hf
    have hfix := cuspMeanZeroPencil_eq_self_of_resolvent_eq_zero z hg
    have hgf := hfix.symm.trans (cuspMeanZeroPencil_apply_inverse hz f)
    rwa [hgf] at hg
  · exact cuspMeanZeroPencilSolution_eq_zero_of_resolvent_eq_zero z

theorem cuspMeanZeroPencilSolution_eq_zero_iff_mem_orthogonal {z : ℂ}
    (hz : IsUnit (cuspMeanZeroPencil z)) (f : ModularHilbert) :
    cuspMeanZeroPencilSolution z f = 0 ↔ f ∈ meanZeroCuspEmbedding.rangeᗮ :=
  (cuspMeanZeroPencilSolution_eq_zero_iff hz f).trans
    (cuspMeanZeroWeakResolvent_eq_zero_iff_mem_orthogonal f)

/-- The kernel is the literal orthogonal complement of the constrained form image. -/
theorem cuspMeanZeroPencilSolution_ker {z : ℂ}
    (hz : IsUnit (cuspMeanZeroPencil z)) :
    (cuspMeanZeroPencilSolution z).ker = meanZeroCuspEmbedding.rangeᗮ := by
  apply Submodule.ext
  intro f
  exact cuspMeanZeroPencilSolution_eq_zero_iff_mem_orthogonal hz f

/-- The mass-shift parameter recovers the previously constructed weak solution exactly. -/
@[simp] theorem cuspMeanZeroPencilSolution_neg_one :
    cuspMeanZeroPencilSolution (-1) = cuspMeanZeroWeakSolution := by
  apply ContinuousLinearMap.ext
  intro f
  rw [cuspMeanZeroPencilSolution_apply, cuspMeanZeroPencil_neg_one, Ring.inverse_one]
  rfl

end ConjectureD.Analytic
