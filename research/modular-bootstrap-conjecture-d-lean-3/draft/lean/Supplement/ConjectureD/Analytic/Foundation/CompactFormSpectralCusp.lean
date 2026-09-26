import Supplement.ConjectureD.Analytic.Foundation.CompactFormSpectral
import ConjectureD.Analytic.Cusp.MeanZero.CuspMeanZeroResolventBound

/-!
# Spectral decomposition of the actual constrained cusp response

The zero-horizontal-average form embedding is now proved compact. This module
specializes the Hilbert-sum spectral theorem to its actual weak response on
`ModularHilbert`. The zero eigenspace is retained and identified exactly; no
density of the constrained form range in another Hilbert subspace is assumed.
-/

noncomputable section

namespace ConjectureD.Analytic

open Module End Dirichlet

/-- Spectral coordinates of the actual compact constrained cusp response. -/
def cuspMeanZeroSpectralEquiv : ModularHilbert ≃ₗᵢ[ℂ]
    lp (fun μ => eigenspace cuspMeanZeroWeakResolvent.toLinearMap μ) 2 := by
  unfold cuspMeanZeroWeakResolvent
  let e := formResolventSpectralEquiv (V := cuspMeanZeroForm) (H := ModularHilbert)
    meanZeroCuspEmbedding isCompactOperator_meanZeroCuspEmbedding
  exact e

/-- Every ambient modular vector is reconstructed in Hilbert norm, including its null channel. -/
theorem cuspMeanZeroSpectralEquiv_hasSum (f : ModularHilbert) :
    HasSum (fun μ => ((cuspMeanZeroSpectralEquiv f μ) : ModularHilbert)) f := by
  unfold cuspMeanZeroSpectralEquiv
  have h := formResolventSpectralEquiv_hasSum (V := cuspMeanZeroForm) (H := ModularHilbert)
    meanZeroCuspEmbedding isCompactOperator_meanZeroCuspEmbedding f
  exact h

/-- The actual weak response acts by its eigenvalue in each spectral coordinate. -/
theorem cuspMeanZeroSpectralEquiv_apply (μ : ℂ) (f : ModularHilbert) :
    cuspMeanZeroSpectralEquiv (cuspMeanZeroWeakResolvent f) μ =
      μ • cuspMeanZeroSpectralEquiv f μ := by
  unfold cuspMeanZeroSpectralEquiv cuspMeanZeroWeakResolvent
  have h := formResolventSpectralEquiv_apply (V := cuspMeanZeroForm) (H := ModularHilbert)
    meanZeroCuspEmbedding isCompactOperator_meanZeroCuspEmbedding μ f
  exact h

/-- The spectral expansion converges in the Hilbert norm for every source vector. -/
theorem cuspMeanZeroWeakResolvent_hasSum (f : ModularHilbert) :
    HasSum (fun μ => μ • ((cuspMeanZeroSpectralEquiv f μ) : ModularHilbert))
      (cuspMeanZeroWeakResolvent f) := by
  unfold cuspMeanZeroSpectralEquiv cuspMeanZeroWeakResolvent
  have h := formResolventSpectralEquiv_resolvent_hasSum (V := cuspMeanZeroForm) (H := ModularHilbert)
    meanZeroCuspEmbedding isCompactOperator_meanZeroCuspEmbedding f
  exact h

/-- The ambient null channel is exactly orthogonal to the actual constrained form range. -/
theorem cuspMeanZeroWeakResolvent_eigenspace_zero :
    eigenspace cuspMeanZeroWeakResolvent.toLinearMap 0 = meanZeroCuspEmbedding.rangeᗮ := by
  unfold cuspMeanZeroWeakResolvent
  have h := formResolvent_eigenspace_zero_eq_orthogonal_range (V := cuspMeanZeroForm)
    (H := ModularHilbert) meanZeroCuspEmbedding
  exact h

theorem cuspMeanZeroWeakResolvent_eigenspace_finiteDimensional (μ : ℂ) (hμ : μ ≠ 0) :
    FiniteDimensional ℂ (eigenspace cuspMeanZeroWeakResolvent.toLinearMap μ) :=
  ContinuousLinearMap.finite_dimensional_eigenspace cuspMeanZeroWeakResolvent_isCompact μ hμ

theorem cuspMeanZeroWeakResolvent_hasEigenvalue_iff_mem_spectrum (μ : ℂ) (hμ : μ ≠ 0) :
    HasEigenvalue cuspMeanZeroWeakResolvent.toLinearMap μ ↔
      μ ∈ spectrum ℂ cuspMeanZeroWeakResolvent :=
  cuspMeanZeroWeakResolvent_isCompact.hasEigenvalue_iff_mem_spectrum hμ

/-- The nonnegative compact response has real eigenvalues in `[0,1]`. -/
theorem cuspMeanZeroWeakResolvent_eigenvalue_bound {μ : ℂ}
    (hμ : HasEigenvalue cuspMeanZeroWeakResolvent.toLinearMap μ) :
    (μ.re : ℂ) = μ ∧ 0 ≤ μ.re ∧ μ.re ≤ 1 := by
  have hreal : (μ.re : ℂ) = μ := RCLike.conj_eq_iff_re.mp
    (cuspMeanZeroWeakResolvent_isSelfAdjoint.isSymmetric.conj_eigenvalue_eq_self hμ)
  have hnonneg : 0 ≤ μ.re := eigenvalue_nonneg_of_nonneg
    (show HasEigenvalue cuspMeanZeroWeakResolvent.toLinearMap (μ.re : ℂ) from hreal ▸ hμ)
    cuspMeanZeroWeakResolvent_isPositive.re_inner_nonneg_right
  refine ⟨hreal, hnonneg, ?_⟩
  have hnorm : ‖μ‖ ≤ ‖cuspMeanZeroWeakResolvent‖ := by
    obtain ⟨f, hf, hf0⟩ := hμ.exists_hasEigenvector
    have heig : cuspMeanZeroWeakResolvent f = μ • f := mem_eigenspace_iff.mp hf
    have hfpos := norm_pos_iff.mpr hf0
    have hb := cuspMeanZeroWeakResolvent.le_opNorm f
    rw [heig, norm_smul] at hb
    nlinarith
  exact (Complex.re_le_norm μ).trans (hnorm.trans cuspMeanZeroWeakResolvent_norm_le_one)

theorem cuspMeanZeroWeakResolvent_eigenvalue_pos {μ : ℂ}
    (hμ : HasEigenvalue cuspMeanZeroWeakResolvent.toLinearMap μ) (h0 : μ ≠ 0) :
    0 < μ.re := by
  obtain ⟨hreal, hnonneg, _⟩ := cuspMeanZeroWeakResolvent_eigenvalue_bound hμ
  apply lt_of_le_of_ne hnonneg
  intro hzero
  apply h0
  rw [← hreal, ← hzero, Complex.ofReal_zero]

end ConjectureD.Analytic
