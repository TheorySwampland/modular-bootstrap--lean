import BTZEntropy.Contract
import ConjectureD.GapFamilyLimit

/-! Uniform remainder estimates on the exact charge sequence. -/

noncomputable section

open Set Filter

namespace BTZEntropy

universe u

theorem UniformRemainder.add {ι : Type u} {B : ℝ} {selectors : Set ι} {q : ℕ}
    {f g : ι → ℕ → ℝ → ℝ → ℝ}
    (hf : UniformRemainder B selectors q f) (hg : UniformRemainder B selectors q g) :
    UniformRemainder B selectors q (fun σ K δ x => f σ K δ x + g σ K δ x) := by
  intro L U hL hLU
  obtain ⟨Cf, hCf, Nf, hNf, hf⟩ := hf L U hL hLU
  obtain ⟨Cg, hCg, Ng, hNg, hg⟩ := hg L U hL hLU
  refine ⟨Cf + Cg, add_pos hCf hCg, max Nf Ng,
    hNf.trans (le_max_left _ _), ?_⟩
  intro σ hσ K hK δ hδ x hx
  calc
    |f σ K δ x + g σ K δ x| ≤ |f σ K δ x| + |g σ K δ x| := abs_add_le _ _
    _ ≤ Cf / ConjectureD.gapFamilyCharge K ^ q +
        Cg / ConjectureD.gapFamilyCharge K ^ q :=
      add_le_add (hf σ hσ K ((le_max_left _ _).trans hK) δ hδ x hx)
        (hg σ hσ K ((le_max_right _ _).trans hK) δ hδ x hx)
    _ = (Cf + Cg) / ConjectureD.gapFamilyCharge K ^ q := (add_div _ _ _).symm

/-- Positive inverse powers become uniformly small at an integer threshold;
no parameter of the spectral family occurs in this threshold. -/
theorem eventually_const_div_charge_pow_le_half (C : ℝ) {q : ℕ} (hq : 1 ≤ q) :
    ∀ᶠ K : ℕ in atTop, C / ConjectureD.gapFamilyCharge K ^ q ≤ 1 / 2 := by
  filter_upwards [eventually_ge_atTop (1 : ℕ),
    ConjectureD.tendsto_gapFamilyCharge_atTop.eventually_ge_atTop (2 * C)] with K hK hC
  have hc : 1 < ConjectureD.gapFamilyCharge K := ConjectureD.gapFamilyCharge_gt_one hK
  have hp : ConjectureD.gapFamilyCharge K ≤ ConjectureD.gapFamilyCharge K ^ q :=
    le_self_pow₀ hc.le (by omega)
  apply (div_le_iff₀ (pow_pos (by linarith : 0 < ConjectureD.gapFamilyCharge K) q)).2
  nlinarith

end BTZEntropy
