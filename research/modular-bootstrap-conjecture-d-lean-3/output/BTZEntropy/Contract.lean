import BTZEntropy.Observable
import BTZEntropy.Coefficient
import ConjectureD.GapFamilyContract

/-!
# The uniform smooth-entropy target

These predicates state the goal for an explicitly supplied family and a
specified class of selectors. They do not assert that such a constructed
family already exists. `UniformFixedCutoffFamily` requires a nonempty
selector class; its concrete construction and uniform estimates remain a
separate proof obligation.

The coefficients are the independent finite saddle algorithm in
`Coefficient`, rather than coefficients extracted from the unknown spectrum.
Relating that algorithm to the analytic BTZ inverse transform is also a
separate proof obligation.
-/

noncomputable section

open Set
open scoped BigOperators

namespace BTZEntropy

universe u

/-- A spectrum at gap `δ`, with every other primary strictly above the fixed
clearing cutoff `B`. The scalar marker itself is allowed below `B`. -/
def RealizesFixedCutoff (B : ℝ) (K : ℕ) (δ : ℝ)
    (s : ConjectureD.Spectrum) : Prop :=
  ConjectureD.RealizesGap K δ s ∧
    ∀ p ∈ s.support,
      p ≠ ((ConjectureD.gapFamilyShift K + δ) / 2,
        (ConjectureD.gapFamilyShift K + δ) / 2) →
      B < ConjectureD.energy (ConjectureD.gapFamilyCharge K) p

/-- The fixed-cutoff family property, with one threshold for all admitted
selectors and all `δ ∈ [0,B)`. This is stronger than `FixedGapFamilyExists`.
The selector class is nonempty; identifying it with actual construction
choices is not hidden in the definition. -/
def UniformFixedCutoffFamily {ι : Type u} (B : ℝ) (selectors : Set ι)
    (family : ι → ℕ → ℝ → ConjectureD.Spectrum) : Prop :=
  0 < B ∧ selectors.Nonempty ∧
    ∃ K₀ : ℕ, 1 ≤ K₀ ∧ ∀ σ ∈ selectors, ∀ K, K₀ ≤ K →
      ∀ δ ∈ Ico (0 : ℝ) B, RealizesFixedCutoff B K δ (family σ K δ)

/-- Explicit uniform big-O on any compact positive energy-ratio interval.
The constant and integer threshold precede the selector, gap and energy
ratio, so they cannot depend on those individual choices. They may depend
on the fixed class and its common construction bounds. -/
def UniformRemainder {ι : Type u} (B : ℝ) (selectors : Set ι) (q : ℕ)
    (error : ι → ℕ → ℝ → ℝ → ℝ) : Prop :=
  ∀ L U : ℝ, 0 < L → L ≤ U →
    ∃ C : ℝ, 0 < C ∧ ∃ K₀ : ℕ, 1 ≤ K₀ ∧
      ∀ σ ∈ selectors, ∀ K, K₀ ≤ K → ∀ δ ∈ Ico (0 : ℝ) B,
        ∀ x ∈ Icc L U,
          |error σ K δ x| ≤ C / (ConjectureD.gapFamilyCharge K) ^ q

/-- The entropy is used only where its full-state count is strictly positive,
uniformly on the same parameter sets as the asymptotic expansion. -/
def UniformCountPositive {ι : Type u} (B : ℝ) (selectors : Set ι)
    (family : ι → ℕ → ℝ → ConjectureD.Spectrum) (φ : SmoothKernel) : Prop :=
  ∀ L U : ℝ, 0 < L → L ≤ U →
    ∃ K₀ : ℕ, 1 ≤ K₀ ∧ ∀ σ ∈ selectors, ∀ K, K₀ ≤ K →
      ∀ δ ∈ Ico (0 : ℝ) B, ∀ x ∈ Icc L U,
        0 < smoothCount φ (ConjectureD.gapFamilyCharge K) (family σ K δ)
          (x * ConjectureD.gapFamilyCharge K)

/-- The prescribed entropy polynomial, including its constant term. The
coefficient sequence depends only on the kernel and the energy ratio. -/
def entropyTruncation (φ : SmoothKernel) (x c : ℝ) (P : ℕ) : ℝ :=
  leadingAction x c - (1 / 2 : ℝ) * Real.log c +
    ∑ m ∈ Finset.range (P + 1), entropyCoefficient φ x m / c ^ m

/-- Proposition 2.3's expansion property for a supplied family. `P = 0`
is included, and the remainder has order `c ^ (-(P+1))`. -/
def UniformSmoothEntropyExpansion {ι : Type u} (B : ℝ) (selectors : Set ι)
    (family : ι → ℕ → ℝ → ConjectureD.Spectrum) (φ : SmoothKernel) : Prop :=
  UniformCountPositive B selectors family φ ∧
    ∀ P : ℕ, UniformRemainder B selectors (P + 1)
      (fun σ K δ x =>
        smoothEntropy φ (ConjectureD.gapFamilyCharge K) (family σ K δ)
            (x * ConjectureD.gapFamilyCharge K) -
          entropyTruncation φ x (ConjectureD.gapFamilyCharge K) P)

/-- The full property to prove for the fixed-cutoff construction and its
admissible selector class. This definition is a target, not its proof. -/
def SmoothBTZFamily {ι : Type u} (B : ℝ) (selectors : Set ι)
    (family : ι → ℕ → ℝ → ConjectureD.Spectrum) : Prop :=
  UniformFixedCutoffFamily B selectors family ∧
    ∀ φ : SmoothKernel, UniformSmoothEntropyExpansion B selectors family φ

end BTZEntropy
