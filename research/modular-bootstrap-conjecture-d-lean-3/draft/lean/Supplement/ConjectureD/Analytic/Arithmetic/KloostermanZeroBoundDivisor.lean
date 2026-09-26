import ConjectureD.Analytic.Arithmetic.KloostermanZeroContinuation
import Mathlib.Data.Nat.Sqrt

/-!
# Divisor bounds for the zero-frequency threshold derivative

These bounds apply to the derivative of the actual continued zero-frequency
Kloosterman series at one half. The scalar frequency is accounted for separately;
no continuation or bound for two nonzero frequencies is assumed.
-/

noncomputable section

namespace ConjectureD.Analytic

/-- The exact norm of the continued arithmetic threshold derivative. -/
theorem norm_deriv_zeroFrequencyKloostermanContinuation_half (j : ℤ) :
    ‖deriv (zeroFrequencyKloostermanContinuation j) (1 / 2)‖ =
      if j = 0 then 1 else 2 * (j.natAbs.divisors.card : ℝ) := by
  rw [(zeroFrequencyKloostermanContinuation_hasDerivAt_half j).deriv]
  by_cases hj : j = 0 <;> simp [hj]

/-- For a nonzero signed frequency, the actual derivative has a linear bound. -/
theorem norm_deriv_zeroFrequencyKloostermanContinuation_half_le_of_ne_zero
    (j : ℤ) (hj : j ≠ 0) :
    ‖deriv (zeroFrequencyKloostermanContinuation j) (1 / 2)‖ ≤ 2 * (j.natAbs : ℝ) := by
  rw [norm_deriv_zeroFrequencyKloostermanContinuation_half, ite_eq_right hj]
  gcongr
  exact_mod_cast Nat.card_divisors_le_self j.natAbs

/-- Pairing complementary divisors bounds their number by twice the integer square root. -/
theorem card_divisors_le_two_nat_sqrt (n : ℕ) :
    n.divisors.card ≤ 2 * n.sqrt := by
  have hpoint (d : ℕ) (hd : d ∈ n.divisors) :
      1 ≤ (if d ≤ n.sqrt then 1 else 0) + (if n / d ≤ n.sqrt then 1 else 0) := by
    have hmul : n = d * (n / d) := (Nat.mul_div_cancel' (Nat.dvd_of_mem_divisors hd)).symm
    rcases Nat.le_sqrt_of_eq_mul hmul with h | h <;> simp [h]
  have hlow : (n.divisors.filter (fun d => d ≤ n.sqrt)).card ≤ n.sqrt := by
    calc
      _ ≤ (Finset.Icc 1 n.sqrt).card := by
        apply Finset.card_le_card
        intro d hd
        rcases Finset.mem_filter.mp hd with ⟨hd, hds⟩
        exact Finset.mem_Icc.mpr ⟨Nat.pos_of_mem_divisors hd, hds⟩
      _ = _ := by simp
  calc
    _ = ∑ d ∈ n.divisors, (1 : ℕ) := by simp
    _ ≤ ∑ d ∈ n.divisors,
        ((if d ≤ n.sqrt then 1 else 0) + (if n / d ≤ n.sqrt then 1 else 0)) :=
      Finset.sum_le_sum hpoint
    _ = 2 * (n.divisors.filter (fun d => d ≤ n.sqrt)).card := by
      rw [Finset.sum_add_distrib, Nat.sum_div_divisors n (fun d => if d ≤ n.sqrt then 1 else 0)]
      simp [two_mul]
    _ ≤ 2 * n.sqrt := Nat.mul_le_mul_left 2 hlow

/-- A square-root estimate for the actual derivative at every nonzero frequency. -/
theorem norm_deriv_zeroFrequencyKloostermanContinuation_half_le_nat_sqrt
    (j : ℤ) (hj : j ≠ 0) :
    ‖deriv (zeroFrequencyKloostermanContinuation j) (1 / 2)‖ ≤
      4 * (j.natAbs.sqrt : ℝ) := by
  rw [norm_deriv_zeroFrequencyKloostermanContinuation_half, ite_eq_right hj]
  have h : (j.natAbs.divisors.card : ℝ) ≤ 2 * (j.natAbs.sqrt : ℝ) := by
    exact_mod_cast card_divisors_le_two_nat_sqrt j.natAbs
  linarith

/-- The integer-square-root bound also gives the familiar real-square-root estimate. -/
theorem card_divisors_le_two_sqrt (n : ℕ) :
    (n.divisors.card : ℝ) ≤ 2 * Real.sqrt n := by
  have hsqrt : (n.sqrt : ℝ) ≤ Real.sqrt n := by
    apply (Real.le_sqrt (by positivity) (by positivity)).mpr
    exact_mod_cast (show n.sqrt ^ 2 ≤ n by simpa only [pow_two] using Nat.sqrt_le n)
  have hcard : (n.divisors.card : ℝ) ≤ 2 * (n.sqrt : ℝ) := by
    exact_mod_cast card_divisors_le_two_nat_sqrt n
  linarith

/-- The actual nonzero-frequency threshold derivative has square-root growth. -/
theorem norm_deriv_zeroFrequencyKloostermanContinuation_half_le_sqrt
    (j : ℤ) (hj : j ≠ 0) :
    ‖deriv (zeroFrequencyKloostermanContinuation j) (1 / 2)‖ ≤
      4 * Real.sqrt j.natAbs := by
  rw [norm_deriv_zeroFrequencyKloostermanContinuation_half, ite_eq_right hj]
  have h := card_divisors_le_two_sqrt j.natAbs
  linarith

/-- Square-root growth with the scalar contribution retained. -/
theorem norm_deriv_zeroFrequencyKloostermanContinuation_half_le_one_add_sqrt (j : ℤ) :
    ‖deriv (zeroFrequencyKloostermanContinuation j) (1 / 2)‖ ≤
      1 + 4 * Real.sqrt j.natAbs := by
  by_cases hj : j = 0
  · rw [norm_deriv_zeroFrequencyKloostermanContinuation_half]
    simp [hj]
  · have h := norm_deriv_zeroFrequencyKloostermanContinuation_half_le_sqrt j hj
    linarith

/-- A bound that retains the scalar contribution explicitly. -/
theorem norm_deriv_zeroFrequencyKloostermanContinuation_half_le_indicator (j : ℤ) :
    ‖deriv (zeroFrequencyKloostermanContinuation j) (1 / 2)‖ ≤
      (if j = 0 then 1 else 0) + 2 * (j.natAbs : ℝ) := by
  by_cases hj : j = 0
  · rw [norm_deriv_zeroFrequencyKloostermanContinuation_half]
    simp [hj]
  · simpa [hj] using norm_deriv_zeroFrequencyKloostermanContinuation_half_le_of_ne_zero j hj

/-- A single bound valid for every signed frequency, including zero. -/
theorem norm_deriv_zeroFrequencyKloostermanContinuation_half_le (j : ℤ) :
    ‖deriv (zeroFrequencyKloostermanContinuation j) (1 / 2)‖ ≤
      1 + 2 * (j.natAbs : ℝ) := by
  apply (norm_deriv_zeroFrequencyKloostermanContinuation_half_le_indicator j).trans
  split_ifs <;> linarith

/-- A finite set of frequencies incurs at most one scalar contribution. -/
theorem sum_norm_deriv_zeroFrequencyKloostermanContinuation_half_le
    (S : Finset ℤ) :
    (∑ j ∈ S, ‖deriv (zeroFrequencyKloostermanContinuation j) (1 / 2)‖) ≤
      (if (0 : ℤ) ∈ S then 1 else 0) + 2 * ∑ j ∈ S, (j.natAbs : ℝ) := by
  classical
  calc
    _ ≤ ∑ j ∈ S, ((if j = 0 then (1 : ℝ) else 0) + 2 * (j.natAbs : ℝ)) :=
      Finset.sum_le_sum fun j _ =>
        norm_deriv_zeroFrequencyKloostermanContinuation_half_le_indicator j
    _ = _ := by simp [Finset.sum_add_distrib, ← Finset.mul_sum]

/-- The norm of a finite superposition of actual threshold derivatives obeys the
same explicit arithmetic estimate. -/
theorem norm_sum_deriv_zeroFrequencyKloostermanContinuation_half_le
    (S : Finset ℤ) :
    ‖∑ j ∈ S, deriv (zeroFrequencyKloostermanContinuation j) (1 / 2)‖ ≤
      (if (0 : ℤ) ∈ S then 1 else 0) + 2 * ∑ j ∈ S, (j.natAbs : ℝ) :=
  (norm_sum_le _ _).trans (sum_norm_deriv_zeroFrequencyKloostermanContinuation_half_le S)

end ConjectureD.Analytic
