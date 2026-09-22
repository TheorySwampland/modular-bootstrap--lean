import ConjectureD.Analytic.Modular.ModularLaplacian
import ConjectureD.Analytic.Modular.ModularGradientKernelClosed

/-!
# The constant kernel of the actual modular Laplacian

Weak-gradient constancy identifies the complete zero eigenspace. The actual
operator range is dense in the mean-zero space; this does not assert a closed
range, a positive spectral gap or a bounded inverse at zero.
-/

noncomputable section

namespace ConjectureD.Analytic.ModularGradient

open Set MeasureTheory

theorem laplacian_kernel_eq_constantSpace : laplacian.ker = modularConstantSpace :=
  laplacian_kernel.trans closedGradient_kernel_eq_constantSpace

theorem laplacian_eq_zero_iff_constant (u : laplacian.domain) :
    laplacian u = 0 ↔ (u : ModularHilbert) ∈ modularConstantSpace := by
  constructor
  · intro hu
    rw [← laplacian_kernel_eq_constantSpace]
    exact LinearPMap.mem_ker_iff.mpr ⟨u, rfl, hu⟩
  · intro hu
    rw [← laplacian_kernel_eq_constantSpace] at hu
    obtain ⟨v, hv, hz⟩ := LinearPMap.mem_ker_iff.mp hu
    have huv : u = v := Subtype.ext hv
    simpa only [huv] using hz

/-- The zero spectral channel is exactly one-dimensional. -/
theorem laplacian_kernel_finrank : Module.finrank ℂ laplacian.ker = 1 := by
  rw [laplacian_kernel_eq_constantSpace]
  exact finrank_span_singleton modularConstant_ne_zero

theorem laplacian_eq_zero_of_meanZero (u : laplacian.domain)
    (hu : (u : ModularHilbert) ∈ modularMeanZero) (hzero : laplacian u = 0) :
    (u : ModularHilbert) = 0 := by
  have hc := (laplacian_eq_zero_iff_constant u).mp hzero
  have hi : (u : ModularHilbert) ∈ modularConstantSpace ⊓ modularConstantSpaceᗮ := ⟨hc, hu⟩
  rwa [Submodule.inf_orthogonal_eq_bot, Submodule.mem_bot] at hi

theorem laplacian_meanZero_injective (u v : laplacian.domain)
    (hu : (u : ModularHilbert) ∈ modularMeanZero)
    (hv : (v : ModularHilbert) ∈ modularMeanZero) (heq : laplacian u = laplacian v) : u = v := by
  apply Subtype.ext
  apply sub_eq_zero.mp
  exact laplacian_eq_zero_of_meanZero (u - v) (modularMeanZero.sub_mem hu hv)
    (by rw [LinearPMap.map_sub, heq, sub_self])

/-- The annihilator of the actual range is the proved constant kernel. -/
theorem laplacian_range_orthogonal : laplacian.toFun.rangeᗮ = modularConstantSpace := by
  ext f
  constructor
  · intro hf
    have hz : ∀ u : laplacian.domain, inner ℂ f (laplacian u) = 0 := by
      intro u
      exact (laplacian.toFun.range.mem_orthogonal' f).mp hf _
        (LinearMap.mem_range_self laplacian.toFun u)
    have hdom : f ∈ laplacian.adjoint.domain := by
      apply laplacian.mem_adjoint_domain_of_exists
      exact ⟨0, fun u => by rw [inner_zero_left, hz u]⟩
    have hval : laplacian.adjoint ⟨f, hdom⟩ = 0 :=
      laplacian.adjoint_apply_eq laplacian_dense_domain _
        (fun u => by rw [inner_zero_left, hz u])
    have hker : f ∈ laplacian.adjoint.ker :=
      LinearPMap.mem_ker_iff.mpr ⟨⟨f, hdom⟩, rfl, hval⟩
    rw [LinearPMap.isSelfAdjoint_def.mp laplacian_isSelfAdjoint,
      laplacian_kernel_eq_constantSpace] at hker
    exact hker
  · intro hf
    apply (laplacian.toFun.range.mem_orthogonal f).mpr
    rintro _ ⟨u, rfl⟩
    exact inner_eq_zero_symm.mp
      (modularConstantSpace.inner_right_of_mem_orthogonal hf (laplacian_mem_meanZero u))

/-- Every mean-zero vector is approximable by actual operator values. -/
theorem laplacian_range_closure : laplacian.toFun.range.topologicalClosure = modularMeanZero := by
  rw [← Submodule.orthogonal_orthogonal_eq_closure, laplacian_range_orthogonal]
  rfl

/-- The fixed vectors of the constructed shifted inverse are precisely constants. -/
theorem weakResolvent_eq_self_iff (f : ModularHilbert) :
    weakResolvent f = f ↔ f ∈ modularConstantSpace := by
  constructor
  · intro hf
    have hz := laplacian_resolvent f
    have hzero : laplacian ⟨weakResolvent f, weakResolvent_mem_laplacian_domain f⟩ = 0 := by
      exact add_eq_right.mp (hz.trans hf.symm)
    have hmem := (laplacian_eq_zero_iff_constant
      ⟨weakResolvent f, weakResolvent_mem_laplacian_domain f⟩).mp hzero
    simpa only [hf] using hmem
  · intro hf
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hf
    rw [map_smul, weakResolvent_constant]

end ConjectureD.Analytic.ModularGradient
