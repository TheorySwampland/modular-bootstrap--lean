import PositiveRecurrenceLimitScratch
import PositiveResolventContractionScratch

/-! An exact resolvent-factor specialization of the abstract positivity argument.
The operator A in this module is bounded and positive.  The recurrence and the
strong tail limit remain explicit mathematical hypotheses. -/

noncomputable section
namespace ConjectureD.Analytic.PositiveResolventRecurrenceScratch
open Filter
open scoped Topology
open PositiveRecurrenceLimitScratch PositiveResolventContractionScratch

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- Positive bounded-A resolvent factors discharge all factor hypotheses; the
actual recurrence and strong limit are still required. -/
theorem isPositive_of_resolvent_recurrence (A : H →L[ℂ] H) (hA : A.IsPositive)
    (r : ℕ → ℝ) (hr : ∀ n, 0 < r n) (T : ℕ → H →L[ℂ] H)
    (hrec : ∀ n, T n = resolventFactor A (r n) * T (n + 1))
    (htail : ∀ x, Tendsto (fun n => T n x) atTop (𝓝 x)) :
    (T 0).IsPositive := by
  apply isPositive_of_positive_contraction_recurrence T (fun n => resolventFactor A (r n))
  · exact fun n => resolventFactor_isPositive A hA (r n) (hr n)
  · intro i j _
    exact resolventFactor_commute A (r i) (r j)
  · exact fun n => resolventFactor_norm_le_one A hA (r n) (hr n)
  · exact hrec
  · exact htail

/-- The literal coefficient r_n=(s+n)(s+n-1), s>1, is positive and gives the
required positivity conclusion whenever this exact resolvent recurrence and
strong tail limit have been proved. -/
theorem isPositive_of_quadratic_resolvent_recurrence
    (A : H →L[ℂ] H) (hA : A.IsPositive) (s : ℝ) (hs : 1 < s)
    (T : ℕ → H →L[ℂ] H)
    (hrec : ∀ n, T n = resolventFactor A
      ((s + (n : ℝ)) * (s + (n : ℝ) - 1)) * T (n + 1))
    (htail : ∀ x, Tendsto (fun n => T n x) atTop (𝓝 x)) :
    (T 0).IsPositive := by
  apply isPositive_of_resolvent_recurrence A hA
    (fun n => (s + (n : ℝ)) * (s + (n : ℝ) - 1)) _ T hrec htail
  intro n
  have hn : 0 ≤ (n : ℝ) := Nat.cast_nonneg n
  exact mul_pos (by linarith) (by linarith)

end ConjectureD.Analytic.PositiveResolventRecurrenceScratch
