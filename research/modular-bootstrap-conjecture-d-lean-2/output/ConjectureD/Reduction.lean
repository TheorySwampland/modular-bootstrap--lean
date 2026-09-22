import ConjectureD.Contract
import ConjectureD.Arithmetic

/-!
# Reduction of Conjecture D to the admissible marker family

The reduction theorem explicitly takes the marker-family existence proof as
an argument. Its actual construction and the resulting unconditional public
conclusion are supplied by `ConjectureD.Counterexample`.
-/

namespace ConjectureD

/-- The strengthened concrete existence statement in the statement contract. -/
def MarkerFamilyExists : Prop :=
  ∃ M : ℕ, 100 < M ∧ ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
    ∃ s : Spectrum, PureAdmissible (familyCharge M n) s ∧ HasGap s (familyGap M n)

/-- The original uniform conjecture fails if the actual admissible family exists. -/
theorem markerFamily_refutes_uniform (hfamily : MarkerFamilyExists) :
    ¬ UniformConjectureD := by
  intro hD
  obtain ⟨M, hM, n₀, hfamily⟩ := hfamily
  have hM1 : 1 ≤ M := by omega
  obtain ⟨C, _hC, hbound⟩ := hD.gap_bound (familyMargin_pos hM1)
  obtain ⟨n, hn₀, hn1, hnC⟩ := exists_family_index M n₀ hM1 C
  obtain ⟨s, hs, hg⟩ := hfamily n hn₀
  have hupper := hbound (familyCharge M n) hnC s hs (familyGap M n) hg
  exact (not_le_of_gt (family_gap_violation hM1 hn1)) hupper

end ConjectureD
