import ConjectureD.Construction.CanonicalInitialRepairState
import ConjectureD.Construction.CanonicalTailNodeGeometry
import ConjectureD.Construction.CanonicalTailNodePrefix
import ConjectureD.Construction.CanonicalTailThermal
import ConjectureD.Construction.ScheduledPermanentSpectrumRemainderData

/-! Permanent spectrum data from the literal canonical initial state and tail
schedule. The list indices preserve repeated atoms. Emission geometry is
proved directly by each actual selected cell and needs no activation premise. -/

noncomputable section
namespace ConjectureD.Construction
open Analytic

theorem canonicalMarker_le_initialLayer (n : ℕ) :
    (n : ℝ) ≤ ((markerReferenceRadius * n : ℕ) : ℝ) := by
  exact_mod_cast Nat.le_mul_of_pos_left n markerReferenceRadius_pos

variable (R s n : ℕ)
  (ha : 2 ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) (hb : 1 ≤ (n : ℝ))
  (cells : ∀ J : initialReferenceRows (markerReferenceRadius * n),
    InitialReferenceCell J (max (n : ℝ) |(J : ℝ)|) ((R * n : ℕ) : ℝ) (R * s * n)
      (canonicalMarkerReferenceDensity ((R * s ^ 2 * n : ℕ) : ℝ) (n : ℝ) ha hb J))

/-- Every occurrence of the actual initial node list is physical and above
the prescribed marker. -/
theorem canonicalInitialRepairState_node_spectrum_bounds (p : ℝ × ℤ)
    (hp : p ∈ (canonicalInitialRepairState R s n ha hb cells).nodes) :
    (n : ℝ) ≤ p.1 ∧ |(p.2 : ℝ)| ≤ p.1 := by
  obtain ⟨J, _, hp⟩ := List.mem_flatMap.mp hp
  obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
  have h := ((cells J).node_mem i).1
  exact ⟨(le_max_left _ _).trans h, (le_max_right _ _).trans h⟩

/-- The actual initial nodes and exactly the emitted absolute layer lists
form the canonical permanent unit spectrum. -/
def canonicalPermanentSpectrumData : PermanentSpectrumData (n : ℝ) :=
  PermanentSpectrumData.ofLists (le_trans zero_le_one hb)
    (canonicalInitialRepairState R s n ha hb cells).nodes
    (scheduledAbsoluteLayerBlock (markerReferenceRadius * n) FiniteRepairState.front
      (canonicalTailScheduledUpdate markerReferenceRadius R canonicalTailMomentMultiplier s n)
      (canonicalTailScheduledNode markerReferenceRadius R canonicalTailMomentMultiplier s n)
      (canonicalInitialRepairState R s n ha hb cells))
    (canonicalInitialRepairState_node_spectrum_bounds R s n ha hb cells)
    (fun m p hp => canonicalTailScheduledAbsoluteLayerBlock_spectrum_bounds markerReferenceRadius R
      canonicalTailMomentMultiplier s n (markerReferenceRadius * n)
      (canonicalInitialRepairState R s n ha hb cells) (n : ℝ)
      (canonicalMarker_le_initialLayer n) m p hp)

@[simp] theorem canonicalPermanentSpectrumData_initialCount :
    (canonicalPermanentSpectrumData R s n ha hb cells).initialCount =
      (canonicalInitialRepairState R s n ha hb cells).nodes.length := rfl

@[simp] theorem canonicalPermanentSpectrumData_layerCount (m : ℕ) :
    (canonicalPermanentSpectrumData R s n ha hb cells).layerCount m =
      (scheduledAbsoluteLayerBlock (markerReferenceRadius * n) FiniteRepairState.front
        (canonicalTailScheduledUpdate markerReferenceRadius R canonicalTailMomentMultiplier s n)
        (canonicalTailScheduledNode markerReferenceRadius R canonicalTailMomentMultiplier s n)
        (canonicalInitialRepairState R s n ha hb cells) m).length := rfl

/-- The permanent prefix is the marker followed by precisely the node field
of the same actual state after the same number of scheduled layers. -/
theorem canonicalPermanentSpectrumData_permanentAtomList (k : ℕ) :
    (canonicalPermanentSpectrumData R s n ha hb cells).permanentAtomList
      (markerReferenceRadius * n + k) =
      ((n : ℝ), 0) :: (scheduledLayerState (markerReferenceRadius * n) FiniteRepairState.front
        (canonicalTailScheduledUpdate markerReferenceRadius R canonicalTailMomentMultiplier s n)
        (canonicalInitialRepairState R s n ha hb cells) k).nodes := by
  rw [canonicalPermanentSpectrumData, PermanentSpectrumData.ofLists_permanentAtomList]
  change ((n : ℝ), 0) :: ((canonicalInitialRepairState R s n ha hb cells).nodes ++
    (List.range (markerReferenceRadius * n + k)).flatMap
      (fun m => if markerReferenceRadius * n ≤ m then
        scheduledLayerBlock (markerReferenceRadius * n) FiniteRepairState.front
          (canonicalTailScheduledUpdate markerReferenceRadius R canonicalTailMomentMultiplier s n)
          (canonicalTailScheduledNode markerReferenceRadius R canonicalTailMomentMultiplier s n)
          (canonicalInitialRepairState R s n ha hb cells) (m - markerReferenceRadius * n)
        else [])) = _
  rw [flatMap_range_zero_padded, canonicalTailScheduledLayerState_nodes]
  simp only [scheduledNodePrefix, atomBlockPrefix, appendAtomBlocks, List.flatMap_def]
  rfl

/-- Each spectrum layer has exactly the thermal mass of its literal emitted list. -/
theorem canonicalPermanentSpectrumData_layerThermal (t : ℝ) (m : ℕ) :
    (canonicalPermanentSpectrumData R s n ha hb cells).layerThermal t m =
      nodeListThermal t
        (scheduledAbsoluteLayerBlock (markerReferenceRadius * n) FiniteRepairState.front
          (canonicalTailScheduledUpdate markerReferenceRadius R canonicalTailMomentMultiplier s n)
          (canonicalTailScheduledNode markerReferenceRadius R canonicalTailMomentMultiplier s n)
          (canonicalInitialRepairState R s n ha hb cells) m) := by
  unfold canonicalPermanentSpectrumData
  exact PermanentSpectrumData.ofLists_layerThermal _ _ _ _ _ t m

/-- Actual disjoint-cell estimates prove convergence of these very spectrum
layers; there is no thermal convergence premise about the completed data. -/
theorem summable_canonicalPermanentSpectrumData_layerThermal
    (ha100 : (100 : ℝ) ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) {t : ℝ} (ht : 0 < t) :
    Summable ((canonicalPermanentSpectrumData R s n ha hb cells).layerThermal t) := by
  have hT : (1 : ℝ) ≤ ((markerReferenceRadius * n : ℕ) : ℝ) :=
    hb.trans (canonicalMarker_le_initialLayer n)
  change Summable (fun m => (canonicalPermanentSpectrumData R s n ha hb cells).layerThermal t m)
  simpa only [canonicalPermanentSpectrumData_layerThermal] using
    summable_canonicalTailAbsoluteLayerBlock_thermal markerReferenceRadius R
      canonicalTailMomentMultiplier s n (canonicalInitialRepairState R s n ha hb cells)
      ha100 hT ht

/-- The actual marker and every repeated initial and emitted unit node have
a convergent ordinary thermal sum. -/
theorem canonicalPermanentSpectrumData_thermal_summable
    (ha100 : (100 : ℝ) ≤ ((R * s ^ 2 * n : ℕ) : ℝ)) {t : ℝ} (ht : 0 < t) :
    Summable (fun i : (canonicalPermanentSpectrumData R s n ha hb cells).Node =>
      Real.exp (-t * (canonicalPermanentSpectrumData R s n ha hb cells).energy i)) :=
  (canonicalPermanentSpectrumData R s n ha hb cells).thermal_summable t
    (summable_canonicalPermanentSpectrumData_layerThermal R s n ha hb cells ha100 ht)

end ConjectureD.Construction
