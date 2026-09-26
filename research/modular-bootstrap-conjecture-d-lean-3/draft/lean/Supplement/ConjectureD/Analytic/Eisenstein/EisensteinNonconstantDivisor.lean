import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierTheta
import Mathlib.NumberTheory.Divisors

/-!
# The finite divisor formula for a nonconstant theta coefficient

At a nonzero integer frequency the rectangular Gaussian is supported on the
finite set of integer factor pairs. The ordinary Fourier coefficient therefore
equals an actual finite sum, with both signs of each natural divisor retained.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex MeasureTheory
open scoped Real

/-- The finite integer factor pairs contributing to a nonzero Fourier frequency.
At zero this finset is empty; its Fourier interpretation requires `j ≠ 0`. -/
def nonconstantFactorPairs (j : ℤ) : Finset (ℤ × ℤ) := j.divisorsAntidiag

@[simp] theorem mem_nonconstantFactorPairs {j : ℤ} (hj : j ≠ 0) {p : ℤ × ℤ} :
    p ∈ nonconstantFactorPairs j ↔ p.1 * p.2 = j := by
  simp [nonconstantFactorPairs, hj]

theorem nonconstantFactorPairs_factors_ne_zero {j : ℤ} {p : ℤ × ℤ}
    (hp : p ∈ nonconstantFactorPairs j) : p.1 ≠ 0 ∧ p.2 ≠ 0 := by
  have h := Int.mem_divisorsAntidiag.mp hp
  exact mul_ne_zero_iff.mp (h.1.trans_ne h.2)

/-- Each positive divisor contributes exactly two simultaneous sign choices. -/
theorem card_nonconstantFactorPairs (j : ℤ) :
    (nonconstantFactorPairs j).card = 2 * j.natAbs.divisors.card := by
  have hnat (n : ℕ) : n.divisorsAntidiagonal.card = n.divisors.card := by
    rw [← Nat.map_div_right_divisors, Finset.card_map]
  cases j <;> simp only [nonconstantFactorPairs, Int.divisorsAntidiag,
    Finset.card_disjUnion, Finset.card_map, hnat, Int.natAbs_negSucc, two_mul]
  rfl

theorem finite_nonconstant_factor_pairs {j : ℤ} (hj : j ≠ 0) :
    Set.Finite {p : ℤ × ℤ | p.1 * p.2 = j} := by
  have heq : {p : ℤ × ℤ | p.1 * p.2 = j} = (nonconstantFactorPairs j : Set (ℤ × ℤ)) := by
    ext p
    exact (mem_nonconstantFactorPairs hj).symm
  rw [heq]
  exact (nonconstantFactorPairs j).finite_toSet

/-- Finite support removes any convergence precondition from this conversion. -/
theorem tsum_frequency_eq_sum_factor_pairs {j : ℤ} (hj : j ≠ 0)
    (f : ℤ × ℤ → ℂ) :
    (∑' p : ℤ × ℤ, if p.1 * p.2 = j then f p else 0) =
      ∑ p ∈ nonconstantFactorPairs j, f p := by
  rw [tsum_eq_sum (s := nonconstantFactorPairs j)]
  · apply Finset.sum_congr rfl
    intro p hp
    simp [(mem_nonconstantFactorPairs hj).mp hp]
  · intro p hp
    simp [show p.1 * p.2 ≠ j from fun h => hp ((mem_nonconstantFactorPairs hj).mpr h)]


@[simp] theorem rectangularGaussianWeight_neg_fst (a b : ℝ) (m n : ℤ) :
    rectangularGaussianWeight a b (-m, n) = rectangularGaussianWeight a b (m, n) := by
  simp [rectangularGaussianWeight]

@[simp] theorem rectangularGaussianWeight_neg_snd (a b : ℝ) (m n : ℤ) :
    rectangularGaussianWeight a b (m, -n) = rectangularGaussianWeight a b (m, n) := by
  simp [rectangularGaussianWeight]

/-- Opposite sign choices have the same Gaussian weight, leaving twice the natural divisor sum. -/
theorem sum_factor_pairs_rectangularGaussianWeight (a b : ℝ) (j : ℤ) :
    (∑ p ∈ nonconstantFactorPairs j, (rectangularGaussianWeight a b p : ℂ)) =
      2 * ∑ d ∈ j.natAbs.divisors,
        (rectangularGaussianWeight a b ((d : ℤ), ((j.natAbs / d : ℕ) : ℤ)) : ℂ) := by
  have hnat (n : ℕ) :
      (∑ p ∈ n.divisorsAntidiagonal,
        (rectangularGaussianWeight a b ((p.1 : ℤ), (p.2 : ℤ)) : ℂ)) =
      ∑ d ∈ n.divisors,
        (rectangularGaussianWeight a b ((d : ℤ), ((n / d : ℕ) : ℤ)) : ℂ) := by
    rw [← Nat.map_div_right_divisors, Finset.sum_map]
    rfl
  cases j with
  | ofNat n =>
    simp only [nonconstantFactorPairs, Int.divisorsAntidiag,
      Finset.sum_disjUnion, Finset.sum_map]
    change (∑ p ∈ n.divisorsAntidiagonal,
      (rectangularGaussianWeight a b ((p.1 : ℤ), (p.2 : ℤ)) : ℂ)) +
      (∑ p ∈ n.divisorsAntidiagonal,
        (rectangularGaussianWeight a b (-(p.1 : ℤ), -(p.2 : ℤ)) : ℂ)) = _
    simp only [rectangularGaussianWeight_neg_fst, rectangularGaussianWeight_neg_snd]
    rw [hnat, ← two_mul]
    rfl
  | negSucc n =>
    simp only [nonconstantFactorPairs, Int.divisorsAntidiag,
      Finset.sum_disjUnion, Finset.sum_map]
    change (∑ p ∈ (n + 1).divisorsAntidiagonal,
      (rectangularGaussianWeight a b ((p.1 : ℤ), -(p.2 : ℤ)) : ℂ)) +
      (∑ p ∈ (n + 1).divisorsAntidiagonal,
        (rectangularGaussianWeight a b (-(p.1 : ℤ), (p.2 : ℤ)) : ℂ)) = _
    simp only [rectangularGaussianWeight_neg_fst, rectangularGaussianWeight_neg_snd]
    rw [hnat, ← two_mul]
    rfl

/-- Exact finite divisor-pair formula for the actual nonconstant theta coefficient. -/
theorem latticeTheta_horizontal_fourier_finite {y t : ℝ} (hy : 0 < y) (ht : 0 < t)
    {j : ℤ} (hj : j ≠ 0) :
    (∫ x in (0 : ℝ)..1, (latticeTheta (horizontalPoint x hy) t : ℂ) *
      horizontalFourierPhase j x) =
      ((1 / Real.sqrt (t / y) : ℝ) : ℂ) *
        ∑ p ∈ nonconstantFactorPairs j,
          (rectangularGaussianWeight (t * y) (y / t) p : ℂ) := by
  rw [latticeTheta_horizontal_fourier hy ht j, tsum_frequency_eq_sum_factor_pairs hj]


/-- The nonconstant coefficient as twice a sum over positive natural divisors. -/
theorem latticeTheta_horizontal_fourier_divisors {y t : ℝ} (hy : 0 < y) (ht : 0 < t)
    {j : ℤ} (hj : j ≠ 0) :
    (∫ x in (0 : ℝ)..1, (latticeTheta (horizontalPoint x hy) t : ℂ) *
      horizontalFourierPhase j x) =
      ((1 / Real.sqrt (t / y) : ℝ) : ℂ) *
        (2 * ∑ d ∈ j.natAbs.divisors,
          (rectangularGaussianWeight (t * y) (y / t)
            ((d : ℤ), ((j.natAbs / d : ℕ) : ℤ)) : ℂ)) := by
  rw [latticeTheta_horizontal_fourier_finite hy ht hj,
    sum_factor_pairs_rectangularGaussianWeight]

end ConjectureD.Analytic
