import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinFourierUniform

/-! # Nonconstant horizontal Fourier extraction and genuine Mellin convergence -/
noncomputable section
namespace ConjectureD.Analytic
open MeasureTheory Set Filter
open scoped Topology

def horizontalFourier (j : ℤ) : C(HorizontalInterval, ℂ) →L[ℂ] ℂ :=
  LinearMap.mkContinuous
    { toFun := fun f => ∫ x : ℝ in 0..1,
        f (Set.projIcc 0 1 zero_le_one x) * horizontalFourierPhase j x
      map_add' := by
        intro f g
        simp only [ContinuousMap.add_apply, add_mul]
        exact intervalIntegral.integral_add
          (((f.continuous.comp continuous_projIcc).mul
            (continuous_horizontalFourierPhase j)).intervalIntegrable 0 1)
          (((g.continuous.comp continuous_projIcc).mul
            (continuous_horizontalFourierPhase j)).intervalIntegrable 0 1)
      map_smul' := by
        intro c f
        simp only [ContinuousMap.smul_apply, smul_eq_mul, RingHom.id_apply, mul_assoc]
        exact intervalIntegral.integral_const_mul c _ }
    1 (by
      intro f
      simpa using intervalIntegral.norm_integral_le_of_norm_le_const
        (f := fun x : ℝ => f (Set.projIcc 0 1 zero_le_one x) * horizontalFourierPhase j x)
        (a := (0 : ℝ)) (b := 1) (C := ‖f‖)
        (fun x _ => by
          simpa only [norm_mul, norm_horizontalFourierPhase, mul_one] using
            f.norm_coe_le_norm (Set.projIcc 0 1 zero_le_one x)))

@[simp] theorem horizontalFourier_apply (j : ℤ) (f : C(HorizontalInterval, ℂ)) :
    horizontalFourier j f = ∫ x : ℝ in 0..1,
      f (Set.projIcc 0 1 zero_le_one x) * horizontalFourierPhase j x := rfl

theorem horizontalFourier_eq_intervalIntegral (j : ℤ) (f : C(HorizontalInterval, ℂ))
    (g : ℝ → ℂ) (hfg : ∀ x : HorizontalInterval, f x = g x) :
    horizontalFourier j f = ∫ x : ℝ in 0..1, g x * horizontalFourierPhase j x := by
  rw [horizontalFourier_apply]
  apply intervalIntegral.integral_congr
  intro x hx
  have hx' : x ∈ Icc (0 : ℝ) 1 := by simpa using hx
  change f (Set.projIcc 0 1 zero_le_one x) * _ = _
  rw [Set.projIcc_of_mem zero_le_one hx', hfg ⟨x, hx'⟩]

@[simp] theorem integral_horizontalFourierPhase (j : ℤ) :
    (∫ x : ℝ in 0..1, horizontalFourierPhase j x) = if j = 0 then 1 else 0 := by
  simpa only [horizontalFourierPhase, Int.cast_zero, mul_zero, Complex.exp_zero, one_mul,
    eq_comm] using integral_integer_phase_mul_fourier 0 j

@[simp] theorem horizontalFourier_const (j : ℤ) (c : ℂ) :
    horizontalFourier j (ContinuousMap.const HorizontalInterval c) =
      c * (if j = 0 then 1 else 0) := by
  simp only [horizontalFourier_apply, ContinuousMap.const_apply,
    intervalIntegral.integral_const_mul, integral_horizontalFourierPhase]

@[simp] theorem horizontalFourier_one (j : ℤ) :
    horizontalFourier j (1 : C(HorizontalInterval, ℂ)) = if j = 0 then 1 else 0 := by
  simp only [horizontalFourier_apply, ContinuousMap.one_apply, one_mul,
    integral_horizontalFourierPhase]

theorem horizontalFourier_one_of_ne_zero {j : ℤ} (hj : j ≠ 0) :
    horizontalFourier j (1 : C(HorizontalInterval, ℂ)) = 0 := by simp [hj]

theorem horizontalFourier_hasMellin (j : ℤ) {f : ℝ → C(HorizontalInterval, ℂ)}
    {s : ℂ} {v : C(HorizontalInterval, ℂ)} (h : HasMellin f s v) :
    HasMellin (fun t => horizontalFourier j (f t)) s (horizontalFourier j v) := by
  constructor
  · have hi := (horizontalFourier j).integrable_comp h.1
    change Integrable (fun t : ℝ => (t : ℂ) ^ (s - 1) • horizontalFourier j (f t))
      (volume.restrict (Ioi 0))
    simpa only [Function.comp_def, map_smul] using hi
  · change (∫ t : ℝ in Ioi 0, (t : ℂ) ^ (s - 1) • horizontalFourier j (f t)) = _
    simp_rw [← map_smul]
    rw [(horizontalFourier j).integral_comp_comm h.1]
    exact congrArg (horizontalFourier j) h.2

theorem horizontalFourier_horizontalTheta {y : ℝ} (hy : 0 < y) {t : ℝ}
    (ht : 0 < t) (j : ℤ) :
    horizontalFourier j (horizontalTheta hy t) =
      ∫ x : ℝ in 0..1, (latticeTheta (horizontalPoint x hy) t : ℂ) *
        horizontalFourierPhase j x :=
  horizontalFourier_eq_intervalIntegral j _ _ (horizontalTheta_apply hy ht)

theorem horizontalFourier_Λ_eq_Λ₀ {y : ℝ} (hy : 0 < y) {j : ℤ} (hj : j ≠ 0) (s : ℂ) :
    horizontalFourier j ((horizontalThetaFEPair hy).Λ s) =
      horizontalFourier j ((horizontalThetaFEPair hy).Λ₀ s) := by
  simp only [WeakFEPair.Λ, map_sub, map_smul]
  simp only [horizontalThetaFEPair, horizontalFourier_one_of_ne_zero hj, smul_zero, sub_zero]

theorem horizontalFourier_f_modif {y : ℝ} (hy : 0 < y) {j : ℤ} (hj : j ≠ 0)
    {t : ℝ} (ht : 0 < t) (ht1 : t ≠ 1) :
    horizontalFourier j ((horizontalThetaFEPair hy).f_modif t) =
      horizontalFourier j (horizontalTheta hy t) := by
  by_cases h : 1 < t
  · simp only [WeakFEPair.f_modif, Pi.add_apply,
      indicator_of_mem (mem_Ioi.mpr h), indicator_of_notMem (notMem_Ioo_of_ge h.le),
      add_zero, map_sub]
    simp only [horizontalThetaFEPair, horizontalFourier_one_of_ne_zero hj, sub_zero]
  · have ht' : t < 1 := lt_of_le_of_ne (le_of_not_gt h) ht1
    simp only [WeakFEPair.f_modif, Pi.add_apply,
      indicator_of_notMem (notMem_Ioi.mpr ht'.le),
      indicator_of_mem (mem_Ioo.mpr ⟨ht, ht'⟩), zero_add, map_sub, map_smul]
    simp only [horizontalThetaFEPair, horizontalFourier_one_of_ne_zero hj, smul_zero, sub_zero]

theorem hasMellin_congr_ae_Ioi {f g : ℝ → ℂ} {s v : ℂ} (hf : HasMellin f s v)
    (hfg : f =ᵐ[volume.restrict (Ioi (0 : ℝ))] g) : HasMellin g s v := by
  have hw : (fun t : ℝ => (t : ℂ) ^ (s - 1) • f t) =ᵐ[volume.restrict (Ioi 0)]
      (fun t : ℝ => (t : ℂ) ^ (s - 1) • g t) := by
    filter_upwards [hfg] with t ht
    rw [ht]
  exact ⟨hf.1.congr hw, (integral_congr_ae hw).symm.trans hf.2⟩

theorem hasMellin_latticeTheta_horizontal_fourier {y : ℝ} (hy : 0 < y)
    {j : ℤ} (hj : j ≠ 0) (s : ℂ) :
    HasMellin (fun t => ∫ x : ℝ in 0..1,
      (latticeTheta (horizontalPoint x hy) t : ℂ) * horizontalFourierPhase j x) s
      (horizontalFourier j ((horizontalThetaFEPair hy).Λ s)) := by
  rw [horizontalFourier_Λ_eq_Λ₀ hy hj s]
  have hm : HasMellin (horizontalThetaFEPair hy).f_modif s
      ((horizontalThetaFEPair hy).Λ₀ s) :=
    ⟨((horizontalThetaFEPair hy).isStrongFEPair_toStrongFEPair.hasMellin s).1, rfl⟩
  apply hasMellin_congr_ae_Ioi (horizontalFourier_hasMellin j hm)
  filter_upwards [ae_restrict_mem measurableSet_Ioi,
    (volume.restrict (Ioi (0 : ℝ))).ae_ne 1] with t ht ht1
  rw [horizontalFourier_f_modif hy hj ht ht1, horizontalFourier_horizontalTheta hy ht j]

end ConjectureD.Analytic
