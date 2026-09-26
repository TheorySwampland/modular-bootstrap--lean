import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdSmoothTerm
import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdSmoothBound

/-!
# Uniform normal bounds for the actual scalar threshold mode families

The already proved coefficient bounds absorb all horizontal frequency powers.
They provide summable majorants for both the coefficient and its height
derivative, uniformly over all horizontal positions and heights above a
strictly positive floor.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex Set Filter
open scoped Real Topology

/-- A uniform majorant for the horizontally differentiated actual coefficient. -/
def eisensteinThresholdSmoothFMajorant (Y : ℝ) (p : ℕ) (j : ℤ) : ℝ :=
  4 * (2 * Real.pi)^p * (j.natAbs : ℝ)^(p + 1) *
    Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))

/-- A uniform majorant also including one actual height derivative. -/
def eisensteinThresholdSmoothGMajorant (Y : ℝ) (p : ℕ) (j : ℤ) : ℝ :=
  eisensteinThresholdDyMajorantConstant Y * (2 * Real.pi)^p * (j.natAbs : ℝ)^(p + 2) *
    Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))

theorem eisensteinThresholdSmoothFMajorant_nonneg (Y : ℝ) (p : ℕ) (j : ℤ) :
    0 ≤ eisensteinThresholdSmoothFMajorant Y p j := by
  unfold eisensteinThresholdSmoothFMajorant
  positivity

theorem eisensteinThresholdSmoothGMajorant_nonneg {Y : ℝ} (hY : 0 < Y) (p : ℕ) (j : ℤ) :
    0 ≤ eisensteinThresholdSmoothGMajorant Y p j := by
  have hC := (eisensteinThresholdDyMajorantConstant_pos hY).le
  unfold eisensteinThresholdSmoothGMajorant
  positivity

theorem summable_eisensteinThresholdSmoothFMajorant (p : ℕ) {Y : ℝ} (hY : 0 < Y) :
    Summable (eisensteinThresholdSmoothFMajorant Y p) := by
  have hA : 0 < 2 * Real.pi * Y := by positivity
  have h := (summable_natAbs_pow_mul_exp_neg (p + 1) hA).mul_left
    (4 * (2 * Real.pi)^p : ℝ)
  apply h.congr
  intro j
  simp only [eisensteinThresholdSmoothFMajorant, mul_assoc, neg_mul]

theorem summable_eisensteinThresholdSmoothGMajorant (p : ℕ) {Y : ℝ} (hY : 0 < Y) :
    Summable (eisensteinThresholdSmoothGMajorant Y p) := by
  have hA : 0 < 2 * Real.pi * Y := by positivity
  have h := (summable_natAbs_pow_mul_exp_neg (p + 2) hA).mul_left
    (eisensteinThresholdDyMajorantConstant Y * (2 * Real.pi)^p : ℝ)
  apply h.congr
  intro j
  simp only [eisensteinThresholdSmoothGMajorant, mul_assoc, neg_mul]

/-- The actual mode family is uniformly controlled on the whole positive-height region. -/
theorem norm_eisensteinThresholdSmoothF_le (p : ℕ) {Y : ℝ} (hY : 0 < Y)
    (j : ℤ) (z : ℝ × ℝ) (hz : Y ≤ z.2) :
    ‖eisensteinThresholdSmoothF p j z‖ ≤ eisensteinThresholdSmoothFMajorant Y p j := by
  rw [norm_eisensteinThresholdSmoothF]
  calc
    _ ≤ (2 * Real.pi * (j.natAbs : ℝ))^p *
        (4 * (j.natAbs : ℝ) * Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))) :=
      mul_le_mul_of_nonneg_left (norm_eisensteinThresholdCoefficient_le_of_le hY hz j)
        (by positivity)
    _ = _ := by
      simp only [eisensteinThresholdSmoothFMajorant, mul_pow, pow_succ]
      ring

/-- The actual height-derivative modes have the same uniform control with one extra power. -/
theorem norm_eisensteinThresholdSmoothG_le (p : ℕ) {Y : ℝ} (hY : 0 < Y)
    (j : ℤ) (z : ℝ × ℝ) (hz : Y ≤ z.2) :
    ‖eisensteinThresholdSmoothG p j z‖ ≤ eisensteinThresholdSmoothGMajorant Y p j := by
  rw [norm_eisensteinThresholdSmoothG]
  calc
    _ ≤ (2 * Real.pi * (j.natAbs : ℝ))^p *
        (eisensteinThresholdDyMajorantConstant Y * (j.natAbs : ℝ)^2 *
          Real.exp (-(2 * Real.pi * Y * (j.natAbs : ℝ)))) :=
      mul_le_mul_of_nonneg_left (norm_eisensteinThresholdDyCoefficient_le_of_le hY hz j)
        (by positivity)
    _ = _ := by
      simp only [eisensteinThresholdSmoothGMajorant, mul_pow, pow_add]
      ring

/-- A summable uniform normal bound for every horizontal-frequency order. -/
theorem eisensteinThresholdSmoothF_normal (p : ℕ) {Y : ℝ} (hY : 0 < Y) :
    ∃ u : ℤ → ℝ, Summable u ∧ ∀ (j : ℤ) (z : ℝ × ℝ),
      Y ≤ z.2 → ‖eisensteinThresholdSmoothF p j z‖ ≤ u j :=
  ⟨eisensteinThresholdSmoothFMajorant Y p, summable_eisensteinThresholdSmoothFMajorant p hY,
    norm_eisensteinThresholdSmoothF_le p hY⟩

/-- A summable uniform normal bound including the actual first height derivative. -/
theorem eisensteinThresholdSmoothG_normal (p : ℕ) {Y : ℝ} (hY : 0 < Y) :
    ∃ u : ℤ → ℝ, Summable u ∧ ∀ (j : ℤ) (z : ℝ × ℝ),
      Y ≤ z.2 → ‖eisensteinThresholdSmoothG p j z‖ ≤ u j :=
  ⟨eisensteinThresholdSmoothGMajorant Y p, summable_eisensteinThresholdSmoothGMajorant p hY,
    norm_eisensteinThresholdSmoothG_le p hY⟩

theorem summable_eisensteinThresholdSmoothF (p : ℕ) {z : ℝ × ℝ} (hz : 0 < z.2) :
    Summable (fun j : ℤ => eisensteinThresholdSmoothF p j z) :=
  (summable_eisensteinThresholdSmoothFMajorant p hz).of_norm_bounded
    (fun j => norm_eisensteinThresholdSmoothF_le p hz j z le_rfl)

theorem summable_eisensteinThresholdSmoothG (p : ℕ) {z : ℝ × ℝ} (hz : 0 < z.2) :
    Summable (fun j : ℤ => eisensteinThresholdSmoothG p j z) :=
  (summable_eisensteinThresholdSmoothGMajorant p hz).of_norm_bounded
    (fun j => norm_eisensteinThresholdSmoothG_le p hz j z le_rfl)

theorem summable_norm_eisensteinThresholdSmoothF (p : ℕ) {z : ℝ × ℝ} (hz : 0 < z.2) :
    Summable (fun j : ℤ => ‖eisensteinThresholdSmoothF p j z‖) :=
  (summable_eisensteinThresholdSmoothF p hz).norm

theorem summable_norm_eisensteinThresholdSmoothG (p : ℕ) {z : ℝ × ℝ} (hz : 0 < z.2) :
    Summable (fun j : ℤ => ‖eisensteinThresholdSmoothG p j z‖) :=
  (summable_eisensteinThresholdSmoothG p hz).norm

/-- The full joint differential of each `F` mode has a summable uniform operator-norm bound. -/
theorem eisensteinThresholdSmoothF_derivative_normal (p : ℕ) {Y : ℝ} (hY : 0 < Y) :
    ∃ u : ℤ → ℝ, Summable u ∧ ∀ (j : ℤ) (z : ℝ × ℝ), Y ≤ z.2 →
      ‖thresholdCoordinateDerivative (eisensteinThresholdSmoothF (p + 1) j z)
        (eisensteinThresholdSmoothG p j z)‖ ≤ u j := by
  refine ⟨fun j => eisensteinThresholdSmoothFMajorant Y (p + 1) j +
    eisensteinThresholdSmoothGMajorant Y p j,
    (summable_eisensteinThresholdSmoothFMajorant (p + 1) hY).add
      (summable_eisensteinThresholdSmoothGMajorant p hY), ?_⟩
  intro j z hz
  exact (norm_thresholdCoordinateDerivative_le _ _).trans
    (add_le_add (norm_eisensteinThresholdSmoothF_le (p + 1) hY j z hz)
      (norm_eisensteinThresholdSmoothG_le p hY j z hz))

/-- The Bessel mode equation also gives a summable uniform bound for each full `G` differential. -/
theorem eisensteinThresholdSmoothG_derivative_normal (p : ℕ) {Y : ℝ} (hY : 0 < Y) :
    ∃ u : ℤ → ℝ, Summable u ∧ ∀ (j : ℤ) (z : ℝ × ℝ), Y ≤ z.2 →
      ‖thresholdCoordinateDerivative (eisensteinThresholdSmoothG (p + 1) j z)
        (-eisensteinThresholdSmoothF (p + 2) j z -
          (1 / (4 * (z.2 : ℂ)^2)) * eisensteinThresholdSmoothF p j z)‖ ≤ u j := by
  refine ⟨fun j => eisensteinThresholdSmoothGMajorant Y (p + 1) j +
    (eisensteinThresholdSmoothFMajorant Y (p + 2) j +
      (1 / (4 * Y^2)) * eisensteinThresholdSmoothFMajorant Y p j),
    (summable_eisensteinThresholdSmoothGMajorant (p + 1) hY).add
      ((summable_eisensteinThresholdSmoothFMajorant (p + 2) hY).add
        ((summable_eisensteinThresholdSmoothFMajorant p hY).mul_left (1 / (4 * Y^2)))), ?_⟩
  intro j z hz
  have hy : 0 < z.2 := hY.trans_le hz
  have hpotential : ‖(1 / (4 * (z.2 : ℂ)^2))‖ ≤ 1 / (4 * Y^2) := by
    simp only [norm_div, norm_one, norm_mul, norm_ofNat, norm_pow,
      Complex.norm_real, Real.norm_of_nonneg hy.le]
    gcongr
  apply (norm_thresholdCoordinateDerivative_le _ _).trans
  apply add_le_add (norm_eisensteinThresholdSmoothG_le (p + 1) hY j z hz)
  calc
    _ ≤ ‖eisensteinThresholdSmoothF (p + 2) j z‖ +
        ‖(1 / (4 * (z.2 : ℂ)^2))‖ * ‖eisensteinThresholdSmoothF p j z‖ := by
      calc
        _ ≤ ‖-eisensteinThresholdSmoothF (p + 2) j z‖ +
            ‖(1 / (4 * (z.2 : ℂ)^2)) * eisensteinThresholdSmoothF p j z‖ := norm_sub_le _ _
        _ = _ := by rw [norm_neg, norm_mul]
    _ ≤ _ := add_le_add (norm_eisensteinThresholdSmoothF_le (p + 2) hY j z hz)
      (mul_le_mul hpotential (norm_eisensteinThresholdSmoothF_le p hY j z hz)
        (norm_nonneg _) (by positivity))


end ConjectureD.Analytic
