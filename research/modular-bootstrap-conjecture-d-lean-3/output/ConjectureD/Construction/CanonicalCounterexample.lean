import ConjectureD.Construction.CanonicalScheduledRepairState
import ConjectureD.Construction.CanonicalPermanentSpectrumState
import ConjectureD.Construction.PermanentSpectrumRemainderStateEndpoint
import ConjectureD.Construction.FiniteRepairStateEnvelope
import ConjectureD.Construction.CanonicalTailParameterChoice
import ConjectureD.Reduction

/-! The actual common parameters, initial cells, literal tail recursion, and
permanent node list give an admissible spectrum with the exact marker gap. -/

noncomputable section
namespace ConjectureD.Construction
open Set Filter MeasureTheory Real Analytic

theorem shift_familyCharge (M n : ℕ) :
    shift (familyCharge M n) = ((M * n : ℕ) : ℝ) := by
  unfold shift familyCharge
  push_cast
  ring

/-- The actual permanent spectrum from the prescribed cells and schedule is
admissible. Every analytic and recurrence premise is discharged here. -/
theorem canonicalPermanentSpectrumData_pureAdmissible_and_hasGap
    (R s n : ℕ) (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ))
    (cells : CanonicalInitialCellFamily R s n ha hb)
    (hR : 16 * markerReferenceRadius ≤ R) (hs : 1 ≤ s) (hn : 1 ≤ n)
    (hρ : 2 ≤ initialRepairRatio s) (hnb : markerReferenceBandThreshold ≤ n)
    (hbudget : initialReferenceRepairBudget R s n (initialReferenceRepairBand R n) ≤ 1 / 8)
    (hnTail : canonicalTailParameterThreshold R s
      (by have := markerReferenceRadius_gt_three; omega) (by omega) ≤ n) :
    PureAdmissible (familyCharge (R * s ^ 2) n)
        ((canonicalPermanentSpectrumData R s n ha hb cells).spectrum
          (familyCharge (R * s ^ 2) n)) ∧
      HasGap ((canonicalPermanentSpectrumData R s n ha hb cells).spectrum
          (familyCharge (R * s ^ 2) n)) (familyGap (R * s ^ 2) n) := by
  let D := canonicalPermanentSpectrumData R s n ha hb cells
  let state := canonicalScheduledRepairState R s n ha hb cells
  have hshift := shift_familyCharge (R * s ^ 2) n
  have ha' : 2 ≤ shift (familyCharge (R * s ^ 2) n) := by rwa [hshift]
  have hnum := canonicalTailParameterThreshold_spec R s _ _ n hnTail
  have ha100 : (100 : ℝ) ≤ ((R * s ^ 2 * n : ℕ) : ℝ) := by exact_mod_cast hnum.1
  have ha100' : 100 ≤ shift (familyCharge (R * s ^ 2) n) := by rwa [hshift]
  have hT : (1 : ℝ) ≤ ((markerReferenceRadius * n : ℕ) : ℝ) :=
    hb.trans (canonicalMarker_le_initialLayer n)
  have hspec := canonicalScheduledRepairState_spec R s n ha hb cells
    hR hs hn hρ hnb hbudget hnTail
  have hN : Tendsto (fun k => markerReferenceRadius * n + k) atTop atTop := by
    simpa only [Nat.add_comm] using tendsto_add_atTop_nat (markerReferenceRadius * n)
  have hcut : Tendsto (fun k => ((markerReferenceRadius * n + k : ℕ) : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp hN
  have hout : ∀ k, (state k).HasThermalOutput
      (shift (familyCharge (R * s ^ 2) n)) (n : ℝ) ha' hb := by
    intro k
    simpa only [hshift] using (hspec k).1
  have h := D.pureAdmissible_and_hasGap_of_repairState
    (familyCharge (R * s ^ 2) n) ((markerReferenceRadius * n : ℕ) : ℝ) 1 ha' hb
    state (fun k => markerReferenceRadius * n + k)
    (fun k => ((markerReferenceRadius * n + k : ℕ) : ℝ)) ha100' hT hN hcut
    (fun t ht => summable_canonicalPermanentSpectrumData_layerThermal R s n ha hb cells ha100 ht)
    hout (fun k => (hspec k).2.1) (fun k => (hspec k).2.2.1)
    (fun k => canonicalPermanentSpectrumData_permanentAtomList_eq_state R s n ha hb cells k)
    (fun k j => (show ((markerReferenceRadius * n : ℕ) : ℝ) ≤
        ((markerReferenceRadius * n + k : ℕ) : ℝ) by
          exact_mod_cast (Nat.le_add_right (markerReferenceRadius * n) k)).trans
      ((le_max_left _ _).trans ((hspec k).2.2.2.1 j)))
    (fun k j => (le_max_left _ _).trans ((hspec k).2.2.2.1 j))
    (fun k j => by
      rw [hshift]
      exact (state k).ae_abs_numerator_le_tailEnvelope ha (hspec k).2.2.1
        (fun j E _ hE => (hspec k).2.2.2.2 j E hE) _ j)
  have hgap : shift (familyCharge (R * s ^ 2) n) + (n : ℝ) = familyGap (R * s ^ 2) n := by
    rw [hshift]
    unfold familyGap
    push_cast
    ring
  exact ⟨h.1, hgap ▸ h.2⟩

/-- The common parameter theorem is instantiated with its actual initial
cells and the same actual permanent spectrum at every later scale. -/
theorem canonical_markerFamilyExists : MarkerFamilyExists := by
  obtain ⟨R, hRpos, hR, _hCN, s, hspos, hs11, hM, hρ, n₀, hnb₀, hcommon⟩ :=
    exists_canonical_common_parameter
  refine ⟨R * s ^ 2, hM, max n₀ 1, ?_⟩
  intro n hn
  have hn₀ : n₀ ≤ n := (le_max_left _ _).trans hn
  have hn1 : 1 ≤ n := (le_max_right _ _).trans hn
  obtain ⟨hnTail, hbudget, hcells⟩ := hcommon n hn₀
  have hnum := canonicalTailParameterThreshold_spec R s hRpos hspos n hnTail
  have ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ) := by
    exact_mod_cast (show 2 ≤ R * s ^ 2 * n from (by omega))
  have hb : 1 ≤ (n : ℝ) := by exact_mod_cast hn1
  obtain ⟨cells, _hTV, _hsum⟩ := hcells ha hb
  refine ⟨(canonicalPermanentSpectrumData R s n ha hb cells).spectrum
    (familyCharge (R * s ^ 2) n), ?_⟩
  exact canonicalPermanentSpectrumData_pureAdmissible_and_hasGap R s n ha hb cells
    hR (by omega) hn1 hρ (hnb₀.trans hn₀) hbudget hnTail

end ConjectureD.Construction
