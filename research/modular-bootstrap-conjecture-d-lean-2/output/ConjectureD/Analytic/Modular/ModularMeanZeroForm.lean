import ConjectureD.Analytic.Cusp.CuspFormDecomposition

/-! Actual ordinary-mean-zero projection on the complete modular form domain. -/

noncomputable section
namespace ConjectureD.Analytic
open Set MeasureTheory ModularGradient

/-- The genuine form vectors whose values are orthogonal to the actual constant. -/
def modularMeanZeroForm : Submodule ℂ FormDomain :=
  ((innerSL ℂ modularConstant).comp formEmbedding).ker

instance modularMeanZeroForm_normedSpace : NormedSpace ℂ modularMeanZeroForm :=
  Submodule.normedSpace modularMeanZeroForm

instance modularMeanZeroForm_innerProductSpace : InnerProductSpace ℂ modularMeanZeroForm :=
  Submodule.innerProductSpace (𝕜 := ℂ) (E := FormDomain) modularMeanZeroForm

theorem modularMeanZeroForm_isClosed : IsClosed (modularMeanZeroForm : Set FormDomain) :=
  ((innerSL ℂ modularConstant).comp formEmbedding).isClosed_ker

instance modularMeanZeroForm_completeSpace : CompleteSpace modularMeanZeroForm :=
  modularMeanZeroForm_isClosed.completeSpace_coe

theorem mem_modularMeanZeroForm_iff (u : FormDomain) :
    u ∈ modularMeanZeroForm ↔ inner ℂ modularConstant (formEmbedding u) = 0 := Iff.rfl

theorem mem_modularMeanZeroForm_iff_embedding (u : FormDomain) :
    u ∈ modularMeanZeroForm ↔ formEmbedding u ∈ modularMeanZero := by
  rw [mem_modularMeanZeroForm_iff, mem_modularMeanZero_iff, modularConstant_inner]

/-- Removing the ordinary modular average is a bounded operation in the actual
mass-plus-gradient form norm. -/
def modularMeanZeroFormProjection : FormDomain →L[ℂ] FormDomain :=
  ContinuousLinearMap.id ℂ FormDomain -
    (modularAverage.comp formEmbedding).smulRight (coreForm (constantCore 1))

@[simp] theorem modularMeanZeroFormProjection_apply (u : FormDomain) :
    modularMeanZeroFormProjection u =
      u - modularAverage (formEmbedding u) • coreForm (constantCore 1) := rfl

/-- The completed form operation realizes the actual ambient orthogonal projection. -/
theorem modularMeanZeroFormProjection_embedding (u : FormDomain) :
    formEmbedding (modularMeanZeroFormProjection u) = modularMeanZeroProjection (formEmbedding u) := by
  rw [modularMeanZeroFormProjection_apply, map_sub, map_smul, formEmbedding_coreForm,
    value_constantCore_one, modularMeanZeroProjection_eq]
  simp only [sub_apply, ContinuousLinearMap.id_apply,
    modularConstantProjection_apply]

@[simp] theorem modularMeanZeroFormProjection_gradient (u : FormDomain) :
    formGradient (modularMeanZeroFormProjection u) = formGradient u := by
  simp only [modularMeanZeroFormProjection_apply, map_sub, map_smul,
    formGradient_coreForm, coreGradient_constantCore, smul_zero, sub_zero]

theorem modularMeanZeroFormProjection_mem (u : FormDomain) :
    modularMeanZeroFormProjection u ∈ modularMeanZeroForm := by
  rw [mem_modularMeanZeroForm_iff, modularMeanZeroFormProjection_embedding,
    modularConstant_inner]
  exact modularMeanZeroProjection_integral (formEmbedding u)

theorem modularMeanZeroFormProjection_eq_self {u : FormDomain}
    (hu : u ∈ modularMeanZeroForm) : modularMeanZeroFormProjection u = u := by
  have hinner := (mem_modularMeanZeroForm_iff u).mp hu
  have havg : modularAverage (formEmbedding u) = 0 := by
    change (modularMeasure.real univ : ℂ)⁻¹ * inner ℂ modularConstant (formEmbedding u) = 0
    rw [hinner, mul_zero]
  simp only [modularMeanZeroFormProjection_apply, havg, zero_smul, sub_zero]

@[simp] theorem modularMeanZeroFormProjection_idempotent (u : FormDomain) :
    modularMeanZeroFormProjection (modularMeanZeroFormProjection u) =
      modularMeanZeroFormProjection u :=
  modularMeanZeroFormProjection_eq_self (modularMeanZeroFormProjection_mem u)

/-- The value projection is contractive and the gradient is unchanged. -/
theorem modularMeanZeroFormProjection_norm_le (u : FormDomain) :
    ‖modularMeanZeroFormProjection u‖ ≤ ‖u‖ := by
  have hv : ‖modularMeanZeroProjection (formEmbedding u)‖ ≤ ‖formEmbedding u‖ := by
    exact (modularMeanZeroProjection.le_opNorm (formEmbedding u)).trans (by
      simpa only [one_mul] using mul_le_mul_of_nonneg_right modularMeanZeroProjection_norm_le
        (norm_nonneg (formEmbedding u)))
  have hn := formDomain_norm_sq (modularMeanZeroFormProjection u)
  rw [modularMeanZeroFormProjection_embedding, modularMeanZeroFormProjection_gradient] at hn
  have hu := formDomain_norm_sq u
  apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  have hv2 := (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mpr hv
  linarith

/-- The actual bounded projection, now with its closed-subspace target. -/
def modularMeanZeroFormPart : FormDomain →L[ℂ] modularMeanZeroForm :=
  modularMeanZeroFormProjection.codRestrict modularMeanZeroForm modularMeanZeroFormProjection_mem

@[simp] theorem modularMeanZeroFormPart_coe (u : FormDomain) :
    (modularMeanZeroFormPart u : FormDomain) = modularMeanZeroFormProjection u := rfl

@[simp] theorem modularMeanZeroFormPart_eq_self (u : modularMeanZeroForm) :
    modularMeanZeroFormPart (u : FormDomain) = u :=
  Subtype.ext (modularMeanZeroFormProjection_eq_self u.property)

theorem modularMeanZeroFormPart_surjective : Function.Surjective modularMeanZeroFormPart :=
  fun u => ⟨u, modularMeanZeroFormPart_eq_self u⟩

end ConjectureD.Analytic
