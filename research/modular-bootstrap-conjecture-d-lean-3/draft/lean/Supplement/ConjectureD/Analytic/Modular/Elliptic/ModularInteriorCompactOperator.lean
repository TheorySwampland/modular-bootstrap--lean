import ConjectureD.Analytic.Modular.Elliptic.ModularInteriorCompactSmooth
import Supplement.ConjectureD.Analytic.Modular.Elliptic.ModularInteriorCompactEnergy
import ConjectureD.Analytic.Modular.Elliptic.ModularInteriorCompactCore
import ConjectureD.Analytic.Elliptic.LocalSobolevCompactRestriction
import Mathlib.Analysis.Normed.Operator.Extend

/-!
# The actual interior cutoff operator on the closed form domain

The ordinary cutoff of a smooth modular core function defines a bounded map
into local Euclidean `L²`.  Its bound is derived from the actual cutoff energy
estimate.  Density of the core in the graph norm then gives a continuous
linear operator on the completed form domain, with exact core agreement.
-/

noncomputable section

namespace ConjectureD.Analytic.ModularGradient

open Set MeasureTheory
open scoped ContDiff

/-- Ordinary multiplication by the cutoff, restricted to a compact Euclidean
set, on the actual smooth modular core. -/
def cutoffCoreMap (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ)
    (hs : tsupport χ ⊆ modularInterior) (T : Set ℂ) [CompactSpace T] :
    smoothCore →ₗ[ℂ] Lp ℂ 2 (LocalSobolev.restrictedVolume T) where
  toFun F := LocalSobolev.restrictedLp T (fun z => χ z * F.val z)
    (cutoff_contDiff hχ hs F).continuous
  map_add' F G := by
    apply Lp.ext
    filter_upwards [LocalSobolev.restrictedLp_ae T _
        (cutoff_contDiff hχ hs (F + G)).continuous,
      LocalSobolev.restrictedLp_ae T _ (cutoff_contDiff hχ hs F).continuous,
      LocalSobolev.restrictedLp_ae T _ (cutoff_contDiff hχ hs G).continuous,
      Lp.coeFn_add (LocalSobolev.restrictedLp T _ (cutoff_contDiff hχ hs F).continuous)
        (LocalSobolev.restrictedLp T _ (cutoff_contDiff hχ hs G).continuous)]
      with z hsum hF hG hadd
    rw [hsum, hadd]
    simp only [Pi.add_apply, hF, hG, Submodule.coe_add, mul_add]
  map_smul' c F := by
    apply Lp.ext
    filter_upwards [LocalSobolev.restrictedLp_ae T _
        (cutoff_contDiff hχ hs (c • F)).continuous,
      LocalSobolev.restrictedLp_ae T _ (cutoff_contDiff hχ hs F).continuous,
      Lp.coeFn_smul c (LocalSobolev.restrictedLp T _
        (cutoff_contDiff hχ hs F).continuous)] with z hsmul hF hcoe
    simp only [RingHom.id_apply]
    rw [hsmul, hcoe]
    simp only [Pi.smul_apply, hF, Submodule.coe_smul, smul_eq_mul]
    ring

theorem cutoffCoreMap_ae (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ)
    (hs : tsupport χ ⊆ modularInterior) (T : Set ℂ) [CompactSpace T]
    (F : smoothCore) :
    cutoffCoreMap χ hχ hs T F =ᵐ[LocalSobolev.restrictedVolume T]
      fun z : T => χ z * F.val z :=
  LocalSobolev.restrictedLp_ae T _ (cutoff_contDiff hχ hs F).continuous

theorem cutoffCoreMap_norm_sq (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ)
    (hs : tsupport χ ⊆ modularInterior) (T : Set ℂ) [CompactSpace T]
    (F : smoothCore) :
    ‖cutoffCoreMap χ hχ hs T F‖ ^ 2 = ∫ z in T, ‖χ z * F.val z‖ ^ 2 :=
  LocalSobolev.restrictedLp_norm_sq T _ (cutoff_contDiff hχ hs F).continuous

/-- The local cutoff map is bounded by the actual modular value norm.  The
constant comes from the proved cutoff energy estimate. -/
theorem exists_cutoffCoreMap_value_bound {χ : ℂ → ℂ} (hχ : ContDiff ℝ ∞ χ)
    (hc : HasCompactSupport χ) (hs : tsupport χ ⊆ modularInterior)
    (T : Set ℂ) [CompactSpace T] :
    ∃ B : ℝ, 0 < B ∧ ∀ F : smoothCore,
      ‖cutoffCoreMap χ hχ hs T F‖ ≤ B * ‖value F‖ := by
  obtain ⟨B, hB, henergy⟩ := exists_cutoff_energy_bound hχ hc hs
  refine ⟨B, hB, fun F => ?_⟩
  have hmem : MemLp (fun z => χ z * F.val z) 2 (volume : Measure ℂ) :=
    (cutoff_contDiff hχ hs F).continuous.memLp_of_hasCompactSupport
      (cutoff_hasCompactSupport hc F)
  have hint : Integrable (fun z => ‖χ z * F.val z‖ ^ 2) (volume : Measure ℂ) :=
    (memLp_two_iff_integrable_sq_norm hmem.aestronglyMeasurable).mp hmem
  have hsq : ‖cutoffCoreMap χ hχ hs T F‖ ^ 2 ≤ (B * ‖value F‖) ^ 2 := by
    calc
      ‖cutoffCoreMap χ hχ hs T F‖ ^ 2 = ∫ z in T, ‖χ z * F.val z‖ ^ 2 :=
        cutoffCoreMap_norm_sq χ hχ hs T F
      _ ≤ ∫ z : ℂ, ‖χ z * F.val z‖ ^ 2 :=
        integral_mono_measure (Measure.restrict_le_self)
          (Filter.Eventually.of_forall (fun _ => sq_nonneg _)) hint
      _ ≤ B ^ 2 * ‖value F‖ ^ 2 := (henergy F).1
      _ = (B * ‖value F‖) ^ 2 := by ring
  exact
    (sq_le_sq₀ (norm_nonneg _) (mul_nonneg hB.le (norm_nonneg _))).mp hsq

/-- The local cutoff map is bounded in the actual graph norm, without any
assumed Sobolev estimate. -/
theorem exists_cutoffCoreMap_bound {χ : ℂ → ℂ} (hχ : ContDiff ℝ ∞ χ)
    (hc : HasCompactSupport χ) (hs : tsupport χ ⊆ modularInterior)
    (T : Set ℂ) [CompactSpace T] :
    ∃ B : ℝ, 0 < B ∧ ∀ F : smoothCore,
      ‖cutoffCoreMap χ hχ hs T F‖ ≤ B * ‖coreForm F‖ := by
  obtain ⟨B, hB, hnorm⟩ := exists_cutoffCoreMap_value_bound hχ hc hs T
  exact ⟨B, hB, fun F => (hnorm F).trans
    (mul_le_mul_of_nonneg_left (value_norm_le_coreForm F) hB.le)⟩

/-- Continuous extension of the genuine cutoff map to the closed form domain. -/
def cutoffOperator (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ)
    (hc : HasCompactSupport χ) (hs : tsupport χ ⊆ modularInterior)
    (T : Set ℂ) [CompactSpace T] :
    FormDomain →L[ℂ] Lp ℂ 2 (LocalSobolev.restrictedVolume T) := by
  have _hbound := exists_cutoffCoreMap_bound hχ hc hs T
  exact (cutoffCoreMap χ hχ hs T).extendOfNorm coreForm

/-- The completed cutoff agrees with ordinary multiplication on every actual
smooth modular core function. -/
@[simp] theorem cutoffOperator_coreForm (χ : ℂ → ℂ) (hχ : ContDiff ℝ ∞ χ)
    (hc : HasCompactSupport χ) (hs : tsupport χ ⊆ modularInterior)
    (T : Set ℂ) [CompactSpace T] (F : smoothCore) :
    cutoffOperator χ hχ hc hs T (coreForm F) = cutoffCoreMap χ hχ hs T F := by
  obtain ⟨B, _, hB⟩ := exists_cutoffCoreMap_bound hχ hc hs T
  exact LinearMap.extendOfNorm_eq coreForm_denseRange ⟨B, hB⟩ F

/-- The same internally established constant bounds the extension itself. -/
theorem exists_cutoffOperator_bound {χ : ℂ → ℂ} (hχ : ContDiff ℝ ∞ χ)
    (hc : HasCompactSupport χ) (hs : tsupport χ ⊆ modularInterior)
    (T : Set ℂ) [CompactSpace T] :
    ∃ B : ℝ, 0 < B ∧ ‖cutoffOperator χ hχ hc hs T‖ ≤ B := by
  obtain ⟨B, hB, hnorm⟩ := exists_cutoffCoreMap_bound hχ hc hs T
  exact ⟨B, hB, LinearMap.opNorm_extendOfNorm_le coreForm_denseRange hB.le hnorm⟩

end ConjectureD.Analytic.ModularGradient
