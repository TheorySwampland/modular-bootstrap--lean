import ConjectureD.Analytic.Foundation.SignedDensityIntegral
import ConjectureD.Analytic.Foundation.NegativeDensityIntegral
import Mathlib.MeasureTheory.VectorMeasure.Decomposition.Jordan

/-!
# The negative mass of an ordinary signed density

The Jordan parts of an integrable real density are its ordinary positive and
negative density measures. The reference measure need not have finite mass.
-/

open MeasureTheory Set

namespace ConjectureD.Analytic

private theorem signedDensity_jordan_part
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q : α → ℝ}
    (hq : Integrable q μ) :
    (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).posPart =
      μ.withDensity (fun x => ENNReal.ofReal (q x)) ∧
    (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).negPart =
      μ.withDensity (fun x => ENNReal.ofReal (-q x)) := by
  have hm := hq.aestronglyMeasurable.aemeasurable
  have hpos : μ.withDensity (fun x => ENNReal.ofReal (q x)) =
      μ.withDensity (fun x => ENNReal.ofReal (hm.mk q x)) := by
    apply withDensity_congr_ae
    filter_upwards [hm.ae_eq_mk] with x hx
    rw [hx]
  have hneg : μ.withDensity (fun x => ENNReal.ofReal (-q x)) =
      μ.withDensity (fun x => ENNReal.ofReal (-hm.mk q x)) := by
    apply withDensity_congr_ae
    filter_upwards [hm.ae_eq_mk] with x hx
    rw [hx]
  have hsing : (μ.withDensity (fun x => ENNReal.ofReal (q x))) ⟂ₘ
      μ.withDensity (fun x => ENNReal.ofReal (-q x)) := by
    rw [hpos, hneg]
    exact withDensity_ofReal_mutuallySingular hm.measurable_mk
  let j : JordanDecomposition α :=
    { posPart := μ.withDensity (fun x => ENNReal.ofReal (q x))
      negPart := μ.withDensity (fun x => ENNReal.ofReal (-q x))
      posPart_finite := isFiniteMeasure_withDensity_ofReal hq.2
      negPart_finite := isFiniteMeasure_withDensity_ofReal hq.neg.2
      mutuallySingular := hsing }
  have hj : (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)) = j := by
    apply SignedMeasure.toJordanDecomposition_eq
    exact withDensityᵥ_eq_withDensity_pos_part_sub_withDensity_neg_part hq
  exact ⟨congrArg JordanDecomposition.posPart hj, congrArg JordanDecomposition.negPart hj⟩

/-- The positive Jordan measure of an ordinary integrable density. -/
theorem signedDensity_jordan_posPart
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q : α → ℝ}
    (hq : Integrable q μ) :
    (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).posPart =
      μ.withDensity (fun x => ENNReal.ofReal (q x)) :=
  (signedDensity_jordan_part hq).1

/-- The negative Jordan measure of an ordinary integrable density. -/
theorem signedDensity_jordan_negPart
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q : α → ℝ}
    (hq : Integrable q μ) :
    (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).negPart =
      μ.withDensity (fun x => ENNReal.ofReal (-q x)) :=
  (signedDensity_jordan_part hq).2

/-- Negative Jordan mass on a measurable set is the ordinary integral of the
negative part of the density. This includes measures with infinite ambient mass. -/
theorem signedDensity_negativeMass_apply
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q : α → ℝ}
    (hq : Integrable q μ) {s : Set α} (hs : MeasurableSet s) :
    (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).negPart.real s =
      ∫ x in s, max (-q x) 0 ∂μ := by
  rw [signedDensity_jordan_negPart hq, measureReal_def, withDensity_apply _ hs]
  have hm : AEMeasurable (fun x => ENNReal.ofReal (-q x)) μ :=
    hq.neg.aestronglyMeasurable.aemeasurable.ennreal_ofReal
  simpa only [ENNReal.toReal_ofReal'] using
    (integral_toReal (μ := μ.restrict s) hm.restrict
      (Filter.Eventually.of_forall (fun _ => ENNReal.ofReal_lt_top))).symm

/-- The total negative Jordan mass is the genuine ordinary negative-part integral. -/
theorem signedDensity_negativeMass
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q : α → ℝ}
    (hq : Integrable q μ) :
    (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).negPart.real univ =
      ∫ x, max (-q x) 0 ∂μ := by
  simpa only [Measure.restrict_univ] using signedDensity_negativeMass_apply hq MeasurableSet.univ

/-- The actual negative Jordan measure is unchanged by restricting to the
region outside which the density is nonnegative. -/
theorem signedDensity_jordan_negPart_eq_restrict
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q : α → ℝ} {s : Set α}
    (hq : Integrable q μ) (hs : MeasurableSet s)
    (houtside : ∀ᵐ x ∂μ.restrict sᶜ, 0 ≤ q x) :
    (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).negPart =
      (SignedMeasure.toJordanDecomposition ((μ.restrict s).withDensityᵥ q)).negPart := by
  rw [signedDensity_jordan_negPart hq, signedDensity_jordan_negPart hq.integrableOn,
    ← withDensity_indicator hs]
  apply withDensity_congr_ae
  apply (indicator_ae_eq_of_restrict_compl_ae_eq_zero hs ?_).symm
  filter_upwards [houtside] with x hx
  exact ENNReal.ofReal_eq_zero.mpr (neg_nonpos.mpr hx)

/-- Exact localization of the total actual negative mass. -/
theorem signedDensity_negativeMass_eq_setIntegral
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q : α → ℝ} {s : Set α}
    (hq : Integrable q μ) (hs : MeasurableSet s)
    (houtside : ∀ᵐ x ∂μ.restrict sᶜ, 0 ≤ q x) :
    (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).negPart.real univ =
      ∫ x in s, max (-q x) 0 ∂μ := by
  rw [signedDensity_negativeMass hq]
  exact integral_negPart_eq_setIntegral hs houtside

/-- Nonnegativity beyond a threshold confines all actual negative mass below
that threshold, without any finite-mass assumption at the scalar endpoint. -/
theorem signedDensity_negativeMass_eq_Iic
    {μ : Measure ℝ} {q : ℝ → ℝ} (hq : Integrable q μ) (T : ℝ)
    (houtside : ∀ᵐ x ∂μ, T < x → 0 ≤ q x) :
    (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).negPart.real univ =
      ∫ x in Iic T, max (-q x) 0 ∂μ := by
  apply signedDensity_negativeMass_eq_setIntegral hq measurableSet_Iic
  apply (ae_restrict_iff' measurableSet_Iic.compl).2
  filter_upwards [houtside] with x hx
  exact fun hxT => hx (lt_of_not_ge hxT)

/-- Nonnegative leading density contributes no negative mass: the ordinary
absolute error controls the actual Jordan negative mass. -/
theorem signedDensity_negativeMass_le_integral_abs
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q L err : α → ℝ}
    (hq : Integrable q μ) (herr : Integrable err μ)
    (hdecomp : ∀ᵐ x ∂μ, q x = L x + err x) (hL : ∀ᵐ x ∂μ, 0 ≤ L x) :
    (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).negPart.real univ ≤
      ∫ x, |err x| ∂μ := by
  rw [signedDensity_negativeMass hq]
  exact integral_negPart_le_integral_abs_of_nonneg hq herr hdecomp hL

/-- When negativity is confined to a measurable region, only the error on
that region enters the actual Jordan negative-mass bound. -/
theorem signedDensity_negativeMass_le_setIntegral_abs
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q L err : α → ℝ} {s : Set α}
    (hq : Integrable q μ) (hs : MeasurableSet s) (herr : IntegrableOn err s μ)
    (hdecomp : ∀ᵐ x ∂μ.restrict s, q x = L x + err x)
    (hL : ∀ᵐ x ∂μ.restrict s, 0 ≤ L x)
    (houtside : ∀ᵐ x ∂μ.restrict sᶜ, 0 ≤ q x) :
    (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).negPart.real univ ≤
      ∫ x in s, |err x| ∂μ := by
  rw [signedDensity_negativeMass hq]
  exact integral_negPart_le_setIntegral_abs hs hq.integrableOn herr hdecomp hL houtside

/-- Total variation differs from signed mass by exactly twice the negative
Jordan mass, expressed entirely through ordinary integrals. -/
theorem signedDensity_variation_eq_integral_add_twice_negativeMass
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q : α → ℝ}
    (hq : Integrable q μ) :
    (μ.withDensityᵥ q).variation.real univ = (∫ x, q x ∂μ) +
      2 * (SignedMeasure.toJordanDecomposition (μ.withDensityᵥ q)).negPart.real univ := by
  rw [Measure.real, Measure.variation_withDensityᵥ hq,
    withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ,
    ← integral_norm_eq_lintegral_enorm hq.aestronglyMeasurable,
    signedDensity_negativeMass hq, ← integral_const_mul,
    ← integral_add hq (hq.neg_part.const_mul 2)]
  apply integral_congr_ae
  filter_upwards [] with x
  rw [Real.norm_eq_abs]
  by_cases hx : 0 ≤ q x
  · rw [abs_of_nonneg hx, max_eq_right (neg_nonpos.mpr hx)]
    ring
  · rw [abs_of_nonpos (le_of_not_ge hx), max_eq_left (neg_nonneg.mpr (le_of_not_ge hx))]
    ring

/-- The ordinary error bound gives the corresponding total-variation reserve. -/
theorem signedDensity_variation_le_integral_add_twice_error
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q L err : α → ℝ}
    (hq : Integrable q μ) (herr : Integrable err μ)
    (hdecomp : ∀ᵐ x ∂μ, q x = L x + err x) (hL : ∀ᵐ x ∂μ, 0 ≤ L x) :
    (μ.withDensityᵥ q).variation.real univ ≤
      (∫ x, q x ∂μ) + 2 * ∫ x, |err x| ∂μ := by
  rw [signedDensity_variation_eq_integral_add_twice_negativeMass hq]
  gcongr
  exact signedDensity_negativeMass_le_integral_abs hq herr hdecomp hL

/-- The total-variation reserve needs only the error integral on the region
where the ordinary signed density can be negative. -/
theorem signedDensity_variation_le_integral_add_twice_local_error
    {α : Type*} [MeasurableSpace α] {μ : Measure α} {q L err : α → ℝ} {s : Set α}
    (hq : Integrable q μ) (hs : MeasurableSet s) (herr : IntegrableOn err s μ)
    (hdecomp : ∀ᵐ x ∂μ.restrict s, q x = L x + err x)
    (hL : ∀ᵐ x ∂μ.restrict s, 0 ≤ L x)
    (houtside : ∀ᵐ x ∂μ.restrict sᶜ, 0 ≤ q x) :
    (μ.withDensityᵥ q).variation.real univ ≤
      (∫ x, q x ∂μ) + 2 * ∫ x in s, |err x| ∂μ := by
  rw [signedDensity_variation_eq_integral_add_twice_negativeMass hq]
  gcongr
  exact signedDensity_negativeMass_le_setIntegral_abs hq hs herr hdecomp hL houtside

end ConjectureD.Analytic
