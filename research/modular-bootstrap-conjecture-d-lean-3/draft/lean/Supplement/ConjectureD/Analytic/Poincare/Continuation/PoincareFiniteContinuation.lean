import Supplement.ConjectureD.Analytic.Poincare.Continuation.PoincareCompactSuperpositionAnalytic

/-! Genuine finite ordinary signed input families on compact observations. -/
noncomputable section
namespace ConjectureD.Analytic.PoincareEnergyContinuation
open Set Filter MeasureTheory UpperHalfPlane CuspFourierCutoff PoincareCanonical
open scoped Topology

/-- In the convergence region, the original general-energy row is genuinely
integrable against the input signed measure's variation. -/
theorem originalPoincareRow_integrable (K : Set ℂ) [CompactSpace K]
    (hKH : K ⊆ upperHalfPlaneSet) (ν : SignedMeasure ℝ) (J : ℤ) (B : ℝ)
    (hs : ∀ᵐ E ∂ν.variation, |(J : ℝ)| ≤ E ∧ E ≤ B)
    {κ : ℂ} (hκ : (1 / 2 : ℝ) < κ.re) (z : K) :
    ν.Integrable (fun E : ℝ => complexPoincareSeries E J (exponent κ) (ofComplex z)) := by
  let ev : C(K, ℂ) →L[ℂ] ℂ := ContinuousMap.evalCLM ℂ z
  have hi := ev.integrable_comp (rowContinuationOn_integrable K hKH ν J B hs (κ := κ) (by linarith))
  exact hi.congr (Eventually.of_forall fun E =>
    continuedSeedOn_eq_series_full_convergence K hKH E J hκ z)

/-- The literal finite sum of compact-valued ordinary signed row continuations. -/
def finiteContinuationOn (K : Set ℂ) [CompactSpace K] (hKH : K ⊆ upperHalfPlaneSet)
    (S : Finset ℤ) (ν : ℤ → SignedMeasure ℝ) (κ : ℂ) : C(K, ℂ) :=
  ∑ J ∈ S, rowContinuationOn K hKH (ν J) J κ

/-- The threshold value is exactly the actual finite signed-seed superposition. -/
theorem finiteContinuationOn_zero (K : Set ℂ) [CompactSpace K]
    (hKH : K ⊆ upperHalfPlaneSet) (S : Finset ℤ) (ν : ℤ → SignedMeasure ℝ) (B : ℝ)
    (hs : ∀ J ∈ S, ∀ᵐ E ∂(ν J).variation, |(J : ℝ)| ≤ E ∧ E ≤ B)
    (τ : UpperHalfPlane) (hτ : (τ : ℂ) ∈ K) :
    finiteContinuationOn K hKH S ν 0 ⟨τ, hτ⟩ = finiteSeedSuperposition S ν τ := by
  change (∑ J ∈ S, rowContinuationOn K hKH (ν J) J 0) ⟨τ, hτ⟩ = _
  simp only [ContinuousMap.sum_apply, finiteSeedSuperposition]
  exact Finset.sum_congr rfl fun J hJ => rowContinuationOn_zero K hKH (ν J) J B (hs J hJ) τ hτ

/-- The same compact family is the ordinary superposition of the original
convergent series; each row integral has the integrability theorem above. -/
theorem finiteContinuationOn_eq_original (K : Set ℂ) [CompactSpace K]
    (hKH : K ⊆ upperHalfPlaneSet) (S : Finset ℤ) (ν : ℤ → SignedMeasure ℝ) (B : ℝ)
    (hs : ∀ J ∈ S, ∀ᵐ E ∂(ν J).variation, |(J : ℝ)| ≤ E ∧ E ≤ B)
    {κ : ℂ} (hκ : (1 / 2 : ℝ) < κ.re) (z : K) :
    finiteContinuationOn K hKH S ν κ z =
      ∑ J ∈ S, ∫ᵛ E : ℝ, complexPoincareSeries E J (exponent κ) (ofComplex z) ∂<•(ν J) := by
  simp only [finiteContinuationOn, ContinuousMap.sum_apply]
  exact Finset.sum_congr rfl fun J hJ =>
    rowContinuationOn_eq_original K hKH (ν J) J B (hs J hJ) hκ z

/-- Finite ordinary signed superposition preserves norm analyticity at threshold. -/
theorem analyticAt_finiteContinuationOn_zero (K : Set ℂ) [CompactSpace K]
    (hKH : K ⊆ upperHalfPlaneSet) (S : Finset ℤ) (ν : ℤ → SignedMeasure ℝ) (B : ℝ)
    (hs : ∀ J ∈ S, ∀ᵐ E ∂(ν J).variation, |(J : ℝ)| ≤ E ∧ E ≤ B) :
    AnalyticAt ℂ (finiteContinuationOn K hKH S ν) 0 := by
  exact Finset.analyticAt_fun_sum S fun J hJ =>
    analyticAt_rowContinuationOn_zero K hKH (ν J) J B (hs J hJ)

/-- The finite signed family is norm analytic throughout the same connected
region as the actual point seeds, from original convergence through threshold. -/
theorem analyticOnNhd_finiteContinuationOn (K : Set ℂ) [CompactSpace K]
    (hKH : K ⊆ upperHalfPlaneSet) (S : Finset ℤ) (ν : ℤ → SignedMeasure ℝ) (B : ℝ)
    (hs : ∀ J ∈ S, ∀ᵐ E ∂(ν J).variation, |(J : ℝ)| ≤ E ∧ E ≤ B) :
    AnalyticOnNhd ℂ (finiteContinuationOn K hKH S ν)
      (continuationRegion (chosenContinuation K hKH).radius) := by
  intro κ hκ
  exact Finset.analyticAt_fun_sum S fun J hJ =>
    analyticOnNhd_rowContinuationOn K hKH (ν J) J B (hs J hJ) κ hκ

end ConjectureD.Analytic.PoincareEnergyContinuation
