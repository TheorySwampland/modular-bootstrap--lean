import Mathlib.Analysis.InnerProductSpace.StarOrder
import Mathlib.Algebra.GroupWithZero.Commute

/-! Positive contraction factors of the genuine resolvent of a bounded positive
operator. No statement about an unbounded operator or its domain is made. -/

noncomputable section
namespace ConjectureD.Analytic.PositiveResolventContractionScratch

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- The literal bounded-operator resolvent factor r(A+rI)⁻¹. -/
def resolventFactor (A : H →L[ℂ] H) (r : ℝ) : H →L[ℂ] H :=
  r • Ring.inverse (A + r • 1)

/-- The scalar-shifted bounded operator is positive. -/
theorem denominator_isPositive (A : H →L[ℂ] H) (hA : A.IsPositive)
    (r : ℝ) (hr : 0 ≤ r) : (A + r • 1).IsPositive := by
  apply ContinuousLinearMap.nonneg_iff_isPositive.mp
  exact add_nonneg (ContinuousLinearMap.nonneg_iff_isPositive.mpr hA)
    (smul_nonneg hr zero_le_one)

omit [CompleteSpace H] in
private theorem denominator_inner_coercive (A : H →L[ℂ] H) (hA : A.IsPositive)
    (r : ℝ) (x : H) :
    ‖x‖ ^ 2 * r ≤ ‖inner ℂ ((A + r • 1) x) x‖ := by
  have he : (inner ℂ ((A + r • 1) x) x).re =
      (inner ℂ (A x) x).re + r * ‖x‖ ^ 2 := by
    simp [inner_add_left, inner_smul_left_eq_smul, ← Complex.ofReal_pow]
  calc
    _ ≤ (inner ℂ ((A + r • 1) x) x).re := by
      rw [he]
      have hpos : 0 ≤ (inner ℂ (A x) x).re := hA.re_inner_nonneg_left x
      nlinarith [hpos]
    _ ≤ _ := Complex.re_le_norm _

/-- The positive scalar shift proves genuine invertibility on the full Hilbert space. -/
theorem denominator_isUnit (A : H →L[ℂ] H) (hA : A.IsPositive)
    (r : ℝ) (hr : 0 < r) : IsUnit (A + r • 1) :=
  ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map _ (c := ⟨r, hr.le⟩) hr
    (denominator_inner_coercive A hA r)

/-- Positivity of the actual inverse follows by substituting its value into
the positive quadratic form; actual invertibility is already proved. -/
theorem denominator_inverse_isPositive (A : H →L[ℂ] H) (hA : A.IsPositive)
    (r : ℝ) (hr : 0 < r) : (Ring.inverse (A + r • 1)).IsPositive := by
  have hp := denominator_isPositive A hA r hr.le
  have hu := denominator_isUnit A hA r hr
  apply ContinuousLinearMap.isPositive_def'.mpr
  refine ⟨hp.isSelfAdjoint.ringInverse, fun x => ?_⟩
  have hcancel : (A + r • 1) (Ring.inverse (A + r • 1) x) = x :=
    congrArg (fun B : H →L[ℂ] H => B x) (Ring.mul_inverse_cancel _ hu)
  have hinner := hp.re_inner_nonneg_right (Ring.inverse (A + r • 1) x)
  rw [hcancel] at hinner
  exact hinner

theorem resolventFactor_nonneg (A : H →L[ℂ] H) (hA : A.IsPositive)
    (r : ℝ) (hr : 0 < r) : 0 ≤ resolventFactor A r :=
  smul_nonneg hr.le (ContinuousLinearMap.nonneg_iff_isPositive.mpr
    (denominator_inverse_isPositive A hA r hr))

theorem resolventFactor_isPositive (A : H →L[ℂ] H) (hA : A.IsPositive)
    (r : ℝ) (hr : 0 < r) : (resolventFactor A r).IsPositive :=
  ContinuousLinearMap.nonneg_iff_isPositive.mp (resolventFactor_nonneg A hA r hr)

/-- The factor satisfies the literal resolvent equation on the full Hilbert space. -/
theorem resolventFactor_mul_denominator (A : H →L[ℂ] H) (hA : A.IsPositive)
    (r : ℝ) (hr : 0 < r) : resolventFactor A r * (A + r • 1) = r • 1 := by
  rw [resolventFactor, smul_mul_assoc, Ring.inverse_mul_cancel _ (denominator_isUnit A hA r hr)]

theorem denominator_mul_resolventFactor (A : H →L[ℂ] H) (hA : A.IsPositive)
    (r : ℝ) (hr : 0 < r) : (A + r • 1) * resolventFactor A r = r • 1 := by
  rw [resolventFactor, mul_smul_comm, Ring.mul_inverse_cancel _ (denominator_isUnit A hA r hr)]

/-- The coercive lower bound gives the exact contraction coefficient. -/
theorem resolventFactor_norm_le_one (A : H →L[ℂ] H) (hA : A.IsPositive)
    (r : ℝ) (hr : 0 < r) : ‖resolventFactor A r‖ ≤ 1 := by
  have hu := denominator_isUnit A hA r hr
  apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
  intro x
  have hcancel : (A + r • 1) (Ring.inverse (A + r • 1) x) = x :=
    congrArg (fun B : H →L[ℂ] H => B x) (Ring.mul_inverse_cancel _ hu)
  have hinv : r * ‖Ring.inverse (A + r • 1) x‖ ≤ ‖x‖ := by
    have hc := denominator_inner_coercive A hA r (Ring.inverse (A + r • 1) x)
    rw [hcancel] at hc
    have hcs := norm_inner_le_norm (𝕜 := ℂ) x (Ring.inverse (A + r • 1) x)
    by_cases hy : Ring.inverse (A + r • 1) x = 0
    · simp [hy]
    · apply (mul_le_mul_iff_left₀ (norm_pos_iff.mpr hy)).mp
      nlinarith only [hc, hcs]
  calc
    ‖resolventFactor A r x‖ = r * ‖Ring.inverse (A + r • 1) x‖ := by
      simp only [resolventFactor, smul_apply, norm_smul, Real.norm_of_nonneg hr.le]
    _ ≤ ‖x‖ := hinv
    _ = 1 * ‖x‖ := (one_mul _).symm

omit [CompleteSpace H] in
/-- Scalar-shifted resolvent factors commute pairwise. This algebraic statement
holds even without positivity, while the preceding theorems provide true inverses. -/
theorem resolventFactor_commute (A : H →L[ℂ] H) (r s : ℝ) :
    Commute (resolventFactor A r) (resolventFactor A s) := by
  have hAs : Commute A (s • (1 : H →L[ℂ] H)) := (Commute.one_right A).smul_right s
  have hrA : Commute (r • (1 : H →L[ℂ] H)) A := (Commute.one_left A).smul_left r
  have hrs : Commute (r • (1 : H →L[ℂ] H)) (s • (1 : H →L[ℂ] H)) :=
    ((Commute.refl (1 : H →L[ℂ] H)).smul_left r).smul_right s
  have hden : Commute (A + r • 1) (A + s • 1) :=
    ((Commute.refl A).add_right hAs).add_left (hrA.add_right hrs)
  exact (hden.ringInverse_ringInverse.smul_left r).smul_right s

end ConjectureD.Analytic.PositiveResolventContractionScratch
