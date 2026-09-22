import ConjectureD.Construction.InitialRepairHistory
import ConjectureD.Construction.InitialReferenceCellRepairDensity
import ConjectureD.Construction.FiniteRepairState

/-!
# The actual finite initial repair state

The initial cells give the same concrete repair history used in the tail
iteration. The reference density is cleared to each chosen front, and the
actual exterior responses of all initial repairs are retained above their
common cutoff.
-/

noncomputable section

open MeasureTheory Set
open scoped BigOperators

namespace ConjectureD.Construction

open Analytic

variable (S : Finset ℤ) (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b) (U : ℝ) (k : ℕ)
  (cells : ∀ J : S, InitialReferenceCell J (max b |(J : ℝ)|) U k
    (canonicalMarkerReferenceDensity a b ha hb J))
  (B0 : ℝ) (hB0 : 1 ≤ B0) (hcut : ∀ J, (cells J).right < B0)

/-- The selected endpoint on repaired rows and the physical reference front elsewhere. -/
def initialRepairFront (j : ℤ) : ℝ :=
  if hj : j ∈ S then (cells ⟨j, hj⟩).right else max b |(j : ℝ)|

@[simp] theorem initialRepairFront_of_mem (j : ℤ) (hj : j ∈ S) :
    initialRepairFront S a b ha hb U k cells j = (cells ⟨j, hj⟩).right := by
  simp [initialRepairFront, hj]

@[simp] theorem initialRepairFront_of_notMem (j : ℤ) (hj : j ∉ S) :
    initialRepairFront S a b ha hb U k cells j = max b |(j : ℝ)| := by
  simp [initialRepairFront, hj]

theorem max_le_initialRepairFront (j : ℤ) :
    max b |(j : ℝ)| ≤ initialRepairFront S a b ha hb U k cells j := by
  by_cases hj : j ∈ S
  · rw [initialRepairFront_of_mem S a b ha hb U k cells j hj]
    exact (cells ⟨j, hj⟩).left_le_right
  · rw [initialRepairFront_of_notMem S a b ha hb U k cells j hj]

theorem initialRepairFront_lt_cutoff (hcut : ∀ J, (cells J).right < B0)
    (j : ℤ) (hj : j ∈ S) :
    initialRepairFront S a b ha hb U k cells j < B0 := by
  rw [initialRepairFront_of_mem S a b ha hb U k cells j hj]
  exact hcut ⟨j, hj⟩

/-- Covering the required initial rows makes every front exceed the common threshold. -/
theorem max_le_initialRepairFront_of_cover (T : ℝ) (hTU : T ≤ U)
    (hcover : ∀ j : ℤ, |(j : ℝ)| ≤ T → j ∈ S) (j : ℤ) :
    max T |(j : ℝ)| ≤ initialRepairFront S a b ha hb U k cells j := by
  apply max_le
  · by_cases hj : j ∈ S
    · rw [initialRepairFront_of_mem S a b ha hb U k cells j hj]
      exact hTU.trans (cells ⟨j, hj⟩).right_mem.1
    · have hT : T < |(j : ℝ)| := lt_of_not_ge (fun h => hj (hcover j h))
      exact hT.le.trans ((le_max_right b _).trans
        (max_le_initialRepairFront S a b ha hb U k cells j))
  · exact (le_max_right b _).trans (max_le_initialRepairFront S a b ha hb U k cells j)

theorem initialRepairFront_mem_window (j : ℤ) (hj : j ∈ S) :
    initialRepairFront S a b ha hb U k cells j ∈ Icc U (U + 1) := by
  rw [initialRepairFront_of_mem S a b ha hb U k cells j hj]
  exact (cells ⟨j, hj⟩).right_mem

/-- The literal finite sum of the actual exterior repair numerators. -/
def initialRepairExterior (j : ℤ) (e : ℝ) : ℝ :=
  ∑ J : S, if B0 < e then (cells J).exteriorNumerator B0 hB0 j e else 0

theorem initialRepairExterior_eq_zero (j : ℤ) (e : ℝ) (he : e ≤ B0) :
    initialRepairExterior S a b ha hb U k cells B0 hB0 j e = 0 := by
  simp [initialRepairExterior, not_lt.mpr he]

/-- The representative of the actual initial continuum, cleared pointwise below its front. -/
def initialRepairNumerator (j : ℤ) (e : ℝ) : ℝ :=
  if e < initialRepairFront S a b ha hb U k cells j then 0 else
    canonicalMarkerReferenceDensity a b ha hb j e +
      initialRepairExterior S a b ha hb U k cells B0 hB0 j e

/-- The initial state uses the literal finite history of the actual cell repairs. -/
def initialRepairState : FiniteRepairState where
  front := initialRepairFront S a b ha hb U k cells
  nodes := initialRepairNodes S a b ha hb U k cells
  numerator := initialRepairNumerator S a b ha hb U k cells B0 hB0
  history := initialRepairHistory S a b ha hb U k cells B0 hB0 hcut

@[simp] theorem initialRepairState_front :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).front =
      initialRepairFront S a b ha hb U k cells := rfl

@[simp] theorem initialRepairState_nodes :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).nodes =
      initialRepairNodes S a b ha hb U k cells := rfl

@[simp] theorem initialRepairState_numerator :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).numerator =
      initialRepairNumerator S a b ha hb U k cells B0 hB0 := rfl

@[simp] theorem initialRepairState_history :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).history =
      initialRepairHistory S a b ha hb U k cells B0 hB0 hcut := rfl

/-- Every recorded occurrence is an actual physical initial node at or below its chosen front. -/
theorem initialRepairState_node_position (p : ℝ × ℤ)
    (hp : p ∈ (initialRepairState S a b ha hb U k cells B0 hB0 hcut).nodes) :
    p.2 ∈ S ∧ max b |(p.2 : ℝ)| ≤ p.1 ∧
      p.1 ≤ (initialRepairState S a b ha hb U k cells B0 hB0 hcut).front p.2 := by
  obtain ⟨J, _, hp⟩ := List.mem_flatMap.mp hp
  obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
  refine ⟨J.property, ((cells J).node_mem i).1, ?_⟩
  change (cells J).node i ≤ initialRepairFront S a b ha hb U k cells (J : ℤ)
  rw [initialRepairFront_of_mem S a b ha hb U k cells J J.property]
  exact ((cells J).node_mem i).2

/-- Every physical row is pointwise cleared below its actual initial front. -/
theorem initialRepairState_cleared :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).Cleared := by
  intro j e _ he
  exact ite_eq_left he

/-- On every unprocessed energy the numerator retains the actual reference and repair errors. -/
theorem initialRepairNumerator_eq (j : ℤ) (e : ℝ)
    (he : initialRepairFront S a b ha hb U k cells j ≤ e) :
    initialRepairNumerator S a b ha hb U k cells B0 hB0 j e =
      canonicalMarkerReferenceDensity a b ha hb j e +
        initialRepairExterior S a b ha hb U k cells B0 hB0 j e :=
  ite_eq_right (not_lt.mpr he)

/-- The finite exterior error is bounded by the actual sum of absolute row errors. -/
theorem abs_initialRepairExterior_le (j : ℤ) (e : ℝ) :
    |initialRepairExterior S a b ha hb U k cells B0 hB0 j e| ≤
      ∑ J : S, |if B0 < e then (cells J).exteriorNumerator B0 hB0 j e else 0| :=
  Finset.abs_sum_le_sum_abs _ _

/-- The initial reference half-budget and initial repair eighth-budget leave `5H/8`. -/
theorem initialRepairNumerator_error_le_five_eighths
    (target H : ℤ → ℝ → ℝ) (j : ℤ) (e : ℝ)
    (he : initialRepairFront S a b ha hb U k cells j ≤ e)
    (href : |canonicalMarkerReferenceDensity a b ha hb j e - target j e| ≤ H j e / 2)
    (hrepair : (∑ J : S, |if B0 < e then (cells J).exteriorNumerator B0 hB0 j e else 0|) ≤
      H j e / 8) :
    |initialRepairNumerator S a b ha hb U k cells B0 hB0 j e - target j e| ≤
      5 * H j e / 8 := by
  rw [initialRepairNumerator_eq S a b ha hb U k cells B0 hB0 j e he]
  have hs := (abs_initialRepairExterior_le S a b ha hb U k cells B0 hB0 j e).trans hrepair
  calc
    _ = |(canonicalMarkerReferenceDensity a b ha hb j e - target j e) +
        initialRepairExterior S a b ha hb U k cells B0 hB0 j e| := by congr 1; ring
    _ ≤ |canonicalMarkerReferenceDensity a b ha hb j e - target j e| +
        |initialRepairExterior S a b ha hb U k cells B0 hB0 j e| := abs_add_le _ _
    _ ≤ H j e / 2 + H j e / 8 := add_le_add href hs
    _ = _ := by ring

end ConjectureD.Construction
