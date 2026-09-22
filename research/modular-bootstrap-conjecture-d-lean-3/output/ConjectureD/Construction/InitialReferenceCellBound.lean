import ConjectureD.Construction.InitialReferenceCellGeometry
import ConjectureD.Construction.MarkerReferenceDensityBound

/-! The actual canonical density obeys the initial upper-window lower bound. -/

noncomputable section

open Set Real
open ConjectureD.Analytic

namespace ConjectureD.Construction

/-- The canonical reference has the required pointwise lower bound on the
whole common upper initial-cell window. -/
theorem canonicalMarkerReferenceDensity_initialWindow_lower
    {R s n : ℕ} (hR : 16 * markerReferenceRadius ≤ R) (hs : 1 ≤ s)
    (hn : markerReferenceBandThreshold ≤ n)
    (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ))
    (j : ℤ) (hj : |(j : ℝ)| ≤ ((markerReferenceRadius * n : ℕ) : ℝ)) :
    ∀ E ∈ Icc (((R * n : ℕ) : ℝ) / 4) (((R * n : ℕ) : ℝ) + 1),
      (π ^ 4 / 625) * (E ^ 2 - (j : ℝ) ^ 2) *
        exp (8 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)) ≤
      canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb j E := by
  intro E hE
  have hn1 : 1 ≤ n := by exact_mod_cast hb
  obtain ⟨hthreshold, hedge, _, hba⟩ := initialReferenceCell_window_geometry
    markerReferenceRadius R s n j markerReferenceRadius_gt_three hR hn1 hs hj hE.1
  apply canonicalMarkerReferenceDensity_lower _ _ ha hb E j (by exact_mod_cast hn) hba
  · simpa only [Nat.cast_mul] using hthreshold
  · exact hedge

end ConjectureD.Construction
