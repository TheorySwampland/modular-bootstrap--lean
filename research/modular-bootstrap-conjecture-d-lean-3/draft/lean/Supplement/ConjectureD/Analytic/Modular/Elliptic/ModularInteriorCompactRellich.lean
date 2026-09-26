import Supplement.ConjectureD.Analytic.Modular.Elliptic.ModularInteriorCompactEnergy
import ConjectureD.Analytic.Modular.Elliptic.ModularInteriorCompactCore
import ConjectureD.Analytic.Elliptic.LocalSobolevCompactRellich

/-!
# Euclidean Rellich applied to the actual modular graph core

The literal cutoff functions of a bounded modular graph-core family satisfy
the proved Euclidean hypotheses, with constants derived from modular norms.
-/

noncomputable section

namespace ConjectureD.Analytic.ModularGradient

open Set MeasureTheory
open scoped ContDiff

theorem totallyBounded_cutoff_core {χ : ℂ → ℂ} (hχ : ContDiff ℝ ∞ χ)
    (hc : HasCompactSupport χ) (hs : tsupport χ ⊆ modularInterior)
    (T : Set ℂ) [CompactSpace T] {R : ℝ} (hR : 0 ≤ R) :
    TotallyBounded (range (fun F : {F : smoothCore // ‖coreForm F‖ ≤ R} =>
      LocalSobolev.restrictedLp T (fun z => χ z * F.val.val z)
        (cutoff_contDiff hχ hs F.val).continuous)) := by
  obtain ⟨B, hB, hb⟩ := exists_cutoff_energy_bound hχ hc hs
  let : CompactSpace (tsupport χ) := isCompact_iff_compactSpace.mp hc
  let g : {F : smoothCore // ‖coreForm F‖ ≤ R} → ℂ → ℂ :=
    fun F z => χ z * F.val.val z
  have hg (F : {F : smoothCore // ‖coreForm F‖ ≤ R}) : ContDiff ℝ 1 (g F) :=
    (cutoff_contDiff hχ hs F.val).of_le (by simp)
  have hsupport (F : {F : smoothCore // ‖coreForm F‖ ≤ R}) :
      tsupport (g F) ⊆ tsupport χ := cutoff_tsupport_subset χ F.val
  have hv (F : {F : smoothCore // ‖coreForm F‖ ≤ R}) :
      (∫ z : ℂ, ‖g F z‖ ^ 2) ≤ (B * R) ^ 2 := by
    have hn := (value_norm_le_coreForm F.val).trans F.property
    calc
      _ ≤ B ^ 2 * ‖value F.val‖ ^ 2 := (hb F.val).1
      _ ≤ B ^ 2 * R ^ 2 := mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (norm_nonneg _) hn 2) (sq_nonneg _)
      _ = _ := by ring
  have he (F : {F : smoothCore // ‖coreForm F‖ ≤ R}) :
      (∫ z : ℂ, ‖fderiv ℝ (g F) z‖ ^ 2) ≤ (2 * B * R) ^ 2 := by
    have h := (hb F.val).2
    rw [← coreForm_norm_sq] at h
    calc
      _ ≤ (2 * B) ^ 2 * ‖coreForm F.val‖ ^ 2 := h
      _ ≤ (2 * B) ^ 2 * R ^ 2 := mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (norm_nonneg _) F.property 2) (sq_nonneg _)
      _ = _ := by ring
  exact LocalSobolev.totallyBounded_restrictedLp_of_uniform_energy
    (tsupport χ) T g hg hsupport (mul_nonneg hB.le hR)
    (mul_nonneg (mul_nonneg (by norm_num) hB.le) hR) hv he

end ConjectureD.Analytic.ModularGradient
