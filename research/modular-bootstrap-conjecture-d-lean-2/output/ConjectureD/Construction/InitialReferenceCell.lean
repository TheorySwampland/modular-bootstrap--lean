import ConjectureD.Construction.InitialReferenceCellGrowth
import ConjectureD.Construction.InitialReferenceCellBound
import ConjectureD.Construction.InitialReferenceCellMass

/-!
# Actual initial cells of the canonical marker reference

The ordinary canonical density has no assumed positivity, mass, quadrature,
or reserve property here. Its proved exterior and negative-mass bounds feed
the numerical initial-cell theorem. One threshold supplies every initial
spin row with its genuine integer-mass endpoint and literal unit nodes.
-/

noncomputable section

open Set MeasureTheory Real
open ConjectureD.Analytic

namespace ConjectureD.Construction

/-- For any admissible integer radius and ratio, one proved band threshold
supplies actual initial cells in every row up to the reference threshold.
No generic density or moment-existence premise remains. -/
theorem exists_initial_reference_cell {R s : ℕ}
    (hR : 16 * markerReferenceRadius ≤ R)
    (hC_N : markerReferenceNegativeExponent ≤ sqrt (R : ℝ)) (hs : 1 ≤ s) :
    ∃ n₀ : ℕ, markerReferenceBandThreshold ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n →
      ∀ (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ)),
      ∀ j : ℤ, |(j : ℝ)| ≤ ((markerReferenceRadius * n : ℕ) : ℝ) →
        Nonempty (InitialReferenceCell j (max (n : ℝ) |(j : ℝ)|)
          ((R * n : ℕ) : ℝ) (R * s * n)
          (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb j)) := by
  obtain ⟨n₁, _, hn₁⟩ := exists_initialReferenceCell_threshold_of_bounds
    markerReferenceRadius_gt_three hR hs (show 0 < π ^ 4 / 625 by positivity)
    markerReferenceNegativeCoefficient_pos.le hC_N 9
  refine ⟨max n₁ markerReferenceBandThreshold, le_max_right _ _, ?_⟩
  intro n hn ha hb j hj
  have hnreference : markerReferenceBandThreshold ≤ n := (le_max_right _ _).trans hn
  have hR1 : 1 ≤ R := by have := markerReferenceRadius_gt_three; omega
  have hba : (n : ℝ) ≤ ((R * s ^ 2 * n : ℕ) : ℝ) := by
    exact_mod_cast (Nat.le_mul_of_pos_left n hR1).trans (initialParameter_U_le_a R n hs)
  have hj' : |(j : ℝ)| ≤ (markerReferenceRadius : ℝ) * (n : ℝ) := by
    simpa only [Nat.cast_mul] using hj
  apply hn₁ n ((le_max_left _ _).trans hn) j hj
    (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb j)
  · exact IntegrableOn.mono_set
      (canonicalMarkerReferenceDensity_integrable _ _ (((R * n : ℕ) : ℝ) + 1) ha hb j)
      (Ioo_subset_Ioo (le_max_right _ _) le_rfl)
  · exact (setIntegral_le_integral
      (canonicalMarkerReferenceDensity_negativePart_integrable _ _ ha hb j
        (by exact_mod_cast hnreference) hba hj')
      (Filter.Eventually.of_forall (fun E => le_max_right _ _))).trans
      (canonicalMarkerReferenceDensity_negativeMass_le _ _ ha hb j
        (by exact_mod_cast hnreference) hba hj')
  · exact canonicalMarkerReferenceDensity_initialWindow_lower hR hs hnreference ha hb j hj

/-- The actual initial cells also have the signed ordinary variation bound
needed by their finite collection of local repairs. -/
theorem exists_initial_reference_cell_with_bound {R s : ℕ}
    (hR : 16 * markerReferenceRadius ≤ R)
    (hC_N : markerReferenceNegativeExponent ≤ sqrt (R : ℝ)) (hs : 1 ≤ s) :
    ∃ n₀ : ℕ, markerReferenceBandThreshold ≤ n₀ ∧ ∀ n : ℕ, n₀ ≤ n →
      ∀ (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ)),
      ∀ j : ℤ, |(j : ℝ)| ≤ ((markerReferenceRadius * n : ℕ) : ℝ) →
        ∃ cell : InitialReferenceCell j (max (n : ℝ) |(j : ℝ)|)
          ((R * n : ℕ) : ℝ) (R * s * n)
          (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb j),
          cell.residual.variation.real univ ≤
            2 * markerReferenceCompactMassCoefficient ((R : ℝ) + 1) *
              (1 + ((R * s ^ 2 * n : ℕ) : ℝ)) ^ 9 *
              exp (markerReferenceCompactMassExponent ((R : ℝ) + 1) *
                ((R * s * n : ℕ) : ℝ)) := by
  obtain ⟨n₀, hn₀, hcell⟩ := exists_initial_reference_cell hR hC_N hs
  have hR1 : 1 ≤ R := by have := markerReferenceRadius_gt_three; omega
  refine ⟨n₀, hn₀, ?_⟩
  intro n hn ha hb j hj
  obtain ⟨cell⟩ := hcell n hn ha hb j hj
  exact ⟨cell, InitialReferenceCell.variation_le_canonical_parameter R s n hR1 hs ha hb j cell⟩

/-- The radius conditions in the actual initial-cell theorem are inhabited.
The ratio remains free for the later approximation-budget choice. -/
theorem exists_initial_reference_cell_radius :
    ∃ R : ℕ, 1 ≤ R ∧ 16 * markerReferenceRadius ≤ R ∧
      markerReferenceNegativeExponent ≤ sqrt (R : ℝ) ∧
      ∀ s : ℕ, 1 ≤ s → ∃ n₀ : ℕ, markerReferenceBandThreshold ≤ n₀ ∧
        ∀ n : ℕ, n₀ ≤ n →
          ∀ (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ)),
          ∀ j : ℤ, |(j : ℝ)| ≤ ((markerReferenceRadius * n : ℕ) : ℝ) →
            Nonempty (InitialReferenceCell j (max (n : ℝ) |(j : ℝ)|)
              ((R * n : ℕ) : ℝ) (R * s * n)
              (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ)
                (n : ℝ) ha hb j)) := by
  obtain ⟨R, hR1, hR, hCN⟩ := exists_initialParameter_radius markerReferenceRadius
    markerReferenceNegativeExponent markerReferenceNegativeExponent_pos.le
  exact ⟨R, hR1, hR, hCN, fun _ hs => exists_initial_reference_cell hR hCN hs⟩

end ConjectureD.Construction
