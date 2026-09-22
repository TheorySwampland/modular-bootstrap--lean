import ConjectureD.Construction.CanonicalPermanentSpectrumData
import ConjectureD.Construction.CanonicalTailRecurrence

/-! Identification with the fixed canonical state recursion. The permanent
atom list and the finite state's node field use exactly the same initial
cells, valid branches, guards, and emitted occurrences. -/

noncomputable section
namespace ConjectureD.Construction
open Analytic

/-- The named canonical recurrence has the literal scheduled node prefix. -/
theorem canonicalTailState_nodes (R s n : ℕ) (initial : FiniteRepairState) (k : ℕ) :
    (canonicalTailState R s n initial k).nodes =
      scheduledNodePrefix (markerReferenceRadius * n) FiniteRepairState.front
        (canonicalTailScheduledUpdate markerReferenceRadius R canonicalTailMomentMultiplier s n)
        (canonicalTailScheduledNode markerReferenceRadius R canonicalTailMomentMultiplier s n)
        initial initial.nodes k :=
  canonicalTailScheduledLayerState_nodes markerReferenceRadius R canonicalTailMomentMultiplier
    s n (markerReferenceRadius * n) initial k

variable (R s n : ℕ)
  (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ))
  (cells : ∀ J : initialReferenceRows (markerReferenceRadius * n),
    InitialReferenceCell J (max (n : ℝ) |(J : ℝ)|) ((R * n : ℕ) : ℝ) (R * s * n)
      (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb J))

/-- The same canonical finite state supplies the exact permanent atom list
needed by the ordinary finite-prefix Fourier reconstruction. -/
theorem canonicalPermanentSpectrumData_permanentAtomList_eq_state (k : ℕ) :
    (canonicalPermanentSpectrumData R s n ha hb cells).permanentAtomList
      (markerReferenceRadius * n + k) =
      ((n : ℝ), 0) ::
        (canonicalTailState R s n (canonicalInitialRepairState R s n ha hb cells) k).nodes :=
  canonicalPermanentSpectrumData_permanentAtomList R s n ha hb cells k

end ConjectureD.Construction
