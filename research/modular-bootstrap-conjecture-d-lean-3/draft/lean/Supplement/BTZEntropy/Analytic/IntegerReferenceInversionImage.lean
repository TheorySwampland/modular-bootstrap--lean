import BTZEntropy.Analytic.IntegerReferenceInversion
import BTZEntropy.Comparison.SpinComplexPoisson

/-! The exact full-state correction is the noncentral modular-image series
inside the actual inverse contour, with both descendant towers retained. -/

noncomputable section

open MeasureTheory

namespace BTZEntropy

/-- The complete inverse-contour spin correction, including descendant and
cylinder-energy factors. -/
def integerReferenceImageIntegrand (φ : SmoothKernel) (a β E t : ℝ) : ℂ :=
  Complex.exp (saddleContour β t * E) * complexKernelTransform φ (saddleContour β t) *
    (Complex.exp (saddleContour β t / 12) *
      (complexEulerProduct (Complex.exp (-saddleContour β t)))⁻¹ ^ 2 *
        complexSpinTailSum a (saddleContour β t / (2 * Real.pi)))

/-- The full integer-spin count minus the continuous reference equals the
actual noncentral-image contour at every positive thermal line. -/
theorem integerReferenceSmoothCount_sub_physical_eq_imageContour
    (φ : SmoothKernel) {a β : ℝ} (ha : 2 ≤ a) (hβ : 0 < β) (E : ℝ) :
    ((integerReferenceSmoothCount φ a E - physicalSmoothCount φ a E : ℝ) : ℂ) =
      (1 / (2 * Real.pi) : ℂ) * ∫ t : ℝ, integerReferenceImageIntegrand φ a β E t := by
  rw [integerReferenceSmoothCount_sub_physical_eq_contour φ ha hβ]
  congr 1
  apply integral_congr_ae
  filter_upwards [] with t
  rw [integerSpinPrimaryComplexTransform_sub_reference ha (by
    simpa only [saddleContour_re] using hβ)]
  rfl

/-- The same exact identity for the original full-cone observable and BTZ count. -/
theorem integerLeadingSmoothCount_sub_btz_eq_imageContour
    (φ : SmoothKernel) {a x β : ℝ} (ha : 2 ≤ a) (hx : 0 < x) (hβ : 0 < β) :
    ((Comparison.integerLeadingSmoothCount φ a 0 (x * (12 * a + 1)) -
      btzCount φ x (12 * a + 1) : ℝ) : ℂ) =
      (1 / (2 * Real.pi) : ℂ) * ∫ t : ℝ,
        integerReferenceImageIntegrand φ a β (x * (12 * a + 1)) t := by
  rw [← integerReferenceSmoothCount_eq_leading φ ha,
    ← physicalSmoothCount_eq_btzCount φ ha hx]
  exact integerReferenceSmoothCount_sub_physical_eq_imageContour φ ha hβ _

/-- The image contour is absolutely integrable because it is the difference
of two absolutely integrable physical-reference contours. -/
theorem integrable_integerReferenceImageIntegrand (φ : SmoothKernel) {a β : ℝ}
    (ha : 2 ≤ a) (hβ : 0 < β) (E : ℝ) :
    Integrable (integerReferenceImageIntegrand φ a β E) := by
  let : SFinite physicalReferenceMeasure := by unfold physicalReferenceMeasure; infer_instance
  have hi := integrable_integerReferenceInverseContour φ ha hβ E
  have hp := integrable_weightedInverseContour φ β E physicalReferenceEnergy
    (physicalReferenceWeight a) measurable_physicalReferenceEnergy
    (measurable_physicalReferenceWeight a) (integrable_physicalReferenceThermal ha hβ)
  change Integrable (fun t : ℝ => Complex.exp (saddleContour β t * E) *
    complexKernelTransform φ (saddleContour β t) *
      physicalComplexLaplace a (saddleContour β t)) at hp
  apply (hi.sub hp).congr
  filter_upwards [] with t
  dsimp only [Pi.sub_apply]
  rw [← mul_sub, integerReferenceComplexLaplace_sub_physical ha (by
    simpa only [saddleContour_re] using hβ),
    integerSpinPrimaryComplexTransform_sub_reference ha (by
      simpa only [saddleContour_re] using hβ)]
  rfl

end BTZEntropy
