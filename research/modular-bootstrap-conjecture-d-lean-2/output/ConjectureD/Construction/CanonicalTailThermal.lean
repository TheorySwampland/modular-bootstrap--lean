import ConjectureD.Construction.CanonicalTailCellThermal
import ConjectureD.Construction.ThermalCellLayer

/-! Thermal convergence of the literal canonical tail schedule. Every
emitted slot uses its actual selected cell; skipped and invalid slots emit
the empty list. Disjoint-cell summability therefore proves convergence of
the full actual layer lists, without a separate thermal summability premise.
-/

noncomputable section

open Set MeasureTheory Real

namespace ConjectureD.Construction

/-- The literal canonical node emission in the schedule's argument order. -/
def canonicalTailScheduledNode (R₀ R K s n : ℕ) :
    ℕ → ℤ → FiniteRepairState → List (ℝ × ℤ) :=
  fun m J state => canonicalTailRawNodeList R₀ R K s n state m J

variable (R₀ R K s n : ℕ) (initial : FiniteRepairState)

/-- The scheduled guard and the validity guard agree whenever a nonempty
canonical emission is possible. The pre-state is the literal executed prefix. -/
theorem canonicalTailScheduledSlotNodeList_eq_raw
    (p : LayerSlotIndex (R₀ * n)) :
    scheduledSlotNodeList (R₀ * n) FiniteRepairState.front
      (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNode R₀ R K s n)
        initial p =
      canonicalTailRawNodeList R₀ R K s n
        (canonicalTailSlotPreState R₀ R K s n initial p) p.layer p.row := by
  change guardedSlotNodes p.layer FiniteRepairState.front
    (fun J state => canonicalTailRawNodeList R₀ R K s n state p.layer J) p.row
      (canonicalTailSlotPreState R₀ R K s n initial p) = _
  unfold guardedSlotNodes
  split_ifs with hskip
  · symm
    apply canonicalTailRawNodeList_invalid
    intro hv
    exact (not_le.mpr hv.front_upper) hskip
  · rfl

theorem canonicalTailScheduledSlotNodeList_inactive
    (p : LayerSlotIndex (R₀ * n))
    (hp : ¬CanonicalTailStepValid R₀ R K s n
      (canonicalTailSlotPreState R₀ R K s n initial p) p.layer p.row) :
    scheduledSlotNodeList (R₀ * n) FiniteRepairState.front
      (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNode R₀ R K s n)
        initial p = [] := by
  rw [canonicalTailScheduledSlotNodeList_eq_raw]
  exact canonicalTailRawNodeList_invalid hp

/-- The actual slot list counts exactly the selected cell's unit atoms,
including all repeated coordinates and both possible cell endpoints. -/
theorem canonicalTailScheduledSlotNodeList_thermal_active
    (p : CanonicalTailActiveSlot R₀ R K s n initial) (t : ℝ) :
    nodeListThermal t (scheduledSlotNodeList (R₀ * n) FiniteRepairState.front
      (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNode R₀ R K s n)
        initial p) =
      ∫ E, exp (-t * E) ∂(canonicalTailActiveCell R₀ R K s n initial p).nodeMeasure := by
  rw [canonicalTailScheduledSlotNodeList_eq_raw, canonicalTailRawNodeList_valid p.property]
  simp only [nodeListThermal, List.map_ofFn, List.sum_ofFn, Function.comp_apply]
  symm
  exact (canonicalTailActiveCell R₀ R K s n initial p).integral_nodeMeasure _

/-- All actual canonical slot emissions have a convergent thermal sum.
Only the fixed numerical physical range is required; invalid states emit no nodes. -/
theorem summable_canonicalTailSlotNode_thermal
    (ha : (100 : ℝ) ≤ ((R * s ^ 2 * n : ℕ) : ℝ))
    (hT : (1 : ℝ) ≤ ((R₀ * n : ℕ) : ℝ)) {t : ℝ} (ht : 0 < t) :
    Summable (fun p : LayerSlotIndex (R₀ * n) =>
      nodeListThermal t (scheduledSlotNodeList (R₀ * n) FiniteRepairState.front
        (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNode R₀ R K s n)
          initial p)) := by
  apply summable_nodeListThermal_of_active
    (fun p : LayerSlotIndex (R₀ * n) => CanonicalTailStepValid R₀ R K s n
      (canonicalTailSlotPreState R₀ R K s n initial p) p.layer p.row)
    _ t (canonicalTailScheduledSlotNodeList_inactive R₀ R K s n initial)
  exact (summable_canonicalTailActiveCell_nodeMass R₀ R K s n initial
    (by exact_mod_cast ha) (by exact_mod_cast hT) ht).congr
    (fun p => (canonicalTailScheduledSlotNodeList_thermal_active R₀ R K s n initial p t).symm)

/-- The literal emitted layer lists, in their original order and with all
multiplicities, have a finite total thermal sum at every positive temperature. -/
theorem summable_canonicalTailLayerBlock_thermal
    (ha : (100 : ℝ) ≤ ((R * s ^ 2 * n : ℕ) : ℝ))
    (hT : (1 : ℝ) ≤ ((R₀ * n : ℕ) : ℝ)) {t : ℝ} (ht : 0 < t) :
    Summable (fun m => nodeListThermal t
      (scheduledLayerBlock (R₀ * n) FiniteRepairState.front
        (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNode R₀ R K s n)
          initial m)) :=
  summable_scheduledLayerBlock_thermal _ _ _ _ _ t
    (summable_canonicalTailSlotNode_thermal R₀ R K s n initial ha hT ht)

/-- Zero padding before the first actual layer preserves thermal convergence,
as required by the permanent spectrum's absolute layer indexing. -/
theorem summable_canonicalTailAbsoluteLayerBlock_thermal
    (ha : (100 : ℝ) ≤ ((R * s ^ 2 * n : ℕ) : ℝ))
    (hT : (1 : ℝ) ≤ ((R₀ * n : ℕ) : ℝ)) {t : ℝ} (ht : 0 < t) :
    Summable (fun m => nodeListThermal t
      (scheduledAbsoluteLayerBlock (R₀ * n) FiniteRepairState.front
        (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNode R₀ R K s n)
          initial m)) :=
  summable_scheduledAbsoluteLayerBlock_thermal _ _ _ _ _ t
    (summable_canonicalTailSlotNode_thermal R₀ R K s n initial ha hT ht)

end ConjectureD.Construction
