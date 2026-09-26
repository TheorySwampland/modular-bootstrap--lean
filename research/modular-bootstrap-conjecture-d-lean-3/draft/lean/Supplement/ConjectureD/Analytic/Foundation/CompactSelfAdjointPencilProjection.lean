import Mathlib.Analysis.InnerProductSpace.Spectrum

/-!
# Eigenspace projection and deflation of a compact selfadjoint pencil

The projection is the actual orthogonal projection onto an eigenspace. Removing
that eigenspace from a compact selfadjoint operator makes its shifted pencil
invertible at the corresponding nonzero spectral parameter. No isolation of
the eigenvalue is assumed.
-/

noncomputable section

namespace ConjectureD.Analytic

open Module.End

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- The actual orthogonal projection onto the indicated eigenspace. -/
def pencilEigenProjection (R : H →L[ℂ] H) (μ : ℂ) : H →L[ℂ] H :=
  (eigenspace R.toLinearMap μ).starProjection

/-- The projection at a nonzero eigenvalue has actual finite-dimensional range. -/
theorem pencilEigenProjection_finiteDimensional_range (R : H →L[ℂ] H)
    (hcompact : IsCompactOperator R) (μ : ℂ) (hμ : μ ≠ 0) :
    FiniteDimensional ℂ (pencilEigenProjection R μ).range := by
  have hr : (pencilEigenProjection R μ).range = eigenspace R.toLinearMap μ :=
    Submodule.range_starProjection _
  rw [hr]
  exact ContinuousLinearMap.finite_dimensional_eigenspace hcompact μ hμ

/-- Every scalar polar coefficient built from this projection has finite-dimensional range. -/
theorem pencilEigenProjection_smul_finiteDimensional_range (R : H →L[ℂ] H)
    (hcompact : IsCompactOperator R) (μ : ℂ) (hμ : μ ≠ 0) (c : ℂ) :
    FiniteDimensional ℂ (c • pencilEigenProjection R μ).range := by
  have := pencilEigenProjection_finiteDimensional_range R hcompact μ hμ
  apply Submodule.finiteDimensional_of_le (S₂ := (pencilEigenProjection R μ).range)
  rintro y ⟨x, rfl⟩
  exact (pencilEigenProjection R μ).range.smul_mem c ⟨x, rfl⟩

theorem pencilEigenProjection_apply_mem (R : H →L[ℂ] H) (μ : ℂ) (x : H) :
    pencilEigenProjection R μ x ∈ eigenspace R.toLinearMap μ :=
  (eigenspace R.toLinearMap μ).starProjection_apply_mem x

theorem pencilEigenProjection_apply_eq_self (R : H →L[ℂ] H) (μ : ℂ) {x : H}
    (hx : x ∈ eigenspace R.toLinearMap μ) : pencilEigenProjection R μ x = x :=
  Submodule.starProjection_eq_self_iff.mpr hx

theorem pencilEigenProjection_mul_self (R : H →L[ℂ] H) (μ : ℂ) :
    pencilEigenProjection R μ * pencilEigenProjection R μ = pencilEigenProjection R μ :=
  (eigenspace R.toLinearMap μ).isIdempotentElem_starProjection

theorem mul_pencilEigenProjection (R : H →L[ℂ] H) (μ : ℂ) :
    R * pencilEigenProjection R μ = μ • pencilEigenProjection R μ := by
  ext x
  exact mem_eigenspace_iff.mp (pencilEigenProjection_apply_mem R μ x)

theorem pencilEigenProjection_mul (R : H →L[ℂ] H) (hR : IsSelfAdjoint R) (μ : ℂ) :
    pencilEigenProjection R μ * R = μ • pencilEigenProjection R μ := by
  ext x
  change (eigenspace R.toLinearMap μ).starProjection (R x) =
    μ • pencilEigenProjection R μ x
  apply Submodule.eq_starProjection_of_mem_orthogonal
  · exact (eigenspace R.toLinearMap μ).smul_mem μ (pencilEigenProjection_apply_mem R μ x)
  · have heig : R (pencilEigenProjection R μ x) = μ • pencilEigenProjection R μ x :=
      mem_eigenspace_iff.mp (pencilEigenProjection_apply_mem R μ x)
    have horth := hR.isSymmetric.invariant_orthogonalComplement_eigenspace μ
      (x - pencilEigenProjection R μ x)
      ((eigenspace R.toLinearMap μ).sub_starProjection_mem_orthogonal x)
    change R (x - pencilEigenProjection R μ x) ∈ (eigenspace R.toLinearMap μ)ᗮ at horth
    simpa only [map_sub, heig] using horth

theorem pencilEigenProjection_mul_one_sub (R : H →L[ℂ] H) (μ : ℂ) :
    pencilEigenProjection R μ * (1 - pencilEigenProjection R μ) = 0 := by
  rw [mul_sub, mul_one, pencilEigenProjection_mul_self, sub_self]

theorem one_sub_mul_pencilEigenProjection (R : H →L[ℂ] H) (μ : ℂ) :
    (1 - pencilEigenProjection R μ) * pencilEigenProjection R μ = 0 := by
  rw [sub_mul, one_mul, pencilEigenProjection_mul_self, sub_self]

/-- The operator with the indicated eigenspace removed. -/
def pencilDeflated (R : H →L[ℂ] H) (μ : ℂ) : H →L[ℂ] H :=
  R * (1 - pencilEigenProjection R μ)

theorem pencilDeflated_isCompact (R : H →L[ℂ] H) (hR : IsCompactOperator R) (μ : ℂ) :
    IsCompactOperator (pencilDeflated R μ) :=
  hR.comp_clm (1 - pencilEigenProjection R μ)

theorem pencilEigenProjection_mul_deflated (R : H →L[ℂ] H) (hR : IsSelfAdjoint R) (μ : ℂ) :
    pencilEigenProjection R μ * pencilDeflated R μ = 0 := by
  rw [pencilDeflated, ← mul_assoc, pencilEigenProjection_mul R hR, smul_mul_assoc,
    pencilEigenProjection_mul_one_sub, smul_zero]

theorem pencilDeflated_mul_eigenProjection (R : H →L[ℂ] H) (μ : ℂ) :
    pencilDeflated R μ * pencilEigenProjection R μ = 0 := by
  rw [pencilDeflated, mul_assoc, one_sub_mul_pencilEigenProjection, mul_zero]

/-- The deflated pencil has no fixed vector at its removed nonzero eigenvalue. -/
theorem pencilDeflated_no_fixed (R : H →L[ℂ] H) (hR : IsSelfAdjoint R)
    (μ : ℂ) (hμ : μ ≠ 0) (x : H) (hx : (μ⁻¹ • pencilDeflated R μ) x = x) : x = 0 := by
  have hp : pencilEigenProjection R μ x = 0 := by
    calc
      pencilEigenProjection R μ x = pencilEigenProjection R μ ((μ⁻¹ • pencilDeflated R μ) x) :=
        congrArg (pencilEigenProjection R μ) hx.symm
      _ = μ⁻¹ • (pencilEigenProjection R μ * pencilDeflated R μ) x := by
        simp only [smul_apply, map_smul, mul_apply_eq_comp]
      _ = 0 := by rw [pencilEigenProjection_mul_deflated R hR]; simp
  have hd : pencilDeflated R μ x = R x := by
    simp only [pencilDeflated, mul_apply_eq_comp, sub_apply,
      one_apply_eq_self, hp, sub_zero]
  have heig : R x = μ • x := by
    have h := congrArg (fun y : H => μ • y) hx
    simpa only [smul_apply, hd, smul_smul, mul_inv_cancel₀ hμ,
      one_smul] using h
  have hxmem : x ∈ eigenspace R.toLinearMap μ := mem_eigenspace_iff.mpr heig
  exact (pencilEigenProjection_apply_eq_self R μ hxmem).symm.trans hp

/-- Compact Fredholm gives an actual inverse after removing the corresponding eigenspace. -/
theorem pencilDeflated_one_sub_isUnit (R : H →L[ℂ] H) (hR : IsSelfAdjoint R)
    (hcompact : IsCompactOperator R) (μ : ℂ) (hμ : μ ≠ 0) :
    IsUnit (1 - μ⁻¹ • pencilDeflated R μ) := by
  have hc : IsCompactOperator (μ⁻¹ • pencilDeflated R μ) :=
    (pencilDeflated_isCompact R hcompact μ).smul μ⁻¹
  have hne : ¬ HasEigenvalue (μ⁻¹ • pencilDeflated R μ).toLinearMap 1 := by
    intro heigen
    obtain ⟨x, hx⟩ := heigen.exists_hasEigenvector
    exact hx.2 (pencilDeflated_no_fixed R hR μ hμ x (by simpa using hx.apply_eq_smul))
  have hres : (1 : ℂ) ∈ resolventSet ℂ (μ⁻¹ • pencilDeflated R μ) :=
    (hc.hasEigenvalue_or_mem_resolventSet one_ne_zero).resolve_left hne
  simpa only [spectrum.mem_resolventSet_iff, map_one] using hres

end ConjectureD.Analytic
