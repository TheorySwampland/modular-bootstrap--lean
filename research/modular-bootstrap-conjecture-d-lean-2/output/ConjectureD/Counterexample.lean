import ConjectureD.Construction.CanonicalCounterexample

/-! Public conclusion: the actual discrete integer marker family exists and
violates the original uniform Conjecture D at arbitrarily large charges.
The complete proof uses only Lean's standard axioms; see `THEOREM.md`. -/

namespace ConjectureD

/-- A single fixed integer ratio supplies actual admissible spectra at every
sufficiently large natural scale, with their attained exact marker gaps. -/
theorem markerFamilyExists : MarkerFamilyExists :=
  Construction.canonical_markerFamilyExists

/-- One fixed positive margin is violated above every charge cutoff. -/
theorem counterexample_above_every_charge :
    ∃ ε : ℝ, 0 < ε ∧ ∀ C : ℝ, ∃ (c : ℝ) (s : Spectrum),
      C ≤ c ∧ PureAdmissible c s ∧ (1 / 12 + ε) * c < firstDimension s := by
  obtain ⟨M, hM, n₀, hfamily⟩ := markerFamilyExists
  have hM1 : 1 ≤ M := by omega
  refine ⟨familyMargin M, familyMargin_pos hM1, ?_⟩
  intro C
  obtain ⟨n, hn₀, hn1, hnC⟩ := exists_family_index M n₀ hM1 C
  obtain ⟨s, hs, hg⟩ := hfamily n hn₀
  refine ⟨familyCharge M n, s, hnC, hs, ?_⟩
  rw [hg.firstDimension_eq]
  exact family_gap_violation hM1 hn1

/-- The original uniform Conjecture D is false for the public torus contract. -/
theorem not_uniformConjectureD : ¬ UniformConjectureD :=
  markerFamily_refutes_uniform markerFamilyExists

end ConjectureD
