import ConjectureD.Construction.CanonicalTailParameter
import ConjectureD.Construction.InitialReferenceCell

/-! One proved threshold simultaneously supplies the actual reference initial
cells and the complete canonical tail schedule. -/

noncomputable section

open MeasureTheory Set Real
open ConjectureD.Analytic

namespace ConjectureD.Construction

/-- The actual initial-cell threshold and the actual unbounded tail threshold
can be met by the same natural scale. No cell or approximation existence
premise is retained. -/
theorem exists_canonical_initial_tail_threshold {R s : ℕ}
    (hR : 16 * markerReferenceRadius ≤ R)
    (hCN : markerReferenceNegativeExponent ≤ sqrt (R : ℝ)) (hs : 1 ≤ s) :
    ∃ n₀ : ℕ, markerReferenceBandThreshold ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n →
      canonicalTailParameterThreshold R s
        (by have := markerReferenceRadius_gt_three; omega) (by omega) ≤ n ∧
      ∀ (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ)),
      ∀ j : ℤ, |(j : ℝ)| ≤ ((markerReferenceRadius * n : ℕ) : ℝ) →
        ∃ cell : InitialReferenceCell j (max (n : ℝ) |(j : ℝ)|)
          ((R * n : ℕ) : ℝ) (R * s * n)
          (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) n ha hb j),
          cell.residual.variation.real univ ≤
            2 * markerReferenceCompactMassCoefficient ((R : ℝ) + 1) *
              (1 + ((R * s ^ 2 * n : ℕ) : ℝ)) ^ 9 *
              exp (markerReferenceCompactMassExponent ((R : ℝ) + 1) *
                ((R * s * n : ℕ) : ℝ)) := by
  obtain ⟨ni, hni, hi⟩ := exists_initial_reference_cell_with_bound hR hCN hs
  have hRpos : 0 < R := by have := markerReferenceRadius_gt_three; omega
  have hspos : 0 < s := by omega
  refine ⟨max ni (canonicalTailParameterThreshold R s hRpos hspos),
    hni.trans (le_max_left _ _), ?_⟩
  intro n hn
  exact ⟨(le_max_right _ _).trans hn, hi n ((le_max_left _ _).trans hn)⟩

end ConjectureD.Construction
