import Supplement.ConjectureD.Analytic.Arithmetic.KloostermanZeroBoundDivisor

/-!
# Uniform arithmetic bounds for the actual zero-frequency continuation

The divisor formula and the simple reciprocal-zeta zero give one neighborhood
of the spectral threshold which works simultaneously for every signed Fourier
frequency. No two-nonzero-frequency continuation is assumed.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex Filter Set
open scoped Topology

/-- In the closed physical half-plane every positive divisor power has norm at most one. -/
theorem norm_zeroFrequencyDivisorPower_le_one {d : ℕ} (hd : 0 < d)
    {s : ℂ} (hs : 1 / 2 ≤ s.re) :
    ‖(d : ℂ) ^ (1 - 2 * s)‖ ≤ 1 := by
  have h := Complex.norm_natCast_cpow_le_norm_natCast_cpow_of_pos hd
    (w := 1 - 2 * s) (z := 0) (by simp; linarith)
  simpa using h

/-- A uniform divisor-count bound, valid for all imaginary spectral parameters. -/
theorem norm_zeroFrequencyDivisorFactor_le (j : ℤ) {s : ℂ} (hs : 1 / 2 ≤ s.re) :
    ‖zeroFrequencyDivisorFactor j s‖ ≤ (j.natAbs.divisors.card : ℝ) := by
  unfold zeroFrequencyDivisorFactor
  calc
    _ ≤ ∑ d ∈ j.natAbs.divisors, ‖(d : ℂ) ^ (1 - 2 * s)‖ := norm_sum_le _ _
    _ ≤ ∑ _d ∈ j.natAbs.divisors, (1 : ℝ) :=
      Finset.sum_le_sum (fun d hd => norm_zeroFrequencyDivisorPower_le_one
        (Nat.pos_of_mem_divisors hd) hs)
    _ = _ := by simp

/-- The actual nonzero-frequency channel is uniformly controlled by its divisor count. -/
theorem norm_zeroFrequencyKloostermanContinuation_le (j : ℤ) (hj : j ≠ 0)
    {s : ℂ} (hs : 1 / 2 ≤ s.re) :
    ‖zeroFrequencyKloostermanContinuation j s‖ ≤
      (j.natAbs.divisors.card : ℝ) * ‖ordinaryZetaReciprocal (2 * s)‖ := by
  rw [zeroFrequencyKloostermanContinuation, ite_eq_right hj, norm_mul]
  exact mul_le_mul_of_nonneg_right (norm_zeroFrequencyDivisorFactor_le j hs) (norm_nonneg _)

/-- The genuinely normalized reciprocal has a linear zero, with one fixed local constant. -/
theorem eventually_norm_ordinaryZetaReciprocal_two_mul_le :
    ∀ᶠ s : ℂ in 𝓝 (1 / 2),
      ‖ordinaryZetaReciprocal (2 * s)‖ ≤ 3 * ‖s - 1 / 2‖ := by
  have hlim : Tendsto
      (fun s : ℂ => ordinaryZetaReciprocal (2 * s) / (s - 1 / 2))
      (𝓝[≠] (1 / 2)) (𝓝 (2 : ℂ)) := by
    convert ordinaryZetaReciprocal_two_mul_hasDerivAt_half.tendsto_slope using 1
    ext s
    rw [slope_def_field]
    norm_num
  have hb : ∀ᶠ s : ℂ in 𝓝[≠] (1 / 2),
      ‖ordinaryZetaReciprocal (2 * s) / (s - 1 / 2)‖ < 3 :=
    hlim.norm.eventually (Iio_mem_nhds (by norm_num : ‖(2 : ℂ)‖ < 3))
  filter_upwards [eventually_nhdsWithin_iff.mp hb] with s hs
  by_cases heq : s = 1 / 2
  · subst s
    norm_num
  · have hnorm : 0 < ‖s - 1 / 2‖ := norm_pos_iff.mpr (sub_ne_zero.mpr heq)
    have h := hs heq
    rw [norm_div] at h
    exact ((div_lt_iff₀ hnorm).mp h).le

/-- The actual scalar zero-zero channel also has a controlled simple threshold zero. -/
theorem eventually_norm_zeroFrequencyKloostermanContinuation_zero_le :
    ∀ᶠ s : ℂ in 𝓝 (1 / 2),
      ‖zeroFrequencyKloostermanContinuation 0 s‖ ≤ 2 * ‖s - 1 / 2‖ := by
  have hlim : Tendsto
      (fun s : ℂ => zeroFrequencyKloostermanContinuation 0 s / (s - 1 / 2))
      (𝓝[≠] (1 / 2)) (𝓝 (-1 : ℂ)) := by
    simpa only [ite_true] using zeroFrequencyKloostermanContinuation_div_tendsto_half 0
  have hb : ∀ᶠ s : ℂ in 𝓝[≠] (1 / 2),
      ‖zeroFrequencyKloostermanContinuation 0 s / (s - 1 / 2)‖ < 2 := by
    exact hlim.norm.eventually (Iio_mem_nhds (by norm_num : ‖(-1 : ℂ)‖ < 2))
  filter_upwards [eventually_nhdsWithin_iff.mp hb] with s hs
  by_cases heq : s = 1 / 2
  · subst s
    rw [zeroFrequencyKloostermanContinuation_half]
    simp
  · have hnorm : 0 < ‖s - 1 / 2‖ := norm_pos_iff.mpr (sub_ne_zero.mpr heq)
    have h := hs heq
    rw [norm_div] at h
    exact ((div_lt_iff₀ hnorm).mp h).le

/-- The divisor weight keeps the scalar channel separate from the empty divisors of zero. -/
def zeroFrequencyDivisorWeight (j : ℤ) : ℝ :=
  if j = 0 then 1 else (j.natAbs.divisors.card : ℝ)

theorem zeroFrequencyDivisorWeight_nonneg (j : ℤ) : 0 ≤ zeroFrequencyDivisorWeight j := by
  unfold zeroFrequencyDivisorWeight
  split_ifs <;> positivity

/-- A single spectral neighborhood controls every signed frequency simultaneously. -/
theorem eventually_norm_zeroFrequencyKloostermanContinuation_le :
    ∀ᶠ s : ℂ in 𝓝 (1 / 2), 1 / 2 ≤ s.re → ∀ j : ℤ,
      ‖zeroFrequencyKloostermanContinuation j s‖ ≤
        3 * zeroFrequencyDivisorWeight j * ‖s - 1 / 2‖ := by
  filter_upwards [eventually_norm_ordinaryZetaReciprocal_two_mul_le,
    eventually_norm_zeroFrequencyKloostermanContinuation_zero_le] with s hs hs0
  intro hsr j
  by_cases hj : j = 0
  · subst j
    simpa [zeroFrequencyDivisorWeight] using hs0.trans
      (mul_le_mul_of_nonneg_right (by norm_num : (2 : ℝ) ≤ 3) (norm_nonneg _))
  · calc
      _ ≤ (j.natAbs.divisors.card : ℝ) * ‖ordinaryZetaReciprocal (2 * s)‖ :=
        norm_zeroFrequencyKloostermanContinuation_le j hj hsr
      _ ≤ (j.natAbs.divisors.card : ℝ) * (3 * ‖s - 1 / 2‖) :=
        mul_le_mul_of_nonneg_left hs (Nat.cast_nonneg _)
      _ = _ := by simp only [zeroFrequencyDivisorWeight, ite_eq_right hj]; ring

/-- The radius is independent of the signed Fourier frequency. -/
theorem exists_zeroFrequencyKloostermanContinuation_uniform_radius :
    ∃ δ : ℝ, 0 < δ ∧ ∀ s : ℂ, ‖s - 1 / 2‖ < δ → 1 / 2 ≤ s.re → ∀ j : ℤ,
      ‖zeroFrequencyKloostermanContinuation j s‖ ≤
        3 * zeroFrequencyDivisorWeight j * ‖s - 1 / 2‖ := by
  obtain ⟨δ, hδ, h⟩ := Metric.eventually_nhds_iff.mp
    eventually_norm_zeroFrequencyKloostermanContinuation_le
  exact ⟨δ, hδ, fun s hs => h (by simpa [dist_eq_norm] using hs)⟩

/-- The normalized quotient is uniformly bounded in the same neighborhood, including its
totalized value zero at the center; its punctured limit is supplied separately. -/
theorem exists_zeroFrequencyKloostermanContinuation_div_uniform_radius :
    ∃ δ : ℝ, 0 < δ ∧ ∀ s : ℂ, ‖s - 1 / 2‖ < δ → 1 / 2 ≤ s.re → ∀ j : ℤ,
      ‖zeroFrequencyKloostermanContinuation j s / (s - 1 / 2)‖ ≤
        3 * zeroFrequencyDivisorWeight j := by
  obtain ⟨δ, hδ, h⟩ := exists_zeroFrequencyKloostermanContinuation_uniform_radius
  refine ⟨δ, hδ, fun s hs hsr j => ?_⟩
  by_cases heq : s = 1 / 2
  · subst s
    simp only [sub_self, div_zero, norm_zero]
    exact mul_nonneg (by norm_num) (zeroFrequencyDivisorWeight_nonneg j)
  · rw [norm_div]
    exact (div_le_iff₀ (norm_pos_iff.mpr (sub_ne_zero.mpr heq))).mpr (h s hs hsr j)

/-- The same uniform arithmetic control applies to every finite signed spin superposition. -/
theorem exists_zeroFrequencyKloostermanContinuation_finite_sum_uniform_radius :
    ∃ δ : ℝ, 0 < δ ∧ ∀ s : ℂ, ‖s - 1 / 2‖ < δ → 1 / 2 ≤ s.re →
      ∀ (S : Finset ℤ) (a : ℤ → ℂ),
      ‖∑ j ∈ S, a j * zeroFrequencyKloostermanContinuation j s‖ ≤
        3 * (∑ j ∈ S, ‖a j‖ * zeroFrequencyDivisorWeight j) * ‖s - 1 / 2‖ := by
  obtain ⟨δ, hδ, h⟩ := exists_zeroFrequencyKloostermanContinuation_uniform_radius
  refine ⟨δ, hδ, fun s hs hsr S a => ?_⟩
  calc
    _ ≤ ∑ j ∈ S, ‖a j * zeroFrequencyKloostermanContinuation j s‖ := norm_sum_le _ _
    _ ≤ ∑ j ∈ S, ‖a j‖ * (3 * zeroFrequencyDivisorWeight j * ‖s - 1 / 2‖) := by
      apply Finset.sum_le_sum
      intro j _
      rw [norm_mul]
      exact mul_le_mul_of_nonneg_left (h s hs hsr j) (norm_nonneg _)
    _ = _ := by
      simp only [Finset.sum_mul, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      ring

/-- Complementary divisor pairing gives square-root frequency growth in one common neighborhood. -/
theorem exists_zeroFrequencyKloostermanContinuation_sqrt_uniform_radius :
    ∃ δ : ℝ, 0 < δ ∧ ∀ s : ℂ, ‖s - 1 / 2‖ < δ → 1 / 2 ≤ s.re →
      ∀ j : ℤ, j ≠ 0 →
      ‖zeroFrequencyKloostermanContinuation j s‖ ≤
        6 * Real.sqrt j.natAbs * ‖s - 1 / 2‖ := by
  obtain ⟨δ, hδ, h⟩ := exists_zeroFrequencyKloostermanContinuation_uniform_radius
  refine ⟨δ, hδ, fun s hs hsr j hj => ?_⟩
  have hbound := h s hs hsr j
  simp only [zeroFrequencyDivisorWeight, ite_eq_right hj] at hbound
  have hcard := card_divisors_le_two_sqrt j.natAbs
  calc
    _ ≤ 3 * (j.natAbs.divisors.card : ℝ) * ‖s - 1 / 2‖ := hbound
    _ ≤ (3 * (2 * Real.sqrt j.natAbs)) * ‖s - 1 / 2‖ :=
      mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left hcard (by norm_num)) (norm_nonneg _)
    _ = _ := by ring

end ConjectureD.Analytic
