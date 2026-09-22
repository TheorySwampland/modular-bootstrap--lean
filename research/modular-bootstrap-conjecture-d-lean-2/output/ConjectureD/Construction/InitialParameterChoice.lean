import ConjectureD.Construction.InitialParameterReserve
import ConjectureD.Construction.InitialRepairBudget

/-!
# Ordered numerical choice for the initial construction

The integer radius is chosen first, then the integer ratio. Every fixed
polynomial prefactor and every desired moment reserve then admit a common
integer threshold. This proves nonemptiness of the numerical conditions;
only the actual density estimates remain hypotheses when applying them.
-/

open Real

namespace ConjectureD.Construction

/-- The ordered radius and ratio choices simultaneously make the signed
initial-cell reserve arbitrarily large and the total normalized initial
repair loss at most one eighth. A fixed row-count factor is included in the
arbitrary polynomial prefactor. -/
theorem exists_initialParameter_choice (R₀ : ℕ) {C_N Ck CU CB : ℝ}
    (hC_N : 0 ≤ C_N) (hCk : 0 ≤ Ck) (hCU : 0 ≤ CU) (hCB : 0 ≤ CB) :
    ∃ R : ℕ, 1 ≤ R ∧ 16 * R₀ ≤ R ∧ C_N ≤ sqrt (R : ℝ) ∧
      ∃ s : ℕ, 11 ≤ s ∧ 100 < R * s ^ 2 ∧ 2 ≤ initialRepairRatio s ∧
        ∀ c B A : ℝ, 0 < c → 0 ≤ B → 0 ≤ A → ∀ p q : ℕ, ∀ β : ℝ,
          ∃ n₀ : ℕ, 1 ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n →
            (A * (1 + (R : ℝ) * (s : ℝ) ^ 2 * n +
                (2 * ((R : ℝ) * n) + 4)) ^ q *
              exp (Ck * (R * s * n : ℕ) + CU * ((R : ℝ) * n) +
                CB * (2 * ((R : ℝ) * n) + 4)) /
                  (initialRepairRatio s) ^ (R * s * n) ≤ 1 / 8) ∧
            (∀ x₀ x₁ d N : ℝ,
              c * exp (4 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * ((R * n : ℕ) : ℝ))) ≤
                d * (x₁ - x₀) →
              N ≤ B * (1 + ((R * s ^ 2 * n : ℕ) : ℝ)) ^ p *
                exp (C_N * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * (n : ℝ))) →
              0 < initialCellMomentMargin x₀ x₁ d N (R * s * n) ∧
                β < initialCellVariationReserve x₀ x₁ d N (R * s * n)) := by
  obtain ⟨R, hR, hR₀, hRC⟩ := exists_initialParameter_radius R₀ C_N hC_N
  obtain ⟨s₀, hs₀, hschoice⟩ := exists_initialRepair_budget_ratio hCk hCU hCB
  let s : ℕ := max 11 s₀
  have hs11 : 11 ≤ s := le_max_left _ _
  have hs1 : 1 ≤ s := by omega
  obtain ⟨hρ, hbudget⟩ := hschoice s (le_max_right _ _)
  refine ⟨R, hR, hR₀, hRC, s, hs11,
    initialParameter_ratio_gt_hundred hR hs11, hρ, ?_⟩
  intro c B A hc hB hA p q β
  obtain ⟨n₁, hn₁⟩ := exists_initialParameter_variation_threshold R s hR hs1 hc hB hRC p β
  obtain ⟨n₂, hn₂pos, hn₂⟩ := hbudget R hR A hA q
  refine ⟨max n₁ n₂, hn₂pos.trans (le_max_right _ _), ?_⟩
  intro n hn
  exact ⟨hn₂ n ((le_max_right _ _).trans hn), hn₁ n ((le_max_left _ _).trans hn)⟩

end ConjectureD.Construction
