import ConjectureD.Analytic.Modular.ModularGradientKernelGeometry
import ConjectureD.Analytic.Modular.ModularGradientCore
import Mathlib.Analysis.Calculus.MeanValue

/-!
# Uniqueness for the actual smooth modular gradient

This file identifies the kernel of the smooth-core operator. The same statement
for its graph closure requires weak constancy and does not follow merely by
closing this kernel identity.
-/

noncomputable section

namespace ConjectureD.Analytic.ModularGradient

open Set MeasureTheory UpperHalfPlane
open scoped ContDiff

theorem core_fderiv_continuousOn (F : smoothCore) (v : ℂ) :
    ContinuousOn (fun z => fderiv ℝ F.val z v) modularInterior := by
  exact ((F.property.1.continuousOn_fderiv_of_isOpen
    isOpen_upperHalfPlaneSet (by simp)).clm_apply continuousOn_const).mono
      (fun _ hz => im_pos_of_mem_modularInterior hz)

/-- A zero component class forces the literal derivative to vanish throughout
the open fundamental region, not merely almost everywhere. -/
theorem core_fderiv_eqOn_zero_of_component_eq_zero
    (F : smoothCore) (v : ℂ)
    (hmem : ∀ G : smoothCore, MemLp (directional G.val v) 2 modularMeasure)
    (hzero : component v hmem F = 0) :
    EqOn (fun z => fderiv ℝ F.val z v) 0 modularInterior := by
  apply eqOn_modularInterior_of_ae_eq (core_fderiv_continuousOn F v) continuousOn_const
  have hrep := component_ae v hmem F
  rw [hzero] at hrep
  filter_upwards [hrep, Lp.coeFn_zero (E := ℂ) (p := 2) (μ := modularMeasure)]
    with τ hτ h0
  have hh : (τ.im : ℂ) ≠ 0 := by exact_mod_cast τ.im_pos.ne'
  have hprod : (τ.im : ℂ) * fderiv ℝ F.val τ v = 0 := by
    exact hτ.symm.trans h0
  exact (mul_eq_zero.mp hprod).resolve_left hh

/-- Both actual frame components determine the full real derivative. -/
theorem core_fderiv_eq_zero_of_coreGradient_eq_zero
    (F : smoothCore) (hF : coreGradient F = 0) :
    EqOn (fderiv ℝ F.val) 0 modularInterior := by
  have hx : xComponent F = 0 := by
    change (WithLp.ofLp (coreGradient F)).1 = 0
    rw [hF]
    rfl
  have hy : yComponent F = 0 := by
    change (WithLp.ofLp (coreGradient F)).2 = 0
    rw [hF]
    rfl
  have hdx := core_fderiv_eqOn_zero_of_component_eq_zero F 1 _ hx
  have hdy := core_fderiv_eqOn_zero_of_component_eq_zero F Complex.I _ hy
  intro z hz
  ext v
  have hv : v = v.re • (1 : ℂ) + v.im • Complex.I := by
    simpa only [Complex.real_smul, mul_one] using (Complex.re_add_im v).symm
  have hxz : fderiv ℝ F.val z 1 = 0 := hdx hz
  have hyz : fderiv ℝ F.val z Complex.I = 0 := hdy hz
  rw [hv, map_add, map_smul, map_smul, hxz, hyz]
  simp

/-- Zero energy of a genuine smooth core function gives one literal constant
on the connected actual fundamental region. -/
theorem core_eq_const_on_interior_of_coreGradient_eq_zero
    (F : smoothCore) (hF : coreGradient F = 0) :
    ∃ c : ℂ, ∀ z ∈ modularInterior, F.val z = c := by
  apply isOpen_modularInterior.exists_is_const_of_fderiv_eq_zero (𝕜 := ℝ)
    isConnected_modularInterior.isPreconnected
  · exact (F.property.1.differentiableOn (by simp)).mono
      (fun _ hz => im_pos_of_mem_modularInterior hz)
  · exact core_fderiv_eq_zero_of_coreGradient_eq_zero F hF

/-- The value class of a smooth zero-gradient function belongs to the actual
constant channel. -/
theorem value_mem_constantSpace_of_coreGradient_eq_zero
    (F : smoothCore) (hF : coreGradient F = 0) :
    value F ∈ modularConstantSpace := by
  obtain ⟨c, hc⟩ := core_eq_const_on_interior_of_coreGradient_eq_zero F hF
  have hvalue : value F = c • modularConstant := by
    apply Lp.ext
    filter_upwards [value_ae F, Lp.coeFn_smul c modularConstant, modularConstant_ae,
      ae_mem_fdo] with τ hτ hs h1 hmem
    rw [hτ, hs]
    change F.val τ = c * modularConstant τ
    rw [h1]
    simpa using hc τ ⟨τ, hmem, rfl⟩
  rw [hvalue]
  exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self modularConstant)

/-- The actual smooth-core operator has precisely the constant kernel. This
statement is deliberately about `gradient`, before graph closure. -/
theorem gradient_kernel_eq_constantSpace : gradient.ker = modularConstantSpace := by
  apply le_antisymm
  · intro f hf
    obtain ⟨u, rfl, hu⟩ := LinearPMap.mem_ker_iff.mp hf
    obtain ⟨F, hF⟩ := u.property
    have huval : (u : ModularHilbert) = value F := hF.symm
    have hgrad : coreGradient F = 0 := by
      rw [← gradient_apply_value]
      have hsub : (⟨value F, LinearMap.mem_range_self value F⟩ : gradient.domain) = u :=
        Subtype.ext hF
      rw [hsub]
      exact hu
    rw [huval]
    exact value_mem_constantSpace_of_coreGradient_eq_zero F hgrad
  · rw [modularConstantSpace, Submodule.span_le]
    intro f hf
    rcases Set.mem_singleton_iff.mp hf with rfl
    exact LinearPMap.mem_ker_iff.mpr
      ⟨⟨modularConstant, modularConstant_mem_gradient_domain⟩, rfl, gradient_modularConstant⟩

end ConjectureD.Analytic.ModularGradient
