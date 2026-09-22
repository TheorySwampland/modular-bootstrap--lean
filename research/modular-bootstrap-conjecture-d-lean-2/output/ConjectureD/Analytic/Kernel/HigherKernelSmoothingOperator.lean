import ConjectureD.Analytic.Kernel.HigherKernelSmoothing

/-!
# The ordinary higher-kernel smoothing operator

The linear map below is represented by the actual response integrals. Its
target uses the physical reference measure on the open low band.
-/

noncomputable section

open MeasureTheory Real Set
open scoped BigOperators

namespace ConjectureD.Analytic

theorem higherKernelRowResponse_add (j J : ℤ) (B : ℝ) (hB : 0 < B)
    (f g : LowBandRow J B) (e : ℂ) :
    higherKernelRowResponse j J B (f + g) e =
      higherKernelRowResponse j J B f e + higherKernelRowResponse j J B g e := by
  unfold higherKernelRowResponse
  calc
    _ = ∫ E : ℝ, higherKernel j J e E * f E + higherKernel j J e E * g E
        ∂(referenceMeasure J).restrict (Ioo |(J : ℝ)| B) := by
      apply integral_congr_ae
      filter_upwards [Lp.coeFn_add f g] with E hE
      rw [hE]
      exact mul_add _ _ _
    _ = _ := integral_add (higherKernelRowResponse_integrable j J B hB f e)
      (higherKernelRowResponse_integrable j J B hB g e)

theorem higherKernelRowResponse_smul (j J : ℤ) (B : ℝ)
    (c : ℂ) (f : LowBandRow J B) (e : ℂ) :
    higherKernelRowResponse j J B (c • f) e = c * higherKernelRowResponse j J B f e := by
  unfold higherKernelRowResponse
  calc
    _ = ∫ E : ℝ, c * (higherKernel j J e E * f E)
        ∂(referenceMeasure J).restrict (Ioo |(J : ℝ)| B) := by
      apply integral_congr_ae
      filter_upwards [Lp.coeFn_smul c f] with E hE
      rw [hE]
      simp only [Pi.smul_apply, smul_eq_mul]
      ring
    _ = _ := integral_const_mul _ _

theorem higherKernelResponse_add {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (f g : LowBandHilbert J B) (j : ℤ) (e : ℂ) :
    higherKernelResponse J B (f + g) j e =
      higherKernelResponse J B f j e + higherKernelResponse J B g j e := by
  simp only [higherKernelResponse, PiLp.add_apply,
    higherKernelRowResponse_add _ _ _ hB, Finset.sum_add_distrib]

theorem higherKernelResponse_smul {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (c : ℂ) (f : LowBandHilbert J B) (j : ℤ) (e : ℂ) :
    higherKernelResponse J B (c • f) j e = c * higherKernelResponse J B f j e := by
  simp only [higherKernelResponse, PiLp.smul_apply,
    higherKernelRowResponse_smul, Finset.mul_sum]

/-- The ordinary `L¹` target of the smoothing operator on one physical output row. -/
abbrev HigherKernelSmoothingRow (j : ℤ) (B : ℝ) :=
  Lp ℂ 1 ((referenceMeasure j).restrict (Ioo |(j : ℝ)| B))

/-- The actual response considered as an equivalence class in ordinary `L¹`. -/
def higherKernelSmoothingToL1 {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (f : LowBandHilbert J B) (j : ℤ) :
    HigherKernelSmoothingRow j B :=
  (higherKernelResponse_integrable_lowBand J B hB f j).toL1
    (fun e : ℝ => higherKernelResponse J B f j e)

/-- The chosen `L¹` representative agrees almost everywhere with the ordinary response. -/
theorem coeFn_higherKernelSmoothingToL1 {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (f : LowBandHilbert J B) (j : ℤ) :
    higherKernelSmoothingToL1 J B hB f j =ᵐ[
      (referenceMeasure j).restrict (Ioo |(j : ℝ)| B)]
      (fun e : ℝ => higherKernelResponse J B f j e) :=
  (higherKernelResponse_integrable_lowBand J B hB f j).coeFn_toL1

theorem higherKernelSmoothingToL1_add {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (f g : LowBandHilbert J B) (j : ℤ) :
    higherKernelSmoothingToL1 J B hB (f + g) j =
      higherKernelSmoothingToL1 J B hB f j + higherKernelSmoothingToL1 J B hB g j := by
  apply Lp.ext
  filter_upwards [coeFn_higherKernelSmoothingToL1 J B hB (f + g) j,
    coeFn_higherKernelSmoothingToL1 J B hB f j,
    coeFn_higherKernelSmoothingToL1 J B hB g j,
    Lp.coeFn_add (higherKernelSmoothingToL1 J B hB f j)
      (higherKernelSmoothingToL1 J B hB g j)] with e hfg hf hg hadd
  simp only [Pi.add_apply] at hadd
  rw [hfg, hadd, hf, hg]
  exact higherKernelResponse_add J B hB f g j e

theorem higherKernelSmoothingToL1_smul {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (c : ℂ) (f : LowBandHilbert J B) (j : ℤ) :
    higherKernelSmoothingToL1 J B hB (c • f) j = c • higherKernelSmoothingToL1 J B hB f j := by
  apply Lp.ext
  filter_upwards [coeFn_higherKernelSmoothingToL1 J B hB (c • f) j,
    coeFn_higherKernelSmoothingToL1 J B hB f j,
    Lp.coeFn_smul c (higherKernelSmoothingToL1 J B hB f j)] with e hcf hf hsmul
  simp only [Pi.smul_apply, smul_eq_mul] at hsmul
  rw [hcf, hsmul, hf]
  exact higherKernelResponse_smul J B c f j e

/-- The `L¹` norm is exactly the ordinary absolute response integral. -/
theorem norm_higherKernelSmoothingToL1_eq_integral {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (f : LowBandHilbert J B) (j : ℤ) :
    ‖higherKernelSmoothingToL1 J B hB f j‖ =
      ∫ e : ℝ, ‖higherKernelResponse J B f j e‖
        ∂(referenceMeasure j).restrict (Ioo |(j : ℝ)| B) :=
  L1.norm_of_fun_eq_integral_norm (higherKernelResponse_integrable_lowBand J B hB f j)

theorem norm_higherKernelSmoothingToL1_le {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (f : LowBandHilbert J B) (j : ℤ) :
    ‖higherKernelSmoothingToL1 J B hB f j‖ ≤
      32 * π ^ 2 * B ^ 2 * sqrt (Fintype.card ι : ℝ) * ‖f‖ := by
  rw [norm_higherKernelSmoothingToL1_eq_integral]
  exact integral_norm_higherKernelResponse_lowBand_le J B hB f j

/-- The linear map induced by the actual response on the quotient spaces. -/
def higherKernelSmoothingLinear {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (j : ℤ) :
    LowBandHilbert J B →ₗ[ℂ] HigherKernelSmoothingRow j B where
  toFun f := higherKernelSmoothingToL1 J B hB f j
  map_add' f g := higherKernelSmoothingToL1_add J B hB f g j
  map_smul' c f := higherKernelSmoothingToL1_smul J B hB c f j

/-- Actual bounded `L² → L¹` smoothing by the higher kernel on one output row. -/
def higherKernelSmoothingOperator {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (j : ℤ) :
    LowBandHilbert J B →L[ℂ] HigherKernelSmoothingRow j B :=
  (higherKernelSmoothingLinear J B hB j).mkContinuous
    (32 * π ^ 2 * B ^ 2 * sqrt (Fintype.card ι : ℝ))
    (fun f => norm_higherKernelSmoothingToL1_le J B hB f j)

@[simp]
theorem higherKernelSmoothingOperator_apply {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (j : ℤ) (f : LowBandHilbert J B) :
    higherKernelSmoothingOperator J B hB j f = higherKernelSmoothingToL1 J B hB f j := rfl

/-- The continuous linear map retains the actual response as its representative. -/
theorem coeFn_higherKernelSmoothingOperator {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (j : ℤ) (f : LowBandHilbert J B) :
    higherKernelSmoothingOperator J B hB j f =ᵐ[
      (referenceMeasure j).restrict (Ioo |(j : ℝ)| B)]
      (fun e : ℝ => higherKernelResponse J B f j e) :=
  coeFn_higherKernelSmoothingToL1 J B hB f j

/-- The ordinary `L¹` smoothing and the Riesz `L²` compression represent the same function. -/
theorem coeFn_higherKernelSmoothingOperator_eq_lowBandOperator {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (f : LowBandHilbert J B) (i : ι) :
    higherKernelSmoothingOperator J B hB (J i) f =ᵐ[
      (referenceMeasure (J i)).restrict (Ioo |(J i : ℝ)| B)]
      higherKernelLowBandOperator J B f i :=
  (coeFn_higherKernelSmoothingOperator J B hB (J i) f).trans
    (higherKernelLowBandOperator_coeFn J B hB f i).symm

/-- The row smoothing norm has the explicit square-root dependence on the number of inputs. -/
theorem norm_higherKernelSmoothingOperator_le {ι : Type*} [Fintype ι]
    (J : ι → ℤ) (B : ℝ) (hB : 0 < B) (j : ℤ) :
    ‖higherKernelSmoothingOperator J B hB j‖ ≤
      32 * π ^ 2 * B ^ 2 * sqrt (Fintype.card ι : ℝ) := by
  apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
  exact fun f => norm_higherKernelSmoothingToL1_le J B hB f j

/-- The ordinary `L¹` direct sum of finitely many physical output rows. -/
abbrev HigherKernelSmoothingSpace {κ : Type*} [Fintype κ] (j : κ → ℤ) (B : ℝ) :=
  PiLp 1 (fun k => HigherKernelSmoothingRow (j k) B)

/-- Simultaneous smoothing into the finite sum of ordinary output measures. -/
def higherKernelFiniteSmoothingOperator {ι κ : Type*} [Fintype ι] [Fintype κ]
    (J : ι → ℤ) (j : κ → ℤ) (B : ℝ) (hB : 0 < B) :
    LowBandHilbert J B →L[ℂ] HigherKernelSmoothingSpace j B :=
  (PiLp.continuousLinearEquiv 1 ℂ (fun k => HigherKernelSmoothingRow (j k) B)).symm
    |>.toContinuousLinearMap.comp
      (ContinuousLinearMap.pi fun k => higherKernelSmoothingOperator J B hB (j k))

@[simp]
theorem higherKernelFiniteSmoothingOperator_apply {ι κ : Type*} [Fintype ι] [Fintype κ]
    (J : ι → ℤ) (j : κ → ℤ) (B : ℝ) (hB : 0 < B)
    (f : LowBandHilbert J B) (k : κ) :
    higherKernelFiniteSmoothingOperator J j B hB f k =
      higherKernelSmoothingOperator J B hB (j k) f := rfl

/-- The sum-space norm is the sum of the actual absolute response integrals. -/
theorem norm_higherKernelFiniteSmoothingOperator_apply_eq_integral {ι κ : Type*}
    [Fintype ι] [Fintype κ] (J : ι → ℤ) (j : κ → ℤ) (B : ℝ) (hB : 0 < B)
    (f : LowBandHilbert J B) :
    ‖higherKernelFiniteSmoothingOperator J j B hB f‖ =
      ∑ k, ∫ e : ℝ, ‖higherKernelResponse J B f (j k) e‖
        ∂(referenceMeasure (j k)).restrict (Ioo |(j k : ℝ)| B) := by
  rw [PiLp.norm_eq_of_L1]
  apply Finset.sum_congr rfl
  intro k hk
  exact norm_higherKernelSmoothingToL1_eq_integral J B hB f (j k)

/-- Explicit smoothing bound for the full finite collection of output rows. -/
theorem norm_higherKernelFiniteSmoothingOperator_apply_le {ι κ : Type*}
    [Fintype ι] [Fintype κ] (J : ι → ℤ) (j : κ → ℤ) (B : ℝ) (hB : 0 < B)
    (f : LowBandHilbert J B) :
    ‖higherKernelFiniteSmoothingOperator J j B hB f‖ ≤
      (Fintype.card κ : ℝ) * (32 * π ^ 2 * B ^ 2 * sqrt (Fintype.card ι : ℝ)) * ‖f‖ := by
  rw [PiLp.norm_eq_of_L1]
  calc
    _ ≤ ∑ _ : κ, 32 * π ^ 2 * B ^ 2 * sqrt (Fintype.card ι : ℝ) * ‖f‖ :=
      Finset.sum_le_sum fun k _ => norm_higherKernelSmoothingToL1_le J B hB f (j k)
    _ = _ := by simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]; ring

/-- The finite-output smoothing operator is bounded also when either index set is empty. -/
theorem norm_higherKernelFiniteSmoothingOperator_le {ι κ : Type*}
    [Fintype ι] [Fintype κ] (J : ι → ℤ) (j : κ → ℤ) (B : ℝ) (hB : 0 < B) :
    ‖higherKernelFiniteSmoothingOperator J j B hB‖ ≤
      (Fintype.card κ : ℝ) * (32 * π ^ 2 * B ^ 2 * sqrt (Fintype.card ι : ℝ)) := by
  apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
  exact norm_higherKernelFiniteSmoothingOperator_apply_le J j B hB

end ConjectureD.Analytic
