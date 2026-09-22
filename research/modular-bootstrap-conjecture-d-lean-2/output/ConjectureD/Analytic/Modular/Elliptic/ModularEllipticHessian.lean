import ConjectureD.Analytic.Modular.Elliptic.ModularEllipticH1
import ConjectureD.Analytic.Modular.Elliptic.ModularEllipticCube
import ConjectureD.Analytic.Modular.Elliptic.ModularEllipticHessianComplex
import ConjectureD.Analytic.Modular.Elliptic.ModularEllipticChartWeak

/-!
# Actual local weak Hessian of every modular Laplacian-domain vector

The centered chart, actual projected weak-Poisson equations and fixed canonical
cube cutoffs instantiate the checked interior estimate. Real and imaginary
Hessian witnesses are recombined and returned to the original coordinate fields.
-/

noncomputable section
namespace ConjectureD.Analytic.ModularGradient
open Set MeasureTheory Homogenization ModularElliptic
open scoped ContDiff

/-- The two actual Euclidean weak derivatives of an operator-domain vector. -/
def ellipticCoordinateGradient (u : laplacian.domain) (w : ℂ) : Fin 2 → ℂ :=
  ![coordinateDx ⟨u, laplacian_domain_le u.property⟩ w,
    coordinateDy ⟨u, laplacian_domain_le u.property⟩ w]

private theorem full_openCube_subset_closed (Q : TriadicCube 2) :
    openCubeSet Q ⊆ scaledClosedCubeSet Q 1 := by
  intro v hv
  have hv' : v ∈ scaledOpenCubeSet Q 1 := by
    simpa only [scaledOpenCubeSet_eq_metricBall Q (by norm_num : (0 : ℝ) < 1),
      one_mul, ball_cubeCenter_eq_openCubeSet] using hv
  exact fun i => (hv' i).le

/-- Near each interior point, the actual original value and weak gradient are L²
and the gradient has an actual ordinary complex L² weak Hessian. -/
theorem laplacian_exists_local_weakHessian (u : laplacian.domain)
    (z : ℂ) (hz : z ∈ modularInterior) :
    ∃ V : Set ℂ, IsOpen V ∧ z ∈ V ∧ IsCompact (closure V) ∧
      closure V ⊆ modularInterior ∧
      MemLp (fun w => coordinateValue ⟨u, laplacian_domain_le u.property⟩ w) 2
        (volume.restrict V) ∧
      (∀ i : Fin 2, MemLp (fun w => ellipticCoordinateGradient u w i) 2
        (volume.restrict V)) ∧
      ∃ H : Fin 2 → Fin 2 → ℂ → ℂ,
        (∀ i j, MemLp (H i j) 2 (volume.restrict V)) ∧
        ∀ (i j : Fin 2) (φ : ℂ → ℝ), ContDiff ℝ ∞ φ → HasCompactSupport φ →
          tsupport φ ⊆ V →
          IntegrableOn (fun w => ellipticCoordinateGradient u w i *
            (fderiv ℝ φ w (![1, Complex.I] j) : ℂ)) V ∧
          IntegrableOn (fun w => H i j w * (φ w : ℂ)) V ∧
          (∫ w in V, ellipticCoordinateGradient u w i *
            (fderiv ℝ φ w (![1, Complex.I] j) : ℂ)) =
            -(∫ w in V, H i j w * (φ w : ℂ)) := by
  obtain ⟨Q, _hcenter, hQ, hzero⟩ := exists_centered_cube_closed_subset
    (isOpen_modularInterior.preimage (ellipticChart z).continuous)
    (by simpa using hz : (0 : Fin 2 → ℝ) ∈ ellipticChart z ⁻¹' modularInterior)
  let K := ellipticChart z '' scaledClosedCubeSet Q 1
  have hK : IsCompact K := (isCompact_scaledClosedCubeSet Q (by norm_num : (0 : ℝ) ≤ 1)).image
    (ellipticChart z).continuous
  have hKU : K ⊆ modularInterior := by
    rintro w ⟨v, hv, rfl⟩
    exact hQ hv
  have hUK : ellipticChart z '' openCubeSet Q ⊆ K :=
    Set.image_mono (full_openCube_subset_closed Q)
  let S := scaledOpenCubeSet Q (1 / 2)
  let V := ellipticChart z '' S
  have hSclosed : S ⊆ scaledClosedCubeSet Q 1 := by
    intro v hv i
    have hvi := hv i
    have hr := cubeRadius_pos Q
    change |v i - cubeCenter Q i| ≤ 1 * cubeRadius Q
    linarith
  have hVK : V ⊆ K := Set.image_mono hSclosed
  have hclosure : closure V ⊆ K := closure_minimal hVK hK.isClosed
  have hVopen : IsOpen V := (ellipticChart z).isOpenMap S
    (scaledOpenCubeSet_isOpenBoundedConvexDomain Q (by norm_num : (0 : ℝ) < 1 / 2)).1
  have hzV : z ∈ V := ⟨0, hzero, ellipticChart_zero z⟩
  have hfields := laplacian_coordinate_fields_memLp_on_compact u hK hKU
  have hvalue : MemLp (fun w => coordinateValue ⟨u, laplacian_domain_le u.property⟩ w) 2
      (volume.restrict V) := hfields.1.mono_measure (Measure.restrict_mono_set volume hVK)
  have hgrad : ∀ i, MemLp (fun w => ellipticCoordinateGradient u w i) 2
      (volume.restrict V) := by
    intro i
    fin_cases i
    · exact hfields.2.1.mono_measure (Measure.restrict_mono_set volume hVK)
    · exact hfields.2.2.1.mono_measure (Measure.restrict_mono_set volume hVK)
  obtain ⟨uR, _hRv, hRg, ⟨HR⟩⟩ := halfCube_weakHessian Q
    (ellipticH1 Complex.reCLM u z _ hK hKU hUK)
    (fun v => (coordinateSource u (ellipticChart z v)).re)
    (ellipticH1_weakPoisson Complex.reCLM u z _ hK hKU hUK)
    (ellipticH1_source_memL2 Complex.reCLM u z hK hKU hUK)
  obtain ⟨uI, _hIv, hIg, ⟨HI⟩⟩ := halfCube_weakHessian Q
    (ellipticH1 Complex.imCLM u z _ hK hKU hUK)
    (fun v => (coordinateSource u (ellipticChart z v)).im)
    (ellipticH1_weakPoisson Complex.imCLM u z _ hK hKU hUK)
    (ellipticH1_source_memL2 Complex.imCLM u z hK hKU hUK)
  let G : Fin 2 → (Fin 2 → ℝ) → ℂ := fun i v => ellipticCoordinateGradient u (ellipticChart z v) i
  let HC : Fin 2 → Fin 2 → (Fin 2 → ℝ) → ℂ := fun i j v =>
    (HR.hess i j v : ℂ) + (HI.hess i j v : ℂ) * Complex.I
  let H : Fin 2 → Fin 2 → ℂ → ℂ := fun i j w => HC i j ((ellipticChart z).symm w)
  have hG : ∀ i, MemLp (G i) 2 (volume.restrict S) := by
    intro i
    exact (memLp_comp_ellipticChart_image_iff z S _ 2).mpr (hgrad i)
  have hHC : ∀ i j, MemLp (HC i j) 2 (volume.restrict S) := by
    intro i j
    exact memLp_complex_of_memLp_re_im (HR.hess_memL2 i j) (HI.hess_memL2 i j)
  have hH : ∀ i j, MemLp (H i j) 2 (volume.restrict V) := by
    intro i j
    exact memLp_ellipticChart_symm_image z S _ 2 (hHC i j)
  have hRg' : ∀ v i, uR.grad v i = (G i v).re := by
    intro v i
    rw [hRg]
    fin_cases i <;> rfl
  have hIg' : ∀ v i, uI.grad v i = (G i v).im := by
    intro v i
    rw [hIg]
    fin_cases i <;> rfl
  refine ⟨V, hVopen, hzV, hK.of_isClosed_subset isClosed_closure hclosure,
    hclosure.trans hKU, hvalue, hgrad, H, hH, ?_⟩
  intro i j φ hφ hc hs
  have hR : HasWeakPartialDerivOn S j (fun v => (G i v).re) (fun v => (HC i j v).re) := by
    simpa only [hRg', HC, Complex.add_re, Complex.ofReal_re, Complex.mul_re,
      Complex.ofReal_im, Complex.I_re, Complex.I_im, mul_zero, zero_mul,
      sub_zero, add_zero] using HR.weak_second i j
  have hI : HasWeakPartialDerivOn S j (fun v => (G i v).im) (fun v => (HC i j v).im) := by
    simpa only [hIg', HC, Complex.add_im, Complex.ofReal_im, Complex.mul_im,
      Complex.ofReal_re, Complex.I_im, Complex.I_re, mul_one, zero_mul,
      add_zero, zero_add] using HI.weak_second i j
  have hweak := complex_hasWeakPartialDerivOn j (hG i) (hHC i j) hR hI
  have heq := weakPartial_ellipticChart_image z S j (G i) (HC i j)
    hweak φ hφ hc hs
  refine ⟨?_, ?_, ?_⟩
  · exact complex_mul_real_test_integrable (hgrad i)
      (fun w => fderiv ℝ φ w (![1, Complex.I] j))
      (contDiff_testDerivative φ hφ (![1, Complex.I] j)).continuous
      (hc.fderiv_apply ℝ (![1, Complex.I] j))
  · exact complex_mul_real_test_integrable (hH i j) φ hφ.continuous hc
  · simpa only [G, H, Homeomorph.apply_symm_apply] using heq

end ConjectureD.Analytic.ModularGradient
