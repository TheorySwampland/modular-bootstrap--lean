import ConjectureD.Construction.CanonicalInitialRepairState
import ConjectureD.Construction.InitialRepairStateGeometry

/-! Upper front and node bounds for the actual canonical initial cells. -/

noncomputable section
namespace ConjectureD.Construction
open Analytic

@[simp] theorem zero_mem_initialReferenceRows (T : ℕ) : 0 ∈ initialReferenceRows T := by
  rw [mem_initialReferenceRows]
  simp

theorem initialReferenceRows_nonempty (T : ℕ) : (initialReferenceRows T).Nonempty :=
  ⟨0, zero_mem_initialReferenceRows T⟩

variable (R s n : ℕ)
  (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ))
  (cells : ∀ J : initialReferenceRows (markerReferenceRadius * n),
    InitialReferenceCell J (max (n : ℝ) |(J : ℝ)|) ((R * n : ℕ) : ℝ) (R * s * n)
      (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb J))

/-- The actual selected cell on the zero row forces the reference threshold
below the endpoint window, so this upper bound needs no numerical premise. -/
theorem canonicalInitialRepairState_front_le_max (j : ℤ) :
    (canonicalInitialRepairState R s n ha hb cells).front j ≤
      max (((R * n : ℕ) : ℝ) + 1) |(j : ℝ)| :=
  initialRepairState_front_le_max_of_nonempty
    (initialReferenceRows (markerReferenceRadius * n))
    ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb ((R * n : ℕ) : ℝ) (R * s * n) cells
    (initialReferenceRepairBand R n) (initialReferenceRepairBand_one R n)
    (fun J => (cells J).right_lt_initial_repairBand)
    (initialReferenceRows_nonempty (markerReferenceRadius * n)) j

/-- The canonical initial state satisfies the upper comparison at the actual
first scheduled layer `markerReferenceRadius * n`. -/
theorem canonicalInitialRepairState_front_le_layer_start (j : ℤ) :
    (canonicalInitialRepairState R s n ha hb cells).front j ≤
      max (((R * n : ℕ) : ℝ) + 1)
        (max (((markerReferenceRadius * n : ℕ) : ℝ) + 1) |(j : ℝ)|) :=
  (canonicalInitialRepairState_front_le_max R s n ha hb cells j).trans
    (max_le_max le_rfl (le_max_right _ _))

/-- Every retained initial unit-node occurrence lies in the common endpoint
window, including repeated node occurrences. -/
theorem canonicalInitialRepairState_node_energy_le (p : ℝ × ℤ)
    (hp : p ∈ (canonicalInitialRepairState R s n ha hb cells).nodes) :
    p.1 ≤ ((R * n : ℕ) : ℝ) + 1 :=
  initialRepairState_node_energy_le
    (initialReferenceRows (markerReferenceRadius * n))
    ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb ((R * n : ℕ) : ℝ) (R * s * n) cells
    (initialReferenceRepairBand R n) (initialReferenceRepairBand_one R n)
    (fun J => (cells J).right_lt_initial_repairBand) p hp

end ConjectureD.Construction
