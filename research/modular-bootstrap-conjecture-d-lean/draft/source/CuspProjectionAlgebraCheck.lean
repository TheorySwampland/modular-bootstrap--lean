import ConjectureD.Analytic.CuspHorizontalHilbert
import Mathlib.Analysis.InnerProductSpace.Adjoint

noncomputable section
open ConjectureD.Analytic

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
variable (A : E →L[ℂ] E)
variable (hp : ∀ f g : E, inner ℂ (A f) g = inner ℂ (A f) (A g))
include hp

theorem projection_inner_symm (f g : E) : inner ℂ (A f) g = inner ℂ f (A g) := by
  have h := congrArg (starRingEnd ℂ) (hp g f)
  simp only [inner_conj_symm] at h
  exact (hp f g).trans h.symm

theorem projection_isSelfAdjoint : IsSelfAdjoint A :=
  ContinuousLinearMap.isSelfAdjoint_iff_isSymmetric.mpr (projection_inner_symm A hp)

theorem projection_idempotent (f : E) : A (A f) = A f := by
  apply ext_inner_right ℂ
  intro g
  exact (projection_inner_symm A hp (A f) g).trans (hp f g).symm

theorem projection_isIdempotent : IsIdempotentElem A := by
  apply ContinuousLinearMap.ext
  exact projection_idempotent A hp

theorem projection_isStarProjection : IsStarProjection A :=
  ⟨projection_isIdempotent A hp, projection_isSelfAdjoint A hp⟩

example : IsClosed (A.range : Set E) :=
  ContinuousLinearMap.IsIdempotentElem.isClosed_range (projection_isIdempotent A hp)

example : A.range.HasOrthogonalProjection :=
  ContinuousLinearMap.IsIdempotentElem.hasOrthogonalProjection_range (projection_isIdempotent A hp)

example : A.rangeᗮ = A.ker := by
  rw [A.orthogonal_range, (projection_isSelfAdjoint A hp).adjoint_eq]

example : IsStarProjection (ContinuousLinearMap.id ℂ E - A) :=
  (projection_isStarProjection A hp).one_sub

example : (ContinuousLinearMap.id ℂ E - A).range = A.ker :=
  (LinearMap.IsIdempotentElem.ker_eq_range
    (ContinuousLinearMap.IsIdempotentElem.toLinearMap (projection_isIdempotent A hp))).symm

example : (ContinuousLinearMap.id ℂ E - A).ker = A.range :=
  (LinearMap.IsIdempotentElem.range_eq_ker
    (ContinuousLinearMap.IsIdempotentElem.toLinearMap (projection_isIdempotent A hp))).symm

example : ‖ContinuousLinearMap.id ℂ E - A‖ ≤ 1 := by
  change ‖1 - A‖ ≤ 1
  obtain ⟨hR, h⟩ := isStarProjection_iff_eq_starProjection_range.mp
    (projection_isStarProjection A hp).one_sub
  rw [h]
  exact Submodule.starProjection_norm_le _

example (f : E) : ‖f‖ ^ 2 = ‖A f‖ ^ 2 + ‖f - A f‖ ^ 2 := by
  have hi : inner ℂ (A f) (f - A f) = 0 := by rw [inner_sub_right, hp f f, sub_self]
  have h := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero (A f) (f - A f) hi
  simpa only [add_sub_cancel, ← sq] using h
