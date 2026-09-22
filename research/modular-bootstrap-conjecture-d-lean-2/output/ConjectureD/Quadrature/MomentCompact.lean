import ConjectureD.Quadrature.MomentCurve
import Mathlib.Analysis.Convex.Caratheodory
import Mathlib.Geometry.Convex.ConvexSpace.CompactSpaceStdSimplex

/-!
# Compactness of the finite moment body

Carathéodory's theorem bounds the number of points needed for each moment
vector by `k + 1`. The moment body is consequently a finite union of
continuous images of products of a standard simplex and closed intervals.
-/

open Set
open scoped BigOperators

namespace ConjectureD.Quadrature

/-- A convex combination of `n` points of the moment curve. -/
noncomputable def momentCombination (k : ℕ) (a b : ℝ) (n : ℕ)
    (p : Convexity.StdSimplex ℝ (Fin n) × (Fin n → Icc a b)) : MomentVector k :=
  ∑ i, p.1.weights i • momentCurve k (p.2 i)

theorem continuous_momentCombination (k : ℕ) (a b : ℝ) (n : ℕ) :
    Continuous (momentCombination k a b n) := by
  unfold momentCombination
  apply continuous_finsetSum
  intro i _
  exact ((Convexity.StdSimplex.continuous_weights_apply ℝ i).comp continuous_fst).smul
    ((continuous_momentCurve k).comp
      (continuous_subtype_val.comp ((continuous_apply i).comp continuous_snd)))

theorem momentCombination_mem_momentBody (k : ℕ) (a b : ℝ) (n : ℕ)
    (p : Convexity.StdSimplex ℝ (Fin n) × (Fin n → Icc a b)) :
    momentCombination k a b n p ∈ momentBody k a b := by
  apply (convex_momentBody k a b).sum_mem
  · intro i _
    exact p.1.weights_nonneg i
  · exact p.1.total_of_fintype
  · intro i _
    exact subset_convexHull ℝ _ ⟨p.2 i, (p.2 i).property, rfl⟩

/-- Every point of the moment body uses at most `k + 1` curve points. -/
theorem exists_momentCombination_of_mem {k : ℕ} {a b : ℝ} {x : MomentVector k}
    (hx : x ∈ momentBody k a b) :
    ∃ (n : ℕ) (_ : n ≤ k + 1)
      (p : Convexity.StdSimplex ℝ (Fin n) × (Fin n → Icc a b)),
      momentCombination k a b n p = x := by
  classical
  let t := Caratheodory.minCardFinsetOfMemConvexHull hx
  have ht : (↑t : Set (MomentVector k)) ⊆ momentCurve k '' Icc a b :=
    Caratheodory.minCardFinsetOfMemConvexHull_subseteq hx
  have hi : AffineIndependent ℝ ((↑) : t → MomentVector k) :=
    Caratheodory.affineIndependent_minCardFinsetOfMemConvexHull hx
  have hc : t.card ≤ k + 1 := by
    have hc' := hi.card_le_finrank_succ
    have hd := Submodule.finrank_le (vectorSpan ℝ (Set.range ((↑) : t → MomentVector k)))
    have hk : Module.finrank ℝ (MomentVector k) = k := by
      simp [MomentVector, Module.finrank_fintype_fun_eq_card]
    simpa only [Fintype.card_coe] using hc'.trans (Nat.add_le_add_right (hd.trans_eq hk) 1)
  have hxt : x ∈ convexHull ℝ (↑t : Set (MomentVector k)) :=
    Caratheodory.mem_minCardFinsetOfMemConvexHull hx
  rw [t.convexHull_eq] at hxt
  obtain ⟨w, hw, hsum, hval⟩ := hxt
  let e : Fin t.card ≃ t := (Fintype.equivFinOfCardEq (Fintype.card_coe t)).symm
  have hz : ∀ i : Fin t.card, ∃ y : Icc a b, momentCurve k y = (e i).val := by
    intro i
    obtain ⟨y, hy, heq⟩ := ht (e i).property
    exact ⟨⟨y, hy⟩, heq⟩
  choose z hz using hz
  have hweight : ∑ i : Fin t.card, w (e i).val = 1 := by
    rw [e.sum_comp (fun j : t => w j.val)]
    simpa only [Finset.univ_eq_attach, Finset.sum_attach] using hsum
  let s : Convexity.StdSimplex ℝ (Fin t.card) := {
    weights := Finsupp.equivFunOnFinite.symm (fun i => w (e i).val)
    nonneg := fun i => by simpa using hw (e i).val (e i).property
    total := by simpa [Finsupp.sum_fintype] using hweight }
  refine ⟨t.card, hc, (s, z), ?_⟩
  unfold momentCombination
  change (∑ i : Fin t.card, w (e i).val • momentCurve k (z i)) = x
  simp_rw [hz]
  rw [e.sum_comp (fun j : t => w j.val • j.val)]
  rw [Finset.univ_eq_attach, Finset.sum_attach (f := fun y => w y • y)]
  rw [Finset.centerMass_eq_of_sum_1 _ id hsum] at hval
  exact hval

/-- A finite union representation that retains the actual interval nodes. -/
theorem momentBody_eq_iUnion_range_momentCombination (k : ℕ) (a b : ℝ) :
    momentBody k a b =
      ⋃ n : Fin (k + 2), Set.range (momentCombination k a b n.val) := by
  ext x
  constructor
  · intro hx
    obtain ⟨n, hn, p, hp⟩ := exists_momentCombination_of_mem hx
    exact Set.mem_iUnion.mpr ⟨⟨n, by omega⟩, p, hp⟩
  · intro hx
    obtain ⟨n, p, rfl⟩ := Set.mem_iUnion.mp hx
    exact momentCombination_mem_momentBody k a b n.val p

/-- The actual normalized moment body is compact, including for empty intervals. -/
theorem isCompact_momentBody (k : ℕ) (a b : ℝ) : IsCompact (momentBody k a b) := by
  rw [momentBody_eq_iUnion_range_momentCombination]
  apply isCompact_iUnion
  intro n
  exact isCompact_range (continuous_momentCombination k a b n.val)

theorem isClosed_momentBody (k : ℕ) (a b : ℝ) : IsClosed (momentBody k a b) :=
  (isCompact_momentBody k a b).isClosed

end ConjectureD.Quadrature
