import ConjectureD.Construction.CanonicalTailRecurrenceEnvelope
import ConjectureD.Construction.LayerScheduleReachability

/-! Every live row slot in the actual canonical schedule selects a proved
physical cell. The unconditional finite error budget supplies its envelope;
the two literal row occurrences then advance the frontier by a whole layer. -/

noncomputable section
namespace ConjectureD.Construction

open Set Real Analytic

variable (R s : ℕ) (hR : 0 < R) (hs : 0 < s) (n : ℕ)
  (hn : canonicalTailParameterThreshold R s hR hs ≤ n)
  (initial : FiniteRepairState) (hi : initial.ThermalIntegrable)
  (herr : ∀ (j : ℤ) (E : ℝ), |(j : ℝ)| ≤ E → initial.front j ≤ E →
    |initial.numerator j E - vacuumLeading ((R * s ^ 2 * n : ℕ) : ℝ) E j| ≤
      (5 / 8 : ℝ) * exp (7 * sqrt (((R * s ^ 2 * n : ℕ) : ℝ) * E)))

include hR hs hn hi herr

/-- On any reached partial prefix, the established numerical budget supplies
all analytic hypotheses needed by the actual cell selection theorem. -/
theorem canonicalTailPartialState_valid (k r : ℕ) (J : ℤ)
    (hJ : |(J : ℝ)| ≤ ((markerReferenceRadius * n + k : ℕ) : ℝ))
    (hL : ((markerReferenceRadius * n + k : ℕ) : ℝ) ≤
      (canonicalTailPartialState R s n initial k r).front J)
    (hLt : (canonicalTailPartialState R s n initial k r).front J <
      ((markerReferenceRadius * n + k : ℕ) : ℝ) + 1) :
    CanonicalTailStepValid markerReferenceRadius R canonicalTailMomentMultiplier s n
      (canonicalTailPartialState R s n initial k r) (markerReferenceRadius * n + k) J := by
  apply canonicalTailStepValid_of_canonical R s hR hs n hn _ _ J
    (Nat.le_add_right _ _) hL hLt (hJ.trans hL)
    (canonicalTailPartialState_thermalIntegrable R s n initial hi k r)
  intro E hE
  exact canonicalTailPartialState_error_le R s hR hs n hn initial hi herr k r J E
    ((hJ.trans hL).trans hE.1) hE.1

omit hR hs hn hi herr in
/-- The actual partial state is the literal preceding list for any slot split. -/
theorem canonicalTailPartialState_eq_before (k : ℕ) (before after : List ℤ) (J : ℤ)
    (hslots : layerSlots (markerReferenceRadius * n + k) = before ++ J :: after) :
    canonicalTailPartialState R s n initial k before.length =
      before.foldl (fun state j => executeSlot (markerReferenceRadius * n + k)
        FiniteRepairState.front (canonicalTailUpdate R s n (markerReferenceRadius * n + k))
        j state) (canonicalTailState R s n initial k) := by
  unfold canonicalTailPartialState
  rw [hslots, List.take_left]

/-- All rows are cleared to the absolute current layer, including rows which
were not executed because their previous frontier was already farther out. -/
theorem canonicalTailState_frontInvariant
    (hf : FrontInvariant (markerReferenceRadius * n) FiniteRepairState.front initial)
    (k : ℕ) :
    FrontInvariant (markerReferenceRadius * n + k) FiniteRepairState.front
      (canonicalTailState R s n initial k) := by
  apply scheduledLayerState_frontInvariant_of_prefix_advance
    (markerReferenceRadius * n) FiniteRepairState.front (canonicalTailUpdate R s n)
    initial (canonicalTailUpdate_front_mono R s n) hf _ k
  intro k before after J hslots
  dsimp only
  intro hL hLt
  have hJmem : J ∈ layerSlots (markerReferenceRadius * n + k) := by
    rw [hslots]
    simp
  have hJ : |(J : ℝ)| ≤ ((markerReferenceRadius * n + k : ℕ) : ℝ) := by
    exact_mod_cast (mem_layerSlots _ _).mp hJmem
  have hstate := canonicalTailPartialState_eq_before R s n initial k before after J hslots
  have hv := canonicalTailPartialState_valid R s hR hs n hn initial hi herr k before.length J hJ
  rw [hstate] at hv
  exact canonicalTailRawStep_front_advance (hv hL hLt)

/-- The physical front in every actual partial prefix is at least the current layer. -/
theorem canonicalTailPartialState_frontInvariant
    (hf : FrontInvariant (markerReferenceRadius * n) FiniteRepairState.front initial)
    (k r : ℕ) :
    FrontInvariant (markerReferenceRadius * n + k) FiniteRepairState.front
      (canonicalTailPartialState R s n initial k r) := by
  intro j
  apply (canonicalTailState_frontInvariant R s hR hs n hn initial hi herr hf k j).trans
  exact front_le_foldl FiniteRepairState.front _
    (fun state J i => executeSlot_front_mono_of_update _ _ _
      (canonicalTailUpdate_front_mono R s n _) J state i) _ _ j

/-- A slot in the prescribed spin range executes a genuine actual cell exactly
when its row has not yet reached the next layer. -/
theorem canonicalTailPartialState_valid_of_uncleared
    (hf : FrontInvariant (markerReferenceRadius * n) FiniteRepairState.front initial)
    (k r : ℕ) (J : ℤ)
    (hJ : |(J : ℝ)| ≤ ((markerReferenceRadius * n + k : ℕ) : ℝ))
    (hLt : (canonicalTailPartialState R s n initial k r).front J <
      ((markerReferenceRadius * n + k : ℕ) : ℝ) + 1) :
    CanonicalTailStepValid markerReferenceRadius R canonicalTailMomentMultiplier s n
      (canonicalTailPartialState R s n initial k r) (markerReferenceRadius * n + k) J :=
  canonicalTailPartialState_valid R s hR hs n hn initial hi herr k r J hJ
    ((le_max_left _ _).trans
      (canonicalTailPartialState_frontInvariant R s hR hs n hn initial hi herr hf k r J)) hLt

/-- The actual front has the quantitative escape needed for the continuum tail. -/
theorem canonicalTailState_front_ge
    (hf : FrontInvariant (markerReferenceRadius * n) FiniteRepairState.front initial)
    (k : ℕ) (j : ℤ) :
    ((markerReferenceRadius * n + k : ℕ) : ℝ) ≤
      (canonicalTailState R s n initial k).front j :=
  (le_max_left _ _).trans
    (canonicalTailState_frontInvariant R s hR hs n hn initial hi herr hf k j)

end ConjectureD.Construction
