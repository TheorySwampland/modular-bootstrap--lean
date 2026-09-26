import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Module

/-!
# Inverting a pencil after splitting an eigenspace

The algebraic formula uses only a projection, its scalar eigenvalue and
invertibility on the complementary block. No spectral or analytic assertion
is assumed by this calculation.
-/

noncomputable section

namespace ConjectureD.Analytic

variable {A : Type*} [Ring A] [Algebra ℂ A]

private theorem projection_scalar_mul_inverse (P : A) (hP : P * P = P)
    (d : ℂ) (hd : d ≠ 0) :
    (d • P + (1 - P)) * (d⁻¹ • P + (1 - P)) = 1 := by
  have hPQ : P * (1 - P) = 0 := by rw [mul_sub, mul_one, hP, sub_self]
  have hQP : (1 - P) * P = 0 := by rw [sub_mul, one_mul, hP, sub_self]
  have hQQ : (1 - P) * (1 - P) = 1 - P := by noncomm_ring [hP]
  rw [add_mul, mul_add, mul_add, smul_mul_assoc, mul_smul_comm,
    hP, smul_smul, mul_inv_cancel₀ hd, one_smul, smul_mul_assoc,
    hPQ, smul_zero, mul_smul_comm, hQP, smul_zero, hQQ]
  noncomm_ring

private theorem projection_deflated_inverse_products (R P : A) (a μ : ℂ)
    (hP : P * P = P) (hRP : R * P = μ • P) (hPR : P * R = μ • P)
    (hB : IsUnit (1 - a • (R * (1 - P)))) (hd : 1 - a * μ ≠ 0) :
    let S := (1 - a * μ)⁻¹ • P + Ring.inverse (1 - a • (R * (1 - P))) * (1 - P)
    (1 - a • R) * S = 1 ∧ S * (1 - a • R) = 1 := by
  let B := 1 - a • (R * (1 - P))
  let d := 1 - a * μ
  let E := d • P + (1 - P)
  let F := d⁻¹ • P + (1 - P)
  have hBP : B * P = P := by
    dsimp [B]
    rw [sub_mul, one_mul, smul_mul_assoc, mul_assoc, sub_mul, one_mul, hP,
      sub_self, mul_zero, smul_zero, sub_zero]
  have hPB : P * B = P := by
    dsimp [B]
    rw [mul_sub, mul_one, mul_smul_comm, ← mul_assoc, hPR, smul_mul_assoc,
      mul_sub, mul_one, hP, sub_self, smul_zero, smul_zero, sub_zero]
  have hBiP : Ring.inverse B * P = P := by
    calc
      Ring.inverse B * P = Ring.inverse B * (B * P) := by rw [hBP]
      _ = P := Ring.inverse_mul_cancel_left B P hB
  have hPBi : P * Ring.inverse B = P := by
    calc
      P * Ring.inverse B = (P * B) * Ring.inverse B := by rw [hPB]
      _ = P := Ring.mul_inverse_cancel_right B P hB
  have hBE : B * E = 1 - a • R := by
    dsimp [E]
    rw [mul_add, mul_smul_comm, hBP]
    dsimp [B, d]
    rw [sub_mul, one_mul, smul_mul_assoc, mul_assoc,
      show (1 - P) * (1 - P) = 1 - P by noncomm_ring [hP],
      mul_sub, mul_one, hRP]
    module
  have hEF : E * F = 1 := projection_scalar_mul_inverse P hP d hd
  have hFE : F * E = 1 := by
    have h := projection_scalar_mul_inverse P hP d⁻¹ (inv_ne_zero hd)
    simpa only [inv_inv] using h
  have hF : F * Ring.inverse B =
      d⁻¹ • P + Ring.inverse B * (1 - P) := by
    dsimp [F]
    rw [add_mul, smul_mul_assoc, hPBi, sub_mul, one_mul, mul_sub, mul_one, hBiP, hPBi]
  change (1 - a • R) * (d⁻¹ • P + Ring.inverse B * (1 - P)) = 1 ∧
    (d⁻¹ • P + Ring.inverse B * (1 - P)) * (1 - a • R) = 1
  rw [← hF, ← hBE]
  constructor
  · calc
      (B * E) * (F * Ring.inverse B) = B * (E * F) * Ring.inverse B := by simp only [mul_assoc]
      _ = 1 := by rw [hEF, mul_one, Ring.mul_inverse_cancel B hB]
  · calc
      (F * Ring.inverse B) * (B * E) = F * (Ring.inverse B * B) * E := by simp only [mul_assoc]
      _ = 1 := by rw [Ring.inverse_mul_cancel B hB, mul_one, hFE]

/-- Invertibility of the full pencil from the complementary pencil and the
nonzero scalar eigenvalue factor. -/
theorem isUnit_one_sub_smul_of_projection_deflation (R P : A) (a μ : ℂ)
    (hP : P * P = P) (hRP : R * P = μ • P) (hPR : P * R = μ • P)
    (hB : IsUnit (1 - a • (R * (1 - P)))) (hd : 1 - a * μ ≠ 0) :
    IsUnit (1 - a • R) := by
  exact isUnit_iff_exists.mpr ⟨_, projection_deflated_inverse_products R P a μ hP hRP hPR hB hd⟩

/-- Exact inverse formula separating the scalar eigenspace block from the
deflated complementary pencil. -/
theorem inverse_one_sub_smul_eq_projection_add_deflated (R P : A) (a μ : ℂ)
    (hP : P * P = P) (hRP : R * P = μ • P) (hPR : P * R = μ • P)
    (hB : IsUnit (1 - a • (R * (1 - P)))) (hd : 1 - a * μ ≠ 0) :
    Ring.inverse (1 - a • R) =
      (1 - a * μ)⁻¹ • P + Ring.inverse (1 - a • (R * (1 - P))) * (1 - P) := by
  have hu := isUnit_one_sub_smul_of_projection_deflation R P a μ hP hRP hPR hB hd
  have h := (projection_deflated_inverse_products R P a μ hP hRP hPR hB hd).1
  calc
    Ring.inverse (1 - a • R) = Ring.inverse (1 - a • R) * 1 := (mul_one _).symm
    _ = Ring.inverse (1 - a • R) * ((1 - a • R) *
        ((1 - a * μ)⁻¹ • P + Ring.inverse (1 - a • (R * (1 - P))) * (1 - P))) := by rw [h]
    _ = _ := Ring.inverse_mul_cancel_left _ _ hu

end ConjectureD.Analytic
