import ConjectureD.Construction.InitialRepairState
import ConjectureD.Construction.FiniteRepairStateOutput
import ConjectureD.Construction.MarkerReferenceDensityOutput
import ConjectureD.Construction.InitialDensityClipping

/-! The actual initial repair history has precisely the literal retained unit
nodes and the stored, pointwise cleared ordinary continuum as its output. -/

noncomputable section
open Set MeasureTheory
open scoped Classical BigOperators

namespace ConjectureD.Construction
open Analytic

variable (S : Finset ℤ) (a b : ℝ) (ha : 2 ≤ a) (hb : 1 ≤ b) (U : ℝ) (k : ℕ)
  (cells : ∀ J : S, InitialReferenceCell J (max b |(J : ℝ)|) U k
    (canonicalMarkerReferenceDensity a b ha hb J))
  (B0 : ℝ) (hB0 : 1 ≤ B0) (hcut : ∀ J, (cells J).right < B0)

include hcut in
/-- The finite sum of actual exterior responses has an ordinary thermal integral. -/
theorem initialRepairExterior_thermal_integrable (j : ℤ) {t : ℝ} (ht : 0 < t) :
    Integrable (fun e => Real.exp (-t * e) *
      initialRepairExterior S a b ha hb U k cells B0 hB0 j e) (referenceMeasure j) := by
  simpa only [initialRepairExterior, Finset.mul_sum, mul_ite, mul_zero] using
    integrable_finsetSum Finset.univ (fun J _ =>
      (cells J).integrable_exteriorNumerator_indicator_thermal B0 hB0
        (le_max_right b |(J : ℝ)|) (hcut J) j ht)

include hcut in
/-- Clipping the reference and actual exterior sum preserves ordinary thermal integrability. -/
theorem initialRepairNumerator_thermal_integrable (j : ℤ) {t : ℝ} (ht : 0 < t) :
    Integrable (fun e => Real.exp (-t * e) *
      initialRepairNumerator S a b ha hb U k cells B0 hB0 j e) (referenceMeasure j) := by
  have hi := ((canonicalMarkerReferenceDensity_thermal_integrable a b ha hb j ht).add
    (initialRepairExterior_thermal_integrable S a b ha hb U k cells B0 hB0 hcut j ht)).indicator
      (measurableSet_Ici (a := initialRepairFront S a b ha hb U k cells j))
  apply hi.congr
  filter_upwards [] with e
  by_cases he : e < initialRepairFront S a b ha hb U k cells j
  · simp [initialRepairNumerator, he, not_le.mpr he]
  · simp [initialRepairNumerator, he, le_of_not_gt he, mul_add]

theorem initialRepairState_thermalIntegrable :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).ThermalIntegrable :=
  fun j _ ht => initialRepairNumerator_thermal_integrable S a b ha hb U k cells B0 hB0 hcut j ht

include hcut in
private theorem initialRepairExterior_density_sum (j : ℤ) {t : ℝ} (ht : 0 < t) :
    (∑ J : S, (referenceMeasure j).withDensityᵥ (fun e => if B0 < e then
      Real.exp (-t * e) * (cells J).exteriorNumerator B0 hB0 j e else 0)) =
    (referenceMeasure j).withDensityᵥ (fun e => Real.exp (-t * e) *
      initialRepairExterior S a b ha hb U k cells B0 hB0 j e) := by
  ext s hs
  simp only [_root_.sum_apply]
  rw [withDensityᵥ_apply
    (initialRepairExterior_thermal_integrable S a b ha hb U k cells B0 hB0 hcut j ht) hs]
  rw [Finset.sum_congr rfl (fun J _ => withDensityᵥ_apply
    ((cells J).integrable_exteriorNumerator_indicator_thermal B0 hB0
      (le_max_right b |(J : ℝ)|) (hcut J) j ht) hs)]
  rw [← integral_finsetSum Finset.univ (fun J _ =>
    ((cells J).integrable_exteriorNumerator_indicator_thermal B0 hB0
      (le_max_right b |(J : ℝ)|) (hcut J) j ht).restrict)]
  apply integral_congr_ae
  filter_upwards [] with e
  simp only [initialRepairExterior, Finset.mul_sum, mul_ite, mul_zero]

private theorem initialRepairHistory_output_decomposition (j : ℤ) {t : ℝ} (ht : 0 < t) :
    repairHistoryThermalOutput
      (initialRepairHistory S a b ha hb U k cells B0 hB0 hcut) j t =
      (∑ J : S, if j = (J : ℤ) then thermalSignedInputMeasure (cells J).residual t else 0) +
      (referenceMeasure j).withDensityᵥ (fun e => Real.exp (-t * e) *
        initialRepairExterior S a b ha hb U k cells B0 hB0 j e) := by
  rw [repairHistoryThermalOutput_initialRepairHistory]
  simp_rw [(fun J : S => (cells J).repairOutput_eq_residual_add_exterior B0 hB0
    (le_max_right b |(J : ℝ)|) (hcut J) j ht)]
  rw [Finset.sum_add_distrib,
    initialRepairExterior_density_sum S a b ha hb U k cells B0 hB0 hcut j ht]

private theorem initialRepairResidual_sum_of_mem (j : ℤ) (hj : j ∈ S) (t : ℝ) :
    (∑ J : S, if j = (J : ℤ) then thermalSignedInputMeasure (cells J).residual t else 0) =
      thermalSignedInputMeasure (cells ⟨j, hj⟩).residual t := by
  rw [Finset.sum_eq_single (⟨j, hj⟩ : S)]
  · simp
  · intro J _ hJ
    exact ite_eq_right (fun he => hJ (Subtype.ext he.symm))
  · simp

private theorem initialRepairResidual_sum_of_notMem (j : ℤ) (hj : j ∉ S) (t : ℝ) :
    (∑ J : S, if j = (J : ℤ) then thermalSignedInputMeasure (cells J).residual t else 0) = 0 := by
  apply Finset.sum_eq_zero
  intro J _
  split_ifs with he
  · exact (hj (he ▸ J.property)).elim
  · rfl

include hcut in
/-- On a repaired row the clipped representative is exactly the removed cell
density plus all actual exterior responses, up to ordinary null sets. -/
theorem initialRepairNumerator_ae_of_mem (j : ℤ) (hj : j ∈ S) :
    initialRepairNumerator S a b ha hb U k cells B0 hB0 j =ᵐ[referenceMeasure j]
      (fun e => removeCellDensity (max b |(j : ℝ)|) (cells ⟨j, hj⟩).right
        (canonicalMarkerReferenceDensity a b ha hb j) e +
        initialRepairExterior S a b ha hb U k cells B0 hB0 j e) := by
  change (fun e => if e < initialRepairFront S a b ha hb U k cells j then 0 else
    canonicalMarkerReferenceDensity a b ha hb j e +
      initialRepairExterior S a b ha hb U k cells B0 hB0 j e) =ᵐ[referenceMeasure j] _
  rw [initialRepairFront_of_mem S a b ha hb U k cells j hj]
  exact clippedDensity_ae_eq_removeCellDensity_add (referenceMeasure j)
      (max b |(j : ℝ)|) (cells ⟨j, hj⟩).right B0
      (canonicalMarkerReferenceDensity a b ha hb j)
      (initialRepairExterior S a b ha hb U k cells B0 hB0 j)
      (canonicalMarkerReferenceDensity_ae_eq_zero_below_max a b ha hb j)
      (fun e he => initialRepairExterior_eq_zero S a b ha hb U k cells B0 hB0 j e he.le)
      (hcut ⟨j, hj⟩).le

include hcut in
/-- On an unselected row clipping changes neither the reference nor any
actual exterior response in the physical reference measure. -/
theorem initialRepairNumerator_ae_of_notMem (j : ℤ) (hj : j ∉ S) :
    initialRepairNumerator S a b ha hb U k cells B0 hB0 j =ᵐ[referenceMeasure j]
      (fun e => canonicalMarkerReferenceDensity a b ha hb j e +
        initialRepairExterior S a b ha hb U k cells B0 hB0 j e) := by
  have hgap : ∀ᵐ e ∂referenceMeasure j, e < max b |(j : ℝ)| →
      initialRepairExterior S a b ha hb U k cells B0 hB0 j e = 0 := by
    filter_upwards [referenceMeasure_ae_above_edge j] with e hedge he
    have heb : e < b := (lt_max_iff.mp he).resolve_right (not_lt.mpr hedge.le)
    apply Finset.sum_eq_zero
    intro J _
    have hbB : b < B0 := ((le_max_left b |(J : ℝ)|).trans
      (cells J).left_le_right).trans_lt (hcut J)
    exact ite_eq_right (not_lt.mpr (heb.trans hbB).le)
  change (fun e => if e < initialRepairFront S a b ha hb U k cells j then 0 else
    canonicalMarkerReferenceDensity a b ha hb j e +
      initialRepairExterior S a b ha hb U k cells B0 hB0 j e) =ᵐ[referenceMeasure j] _
  rw [initialRepairFront_of_notMem S a b ha hb U k cells j hj]
  exact clippedDensity_ae_eq_add (referenceMeasure j) (max b |(j : ℝ)|)
      (canonicalMarkerReferenceDensity a b ha hb j)
      (initialRepairExterior S a b ha hb U k cells B0 hB0 j)
      (canonicalMarkerReferenceDensity_ae_eq_zero_below_max a b ha hb j) hgap

/-- The literal initial history has exactly its marker, chosen unit nodes,
and the ordinary continuum stored in the common finite-state representation. -/
theorem initialRepairState_hasThermalOutput :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).HasThermalOutput a b ha hb := by
  intro j t ht
  have hq := canonicalMarkerReferenceDensity_thermal_integrable a b ha hb j ht
  have hr := initialRepairExterior_thermal_integrable S a b ha hb U k cells B0 hB0 hcut j ht
  change canonicalMarkerReferenceThermalMeasure a b ha hb j t +
      repairHistoryThermalOutput (initialRepairHistory S a b ha hb U k cells B0 hB0 hcut) j t =
    (unitMarkerThermalMeasure b j t +
      unitNodeRowThermalMeasure (initialRepairNodes S a b ha hb U k cells) j t) +
      (referenceMeasure j).withDensityᵥ (fun e => Real.exp (-t * e) *
        initialRepairNumerator S a b ha hb U k cells B0 hB0 j e)
  rw [canonicalMarkerReferenceThermalMeasure_eq_marker_add_density a b ha hb j ht,
    initialRepairHistory_output_decomposition S a b ha hb U k cells B0 hB0 hcut j ht,
    unitNodeRowThermalMeasure_initialRepairNodes]
  change (unitMarkerThermalMeasure b j t + _) + _ = _
  by_cases hj : j ∈ S
  · rw [dite_eq_left hj, initialRepairResidual_sum_of_mem S a b ha hb U k cells j hj t]
    have heq : (referenceMeasure j).withDensityᵥ (fun e => Real.exp (-t * e) *
        initialRepairNumerator S a b ha hb U k cells B0 hB0 j e) =
      (referenceMeasure j).withDensityᵥ (fun e => Real.exp (-t * e) *
        removeCellDensity (max b |(j : ℝ)|) (cells ⟨j, hj⟩).right
          (canonicalMarkerReferenceDensity a b ha hb j) e) +
      (referenceMeasure j).withDensityᵥ (fun e => Real.exp (-t * e) *
        initialRepairExterior S a b ha hb U k cells B0 hB0 j e) := by
      rw [← withDensityᵥ_add (integrable_thermal_removeCellDensity j _ _ t hq) hr]
      apply WithDensityᵥEq.congr_ae
      filter_upwards [initialRepairNumerator_ae_of_mem S a b ha hb U k cells B0 hB0 hcut j hj]
        with e he
      simp only [he, Pi.add_apply, mul_add]
    rw [heq]
    have hreplace := (cells ⟨j, hj⟩).thermal_replacement t hq
    rw [thermalSignedInputMeasure_unitAtomSignedMeasure] at hreplace
    calc
      _ = unitMarkerThermalMeasure b j t +
          ((referenceMeasure j).withDensityᵥ (fun e => Real.exp (-t * e) *
            canonicalMarkerReferenceDensity a b ha hb j e) +
            thermalSignedInputMeasure (cells ⟨j, hj⟩).residual t) +
          (referenceMeasure j).withDensityᵥ (fun e => Real.exp (-t * e) *
            initialRepairExterior S a b ha hb U k cells B0 hB0 j e) := by abel
      _ = _ := by rw [hreplace]; abel
  · rw [dite_eq_right hj, initialRepairResidual_sum_of_notMem S a b ha hb U k cells j hj t,
      zero_add, add_zero]
    have heq : (referenceMeasure j).withDensityᵥ (fun e => Real.exp (-t * e) *
        initialRepairNumerator S a b ha hb U k cells B0 hB0 j e) =
      (referenceMeasure j).withDensityᵥ (fun e => Real.exp (-t * e) *
        canonicalMarkerReferenceDensity a b ha hb j e) +
      (referenceMeasure j).withDensityᵥ (fun e => Real.exp (-t * e) *
        initialRepairExterior S a b ha hb U k cells B0 hB0 j e) := by
      rw [← withDensityᵥ_add hq hr]
      apply WithDensityᵥEq.congr_ae
      filter_upwards [initialRepairNumerator_ae_of_notMem S a b ha hb U k cells B0 hB0 hcut j hj]
        with e he
      simp only [he, Pi.add_apply, mul_add]
    rw [heq, add_assoc]

/-- Every output atom is one of the persistent marker or literal initial nodes. -/
theorem initialRepairState_thermalOutput_singleton (j : ℤ) {t : ℝ} (ht : 0 < t) (e : ℝ) :
    (initialRepairState S a b ha hb U k cells B0 hB0 hcut).thermalOutput a b ha hb j t {e} =
      (initialRepairState S a b ha hb U k cells B0 hB0 hcut).atomicThermalOutput b j t {e} := by
  rw [initialRepairState_hasThermalOutput S a b ha hb U k cells B0 hB0 hcut j t ht,
    _root_.add_apply, FiniteRepairState.continuumThermalOutput,
    withDensityᵥ_apply
      (initialRepairState_thermalIntegrable S a b ha hb U k cells B0 hB0 hcut j t ht)
      (measurableSet_singleton e)]
  simp

end ConjectureD.Construction
