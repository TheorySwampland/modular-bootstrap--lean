import ConjectureD.Analytic.Elliptic.DirichletForm
import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Spectral consequences of a compact Hilbert form embedding

The weak resolvent is the actual operator `i ∘ i.adjoint` constructed in
`DirichletForm`. Compactness of the embedding makes this resolvent compact.
The compact selfadjoint spectral theorem then applies to its actual eigenspaces.
The application must supply compactness and density of its concrete embedding;
no modular compactness or meromorphic continuation is postulated here.
-/

noncomputable section

namespace ConjectureD.Analytic.Dirichlet

open Module End
open scoped ComplexConjugate

variable {V H : Type*}
variable [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
variable [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- A compact form embedding produces a compact actual weak resolvent. -/
theorem formResolvent_isCompact (i : V →L[ℂ] H) (hi : IsCompactOperator i) :
    IsCompactOperator (formResolvent i) :=
  hi.comp_clm i.adjoint

/-- The actual eigenspaces of the weak resolvent have dense linear span. -/
theorem formResolvent_eigenspaces_dense (i : V →L[ℂ] H) (hi : IsCompactOperator i) :
    Dense ((⨆ μ : ℂ, eigenspace (formResolvent i).toLinearMap μ : Submodule ℂ H) : Set H) := by
  rw [Submodule.dense_iff_topologicalClosure_eq_top,
    ← Submodule.orthogonal_orthogonal_eq_closure,
    ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot
      (formResolvent_isCompact i hi) (formResolvent_isSelfAdjoint i).isSymmetric,
    Submodule.bot_orthogonal_eq_top]

/-- Every nonzero eigenspace has finite multiplicity. -/
theorem formResolvent_eigenspace_finiteDimensional (i : V →L[ℂ] H)
    (hi : IsCompactOperator i) (μ : ℂ) (hμ : μ ≠ 0) :
    FiniteDimensional ℂ (eigenspace (formResolvent i).toLinearMap μ) :=
  ContinuousLinearMap.finite_dimensional_eigenspace (formResolvent_isCompact i hi) μ hμ

/-- The zero eigenspace is exactly the orthogonal complement of the actual form range. -/
theorem formResolvent_eigenspace_zero_eq_orthogonal_range (i : V →L[ℂ] H) :
    eigenspace (formResolvent i).toLinearMap 0 = i.rangeᗮ := by
  rw [eigenspace_zero]
  exact i.ker_self_comp_adjoint.trans i.orthogonal_range.symm

/-- Density of the form embedding excludes a zero eigenvector. -/
theorem formResolvent_eigenspace_zero (i : V →L[ℂ] H) (hi : DenseRange i) :
    eigenspace (formResolvent i).toLinearMap 0 = ⊥ := by
  rw [eigenspace_zero, LinearMap.ker_eq_bot]
  exact formResolvent_injective i hi

/-- Away from zero the spectrum consists exactly of eigenvalues. -/
theorem formResolvent_hasEigenvalue_iff_mem_spectrum (i : V →L[ℂ] H)
    (hi : IsCompactOperator i) (μ : ℂ) (hμ : μ ≠ 0) :
    HasEigenvalue (formResolvent i).toLinearMap μ ↔ μ ∈ spectrum ℂ (formResolvent i) :=
  (formResolvent_isCompact i hi).hasEigenvalue_iff_mem_spectrum hμ

/-- A nonzero non-eigenvalue has an actual bounded inverse. -/
theorem formResolvent_mem_resolventSet (i : V →L[ℂ] H) (hi : IsCompactOperator i)
    (μ : ℂ) (hμ : μ ≠ 0) (hne : ¬ HasEigenvalue (formResolvent i).toLinearMap μ) :
    μ ∈ resolventSet ℂ (formResolvent i) :=
  ((formResolvent_isCompact i hi).hasEigenvalue_or_mem_resolventSet hμ).resolve_left hne

/-- The resolvent eigenvalues of a contractive form embedding lie in `[0,1]`. -/
theorem formResolvent_eigenvalue_bound (i : V →L[ℂ] H) (hi : ‖i‖ ≤ 1)
    {μ : ℂ} (hμ : HasEigenvalue (formResolvent i).toLinearMap μ) :
    (μ.re : ℂ) = μ ∧ 0 ≤ μ.re ∧ μ.re ≤ 1 := by
  have hreal : (μ.re : ℂ) = μ := RCLike.conj_eq_iff_re.mp
    ((formResolvent_isSelfAdjoint i).isSymmetric.conj_eigenvalue_eq_self hμ)
  have hnonneg : 0 ≤ μ.re := eigenvalue_nonneg_of_nonneg
    (show HasEigenvalue (formResolvent i).toLinearMap (μ.re : ℂ) from hreal ▸ hμ)
    (formResolvent_isPositive i).re_inner_nonneg_right
  refine ⟨hreal, hnonneg, ?_⟩
  have hnorm : ‖μ‖ ≤ ‖formResolvent i‖ := by
    obtain ⟨f, hf, hf0⟩ := hμ.exists_hasEigenvector
    have heig : formResolvent i f = μ • f := mem_eigenspace_iff.mp hf
    have hfpos := norm_pos_iff.mpr hf0
    have hb := (formResolvent i).le_opNorm f
    rw [heig, norm_smul] at hb
    nlinarith
  exact (Complex.re_le_norm μ).trans (hnorm.trans (formResolvent_norm_le_one i hi))

/-- Every nonzero eigenvalue is strictly positive; injectivity is not required. -/
theorem formResolvent_eigenvalue_pos (i : V →L[ℂ] H) (hi : ‖i‖ ≤ 1)
    {μ : ℂ} (hμ : HasEigenvalue (formResolvent i).toLinearMap μ) (h0 : μ ≠ 0) :
    0 < μ.re := by
  obtain ⟨hreal, hnonneg, _⟩ := formResolvent_eigenvalue_bound i hi hμ
  apply lt_of_le_of_ne hnonneg
  intro hzero
  apply h0
  rw [← hreal, ← hzero, Complex.ofReal_zero]

/-- The actual weak-resolvent eigenspaces form an orthogonal Hilbert sum.
The zero eigenspace is included; density of the embedding is not required. -/
theorem formResolvent_spectralSum (i : V →L[ℂ] H) (hi : IsCompactOperator i) :
    IsHilbertSum ℂ (fun μ => eigenspace (formResolvent i).toLinearMap μ)
      (fun μ => (eigenspace (formResolvent i).toLinearMap μ).subtypeₗᵢ) := by
  apply IsHilbertSum.mkInternal
  · exact (formResolvent_isSelfAdjoint i).isSymmetric.orthogonalFamily_eigenspaces
  · apply le_of_eq
    apply Eq.symm
    apply Submodule.orthogonal_eq_bot_iff.mp
    rw [Submodule.orthogonal_closure]
    exact ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot
      (formResolvent_isCompact i hi) (formResolvent_isSelfAdjoint i).isSymmetric

/-- Spectral coordinates for the genuine compact form resolvent. -/
def formResolventSpectralEquiv (i : V →L[ℂ] H) (hi : IsCompactOperator i) :
    H ≃ₗᵢ[ℂ] lp (fun μ => eigenspace (formResolvent i).toLinearMap μ) 2 :=
  (formResolvent_spectralSum i hi).linearIsometryEquiv

/-- Spectral coordinates recover every vector as a convergent orthogonal sum. -/
theorem formResolventSpectralEquiv_hasSum (i : V →L[ℂ] H) (hi : IsCompactOperator i)
    (f : H) :
    HasSum (fun μ => ((formResolventSpectralEquiv i hi f μ) : H)) f := by
  have h := (formResolvent_spectralSum i hi).hasSum_linearIsometryEquiv_symm
    (formResolventSpectralEquiv i hi f)
  change HasSum (fun μ => ((formResolventSpectralEquiv i hi f μ) : H))
    ((formResolventSpectralEquiv i hi).symm (formResolventSpectralEquiv i hi f)) at h
  simpa only [LinearIsometryEquiv.symm_apply_apply] using h

theorem formResolventSpectralEquiv_inner (i : V →L[ℂ] H) (hi : IsCompactOperator i)
    (μ : ℂ) (a : eigenspace (formResolvent i).toLinearMap μ) (f : H) :
    inner ℂ a (formResolventSpectralEquiv i hi f μ) = inner ℂ (a : H) f := by
  classical
  rw [← lp.inner_single_left μ a (formResolventSpectralEquiv i hi f)]
  rw [← (formResolventSpectralEquiv i hi).symm.inner_map_map]
  simp only [LinearIsometryEquiv.symm_apply_apply]
  change inner ℂ ((formResolvent_spectralSum i hi).linearIsometryEquiv.symm
    (lp.single 2 μ a)) f = _
  rw [IsHilbertSum.linearIsometryEquiv_symm_apply_single]
  rfl

/-- The compact form resolvent acts diagonally in these actual spectral coordinates. -/
theorem formResolventSpectralEquiv_apply (i : V →L[ℂ] H) (hi : IsCompactOperator i)
    (μ : ℂ) (f : H) :
    formResolventSpectralEquiv i hi (formResolvent i f) μ =
      μ • formResolventSpectralEquiv i hi f μ := by
  apply ext_inner_left ℂ
  intro a
  rw [formResolventSpectralEquiv_inner, inner_smul_right, formResolventSpectralEquiv_inner]
  change inner ℂ (a : H) ((formResolvent i).toLinearMap f) = μ * inner ℂ (a : H) f
  rw [← (formResolvent_isSelfAdjoint i).isSymmetric (a : H) f,
    mem_eigenspace_iff.mp a.property, inner_smul_left]
  by_cases ha : (a : H) = 0
  · simp [ha]
  · rw [(formResolvent_isSelfAdjoint i).isSymmetric.conj_eigenvalue_eq_self
      (hasEigenvalue_of_hasEigenvector ⟨a.property, ha⟩)]

/-- On each vector, the resolvent is given by a Hilbert-norm-convergent eigenspace expansion. -/
theorem formResolventSpectralEquiv_resolvent_hasSum (i : V →L[ℂ] H)
    (hi : IsCompactOperator i) (f : H) :
    HasSum (fun μ => μ • ((formResolventSpectralEquiv i hi f μ) : H)) (formResolvent i f) := by
  have h := formResolventSpectralEquiv_hasSum i hi (formResolvent i f)
  simpa only [formResolventSpectralEquiv_apply, Submodule.coe_smul_of_tower] using h

/-- A resolvent eigenvector with nonzero eigenvalue lies in the actual unbounded domain. -/
theorem formOperator_mem_domain_of_eigenvector (i : V →L[ℂ] H) (hi : DenseRange i)
    (μ : ℂ) (hμ : μ ≠ 0) (f : H) (hf : formResolvent i f = μ • f) :
    f ∈ (formOperator i hi).domain := by
  change f ∈ (formResolvent i).range
  refine ⟨μ⁻¹ • f, ?_⟩
  change formResolvent i (μ⁻¹ • f) = f
  rw [map_smul, hf, inv_smul_smul₀ hμ]

/-- The constructed unbounded form operator has eigenvalue `μ⁻¹ - 1` on this vector. -/
theorem formOperator_apply_eigenvector (i : V →L[ℂ] H) (hi : DenseRange i)
    (μ : ℂ) (hμ : μ ≠ 0) (f : H) (hf : formResolvent i f = μ • f) :
    formOperator i hi ⟨f, formOperator_mem_domain_of_eigenvector i hi μ hμ f hf⟩ =
      (μ⁻¹ - 1) • f := by
  have he : formResolvent i (μ⁻¹ • f) = f := by
    rw [map_smul, hf, inv_smul_smul₀ hμ]
  have he' : (⟨formResolvent i (μ⁻¹ • f), LinearMap.mem_range_self _ _⟩ :
      (formOperator i hi).domain) =
        ⟨f, formOperator_mem_domain_of_eigenvector i hi μ hμ f hf⟩ := Subtype.ext he
  have h := formOperator_apply_resolvent i hi (μ⁻¹ • f)
  rw [he', he] at h
  rw [sub_smul, one_smul]
  exact eq_sub_of_add_eq h

end ConjectureD.Analytic.Dirichlet
