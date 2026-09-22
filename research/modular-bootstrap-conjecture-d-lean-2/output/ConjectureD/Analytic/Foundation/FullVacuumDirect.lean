import ConjectureD.Character
import ConjectureD.Analytic.Foundation.FullVacuumFourier

/-!
# The direct vacuum and the prescribed character

The four signed direct seeds are exactly the numerator of the single vacuum
character, including its two null subtractions and their common descendant.
-/

noncomputable section

namespace ConjectureD.Analytic

open scoped UpperHalfPlane

/-- The four signed direct terms in the vacuum completion, before induced output. -/
def vacuumDirectRow (a y x : ℝ) : ℂ :=
  (Real.sqrt y : ℂ) * Complex.exp (-2 * (Real.pi : ℂ) * (-a) * (y : ℂ)) -
    (Real.sqrt y : ℂ) * Complex.exp (-2 * (Real.pi : ℂ) * (1 - a) * (y : ℂ)) *
      cuspFourierMode 1 x -
    (Real.sqrt y : ℂ) * Complex.exp (-2 * (Real.pi : ℂ) * (1 - a) * (y : ℂ)) *
      cuspFourierMode (-1) x +
    (Real.sqrt y : ℂ) * Complex.exp (-2 * (Real.pi : ℂ) * (2 - a) * (y : ℂ))

/-- The prescribed direct vacuum is periodic in the horizontal coordinate. -/
theorem vacuumDirectRow_add_int (a y x : ℝ) (k : ℤ) :
    vacuumDirectRow a y (x + (k : ℝ)) = vacuumDirectRow a y x := by
  simp only [vacuumDirectRow, cuspFourierMode_add_int]

/-- Every direct vacuum row is continuous. -/
theorem continuous_vacuumDirectRow (a y : ℝ) : Continuous (vacuumDirectRow a y) := by
  exact (((continuous_const.sub
    (continuous_const.mul (contDiff_cuspFourierMode 1).continuous)).sub
    (continuous_const.mul (contDiff_cuspFourierMode (-1)).continuous)).add continuous_const)

/-- The actual direct seeds have precisely the prescribed single-vacuum
character numerator and no additional vacuum multiplicity. -/
theorem vacuumDirectRow_eq_vacuumNumerator (c : ℝ) (τ : ℍ) :
    vacuumDirectRow (ConjectureD.shift c) τ.im τ.re =
      (Real.sqrt τ.im : ℂ) * ConjectureD.vacuumNumerator c τ := by
  let a : ℝ := ConjectureD.shift c
  let A : ℂ := Complex.exp (-2 * (Real.pi : ℂ) * (-a) * (τ.im : ℂ))
  let P : ℂ := Complex.exp (-2 * (Real.pi : ℂ) * (1 - a) * (τ.im : ℂ))
  let Q : ℂ := Complex.exp (-2 * (Real.pi : ℂ) * (2 - a) * (τ.im : ℂ))
  have hq : ConjectureD.qPower 1 τ =
      Complex.exp (-2 * (Real.pi : ℂ) * (τ.im : ℂ)) * cuspFourierMode 1 τ.re := by
    unfold ConjectureD.qPower cuspFourierMode
    rw [← Complex.exp_add]
    congr 1
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im]
  have hqs : star (ConjectureD.qPower 1 τ) =
      Complex.exp (-2 * (Real.pi : ℂ) * (τ.im : ℂ)) * cuspFourierMode (-1) τ.re := by
    unfold ConjectureD.qPower cuspFourierMode
    rw [Complex.star_def, ← Complex.exp_conj, ← Complex.exp_add]
    congr 1
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im]
  have hn : (‖1 - ConjectureD.qPower 1 τ‖ : ℂ) ^ 2 =
      (1 - ConjectureD.qPower 1 τ) * (1 - star (ConjectureD.qPower 1 τ)) := by
    simpa only [Complex.star_def, map_sub, map_one] using
      (Complex.mul_conj' (1 - ConjectureD.qPower 1 τ)).symm
  have hA : (Real.exp (2 * Real.pi * τ.im * ConjectureD.shift c) : ℂ) = A := by
    rw [Complex.ofReal_exp]
    congr 1
    dsimp [a]
    push_cast
    ring
  have hAP : A * Complex.exp (-2 * (Real.pi : ℂ) * (τ.im : ℂ)) = P := by
    dsimp [A, P]
    rw [← Complex.exp_add]
    congr 1
    ring
  have hp : A * ConjectureD.qPower 1 τ = P * cuspFourierMode 1 τ.re := by
    rw [hq, ← mul_assoc, hAP]
  have hm : A * star (ConjectureD.qPower 1 τ) = P * cuspFourierMode (-1) τ.re := by
    rw [hqs, ← mul_assoc, hAP]
  have hqprod : A * (ConjectureD.qPower 1 τ * star (ConjectureD.qPower 1 τ)) = Q := by
    rw [ConjectureD.qPower_mul_star]
    dsimp [A, Q]
    rw [← Complex.exp_add]
    congr 1
    push_cast
    ring
  calc
    _ = (Real.sqrt τ.im : ℂ) *
        (A - A * ConjectureD.qPower 1 τ - A * star (ConjectureD.qPower 1 τ) +
          A * (ConjectureD.qPower 1 τ * star (ConjectureD.qPower 1 τ))) := by
      rw [hp, hm, hqprod]
      change vacuumDirectRow a τ.im τ.re = _
      dsimp [vacuumDirectRow, A, P, Q]
      ring
    _ = _ := by
      rw [ConjectureD.vacuumNumerator, hA, hn]
      ring

end ConjectureD.Analytic
