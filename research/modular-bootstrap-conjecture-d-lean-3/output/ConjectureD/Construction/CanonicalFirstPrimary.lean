import ConjectureD.Construction.CanonicalPermanentSpectrumData
import ConjectureD.Construction.PermanentSpectrumFirstPrimary

/-! Strict interior initial quadrature and the strictly higher tail schedule
make the canonical marker the unique unit scalar first primary. -/

noncomputable section

namespace ConjectureD.Construction

open Analytic

theorem canonicalMarker_lt_initialLayer {n : ℕ} (hn : 1 ≤ (n : ℝ)) :
    (n : ℝ) < ((markerReferenceRadius * n : ℕ) : ℝ) := by
  have hR : (1 : ℝ) < markerReferenceRadius := by
    exact_mod_cast (show 1 < markerReferenceRadius by
      have := markerReferenceRadius_gt_three
      omega)
  rw [Nat.cast_mul]
  nlinarith

variable (R s n : ℕ)
  (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ))
  (cells : ∀ J : initialReferenceRows (markerReferenceRadius * n),
    InitialReferenceCell J (max (n : ℝ) |(J : ℝ)|) ((R * n : ℕ) : ℝ) (R * s * n)
      (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb J))

/-- Every initial node is strictly above the marker, even in the scalar row. -/
theorem canonicalInitialRepairState_node_strict (p : ℝ × ℤ)
    (hp : p ∈ (canonicalInitialRepairState R s n ha hb cells).nodes) :
    (n : ℝ) < p.1 := by
  obtain ⟨J, _, hp⟩ := List.mem_flatMap.mp hp
  obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
  exact (le_max_left _ _).trans_lt ((cells J).node_strict i).1

/-- All permanent occurrences except the original marker lie above it. -/
theorem canonicalPermanentSpectrumData_energy_strict
    (i : (canonicalPermanentSpectrumData R s n ha hb cells).Node)
    (hi : i ≠ (canonicalPermanentSpectrumData R s n ha hb cells).marker) :
    (n : ℝ) < (canonicalPermanentSpectrumData R s n ha hb cells).energy i := by
  apply PermanentSpectrumData.energy_strict_of_block_strict _ _ _ i hi
  · intro i
    exact canonicalInitialRepairState_node_strict R s n ha hb cells _
      (List.get_mem _ i)
  · intro m i
    have hp := List.get_mem
      (scheduledAbsoluteLayerBlock (markerReferenceRadius * n) FiniteRepairState.front
        (canonicalTailScheduledUpdate markerReferenceRadius R canonicalTailMomentMultiplier s n)
        (canonicalTailScheduledNode markerReferenceRadius R canonicalTailMomentMultiplier s n)
        (canonicalInitialRepairState R s n ha hb cells) m) i
    have hm : ((markerReferenceRadius * n : ℕ) : ℝ) ≤ m :=
      Nat.cast_le.mpr (scheduledAbsoluteLayerBlock_mem_start hp)
    have hbounds := canonicalTailScheduledAbsoluteLayerBlock_bounds markerReferenceRadius R
      canonicalTailMomentMultiplier s n (markerReferenceRadius * n)
      (canonicalInitialRepairState R s n ha hb cells) m _ hp
    exact (canonicalMarker_lt_initialLayer hb).trans_le (hm.trans hbounds.1)

/-- The fully constructed node spectrum has the strengthened first-level
conclusion, computed with its literal finite-fibre multiplicity. -/
theorem canonicalPermanentSpectrumData_hasUnitScalarGap (c : ℝ) :
    HasUnitScalarGap ((canonicalPermanentSpectrumData R s n ha hb cells).spectrum c)
      (shift c + (n : ℝ)) := by
  let D := canonicalPermanentSpectrumData R s n ha hb cells
  exact nodeSpectrum_hasUnitScalarGap c D.energy D.spin n D.marker D.energy_marker
    D.spin_marker (canonicalPermanentSpectrumData_energy_strict R s n ha hb cells)

end ConjectureD.Construction
