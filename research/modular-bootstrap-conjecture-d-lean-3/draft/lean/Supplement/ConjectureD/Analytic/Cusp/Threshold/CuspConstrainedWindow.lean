import ConjectureD.Analytic.Cusp.Threshold.CuspConstrainedThreshold
import Supplement.ConjectureD.Analytic.Foundation.MeanZeroCuspEuclideanWindow
import ConjectureD.Analytic.Cusp.Threshold.CuspConstrainedWeakEquation
import ConjectureD.Analytic.Cusp.CuspPoincareResidualSource

/-! Uniform ordinary fundamental-strip mass of the actual weighted Schur
constrained coordinate. This does not yet assert a pointwise height bound. -/
noncomputable section
namespace ConjectureD.Analytic.CuspConstrainedThreshold
open Set MeasureTheory ModularGradient MeanZeroCuspEuclideanWindow
  CuspConstrainedWeakEquation

/-- The genuine coordinate representative on the fundamental domain. -/
def constrainedCoordinate (α : ℝ) (hα : 0 ≤ α) (F : ModularHilbert) : ℂ → ℂ :=
  modularCoordinateEquiv.symm (meanZeroCuspEmbedding (constrainedForm α hα F))

/-- Every trace-zero test satisfies the true ambient equation of the actual
constrained branch, with the scalar projection removed from its source. -/
theorem constrainedForm_traceZero_equation (α : ℝ) (hα : 0 ≤ α) (F : ModularHilbert)
    (v : FormDomain) (hv : cuspAverageTrace v = 0) :
    inner ℂ (formGradient v) (formGradient (constrainedForm α hα F : FormDomain)) -
      (1 / 4 : ℂ) * inner ℂ (formEmbedding v)
        (formEmbedding (constrainedForm α hα F : FormDomain)) =
      inner ℂ (formEmbedding v)
        (effectiveSource α hα F - cuspScalarProjection (effectiveSource α hα F)) :=
  cuspMeanZeroPencilSolution_quarter_traceZero_equation _ v hv

/-- Actual reciprocal-height tail suppression cancels the ordinary area density
on each unit vertical band. One bound works for all high bands and all sources. -/
theorem exists_constrainedCoordinate_unitBand_mass_bound (α : ℝ) (hα : 0 ≤ α) :
    ∃ C : ℝ, 0 < C ∧ ∀ (F : ModularHilbert) (H : ℝ), 1 ≤ H →
      IntegrableOn (fun z => ‖constrainedCoordinate α hα F z‖ ^ 2)
        (fundamentalHeightBand H 1) volume ∧
      (∫ z in fundamentalHeightBand H 1, ‖constrainedCoordinate α hα F z‖ ^ 2) ≤
        C * ‖F‖ ^ 2 := by
  obtain ⟨A, hA, hbound⟩ := exists_constrainedForm_tail_bound α hα
  refine ⟨4 * A ^ 2, mul_pos (by norm_num) (sq_pos_of_pos hA), ?_⟩
  intro F H hH
  obtain ⟨hi, hb⟩ := meanZeroCusp_fundamentalHeightBand_mass H hH 1 (by norm_num)
    (constrainedForm α hα F)
  refine ⟨hi, ?_⟩
  have hratio : (H + 1) ^ 2 / H ^ 2 ≤ 4 := by
    apply (div_le_iff₀ (sq_pos_of_pos (by linarith : 0 < H))).mpr
    nlinarith
  have hgrad : ‖formGradient (constrainedForm α hα F : FormDomain)‖ ≤
      ‖constrainedForm α hα F‖ :=
    Dirichlet.gradientValue_norm_le closedGradient (constrainedForm α hα F : FormDomain)
  have hnorm := hgrad.trans (hbound F).1
  have hsq : ‖formGradient (constrainedForm α hα F : FormDomain)‖ ^ 2 ≤
      A ^ 2 * ‖F‖ ^ 2 := by
    simpa only [mul_pow] using
      (sq_le_sq₀ (norm_nonneg _) (mul_nonneg hA.le (norm_nonneg F))).mpr hnorm
  calc
    _ ≤ ((H + 1) ^ 2 / H ^ 2) * ‖formGradient (constrainedForm α hα F : FormDomain)‖ ^ 2 := hb
    _ ≤ 4 * ‖formGradient (constrainedForm α hα F : FormDomain)‖ ^ 2 :=
      mul_le_mul_of_nonneg_right hratio (sq_nonneg _)
    _ ≤ 4 * (A ^ 2 * ‖F‖ ^ 2) := mul_le_mul_of_nonneg_left hsq (by norm_num)
    _ = (4 * A ^ 2) * ‖F‖ ^ 2 := by ring

/-- The actual spin-one, zero-parameter residual source in the quarter-weighted formula. -/
def spinOneConstrainedCoordinate : ℂ → ℂ :=
  constrainedCoordinate (1 / 4) (by norm_num)
    (cuspPoincareResidualSource 1 (1 / 4) (by norm_num) 0)

/-- A fixed finite constant controls the ordinary unit-band mass of the actual
spin-one constrained threshold response at every unbounded cusp height. -/
theorem exists_spinOneConstrained_unitBand_mass_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ H : ℝ, 1 ≤ H →
      IntegrableOn (fun z => ‖spinOneConstrainedCoordinate z‖ ^ 2)
        (fundamentalHeightBand H 1) volume ∧
      (∫ z in fundamentalHeightBand H 1, ‖spinOneConstrainedCoordinate z‖ ^ 2) ≤ C := by
  let F := cuspPoincareResidualSource 1 (1 / 4) (by norm_num) 0
  obtain ⟨A, hA, hb⟩ := exists_constrainedCoordinate_unitBand_mass_bound (1 / 4) (by norm_num)
  refine ⟨A * ‖F‖ ^ 2 + 1, by positivity, ?_⟩
  intro H hH
  obtain ⟨hi, hh⟩ := hb F H hH
  exact ⟨hi, hh.trans (by linarith)⟩

end ConjectureD.Analytic.CuspConstrainedThreshold
