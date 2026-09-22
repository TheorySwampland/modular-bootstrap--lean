import BTZEntropy.Comparison.ReferenceLowBandActual
import BTZEntropy.Comparison.SpinComparison
import BTZEntropy.Analytic.SaddleExpansionUniform
import BTZEntropy.Analytic.SaddleRelative

/-!
# Proposition 2.3: smooth BTZ entropy

The actual fixed-cutoff spectra, with every admitted node selector, have the
prescribed all-order entropy expansion. The proof compares their full state
counts with the actual integer reference, removes the noncentral spin images,
and applies the proved BTZ saddle and logarithmic estimates.
-/

noncomputable section

open Set Filter ConjectureD
open BTZEntropy.Construction BTZEntropy.Comparison

namespace BTZEntropy

universe u

/-- The actual integer-spin comparison along the exact charge sequence. -/
theorem integerReference_btz_uniformRemainder {ι : Type u}
    (B : ℝ) (selectors : Set ι) (φ : SmoothKernel) (P : ℕ) :
    UniformRemainder B selectors P (fun _ K _ x =>
      (integerLeadingSmoothCount φ (shift (gapFamilyCharge K)) 0
          (x * gapFamilyCharge K) - btzCount φ x (gapFamilyCharge K)) /
        saddleCountScale φ x (gapFamilyCharge K)) := by
  intro L U hL hLU
  obtain ⟨A, hA, herror⟩ := integerLeadingSmoothCount_sub_btz_saddleScale φ hL hLU P
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_gapFamilyShift_ge A)
  refine ⟨1, zero_lt_one, max N 1, le_max_right _ _, ?_⟩
  intro σ hσ K hK δ hδ x hx
  have ha : A ≤ shift (gapFamilyCharge K) := by
    simpa only [shift_gapFamilyCharge] using hN K ((le_max_left _ _).trans hK)
  have he := herror (shift (gapFamilyCharge K)) ha x hx
  have hc : 12 * shift (gapFamilyCharge K) + 1 = gapFamilyCharge K := by
    unfold shift
    ring
  simpa only [hc] using he

/-- Full-state count matching for the very same constructed spectra. -/
theorem fixedFamily_btz_uniformRelativeMatching (B : ℝ) (φ : SmoothKernel) :
    UniformRelativeMatching B (fixedFamilySelectors B) (fixedFamilySpectrum B) φ
      (fun K x => btzCount φ x (gapFamilyCharge K)) := by
  apply uniformRelativeMatching_of_saddleScale_error φ (btzCount φ)
    (uniformSaddleCountExpansion_btzCount φ)
  intro P hP
  have h := (fixedFamily_fullIntegerReference_uniformRemainder B φ P).add
    (integerReference_btz_uniformRemainder B (fixedFamilySelectors B) φ P)
  convert h using 1
  funext σ K δ x
  ring

/-- Proposition 2.3 for the explicit, inhabited class of all admitted
fixed-cutoff construction selectors. No construction or analytic premise
remains beyond the stated positive cutoff. -/
theorem smoothBTZFamily_fixedCutoff (B : ℝ) (hB : 0 < B) :
    SmoothBTZFamily B (fixedFamilySelectors B) (fixedFamilySpectrum B) := by
  refine ⟨actual_uniformFixedCutoffFamily B hB, ?_⟩
  intro φ
  exact uniformSmoothEntropyExpansion_of_saddleCountExpansion φ (btzCount φ)
    (uniformSaddleCountExpansion_btzCount φ) (fixedFamily_btz_uniformRelativeMatching B φ).2

/-- The existential formulation, with a genuinely nonempty selector class. -/
theorem smoothBTZFamily_exists (B : ℝ) (hB : 0 < B) :
    ∃ (ι : Type) (selectors : Set ι) (family : ι → ℕ → ℝ → Spectrum),
      SmoothBTZFamily B selectors family :=
  ⟨ActualFixedFamilySelector B, fixedFamilySelectors B, fixedFamilySpectrum B,
    smoothBTZFamily_fixedCutoff B hB⟩

end BTZEntropy
