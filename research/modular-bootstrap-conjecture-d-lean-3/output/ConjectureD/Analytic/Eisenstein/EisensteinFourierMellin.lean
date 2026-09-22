import ConjectureD.Analytic.Foundation.ThetaContinuation

/-!
# Mellin transform of the scalar theta constant coefficient

The one-dimensional theta function is the actual Gaussian series furnished by
mathlib's even Hurwitz kernel.  Both terms of the averaged lattice theta
function have convergent Mellin integrals in the original Eisenstein half-plane.
-/

noncomputable section

namespace ConjectureD.Analytic

open Real Complex Set MeasureTheory HurwitzZeta

theorem hasSum_evenKernel_zero {t : ℝ} (ht : 0 < t) :
    HasSum (fun n : ℤ ↦ Real.exp (-Real.pi * t * (n : ℝ) ^ 2)) (evenKernel 0 t) := by
  convert hasSum_int_evenKernel 0 ht using 1
  · ext n
    congr 1
    ring

theorem hasSum_complex_evenKernel_zero {t : ℝ} (ht : 0 < t) :
    HasSum (fun n : ℤ ↦ (Real.exp (-Real.pi * t * (n : ℝ) ^ 2) : ℂ))
      (evenKernel 0 t : ℂ) :=
  Complex.hasSum_ofReal.mpr (hasSum_evenKernel_zero ht)

/-- The actual one-dimensional theta series has the prescribed completed-zeta Mellin transform. -/
theorem hasMellin_evenKernel_zero {s : ℂ} (hs : 1 / 2 < s.re) :
    HasMellin (fun t ↦ (evenKernel 0 t : ℂ) - 1) s
      (2 * completedRiemannZeta (2 * s)) := by
  have h := (hurwitzEvenFEPair 0).hasMellin hs
  simpa [hurwitzEvenFEPair, completedRiemannZeta, completedHurwitzZetaEven,
    mul_div_cancel₀ _ (by norm_num : (2 : ℂ) ≠ 0)] using h

private theorem hasMellin_congr_on {f g : ℝ → ℂ} {s m : ℂ}
    (h : HasMellin f s m) (hfg : EqOn f g (Ioi 0)) : HasMellin g s m := by
  constructor
  · change IntegrableOn (fun t : ℝ ↦ (t : ℂ) ^ (s - 1) • g t) (Ioi 0)
    exact (integrableOn_congr_fun (fun (t : ℝ) (ht : t ∈ Ioi (0 : ℝ)) ↦
      congrArg ((t : ℂ) ^ (s - 1) • ·) (hfg ht)) measurableSet_Ioi).mp h.1
  · rw [← h.2]
    exact setIntegral_congr_fun measurableSet_Ioi fun t ht ↦ by rw [hfg ht]

/-- Scaling the actual one-dimensional theta series preserves genuine Mellin convergence. -/
theorem hasMellin_evenKernel_zero_scaled {a : ℝ} (ha : 0 < a) {s : ℂ}
    (hs : 1 / 2 < s.re) :
    HasMellin (fun t ↦ (evenKernel 0 (a * t) : ℂ) - 1) s
      ((a : ℂ) ^ (-s) * (2 * completedRiemannZeta (2 * s))) := by
  have h := hasMellin_evenKernel_zero hs
  constructor
  · exact (MellinConvergent.comp_mul_left ha).mpr h.1
  · rw [mellin_comp_mul_left (fun t ↦ (evenKernel 0 t : ℂ) - 1) s ha, h.2, smul_eq_mul]

/-- The scalar horizontal theta average, written as its two one-dimensional Gaussian parts. -/
def scalarThetaAverage (y t : ℝ) : ℝ :=
  evenKernel 0 (t / y) + Real.sqrt (y / t) * (evenKernel 0 (t * y) - 1)

theorem scalarThetaAverage_eq (y t : ℝ) :
    scalarThetaAverage y t = 1 / Real.sqrt (t / y) *
      (evenKernel 0 (t * y) + evenKernel 0 (y / t) - 1) := by
  rw [scalarThetaAverage, evenKernel_functional_equation 0 (t / y),
    ← evenKernel_eq_cosKernel_of_zero, ← Real.sqrt_eq_rpow]
  simp only [one_div_div]
  have hi : y / t = (t / y)⁻¹ := by simp [div_eq_mul_inv]
  rw [hi, Real.sqrt_inv]
  ring

private theorem complex_sqrt_div {y t : ℝ} (hy : 0 ≤ y) (ht : 0 ≤ t) :
    (Real.sqrt (y / t) : ℂ) = (Real.sqrt y : ℂ) * (t : ℂ) ^ (-(1 / 2 : ℂ)) := by
  rw [Real.sqrt_div hy, Complex.ofReal_div, div_eq_mul_inv, Complex.cpow_neg,
    Real.sqrt_eq_rpow t, Complex.ofReal_cpow ht]
  norm_num

/-- The two actual Gaussian pieces of the horizontal average give the two completed-zeta terms.
The `HasMellin` conclusion includes integrability, not only a value for a totalized integral. -/
theorem hasMellin_scalarThetaAverage {y : ℝ} (hy : 0 < y) {s : ℂ} (hs : 1 < s.re) :
    HasMellin (fun t ↦ (scalarThetaAverage y t : ℂ) - 1) s
      (2 * ((y : ℂ) ^ s * completedRiemannZeta (2 * s) +
        (y : ℂ) ^ (1 - s) * completedRiemannZeta (2 * s - 1))) := by
  have hsHalf : 1 / 2 < s.re := by linarith
  have hsShift : 1 / 2 < (s - (1 / 2 : ℂ)).re := by
    norm_num
    linarith
  have hfirst := hasMellin_evenKernel_zero_scaled (inv_pos.mpr hy) hsHalf
  have hfirst' : HasMellin (fun t ↦ (evenKernel 0 (t / y) : ℂ) - 1) s
      ((y : ℂ) ^ s * (2 * completedRiemannZeta (2 * s))) := by
    simpa only [Complex.ofReal_inv, Complex.inv_cpow_ofReal_nonneg hy.le,
      Complex.cpow_neg, inv_inv, div_eq_mul_inv, mul_comm y⁻¹] using hfirst
  have hshift := hasMellin_evenKernel_zero_scaled hy hsShift
  have hshift' : HasMellin
      (fun t ↦ (t : ℂ) ^ (-(1 / 2 : ℂ)) • ((evenKernel 0 (y * t) : ℂ) - 1)) s
      ((y : ℂ) ^ (-(s - 1 / 2)) * (2 * completedRiemannZeta (2 * s - 1))) := by
    constructor
    · apply MellinConvergent.cpow_smul.mpr
      simpa only [sub_eq_add_neg] using hshift.1
    · rw [mellin_cpow_smul]
      simpa only [sub_eq_add_neg, show (2 : ℂ) * (s + -(1 / 2)) = 2 * s - 1 by ring]
        using hshift.2
  have hsecond := hasMellin_const_smul hshift'.1 (Real.sqrt y : ℂ)
  rw [hshift'.2] at hsecond
  have hsecond' : HasMellin
      (fun t ↦ (Real.sqrt (y / t) : ℂ) * ((evenKernel 0 (t * y) : ℂ) - 1)) s
      ((y : ℂ) ^ (1 - s) * (2 * completedRiemannZeta (2 * s - 1))) := by
    have hyc : (y : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hy.ne'
    have hv : (Real.sqrt y : ℂ) * (y : ℂ) ^ (-(s - 1 / 2)) = (y : ℂ) ^ (1 - s) := by
      rw [Real.sqrt_eq_rpow y, Complex.ofReal_cpow hy.le]
      norm_num only [Complex.ofReal_div, Complex.ofReal_one, Complex.ofReal_ofNat]
      rw [← Complex.cpow_add _ _ hyc]
      congr 1
      ring
    simp only [smul_eq_mul, ← mul_assoc, hv] at hsecond
    simp only [mul_assoc] at hsecond
    apply hasMellin_congr_on hsecond
    intro t ht
    dsimp only
    rw [complex_sqrt_div hy.le ht.le, mul_comm t y, mul_assoc]
  have hadd := hasMellin_add hfirst'.1 hsecond'.1
  rw [hfirst'.2, hsecond'.2] at hadd
  have hvalue : (y : ℂ) ^ s * (2 * completedRiemannZeta (2 * s)) +
      (y : ℂ) ^ (1 - s) * (2 * completedRiemannZeta (2 * s - 1)) =
      2 * ((y : ℂ) ^ s * completedRiemannZeta (2 * s) +
        (y : ℂ) ^ (1 - s) * completedRiemannZeta (2 * s - 1)) := by ring
  rw [hvalue] at hadd
  apply hasMellin_congr_on hadd
  intro t ht
  simp only [scalarThetaAverage, Complex.ofReal_add, Complex.ofReal_mul, Complex.ofReal_sub,
    Complex.ofReal_one]
  ring

end ConjectureD.Analytic
