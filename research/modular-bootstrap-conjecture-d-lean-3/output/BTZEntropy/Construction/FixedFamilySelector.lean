import BTZEntropy.Construction.FixedFamilyData

/-!
# Selectors retaining the complete fixed-cutoff construction

A selector chooses actual initial and tail cell data at each admitted
charge and marker. Its spectrum is the permanent spectrum of that datum.
Admission predicates can impose common quantitative bounds and fix the
reference density, while allowing all node choices satisfying those bounds.
-/

noncomputable section

open Set

namespace BTZEntropy.Construction

open ConjectureD

/-- One simultaneous choice of actual construction data. The charge
threshold precedes every marker and every individual node selector. -/
abbrev FixedFamilySelector {B : ℝ} (g : FixedFamilyGeometry B) (K₀ : ℕ) :=
  ∀ (K : ℕ), K₀ ≤ K → ∀ (δ : ℝ), δ ∈ Ico (0 : ℝ) B → FixedFamilyDatum g K δ

namespace FixedFamilySelector

variable {B : ℝ} {g : FixedFamilyGeometry B} {K₀ : ℕ}

/-- The irrelevant finite prefix and excluded marker parameters are filled
with the empty spectrum. All admitted entries keep their actual data. -/
def spectrum (σ : FixedFamilySelector g K₀) (K : ℕ) (δ : ℝ) : Spectrum :=
  if h : K₀ ≤ K ∧ δ ∈ Ico (0 : ℝ) B then
    (σ K h.1 δ h.2).spectrum
  else ⟨∅, fun _ => 0⟩

theorem spectrum_eq (σ : FixedFamilySelector g K₀) {K : ℕ} (hK : K₀ ≤ K)
    {δ : ℝ} (hδ : δ ∈ Ico (0 : ℝ) B) :
    σ.spectrum K δ = (σ K hK δ hδ).spectrum := by
  simp [spectrum, hK, hδ]

/-- Admission can express common degree, mass, variation, and reference
constraints on actual data, without choosing spectra independently. -/
def admitted (accept : ∀ (K : ℕ) (δ : ℝ), FixedFamilyDatum g K δ → Prop) :
    Set (FixedFamilySelector g K₀) :=
  {σ | ∀ (K : ℕ) (hK : K₀ ≤ K) (δ : ℝ) (hδ : δ ∈ Ico (0 : ℝ) B),
    accept K δ (σ K hK δ hδ)}

/-- Pointwise actual data suffice to inhabit the entire selector class.
The premise concerns finite cells and local repair choices, not spectra. -/
theorem admitted_nonempty
    (accept : ∀ (K : ℕ) (δ : ℝ), FixedFamilyDatum g K δ → Prop)
    (hdata : ∀ (K : ℕ), K₀ ≤ K → ∀ (δ : ℝ), δ ∈ Ico (0 : ℝ) B →
      ∃ d : FixedFamilyDatum g K δ, accept K δ d) :
    (admitted (K₀ := K₀) accept).Nonempty := by
  classical
  let σ : FixedFamilySelector g K₀ :=
    fun K hK δ hδ => Classical.choose (hdata K hK δ hδ)
  refine ⟨σ, ?_⟩
  intro K hK δ hδ
  exact Classical.choose_spec (hdata K hK δ hδ)

/-- Every retained datum realizes the fixed cutoff in its own literal
permanent spectrum, uniformly in every selector of any nonempty subclass. -/
theorem uniformFixedCutoffFamily (hB : 0 < B) (hK₀ : 1 ≤ K₀)
    (selectors : Set (FixedFamilySelector g K₀)) (hselectors : selectors.Nonempty) :
    UniformFixedCutoffFamily B selectors spectrum := by
  refine ⟨hB, hselectors, K₀, hK₀, ?_⟩
  intro σ _ K hK δ hδ
  rw [σ.spectrum_eq hK hδ]
  exact (σ K hK δ hδ).realizesFixedCutoff

/-- Uniform construction from a specified common admission condition.
The nonempty class retains all admitted node choices and their histories. -/
theorem uniformFixedCutoffFamily_of_data (hB : 0 < B) (hK₀ : 1 ≤ K₀)
    (accept : ∀ (K : ℕ) (δ : ℝ), FixedFamilyDatum g K δ → Prop)
    (hdata : ∀ (K : ℕ), K₀ ≤ K → ∀ (δ : ℝ), δ ∈ Ico (0 : ℝ) B →
      ∃ d : FixedFamilyDatum g K δ, accept K δ d) :
    UniformFixedCutoffFamily B (admitted (K₀ := K₀) accept) spectrum :=
  uniformFixedCutoffFamily hB hK₀ _ (admitted_nonempty accept hdata)

/-- The selected spectrum and finite state prefix refer to the same datum.
This exposes the exact node list needed by compact-support observables. -/
theorem permanentAtomList_eq (σ : FixedFamilySelector g K₀) {K : ℕ} (hK : K₀ ≤ K)
    {δ : ℝ} (hδ : δ ∈ Ico (0 : ℝ) B) (n : ℕ) :
    (σ K hK δ hδ).permanentData.permanentAtomList (g.start + n) =
      (δ, 0) :: ((σ K hK δ hδ).state n).nodes :=
  (σ K hK δ hδ).permanentAtomList_eq n

end FixedFamilySelector

end BTZEntropy.Construction
