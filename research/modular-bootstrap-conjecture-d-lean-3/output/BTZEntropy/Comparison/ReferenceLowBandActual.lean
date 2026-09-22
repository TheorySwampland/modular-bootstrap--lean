import BTZEntropy.Comparison.ReferenceLowBandRate
import BTZEntropy.Comparison.DiscreteReference
import BTZEntropy.Comparison.UniformEstimate

/-! The actual permanent spectrum compared directly with the full integer
reference cone. The fixed low-energy cutoff is removed with its proved
all-descendant estimate. -/

noncomputable section

open Set ConjectureD BTZEntropy.Construction

namespace BTZEntropy

universe u

theorem UniformRemainder.sub {ι : Type u} {B : ℝ} {selectors : Set ι} {P : ℕ}
    {f g : ι → ℕ → ℝ → ℝ → ℝ}
    (hf : UniformRemainder B selectors P f) (hg : UniformRemainder B selectors P g) :
    UniformRemainder B selectors P (fun σ K δ x => f σ K δ x - g σ K δ x) := by
  have hneg : UniformRemainder B selectors P (fun σ K δ x => -g σ K δ x) := by
    intro L U hL hLU
    obtain ⟨C, hC, K₀, hK₀, hg⟩ := hg L U hL hLU
    refine ⟨C, hC, K₀, hK₀, ?_⟩
    intro σ hσ K hK δ hδ x hx
    simpa only [abs_neg] using hg σ hσ K hK δ hδ x hx
  simpa only [sub_eq_add_neg] using hf.add hneg

namespace Comparison

/-- The same selected permanent spectrum agrees to every inverse charge
order with the complete integer-spin reference handled by actual Poisson
summation. There is no remaining reference-cutoff premise. -/
theorem fixedFamily_fullIntegerReference_uniformRemainder
    (B : ℝ) (φ : SmoothKernel) (P : ℕ) :
    UniformRemainder B (fixedFamilySelectors B) P
      (fun σ K δ x =>
        (smoothCount φ (gapFamilyCharge K) (fixedFamilySpectrum B σ K δ)
            (x * gapFamilyCharge K) -
          integerLeadingSmoothCount φ (shift (gapFamilyCharge K))
            0 (x * gapFamilyCharge K)) /
          saddleCountScale φ x (gapFamilyCharge K)) := by
  have hd := fixedFamily_discreteReference_uniformRemainder B φ P
  have hl := integerLeadingSmoothCount_cutoff_uniformRemainder B (fixedFamilySelectors B)
    φ (fixedFamilyGeometry B).start (Nat.cast_nonneg _) P
  have h := hd.sub hl
  convert h using 1
  funext σ K δ x
  ring

end Comparison
end BTZEntropy
