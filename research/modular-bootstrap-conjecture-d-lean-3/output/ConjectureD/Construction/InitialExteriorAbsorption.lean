import ConjectureD.Construction.TailExteriorAbsorption

/-! Initial-cell output-energy losses are absorbed into the vacuum envelope
while the charge dependence stays polynomial. This preserves the order of
the later small-ratio choice. -/

noncomputable section
namespace ConjectureD.Construction

/-- The polynomial output growth can be separated from the polynomial charge
and cutoff cost without creating an exponential loss proportional to charge. -/
theorem initial_polynomial_le_sqrt_exp {a B e : ℝ}
    (ha : 0 ≤ a) (hB : 0 ≤ B) (he : 1 ≤ e) (p : ℕ) :
    (1 + a + B + e)^p ≤ 2^p * (1 + a + B)^p *
      Real.exp (2 * p * Real.sqrt e) := by
  have hbase : 1 + a + B + e ≤ (2 * (1 + a + B)) * e := by nlinarith
  have hroot : Real.sqrt e ≤ Real.exp (Real.sqrt e) := by
    linarith [Real.add_one_le_exp (Real.sqrt e)]
  have heexp : e ≤ Real.exp (2 * Real.sqrt e) := by
    have h := pow_le_pow_left₀ (Real.sqrt_nonneg e) hroot 2
    simpa only [Real.sq_sqrt (show 0 ≤ e by linarith), ← Real.exp_nat_mul,
      Nat.cast_ofNat] using h
  calc
    _ ≤ ((2 * (1 + a + B)) * e)^p := pow_le_pow_left₀ (by positivity) hbase p
    _ = 2^p * (1 + a + B)^p * e^p := by simp only [mul_pow]
    _ ≤ 2^p * (1 + a + B)^p * (Real.exp (2 * Real.sqrt e))^p :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by linarith) heexp p) (by positivity)
    _ = _ := by rw [← Real.exp_nat_mul]; congr 2; ring

/-- With a fixed strict square-root margin, all initial exterior energies share
the same estimate after division by the actual vacuum envelope. -/
theorem initial_exterior_polynomial_absorption {a B e C γ : ℝ} (p : ℕ)
    (ha : 0 ≤ a) (hB : 0 ≤ B) (hBe : B ≤ e) (he : 1 ≤ e)
    (hγ : 0 ≤ γ) (hγupper : γ ≤ 3) (hcharge : 2 * p ≤ Real.sqrt a) :
    (1 + a + B + e)^p *
      Real.exp (C * B + γ * Real.sqrt (a * B) + γ * Real.sqrt (a * e)) ≤
      2^p * (1 + a + B)^p * Real.exp (C * B) *
        Real.exp (7 * Real.sqrt (a * e)) := by
  have hroot : Real.sqrt (a * B) ≤ Real.sqrt (a * e) :=
    Real.sqrt_le_sqrt (mul_le_mul_of_nonneg_left hBe ha)
  have hcharge' := mul_le_mul_of_nonneg_right hcharge (Real.sqrt_nonneg e)
  have hγ' := mul_le_mul_of_nonneg_left hroot hγ
  have hγ'' := mul_le_mul_of_nonneg_right hγupper (Real.sqrt_nonneg (a * e))
  have hexp : 2 * p * Real.sqrt e +
      (C * B + γ * Real.sqrt (a * B) + γ * Real.sqrt (a * e)) ≤
        C * B + 7 * Real.sqrt (a * e) := by
    simp only [Real.sqrt_mul ha] at hγ' hγ'' ⊢
    nlinarith
  calc
    _ ≤ (2^p * (1 + a + B)^p * Real.exp (2 * p * Real.sqrt e)) *
        Real.exp (C * B + γ * Real.sqrt (a * B) + γ * Real.sqrt (a * e)) :=
      mul_le_mul_of_nonneg_right (initial_polynomial_le_sqrt_exp ha hB he p)
        (Real.exp_nonneg _)
    _ = (2^p * (1 + a + B)^p) * Real.exp (2 * p * Real.sqrt e +
        (C * B + γ * Real.sqrt (a * B) + γ * Real.sqrt (a * e))) := by
      simp only [Real.exp_add]; ring
    _ ≤ (2^p * (1 + a + B)^p) * Real.exp (C * B + 7 * Real.sqrt (a * e)) :=
      mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hexp) (by positivity)
    _ = _ := by simp only [Real.exp_add]; ring

end ConjectureD.Construction
