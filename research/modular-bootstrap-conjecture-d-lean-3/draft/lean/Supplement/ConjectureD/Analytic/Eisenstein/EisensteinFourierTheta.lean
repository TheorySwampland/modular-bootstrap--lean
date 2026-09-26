import ConjectureD.Analytic.Foundation.ThetaTransform
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierMellin
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

/-!
# Horizontal Fourier coefficients of the lattice theta function

The Poisson-transformed rectangular Gaussian has a summable majorant independent
of the horizontal coordinate. Its actual ordinary Fourier integrals therefore
commute with the lattice sum.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex MeasureTheory
open scoped Real

/-- A horizontal coordinate in the actual upper half-plane. -/
def horizontalPoint (x : ℝ) {y : ℝ} (hy : 0 < y) : UpperHalfPlane :=
  ⟨⟨x, y⟩, hy⟩

@[simp] lemma horizontalPoint_re (x : ℝ) {y : ℝ} (hy : 0 < y) :
    (horizontalPoint x hy).re = x := rfl

@[simp] lemma horizontalPoint_im (x : ℝ) {y : ℝ} (hy : 0 < y) :
    (horizontalPoint x hy).im = y := rfl

/-- The rectangular Gaussian majorant, independent of horizontal position. -/
def rectangularGaussianWeight (a b : ℝ) (p : ℤ × ℤ) : ℝ :=
  Real.exp (-Real.pi * a * (p.1 : ℝ) ^ 2) *
    Real.exp (-Real.pi * b * (p.2 : ℝ) ^ 2)

lemma summable_rectangularGaussianWeight {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    Summable (rectangularGaussianWeight a b) := by
  change Summable (fun p : ℤ × ℤ =>
    Real.exp (-Real.pi * a * (p.1 : ℝ) ^ 2) *
      Real.exp (-Real.pi * b * (p.2 : ℝ) ^ 2))
  simpa only [norm_twistedGaussian] using
    (summable_twistedGaussian ha hb 0).norm

lemma continuous_twistedGaussian (a b : ℝ) (m n : ℤ) :
    Continuous (fun x : ℝ => twistedGaussian a b x m n) := by
  unfold twistedGaussian
  fun_prop

lemma continuous_tsum_twistedGaussian {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    Continuous (fun x : ℝ => ∑' p : ℤ × ℤ, twistedGaussian a b x p.1 p.2) := by
  exact continuous_tsum (fun p => continuous_twistedGaussian a b p.1 p.2)
    (summable_rectangularGaussianWeight ha hb)
    (fun p x => (norm_twistedGaussian a b x p.1 p.2).le)

lemma continuous_coordinateTheta {y t : ℝ} (hy : 0 < y) (ht : 0 < t) :
    Continuous (fun x : ℝ => coordinateTheta x y t) := by
  have heq (x : ℝ) : coordinateTheta x y t =
      ((1 / Real.sqrt (t / y) : ℝ) : ℂ) *
        ∑' p : ℤ × ℤ, twistedGaussian (t * y) (y / t) x p.1 p.2 := by
    rw [coordinateTheta_poisson x hy ht,
      (summable_twistedGaussian (mul_pos ht hy) (div_pos hy ht) x).tsum_prod]
  simp_rw [heq]
  exact continuous_const.mul
    (continuous_tsum_twistedGaussian (mul_pos ht hy) (div_pos hy ht))

lemma intervalIntegrable_coordinateTheta {y t : ℝ} (hy : 0 < y) (ht : 0 < t)
    (u v : ℝ) : IntervalIntegrable (fun x : ℝ => coordinateTheta x y t) volume u v :=
  (continuous_coordinateTheta hy ht).intervalIntegrable u v

lemma integral_tsum_twistedGaussian {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    (∫ x : ℝ in (0:ℝ)..1, ∑' p : ℤ × ℤ, twistedGaussian a b x p.1 p.2) =
      ∑' p : ℤ × ℤ, ∫ x : ℝ in (0:ℝ)..1, twistedGaussian a b x p.1 p.2 := by
  simp_rw [intervalIntegral.integral_of_le (by norm_num : (0:ℝ) ≤ 1),
    ← integral_Icc_eq_integral_Ioc]
  symm
  apply integral_tsum_of_summable_integral_norm
  · intro p
    exact (continuous_twistedGaussian a b p.1 p.2).continuousOn.integrableOn_Icc
  · have h := summable_rectangularGaussianWeight ha hb
    change Summable (fun p : ℤ × ℤ =>
      Real.exp (-Real.pi * a * (p.1 : ℝ) ^ 2) *
        Real.exp (-Real.pi * b * (p.2 : ℝ) ^ 2)) at h
    simpa [norm_twistedGaussian, integral_const, measureReal_def] using h


theorem integral_integer_phase (k : ℤ) :
    (∫ x in (0 : ℝ)..1, Complex.exp (2 * Real.pi * Complex.I * (x : ℂ) * (k : ℂ))) =
      if k = 0 then 1 else 0 := by
  by_cases hk : k = 0
  · simp [hk]
  · rw [ite_eq_right hk]
    have hc : (k : ℂ) * (2 * Real.pi * Complex.I) ≠ 0 := by
      exact mul_ne_zero (by exact_mod_cast hk)
        (mul_ne_zero (mul_ne_zero (by norm_num) (by exact_mod_cast Real.pi_ne_zero))
          Complex.I_ne_zero)
    have he (x : ℝ) :
        2 * (Real.pi : ℂ) * Complex.I * (x : ℂ) * (k : ℂ) =
          ((k : ℂ) * (2 * Real.pi * Complex.I)) * (x : ℂ) := by ring
    simp_rw [he]
    rw [integral_exp_mul_complex hc]
    simp [Complex.exp_int_mul_two_pi_mul_I]


theorem integer_phase_mul_fourier (k j : ℤ) (x : ℝ) :
    Complex.exp (2 * Real.pi * Complex.I * (x : ℂ) * (k : ℂ)) *
        Complex.exp (-2 * Real.pi * Complex.I * (x : ℂ) * (j : ℂ)) =
      Complex.exp (2 * Real.pi * Complex.I * (x : ℂ) * ((k - j : ℤ) : ℂ)) := by
  rw [← Complex.exp_add]
  congr 1
  push_cast
  ring

theorem integral_integer_phase_mul_fourier (k j : ℤ) :
    (∫ x in (0 : ℝ)..1, Complex.exp (2 * Real.pi * Complex.I * (x : ℂ) * (k : ℂ)) *
      Complex.exp (-2 * Real.pi * Complex.I * (x : ℂ) * (j : ℂ))) =
        if k = j then 1 else 0 := by
  simp_rw [integer_phase_mul_fourier]
  rw [integral_integer_phase]
  simp only [sub_eq_zero]



/-- The ordinary integer Fourier character, with the negative-frequency convention. -/
def horizontalFourierPhase (j : ℤ) (x : ℝ) : ℂ :=
  Complex.exp (-2 * Real.pi * Complex.I * (x : ℂ) * (j : ℂ))

lemma continuous_horizontalFourierPhase (j : ℤ) : Continuous (horizontalFourierPhase j) := by
  unfold horizontalFourierPhase
  fun_prop

@[simp] lemma norm_horizontalFourierPhase (j : ℤ) (x : ℝ) :
    ‖horizontalFourierPhase j x‖ = 1 := by
  simp [horizontalFourierPhase, Complex.norm_exp, Complex.mul_re, Complex.mul_im]

@[simp] lemma horizontalFourierPhase_zero (x : ℝ) :
    horizontalFourierPhase 0 x = 1 := by simp [horizontalFourierPhase]

lemma twistedGaussian_eq_weight_mul_phase (a b x : ℝ) (m n : ℤ) :
    twistedGaussian a b x m n = (rectangularGaussianWeight a b (m, n) : ℂ) *
      Complex.exp (2 * Real.pi * Complex.I * (x : ℂ) * ((m * n : ℤ) : ℂ)) := by
  rw [rectangularGaussianWeight, Complex.ofReal_mul, Complex.ofReal_exp,
    Complex.ofReal_exp, ← Complex.exp_add, ← Complex.exp_add, twistedGaussian]
  congr 1
  push_cast
  ring

lemma integral_twistedGaussian_mul_fourier (a b : ℝ) (m n j : ℤ) :
    (∫ x in (0 : ℝ)..1, twistedGaussian a b x m n * horizontalFourierPhase j x) =
      if m * n = j then (rectangularGaussianWeight a b (m, n) : ℂ) else 0 := by
  have heq (x : ℝ) :
      twistedGaussian a b x m n * horizontalFourierPhase j x =
        (rectangularGaussianWeight a b (m, n) : ℂ) *
          (Complex.exp (2 * Real.pi * Complex.I * (x : ℂ) * ((m * n : ℤ) : ℂ)) *
            Complex.exp (-2 * Real.pi * Complex.I * (x : ℂ) * (j : ℂ))) := by
    rw [twistedGaussian_eq_weight_mul_phase, horizontalFourierPhase, mul_assoc]
  simp_rw [heq]
  rw [intervalIntegral.integral_const_mul, integral_integer_phase_mul_fourier]
  split_ifs <;> simp

lemma integral_tsum_twistedGaussian_mul_fourier {a b : ℝ}
    (ha : 0 < a) (hb : 0 < b) (j : ℤ) :
    (∫ x : ℝ in (0:ℝ)..1,
      ∑' p : ℤ × ℤ, twistedGaussian a b x p.1 p.2 * horizontalFourierPhase j x) =
      ∑' p : ℤ × ℤ, ∫ x : ℝ in (0:ℝ)..1,
        twistedGaussian a b x p.1 p.2 * horizontalFourierPhase j x := by
  simp_rw [intervalIntegral.integral_of_le (by norm_num : (0:ℝ) ≤ 1),
    ← integral_Icc_eq_integral_Ioc]
  symm
  apply integral_tsum_of_summable_integral_norm
  · intro p
    exact ((continuous_twistedGaussian a b p.1 p.2).mul
      (continuous_horizontalFourierPhase j)).continuousOn.integrableOn_Icc
  · have h := summable_rectangularGaussianWeight ha hb
    change Summable (fun p : ℤ × ℤ =>
      Real.exp (-Real.pi * a * (p.1 : ℝ) ^ 2) *
        Real.exp (-Real.pi * b * (p.2 : ℝ) ^ 2)) at h
    simpa [norm_mul, norm_twistedGaussian, integral_const, measureReal_def] using h

/-- Every ordinary Fourier coefficient of the actual theta sum, with the exact
bilinear frequency restriction. Both the integral and the lattice sum converge. -/
theorem coordinateTheta_fourier {y t : ℝ} (hy : 0 < y) (ht : 0 < t) (j : ℤ) :
    (∫ x in (0 : ℝ)..1, coordinateTheta x y t * horizontalFourierPhase j x) =
      ((1 / Real.sqrt (t / y) : ℝ) : ℂ) *
        ∑' p : ℤ × ℤ, if p.1 * p.2 = j then
          (rectangularGaussianWeight (t * y) (y / t) p : ℂ) else 0 := by
  have heq (x : ℝ) : coordinateTheta x y t =
      ((1 / Real.sqrt (t / y) : ℝ) : ℂ) *
        ∑' p : ℤ × ℤ, twistedGaussian (t * y) (y / t) x p.1 p.2 := by
    rw [coordinateTheta_poisson x hy ht,
      (summable_twistedGaussian (mul_pos ht hy) (div_pos hy ht) x).tsum_prod]
  simp_rw [heq, mul_assoc, ← tsum_mul_right]
  rw [intervalIntegral.integral_const_mul,
    integral_tsum_twistedGaussian_mul_fourier (mul_pos ht hy) (div_pos hy ht)]
  congr 1
  exact tsum_congr (fun p => integral_twistedGaussian_mul_fourier _ _ p.1 p.2 j)

lemma intervalIntegrable_coordinateTheta_mul_fourier {y t : ℝ}
    (hy : 0 < y) (ht : 0 < t) (j : ℤ) (u v : ℝ) :
    IntervalIntegrable (fun x : ℝ => coordinateTheta x y t * horizontalFourierPhase j x)
      volume u v :=
  ((continuous_coordinateTheta hy ht).mul
    (continuous_horizontalFourierPhase j)).intervalIntegrable u v

lemma summable_rectangularGaussianWeight_frequency {a b : ℝ}
    (ha : 0 < a) (hb : 0 < b) (j : ℤ) :
    Summable (fun p : ℤ × ℤ =>
      if p.1 * p.2 = j then (rectangularGaussianWeight a b p : ℂ) else 0) := by
  apply (summable_rectangularGaussianWeight ha hb).of_norm_bounded
  intro p
  split_ifs
  · have hw : 0 ≤ rectangularGaussianWeight a b p := by
      unfold rectangularGaussianWeight
      positivity
    simp only [Complex.norm_real, Real.norm_of_nonneg hw, le_refl]
  · rw [norm_zero]
    unfold rectangularGaussianWeight
    positivity

lemma tsum_rectangularGaussianWeight_zero_frequency {a b : ℝ}
    (ha : 0 < a) (hb : 0 < b) :
    (∑' p : ℤ × ℤ, if p.1 * p.2 = 0 then
      (rectangularGaussianWeight a b p : ℂ) else 0) =
      (∑' m : ℤ, (Real.exp (-Real.pi * a * (m : ℝ)^2) : ℂ)) +
        (∑' n : ℤ, (Real.exp (-Real.pi * b * (n : ℝ)^2) : ℂ)) - 1 := by
  let A : ℤ → ℂ := fun m => (Real.exp (-Real.pi * a * (m : ℝ)^2) : ℂ)
  let B : ℤ → ℂ := fun n => (Real.exp (-Real.pi * b * (n : ℝ)^2) : ℂ)
  have hA : Summable A := by
    apply Complex.summable_ofReal.mpr
    simpa [mul_assoc] using summable_pow_mul_jacobiTheta₂_term_bound 0 ha 0
  have hrow (m : ℤ) :
      (∑' n : ℤ, if m * n = 0 then (rectangularGaussianWeight a b (m,n) : ℂ) else 0) =
        A m + (if m = 0 then (∑' n, B n) - 1 else 0) := by
    by_cases hm : m = 0
    · subst m
      simp [rectangularGaussianWeight, A, B]
    · rw [tsum_eq_single 0]
      · simp [rectangularGaussianWeight, A, hm]
      · intro n hn
        simp [mul_ne_zero hm hn]
  rw [(summable_rectangularGaussianWeight_frequency ha hb 0).tsum_prod]
  simp_rw [hrow]
  rw [hA.tsum_add (hasSum_ite_eq (0 : ℤ) ((∑' n, B n) - 1)).summable,
    tsum_ite_eq]
  dsimp [A, B]
  ring

/-- Exact constant horizontal coefficient of the actual lattice theta function. -/
theorem integral_coordinateTheta {y t : ℝ} (hy : 0 < y) (ht : 0 < t) :
    (∫ x in (0 : ℝ)..1, coordinateTheta x y t) =
      ((1 / Real.sqrt (t / y) : ℝ) : ℂ) *
        ((∑' m : ℤ, (Real.exp (-Real.pi * (t * y) * (m : ℝ)^2) : ℂ)) +
          (∑' n : ℤ, (Real.exp (-Real.pi * (y / t) * (n : ℝ)^2) : ℂ)) - 1) := by
  have h := coordinateTheta_fourier hy ht 0
  simp only [horizontalFourierPhase_zero, mul_one] at h
  rw [h, tsum_rectangularGaussianWeight_zero_frequency (mul_pos ht hy) (div_pos hy ht)]

/-- The horizontal Fourier coefficient uses the actual upper-half-plane lattice sum. -/
theorem latticeTheta_horizontal_fourier {y t : ℝ} (hy : 0 < y) (ht : 0 < t) (j : ℤ) :
    (∫ x in (0 : ℝ)..1, (latticeTheta (horizontalPoint x hy) t : ℂ) *
      horizontalFourierPhase j x) =
      ((1 / Real.sqrt (t / y) : ℝ) : ℂ) *
        ∑' p : ℤ × ℤ, if p.1 * p.2 = j then
          (rectangularGaussianWeight (t * y) (y / t) p : ℂ) else 0 := by
  simp_rw [latticeTheta_eq_coordinateTheta _ ht, horizontalPoint_re, horizontalPoint_im]
  exact coordinateTheta_fourier hy ht j

lemma intervalIntegrable_latticeTheta_horizontal_fourier {y t : ℝ}
    (hy : 0 < y) (ht : 0 < t) (j : ℤ) (u v : ℝ) :
    IntervalIntegrable (fun x : ℝ => (latticeTheta (horizontalPoint x hy) t : ℂ) *
      horizontalFourierPhase j x) volume u v := by
  simp_rw [latticeTheta_eq_coordinateTheta _ ht, horizontalPoint_re, horizontalPoint_im]
  exact intervalIntegrable_coordinateTheta_mul_fourier hy ht j u v


lemma continuous_latticeTheta_horizontal {y t : ℝ} (hy : 0 < y) (ht : 0 < t) :
    Continuous (fun x : ℝ => latticeTheta (horizontalPoint x hy) t) := by
  have h := Complex.continuous_re.comp (continuous_coordinateTheta hy ht)
  convert h using 1
  ext x
  simpa only [horizontalPoint_re, horizontalPoint_im, Complex.ofReal_re, Function.comp_apply] using
    (congrArg Complex.re (latticeTheta_eq_coordinateTheta (horizontalPoint x hy) ht))

lemma intervalIntegrable_latticeTheta_horizontal {y t : ℝ}
    (hy : 0 < y) (ht : 0 < t) (u v : ℝ) :
    IntervalIntegrable (fun x : ℝ => latticeTheta (horizontalPoint x hy) t) volume u v :=
  (continuous_latticeTheta_horizontal hy ht).intervalIntegrable u v

/-- The real horizontal average is exactly the one-dimensional theta expression
whose Mellin transform is proved in `EisensteinFourierMellin`. -/
theorem integral_latticeTheta_horizontal {y t : ℝ} (hy : 0 < y) (ht : 0 < t) :
    (∫ x in (0 : ℝ)..1, latticeTheta (horizontalPoint x hy) t) =
      scalarThetaAverage y t := by
  apply Complex.ofReal_injective
  rw [← intervalIntegral.integral_ofReal]
  simp_rw [latticeTheta_eq_coordinateTheta _ ht, horizontalPoint_re, horizontalPoint_im]
  rw [integral_coordinateTheta hy ht,
    (hasSum_complex_evenKernel_zero (mul_pos ht hy)).tsum_eq,
    (hasSum_complex_evenKernel_zero (div_pos hy ht)).tsum_eq, scalarThetaAverage_eq]
  push_cast
  rfl


end ConjectureD.Analytic
