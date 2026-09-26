import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdEquation

/-!
# Joint first derivatives of the threshold Fourier hierarchy

Arbitrary horizontal frequency powers form a coupled first-order system with
the first height derivative. The already proved coefficient equation closes
this system without introducing higher Bessel moments.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex

/-- The actual real differential with its two complex coordinate derivatives. -/
def thresholdCoordinateDerivative (a b : ℂ) : (ℝ × ℝ) →L[ℝ] ℂ :=
  (ContinuousLinearMap.fst ℝ ℝ ℝ).smulRight a +
    (ContinuousLinearMap.snd ℝ ℝ ℝ).smulRight b

@[simp] theorem thresholdCoordinateDerivative_apply (a b : ℂ) (v : ℝ × ℝ) :
    thresholdCoordinateDerivative a b v = v.1 • a + v.2 • b := rfl

theorem norm_thresholdCoordinateDerivative_le (a b : ℂ) :
    ‖thresholdCoordinateDerivative a b‖ ≤ ‖a‖ + ‖b‖ := by
  apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
  intro v
  rw [thresholdCoordinateDerivative_apply]
  calc
    _ ≤ ‖v.1 • a‖ + ‖v.2 • b‖ := norm_add_le _ _
    _ = ‖v.1‖ * ‖a‖ + ‖v.2‖ * ‖b‖ := by simp only [norm_smul]
    _ ≤ ‖v‖ * ‖a‖ + ‖v‖ * ‖b‖ :=
      add_le_add (mul_le_mul_of_nonneg_right (norm_fst_le v) (norm_nonneg _))
        (mul_le_mul_of_nonneg_right (norm_snd_le v) (norm_nonneg _))
    _ = _ := by ring

theorem tsum_thresholdCoordinateDerivative {ι : Type*} {a b : ι → ℂ}
    (ha : Summable a) (hb : Summable b) :
    (∑' i, thresholdCoordinateDerivative (a i) (b i)) =
      thresholdCoordinateDerivative (∑' i, a i) (∑' i, b i) := by
  let A := ContinuousLinearMap.smulRightL ℝ (ℝ × ℝ) ℂ (ContinuousLinearMap.fst ℝ ℝ ℝ)
  let B := ContinuousLinearMap.smulRightL ℝ (ℝ × ℝ) ℂ (ContinuousLinearMap.snd ℝ ℝ ℝ)
  change (∑' i, (A (a i) + B (b i))) = A (∑' i, a i) + B (∑' i, b i)
  rw [(A.summable ha).tsum_add (B.summable hb), A.map_tsum ha, B.map_tsum hb]

/-- A mixed product of genuine one-variable derivatives has this joint real differential. -/
theorem hasFDerivAt_threshold_separated_mul {a b : ℝ → ℂ} {a' b' : ℂ} {z : ℝ × ℝ}
    (ha : HasDerivAt a a' z.2) (hb : HasDerivAt b b' z.1) :
    HasFDerivAt (fun w : ℝ × ℝ ↦ a w.2 * b w.1)
      (thresholdCoordinateDerivative (a z.2 * b') (a' * b z.1)) z := by
  have h := (ha.hasFDerivAt.comp z hasFDerivAt_snd).mul
    (hb.hasFDerivAt.comp z hasFDerivAt_fst)
  convert! h using 1
  apply ContinuousLinearMap.ext
  intro v
  simp [thresholdCoordinateDerivative, Complex.real_smul]
  ring

/-- The Fourier term after multiplication by an arbitrary horizontal frequency power. -/
def eisensteinThresholdSmoothF (p : ℕ) (j : ℤ) (z : ℝ × ℝ) : ℂ :=
  (2 * Real.pi * Complex.I * (j : ℂ)) ^ p *
    eisensteinThresholdCoefficient z.2 j * horizontalFourierPhase (-j) z.1

/-- The matching first height derivative, with the same horizontal frequency power. -/
def eisensteinThresholdSmoothG (p : ℕ) (j : ℤ) (z : ℝ × ℝ) : ℂ :=
  (2 * Real.pi * Complex.I * (j : ℂ)) ^ p *
    eisensteinThresholdDyCoefficient z.2 j * horizontalFourierPhase (-j) z.1

@[simp] theorem eisensteinThresholdSmoothF_zero (p : ℕ) (z : ℝ × ℝ) :
    eisensteinThresholdSmoothF p 0 z = 0 := by simp [eisensteinThresholdSmoothF]

@[simp] theorem eisensteinThresholdSmoothG_zero (p : ℕ) (z : ℝ × ℝ) :
    eisensteinThresholdSmoothG p 0 z = 0 := by
  simp [eisensteinThresholdSmoothG, eisensteinThresholdDyCoefficient]

private theorem norm_thresholdFrequency (j : ℤ) :
    ‖2 * (Real.pi : ℂ) * Complex.I * (j : ℂ)‖ = 2 * Real.pi * (j.natAbs : ℝ) := by
  rw [norm_mul, norm_mul, norm_mul, Complex.norm_two, Complex.norm_I, mul_one,
    Complex.norm_real, Real.norm_eq_abs, abs_of_pos Real.pi_pos, Complex.norm_intCast]
  rw [Nat.cast_natAbs, Int.cast_abs]

theorem norm_eisensteinThresholdSmoothF (p : ℕ) (j : ℤ) (z : ℝ × ℝ) :
    ‖eisensteinThresholdSmoothF p j z‖ =
      (2 * Real.pi * (j.natAbs : ℝ)) ^ p * ‖eisensteinThresholdCoefficient z.2 j‖ := by
  rw [eisensteinThresholdSmoothF, norm_mul, norm_mul, norm_pow, norm_thresholdFrequency,
    norm_horizontalFourierPhase, mul_one]

theorem norm_eisensteinThresholdSmoothG (p : ℕ) (j : ℤ) (z : ℝ × ℝ) :
    ‖eisensteinThresholdSmoothG p j z‖ =
      (2 * Real.pi * (j.natAbs : ℝ)) ^ p * ‖eisensteinThresholdDyCoefficient z.2 j‖ := by
  rw [eisensteinThresholdSmoothG, norm_mul, norm_mul, norm_pow, norm_thresholdFrequency,
    norm_horizontalFourierPhase, mul_one]

theorem eisensteinThresholdSmoothF_hasFDerivAt (p : ℕ) (j : ℤ) {z : ℝ × ℝ}
    (hz : 0 < z.2) :
    HasFDerivAt (eisensteinThresholdSmoothF p j)
      (thresholdCoordinateDerivative (eisensteinThresholdSmoothF (p + 1) j z)
        (eisensteinThresholdSmoothG p j z)) z := by
  have h := hasFDerivAt_threshold_separated_mul
    ((hasDerivAt_eisensteinThresholdCoefficient hz j).const_mul
      ((2 * Real.pi * Complex.I * (j : ℂ)) ^ p))
    (hasDerivAt_horizontalFourierPhase_neg j z.1)
  convert h using 1
  · rfl
  · unfold eisensteinThresholdSmoothF eisensteinThresholdSmoothG
    congr 1
    rw [pow_succ]
    ring

theorem eisensteinThresholdSmoothG_hasFDerivAt (p : ℕ) (j : ℤ) {z : ℝ × ℝ}
    (hz : 0 < z.2) :
    HasFDerivAt (eisensteinThresholdSmoothG p j)
      (thresholdCoordinateDerivative (eisensteinThresholdSmoothG (p + 1) j z)
        (-eisensteinThresholdSmoothF (p + 2) j z -
          (1 / (4 * (z.2 : ℂ) ^ 2)) * eisensteinThresholdSmoothF p j z)) z := by
  have h := hasFDerivAt_threshold_separated_mul
    ((hasDerivAt_eisensteinThresholdDyCoefficient hz j).const_mul
      ((2 * Real.pi * Complex.I * (j : ℂ)) ^ p))
    (hasDerivAt_horizontalFourierPhase_neg j z.1)
  convert h using 1
  · rfl
  · unfold eisensteinThresholdSmoothF eisensteinThresholdSmoothG
    congr 1
    · rw [pow_succ]
      ring
    · have he := eisensteinThreshold_second_coefficients z.2 j
      unfold eisensteinThresholdDxxCoefficient at he
      rw [pow_add]
      simp only [mul_pow, Complex.I_sq] at *
      linear_combination -((2 * Real.pi * Complex.I * (j : ℂ)) ^ p *
        horizontalFourierPhase (-j) z.1) * he

end ConjectureD.Analytic
