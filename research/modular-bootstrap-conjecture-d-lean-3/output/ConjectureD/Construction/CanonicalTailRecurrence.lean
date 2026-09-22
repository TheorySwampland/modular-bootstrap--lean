import ConjectureD.Construction.CanonicalTailStep
import ConjectureD.Construction.LayerSchedulePrefixBudget
import ConjectureD.Construction.LayerSlotChronology

/-! The deterministic actual repair sequence, with its literal finite partial
slot execution. All repairs, densities and node lists are those of the actual
canonical cell construction. -/

noncomputable section
namespace ConjectureD.Construction

/-- The actual one-cell update at an absolute layer and row. -/
def canonicalTailUpdate (R s n : ℕ) (m : ℕ) (J : ℤ)
    (state : FiniteRepairState) : FiniteRepairState :=
  canonicalTailRawStep markerReferenceRadius R canonicalTailMomentMultiplier s n state m J

/-- State after the first `k` complete deterministic layers. -/
def canonicalTailState (R s n : ℕ) (initial : FiniteRepairState) (k : ℕ) :
    FiniteRepairState :=
  scheduledLayerState (markerReferenceRadius * n) FiniteRepairState.front
    (canonicalTailUpdate R s n) initial k

/-- State after the first `r` slots of the next deterministic layer. -/
def canonicalTailPartialState (R s n : ℕ) (initial : FiniteRepairState) (k r : ℕ) :
    FiniteRepairState :=
  ((layerSlots (markerReferenceRadius * n + k)).take r).foldl
    (fun state J => executeSlot (markerReferenceRadius * n + k)
      FiniteRepairState.front (canonicalTailUpdate R s n (markerReferenceRadius * n + k))
      J state) (canonicalTailState R s n initial k)

@[simp] theorem canonicalTailState_zero (R s n : ℕ) (initial : FiniteRepairState) :
    canonicalTailState R s n initial 0 = initial := rfl

@[simp] theorem canonicalTailPartialState_zero (R s n : ℕ)
    (initial : FiniteRepairState) (k : ℕ) :
    canonicalTailPartialState R s n initial k 0 = canonicalTailState R s n initial k := by
  simp [canonicalTailPartialState]

theorem canonicalTailState_succ (R s n : ℕ) (initial : FiniteRepairState) (k : ℕ) :
    canonicalTailState R s n initial (k + 1) =
      executeLayer (markerReferenceRadius * n + k) FiniteRepairState.front
        (canonicalTailUpdate R s n (markerReferenceRadius * n + k))
        (canonicalTailState R s n initial k) := rfl

theorem canonicalTailPartialState_eq_fold (R s n : ℕ)
    (initial : FiniteRepairState) (k r : ℕ) :
    canonicalTailPartialState R s n initial k r =
      (scheduledPartialSlotPrefix (markerReferenceRadius * n) k r).foldl
        (fun state p => executeSlot p.1 FiniteRepairState.front
          (canonicalTailUpdate R s n p.1) p.2 state) initial :=
  (scheduledPartialSlotPrefix_fold _ _ _ _ _ _).symm

theorem canonicalTailUpdate_front_mono (R s n m : ℕ) (J : ℤ)
    (state : FiniteRepairState) (j : ℤ) :
    state.front j ≤ (canonicalTailUpdate R s n m J state).front j :=
  canonicalTailRawStep_front_mono _ _ _ _ _ _ _ _ _

theorem canonicalTailUpdate_thermalIntegrable (R s n m : ℕ) (J : ℤ)
    (state : FiniteRepairState) (hi : state.ThermalIntegrable) :
    (canonicalTailUpdate R s n m J state).ThermalIntegrable :=
  canonicalTailRawStep_thermalIntegrable _ _ _ _ _ _ _ _ hi

theorem canonicalTailState_front_monotone (R s n : ℕ) (initial : FiniteRepairState)
    (j : ℤ) : Monotone (fun k => (canonicalTailState R s n initial k).front j) :=
  scheduledLayerState_front_monotone_of_update _ _ _ initial
    (canonicalTailUpdate_front_mono R s n) j

end ConjectureD.Construction
