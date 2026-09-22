import SpatialCayleyPointIntegralScratch
import SpatialPointCenterTransportScratch
import SpatialDiskTailScratch

noncomputable section
namespace ConjectureD.Analytic.SpatialPointScratch
open Set MeasureTheory Metric UpperHalfPlane
open scoped MatrixGroups

/-- The actual upper-half-plane exterior of the centered Cayley disk. -/
def pointCayleyTail (r : ℝ) : Set UpperHalfPlane :=
  {τ | r ≤ ‖cayleyFromUpper τ‖}

theorem measurableSet_pointCayleyTail (r : ℝ) : MeasurableSet (pointCayleyTail r) :=
  measurableSet_le measurable_const continuous_cayleyFromUpper.norm.measurable

/-- The actual exterior integral is an ordinary restriction of the full hyperbolic mass. -/
theorem integrableOn_pointKernel_cayleyTail {s : ℝ} (hs : 1 < s) (r : ℝ) :
    IntegrableOn (fun τ : UpperHalfPlane => pointKernel (s : ℂ) τ Complex.I)
      (pointCayleyTail r) :=
  (integrable_pointKernel s hs UpperHalfPlane.I).integrableOn

/-- The exact exterior point-kernel mass is the actual disk-annulus mass. -/
theorem integral_pointKernel_cayleyTail {s r : ℝ} (hs : 1 < s)
    (hr : 0 < r) (hr1 : r < 1) :
    (∫ τ : UpperHalfPlane in pointCayleyTail r, pointKernel (s : ℂ) τ Complex.I) =
      ((Real.pi / (s - 1) * (1 - r ^ 2) ^ (s - 1) : ℝ) : ℂ) := by
  let T : Set ℂ := {ζ | r ≤ ‖ζ‖}
  have hT : MeasurableSet T :=
    measurableSet_le measurable_const continuous_norm.measurable
  have hset : ball (0 : ℂ) 1 ∩ T = ball 0 1 \ ball 0 r := by
    ext ζ
    simp [T, Metric.mem_ball, not_lt]
  have he (τ : UpperHalfPlane) :
      (pointCayleyTail r).indicator
        (fun w : UpperHalfPlane => pointKernel (s : ℂ) w Complex.I) τ =
      pointKernel (s : ℂ) τ Complex.I *
        (pointCayleyTail r).indicator (fun _ => (1 : ℂ)) τ := by
    by_cases hτ : τ ∈ pointCayleyTail r <;> simp [hτ]
  rw [← integral_indicator (measurableSet_pointCayleyTail r)]
  simp_rw [he]
  rw [integral_pointKernel_test_eq_cayley]
  calc
    (∫ ζ : ℂ in ball 0 1, (spatialDiskDensity s ζ : ℂ) *
        (pointCayleyTail r).indicator (fun _ => (1 : ℂ)) (cayleyUpper ζ)) =
        ∫ ζ : ℂ in ball 0 1, T.indicator (fun ζ => (spatialDiskDensity s ζ : ℂ)) ζ := by
      apply setIntegral_congr_fun measurableSet_ball
      intro ζ hζ
      have hi : cayleyFromUpper (cayleyUpper ζ) = ζ :=
        cayleyFromUpper_cayleyUpper (by simpa using hζ)
      by_cases h : r ≤ ‖ζ‖ <;> simp [pointCayleyTail, T, hi, h]
    _ = ∫ ζ : ℂ in ball 0 1 \ ball 0 r, (spatialDiskDensity s ζ : ℂ) := by
      rw [setIntegral_indicator hT, hset]
    _ = _ := by
      rw [integral_complex_ofReal, integral_spatialDiskDensity_annulus hs hr hr1]

/-- Normalizing by the exact whole mass leaves the geometric power tail. -/
theorem normalized_integral_pointKernel_cayleyTail {s r : ℝ} (hs : 1 < s)
    (hr : 0 < r) (hr1 : r < 1) :
    ((s - 1) / Real.pi) •
      (∫ τ : UpperHalfPlane in pointCayleyTail r, pointKernel (s : ℂ) τ Complex.I) =
        (((1 - r ^ 2) ^ (s - 1) : ℝ) : ℂ) := by
  rw [integral_pointKernel_cayleyTail hs hr hr1, Complex.real_smul, ← Complex.ofReal_mul]
  congr 1
  field_simp [Real.pi_ne_zero, (sub_pos.mpr hs).ne']

/-- The actual Cayley radius centered at an arbitrary upper-half-plane point. -/
def pointCayleyRadius (z w : UpperHalfPlane) : ℝ :=
  ‖cayleyFromUpper (((z.toSL2R : GL (Fin 2) ℝ)⁻¹) • w)‖

theorem pointCayleyRadius_move (z w : UpperHalfPlane) :
    pointCayleyRadius z ((z.toSL2R : GL (Fin 2) ℝ) • w) =
      ‖cayleyFromUpper w‖ := by
  simp only [pointCayleyRadius, inv_smul_smul]

theorem continuous_pointCayleyRadius (z : UpperHalfPlane) :
    Continuous (pointCayleyRadius z) :=
  (continuous_cayleyFromUpper.comp
    (continuous_const_smul ((z.toSL2R : GL (Fin 2) ℝ)⁻¹))).norm

/-- The actual exterior of the disk transported to a prescribed center. -/
def pointCayleyTailAt (z : UpperHalfPlane) (r : ℝ) : Set UpperHalfPlane :=
  {w | r ≤ pointCayleyRadius z w}

theorem measurableSet_pointCayleyTailAt (z : UpperHalfPlane) (r : ℝ) :
    MeasurableSet (pointCayleyTailAt z r) :=
  measurableSet_le measurable_const (continuous_pointCayleyRadius z).measurable

theorem integrableOn_pointKernel_cayleyTailAt {s : ℝ} (hs : 1 < s)
    (z : UpperHalfPlane) (r : ℝ) :
    IntegrableOn (fun w : UpperHalfPlane => pointKernel (s : ℂ) z w)
      (pointCayleyTailAt z r) :=
  (integrable_pointKernel_right s hs z).integrableOn

/-- The exterior mass is unchanged by the actual center-moving modular transformation. -/
theorem integral_pointKernel_cayleyTailAt {s r : ℝ} (hs : 1 < s)
    (hr : 0 < r) (hr1 : r < 1) (z : UpperHalfPlane) :
    (∫ w : UpperHalfPlane in pointCayleyTailAt z r, pointKernel (s : ℂ) z w) =
      ((Real.pi / (s - 1) * (1 - r ^ 2) ^ (s - 1) : ℝ) : ℂ) := by
  have he (w : UpperHalfPlane) :
      (pointCayleyTailAt z r).indicator (fun w => pointKernel (s : ℂ) z w) w =
        pointKernel (s : ℂ) z w *
          (pointCayleyTailAt z r).indicator (fun _ => (1 : ℂ)) w := by
    by_cases hw : w ∈ pointCayleyTailAt z r <;> simp [hw]
  rw [← integral_indicator (measurableSet_pointCayleyTailAt z r)]
  simp_rw [he]
  rw [integral_pointKernel_test_move]
  calc
    (∫ w : UpperHalfPlane, pointKernel (s : ℂ) UpperHalfPlane.I w *
        (pointCayleyTailAt z r).indicator (fun _ => (1 : ℂ))
          ((z.toSL2R : GL (Fin 2) ℝ) • w)) =
        ∫ w : UpperHalfPlane, (pointCayleyTail r).indicator
          (fun w => pointKernel (s : ℂ) w Complex.I) w := by
      apply integral_congr_ae
      filter_upwards with w
      by_cases hw : r ≤ ‖cayleyFromUpper w‖
      · simpa [pointCayleyTailAt, pointCayleyTail, pointCayleyRadius_move, hw] using
          pointKernel_symm (s : ℂ) Complex.I (w : ℂ)
      · simp [pointCayleyTailAt, pointCayleyTail, pointCayleyRadius_move, hw]
    _ = _ := by
      rw [integral_indicator (measurableSet_pointCayleyTail r),
        integral_pointKernel_cayleyTail hs hr hr1]

/-- Every actual center has the same exact normalized exterior power tail. -/
theorem normalized_integral_pointKernel_cayleyTailAt {s r : ℝ} (hs : 1 < s)
    (hr : 0 < r) (hr1 : r < 1) (z : UpperHalfPlane) :
    ((s - 1) / Real.pi) •
      (∫ w : UpperHalfPlane in pointCayleyTailAt z r, pointKernel (s : ℂ) z w) =
        (((1 - r ^ 2) ^ (s - 1) : ℝ) : ℂ) := by
  rw [integral_pointKernel_cayleyTailAt hs hr hr1 z,
    Complex.real_smul, ← Complex.ofReal_mul]
  congr 1
  field_simp [Real.pi_ne_zero, (sub_pos.mpr hs).ne']

end ConjectureD.Analytic.SpatialPointScratch
