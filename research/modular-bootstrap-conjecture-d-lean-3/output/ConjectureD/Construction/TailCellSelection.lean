import ConjectureD.Construction.TailCellExistence

/-! Deterministic choices from the proved scheduled tail-cell existence theorem. -/

noncomputable section
open Set MeasureTheory Real
open ConjectureD.Analytic

namespace ConjectureD.Construction

variable {R₀ R K s : ℕ}
    (hR₀ : 0 < R₀) (hR : 0 < R) (hK : 0 < K) (hs : 0 < s)

/-- A fixed natural threshold supplied by the actual uniform tail-cell theorem. -/
def scheduledTailCellThreshold : ℕ :=
  Classical.choose (exists_threshold_scheduled_tailCell hR₀ hR hK hs)

/-- Above the selected threshold, every admissible scheduled cell has actual
unit nodes, positive moment degree, and the proved variation budgets. -/
theorem scheduledTailCellThreshold_spec :
    ∀ n ≥ scheduledTailCellThreshold hR₀ hR hK hs, ∀ m : ℕ, R₀ * n ≤ m →
      ∀ L : ℝ, (m : ℝ) ≤ L → L < (m : ℝ) + 1 →
      ∀ j : ℤ, |(j : ℝ)| ≤ L →
      ∀ q : ℝ → ℝ, IntegrableOn q (Ioo L (L + 1)) (referenceMeasure j) →
      (∀ E ∈ Icc L (L + 1),
        |q E - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
          exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E))) →
      1 ≤ tailMomentDegree K (R * s ^ 2 * n) m ∧
      ∃ cell : TailCell j L (tailMomentDegree K (R * s ^ 2 * n) m) q,
        cell.residual.variation.real univ ≤
          12 * exp (4 * π * (((R * s ^ 2 * n : ℕ) : ℝ) + L)) ∧
        log (2 + cell.residual.variation.real univ) ≤
          (4 * π + 14) * (((R * s ^ 2 * n : ℕ) : ℝ) + L) :=
  Classical.choose_spec (exists_threshold_scheduled_tailCell hR₀ hR hK hs)

variable {n m : ℕ} {L : ℝ} {j : ℤ} {q : ℝ → ℝ}
    (hn : scheduledTailCellThreshold hR₀ hR hK hs ≤ n)
    (hm : R₀ * n ≤ m) (hL : (m : ℝ) ≤ L) (hLt : L < (m : ℝ) + 1)
    (hj : |(j : ℝ)| ≤ L)
    (hq : IntegrableOn q (Ioo L (L + 1)) (referenceMeasure j))
    (herror : ∀ E ∈ Icc L (L + 1),
      |q E - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
        exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)))

/-- The deterministic cell is selected from the established physical theorem,
including its endpoint, literal unit nodes, density, and vanishing moments. -/
def selectedScheduledTailCell : TailCell j L (tailMomentDegree K (R * s ^ 2 * n) m) q :=
  Classical.choose
    ((scheduledTailCellThreshold_spec hR₀ hR hK hs n hn m hm L hL hLt j hj q hq herror).2)

/-- Both ordinary variation bounds hold for the same selected physical cell. -/
theorem selectedScheduledTailCell_spec :
    (selectedScheduledTailCell hR₀ hR hK hs hn hm hL hLt hj hq herror).residual.variation.real
        univ ≤ 12 * exp (4 * π * (((R * s ^ 2 * n : ℕ) : ℝ) + L)) ∧
      log (2 +
        (selectedScheduledTailCell hR₀ hR hK hs hn hm hL hLt hj hq herror).residual.variation.real
          univ) ≤ (4 * π + 14) * (((R * s ^ 2 * n : ℕ) : ℝ) + L) :=
  Classical.choose_spec
    ((scheduledTailCellThreshold_spec hR₀ hR hK hs n hn m hm L hL hLt j hj q hq herror).2)

/-- The chosen cell satisfies the actual exponential total-variation budget. -/
theorem selectedScheduledTailCell_variation_le :
    (selectedScheduledTailCell hR₀ hR hK hs hn hm hL hLt hj hq herror).residual.variation.real
        univ ≤ 12 * exp (4 * π * (((R * s ^ 2 * n : ℕ) : ℝ) + L)) :=
  (selectedScheduledTailCell_spec hR₀ hR hK hs hn hm hL hLt hj hq herror).1

/-- The chosen cell satisfies the actual logarithmic repair budget. -/
theorem selectedScheduledTailCell_log_variation_le :
    log (2 +
      (selectedScheduledTailCell hR₀ hR hK hs hn hm hL hLt hj hq herror).residual.variation.real
        univ) ≤ (4 * π + 14) * (((R * s ^ 2 * n : ℕ) : ℝ) + L) :=
  (selectedScheduledTailCell_spec hR₀ hR hK hs hn hm hL hLt hj hq herror).2

end ConjectureD.Construction
