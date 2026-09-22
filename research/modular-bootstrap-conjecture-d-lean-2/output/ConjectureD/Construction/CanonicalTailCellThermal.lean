import ConjectureD.Construction.CanonicalTailStep
import ConjectureD.Construction.LayerSlotChronology
import ConjectureD.Construction.ThermalEnvelopeDisjointCell
import ConjectureD.Construction.ThermalCellLayer

/-! The actual valid cells of the canonical scheduled iteration form a
disjoint family on each row. Their nodes and signed residuals therefore have
summable thermal masses, for every initial finite state.
-/

noncomputable section

open Set MeasureTheory Real
open ConjectureD.Analytic

namespace ConjectureD.Construction

/-- The actual raw step in the argument order of the layer scheduler. -/
def canonicalTailScheduledUpdate (R₀ R K s n : ℕ) :
    ℕ → ℤ → FiniteRepairState → FiniteRepairState :=
  fun m J state => canonicalTailRawStep R₀ R K s n state m J

/-- The actual node emission in the argument order of the layer scheduler. -/
def canonicalTailScheduledNodes (R₀ R K s n : ℕ) :
    ℕ → ℤ → FiniteRepairState → List (ℝ × ℤ) :=
  fun m J state => canonicalTailRawNodeList R₀ R K s n state m J

/-- The state immediately before a literal canonical slot. -/
def canonicalTailSlotPreState (R₀ R K s n : ℕ) (initial : FiniteRepairState)
    (a : LayerSlotIndex (R₀ * n)) : FiniteRepairState :=
  layerSlotPreState (R₀ * n) FiniteRepairState.front
    (canonicalTailScheduledUpdate R₀ R K s n) initial a

/-- Exactly the slots whose actual current state admits a canonical cell. -/
abbrev CanonicalTailActiveSlot (R₀ R K s n : ℕ) (initial : FiniteRepairState) :=
  {a : LayerSlotIndex (R₀ * n) // CanonicalTailStepValid R₀ R K s n
    (canonicalTailSlotPreState R₀ R K s n initial a) a.layer a.row}

/-- The same selected cell used by the literal state update and node list. -/
def canonicalTailActiveCell (R₀ R K s n : ℕ) (initial : FiniteRepairState)
    (a : CanonicalTailActiveSlot R₀ R K s n initial) :
    TailCell a.val.row
      ((canonicalTailSlotPreState R₀ R K s n initial a.val).front a.val.row)
      (tailMomentDegree K (R * s ^ 2 * n) a.val.layer)
      ((canonicalTailSlotPreState R₀ R K s n initial a.val).numerator a.val.row) :=
  selectedCanonicalTailStepCell a.property

variable (R₀ R K s n : ℕ) (initial : FiniteRepairState)

theorem canonicalTailScheduledUpdate_front_mono (m : ℕ) (J : ℤ)
    (state : FiniteRepairState) (j : ℤ) :
    state.front j ≤ (canonicalTailScheduledUpdate R₀ R K s n m J state).front j :=
  canonicalTailRawStep_front_mono R₀ R K s n state m J j

/-- Validity makes the scheduler execute this cell, so its recorded interval
is exactly the cell's open interval. -/
theorem canonicalTailActiveCell_interval_eq
    (a : CanonicalTailActiveSlot R₀ R K s n initial) :
    layerSlotInterval (R₀ * n) FiniteRepairState.front
      (canonicalTailScheduledUpdate R₀ R K s n) initial a.val =
      Ioo ((canonicalTailSlotPreState R₀ R K s n initial a.val).front a.val.row)
        (canonicalTailActiveCell R₀ R K s n initial a).right := by
  change Ioo _ ((executeSlot a.val.layer FiniteRepairState.front
    (canonicalTailScheduledUpdate R₀ R K s n a.val.layer) a.val.row
      (canonicalTailSlotPreState R₀ R K s n initial a.val)).front a.val.row) = _
  rw [executeSlot_of_uncleared _ _ _ _ _ a.property.front_upper]
  exact congrArg (Ioo _) (canonicalTailRawStep_front_same a.property)

/-- Chronological monotonicity separates all actual cells on the same row. -/
theorem canonicalTailActiveCell_pairwise_disjoint :
    Pairwise (fun a b : CanonicalTailActiveSlot R₀ R K s n initial =>
      a.val.row = b.val.row →
      Disjoint
        (Ioo ((canonicalTailSlotPreState R₀ R K s n initial a.val).front a.val.row)
          (canonicalTailActiveCell R₀ R K s n initial a).right)
        (Ioo ((canonicalTailSlotPreState R₀ R K s n initial b.val).front b.val.row)
          (canonicalTailActiveCell R₀ R K s n initial b).right)) := by
  intro a b hne hrow
  rw [← canonicalTailActiveCell_interval_eq R₀ R K s n initial a,
    ← canonicalTailActiveCell_interval_eq R₀ R K s n initial b]
  exact layerSlotInterval_pairwise_disjoint (R₀ * n) FiniteRepairState.front
    (canonicalTailScheduledUpdate R₀ R K s n) initial
    (canonicalTailScheduledUpdate_front_mono R₀ R K s n)
    (fun h => hne (Subtype.ext h)) hrow

theorem canonicalTailActiveCell_front_lower
    (a : CanonicalTailActiveSlot R₀ R K s n initial) :
    ((R₀ * n : ℕ) : ℝ) ≤
      (canonicalTailSlotPreState R₀ R K s n initial a.val).front a.val.row := by
  exact (show ((R₀ * n : ℕ) : ℝ) ≤ (a.val.layer : ℝ) by
    exact_mod_cast a.property.layer).trans a.property.front_lower

/-- Literal unit-node mass is summable over all actual valid scheduled cells. -/
theorem summable_canonicalTailActiveCell_nodeMass
    (ha : 100 ≤ R * s ^ 2 * n) (hT : 1 ≤ R₀ * n) {t : ℝ} (ht : 0 < t) :
    Summable (fun a : CanonicalTailActiveSlot R₀ R K s n initial =>
      ∫ E, exp (-t * E) ∂(canonicalTailActiveCell R₀ R K s n initial a).nodeMeasure) := by
  exact summable_disjointTailCell_nodeMass
    (ι := CanonicalTailActiveSlot R₀ R K s n initial)
    (fun a => a.val.row)
    (fun a => (canonicalTailSlotPreState R₀ R K s n initial a.val).front a.val.row)
    (fun a => tailMomentDegree K (R * s ^ 2 * n) a.val.layer)
    (fun a => (canonicalTailSlotPreState R₀ R K s n initial a.val).numerator a.val.row)
    (canonicalTailActiveCell R₀ R K s n initial)
    ((R * s ^ 2 * n : ℕ) : ℝ) ((R₀ * n : ℕ) : ℝ)
    (by exact_mod_cast ha) (by exact_mod_cast hT)
    (canonicalTailActiveCell_front_lower R₀ R K s n initial)
    (fun a => a.property.physical)
    (canonicalTailActiveCell_pairwise_disjoint R₀ R K s n initial)
    (fun a => a.property.envelope) ht

/-- Ordinary thermal total variations of all actual cell residuals are summable. -/
theorem summable_canonicalTailActiveCell_residual
    (ha : 100 ≤ R * s ^ 2 * n) (hT : 1 ≤ R₀ * n) {t : ℝ} (ht : 0 < t) :
    Summable (fun a : CanonicalTailActiveSlot R₀ R K s n initial =>
      ∫ E, exp (-t * E)
        ∂(canonicalTailActiveCell R₀ R K s n initial a).residual.variation) := by
  exact summable_disjointTailCell_residual
    (ι := CanonicalTailActiveSlot R₀ R K s n initial)
    (fun a => a.val.row)
    (fun a => (canonicalTailSlotPreState R₀ R K s n initial a.val).front a.val.row)
    (fun a => tailMomentDegree K (R * s ^ 2 * n) a.val.layer)
    (fun a => (canonicalTailSlotPreState R₀ R K s n initial a.val).numerator a.val.row)
    (canonicalTailActiveCell R₀ R K s n initial)
    ((R * s ^ 2 * n : ℕ) : ℝ) ((R₀ * n : ℕ) : ℝ)
    (by exact_mod_cast ha) (by exact_mod_cast hT)
    (canonicalTailActiveCell_front_lower R₀ R K s n initial)
    (fun a => a.property.physical)
    (canonicalTailActiveCell_pairwise_disjoint R₀ R K s n initial)
    (fun a => a.property.envelope) ht

/-- All literal node occurrences form a thermally summable sigma family. -/
theorem summable_canonicalTailActiveCell_nodes
    (ha : 100 ≤ R * s ^ 2 * n) (hT : 1 ≤ R₀ * n) {t : ℝ} (ht : 0 < t) :
    Summable (fun p : Σ a : CanonicalTailActiveSlot R₀ R K s n initial,
        Fin (canonicalTailActiveCell R₀ R K s n initial a).count =>
      exp (-t * (canonicalTailActiveCell R₀ R K s n initial p.1).node p.2)) := by
  apply (summable_sigma_of_nonneg (fun _ => exp_nonneg _)).mpr
  constructor
  · intro a
    exact Summable.of_finite
  · simpa only [tsum_fintype] using
      (summable_canonicalTailActiveCell_nodeMass R₀ R K s n initial ha hT ht).congr
        (fun a => (canonicalTailActiveCell R₀ R K s n initial a).integral_nodeMeasure
          (fun E => exp (-t * E)))

/-- The raw list records precisely the thermal integral of the selected cell's
unit-node measure. -/
theorem canonicalTailActiveCell_nodeListThermal
    (a : CanonicalTailActiveSlot R₀ R K s n initial) (t : ℝ) :
    nodeListThermal t (canonicalTailRawNodeList R₀ R K s n
      (canonicalTailSlotPreState R₀ R K s n initial a.val) a.val.layer a.val.row) =
      ∫ E, exp (-t * E) ∂(canonicalTailActiveCell R₀ R K s n initial a).nodeMeasure := by
  unfold nodeListThermal canonicalTailActiveCell
  rw [canonicalTailRawNodeList_valid a.property, TailCell.integral_nodeMeasure,
    List.map_ofFn, List.sum_ofFn]
  rfl

/-- The guard and validity test agree on every actual slot emission. -/
theorem canonicalTailScheduledSlotNodeList_eq
    (a : LayerSlotIndex (R₀ * n)) :
    scheduledSlotNodeList (R₀ * n) FiniteRepairState.front
      (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNodes R₀ R K s n)
      initial a =
      canonicalTailRawNodeList R₀ R K s n
        (canonicalTailSlotPreState R₀ R K s n initial a) a.layer a.row := by
  change (if (a.layer : ℝ) + 1 ≤
      (canonicalTailSlotPreState R₀ R K s n initial a).front a.row then []
    else canonicalTailRawNodeList R₀ R K s n
      (canonicalTailSlotPreState R₀ R K s n initial a) a.layer a.row) = _
  split_ifs with hskip
  · symm
    apply canonicalTailRawNodeList_invalid
    intro hvalid
    exact (not_lt_of_ge hskip) hvalid.front_upper
  · rfl

/-- Active actual guarded slot lists inherit the node-measure summability. -/
theorem summable_canonicalTailActiveSlot_nodeListThermal
    (ha : 100 ≤ R * s ^ 2 * n) (hT : 1 ≤ R₀ * n) {t : ℝ} (ht : 0 < t) :
    Summable (fun a : CanonicalTailActiveSlot R₀ R K s n initial =>
      nodeListThermal t (scheduledSlotNodeList (R₀ * n) FiniteRepairState.front
        (canonicalTailScheduledUpdate R₀ R K s n) (canonicalTailScheduledNodes R₀ R K s n)
        initial a.val)) := by
  simpa only [canonicalTailScheduledSlotNodeList_eq,
    canonicalTailActiveCell_nodeListThermal] using
    summable_canonicalTailActiveCell_nodeMass R₀ R K s n initial ha hT ht

end ConjectureD.Construction
