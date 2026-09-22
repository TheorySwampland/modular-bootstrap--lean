import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Topology.Algebra.InfiniteSum.Constructions

noncomputable section

namespace ConjectureD.Construction

variable {A : Type*} [NormedAddCommGroup A]

theorem summable_zeroExtension_of_subtype {ι : Type*}
    (p : ι → Prop) [DecidablePred p] (mass : ι → A)
    (hmass : Summable (fun i : {i // p i} => mass i)) :
    Summable (fun i => if p i then mass i else 0) := by
  apply ((summable_subtype_iff_indicator (s := {i | p i})).mp hmass).congr
  intro i
  by_cases hi : p i <;> simp [Set.indicator, hi]

theorem summable_finiteFiber_sum {ι : Type*} {κ : ι → Type*}
    [∀ i, Fintype (κ i)] (mass : (Σ i, κ i) → A) (hmass : Summable mass) :
    Summable (fun i => ∑ q : κ i, mass ⟨i, q⟩) := by
  simpa only [tsum_fintype] using
    hmass.sigma' (fun _ => Summable.of_finite)

theorem tsum_sigma_finiteFiber_eq {ι : Type*} {κ : ι → Type*}
    [∀ i, Fintype (κ i)] (mass : (Σ i, κ i) → A) (hmass : Summable mass) :
    (∑' i, mass i) = ∑' i, ∑ q : κ i, mass ⟨i, q⟩ := by
  simpa only [tsum_fintype] using
    Summable.tsum_sigma' (fun _ => Summable.of_finite) hmass

theorem summable_activeCell_layer_sum
    (n : ℕ → ℕ) (p : (Σ m, Fin (n m)) → Prop) [DecidablePred p]
    (mass : (Σ m, Fin (n m)) → A)
    (hmass : Summable (fun i : {i // p i} => mass i)) :
    Summable (fun m => ∑ q : Fin (n m), if p ⟨m, q⟩ then mass ⟨m, q⟩ else 0) := by
  have hext : Summable (fun i : Σ m, Fin (n m) => if p i then mass i else 0) :=
    summable_zeroExtension_of_subtype p mass hmass
  exact summable_finiteFiber_sum (κ := fun m => Fin (n m))
    (fun i => if p i then mass i else 0) hext

theorem tsum_activeCell_eq_layer_sum
    (n : ℕ → ℕ) (p : (Σ m, Fin (n m)) → Prop) [DecidablePred p]
    (mass : (Σ m, Fin (n m)) → A)
    (hmass : Summable (fun i : {i // p i} => mass i)) :
    (∑' i : {i // p i}, mass i) =
      ∑' m, ∑ q : Fin (n m), if p ⟨m, q⟩ then mass ⟨m, q⟩ else 0 := by
  calc
    _ = ∑' i, if p i then mass i else 0 := by
      calc
        _ = ∑' i, {i | p i}.indicator mass i := tsum_subtype {i | p i} mass
        _ = _ := tsum_congr (fun i => by
          by_cases hi : p i <;> simp [Set.indicator, hi])
    _ = _ := tsum_sigma_finiteFiber_eq (κ := fun m => Fin (n m))
      (fun i => if p i then mass i else 0)
      (summable_zeroExtension_of_subtype p mass hmass)

end ConjectureD.Construction
