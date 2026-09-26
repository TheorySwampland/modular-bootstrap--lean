import Supplement.ConjectureD.Analytic.Cusp.Profile.CuspWeightedSchurGraph
import ConjectureD.Analytic.Modular.Geometry.ModularCutoffEvaluation
import ConjectureD.Analytic.Modular.Elliptic.ModularInteriorLocalization

/-!
# Actual local evaluation for exponentially weighted modular sources

The norm-analytic cutoff graph is evaluated by the actual bounded compact
restriction. On one physical neighborhood it equals continuous evaluation of
the true Schur response to every weighted Hilbert source. The source has no
height cutoff; the finite height only localizes the observation and commutator.
-/

noncomputable section
namespace ConjectureD.Analytic.CuspSchurWeighted
open ModularGradient ModularGradient.InteriorCutoff Dirichlet Set CuspSchurLocal
open scoped ContDiff

/-- Physical weighted cutoff graph packaging is the actual operator-domain lift. -/
theorem continuedCutoffGraph_apply_eq_physical {α : ℝ} (hα : 0 < α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ modularInterior) {L : ℝ} (hL : 0 ≤ L)
    (hH : tsupport χ ⊆ {z : ℂ | z.im ≤ Real.exp L})
    {κ : ℂ} (hκ : 0 < κ.re) (hp : κ ≠ (1 / 2 : ℂ)) (f : ModularHilbert)
    (hu : CuspSchur.actualSchurResolvent (parameter κ)
      (cuspWeightedInput α hα.le f) ∈ laplacian.domain)
    (hAu : laplacian ⟨CuspSchur.actualSchurResolvent (parameter κ)
        (cuspWeightedInput α hα.le f), hu⟩ -
      parameter κ • CuspSchur.actualSchurResolvent (parameter κ)
        (cuspWeightedInput α hα.le f) = cuspWeightedInput α hα.le f) :
    continuedCutoffGraph α hα.le χ hχ hc L κ f =
      gradientLift laplacian (operatorCutoff χ hχ hc hs
        ⟨CuspSchur.actualSchurResolvent (parameter κ) (cuspWeightedInput α hα.le f), hu⟩) := by
  let u : laplacian.domain :=
    ⟨CuspSchur.actualSchurResolvent (parameter κ) (cuspWeightedInput α hα.le f), hu⟩
  rw [continuedCutoffGraph_apply,
    continuedCutoffSchur_eq_physical hα χ hχ hc hL hH hκ hp f,
    continuedCutoffLaplacian_eq_commutatorValue hα χ hχ hc hL hH hκ hp f hu hAu]
  change laplacianGraphPairMap (valueMultiplier χ hχ hc u, commutatorValue χ hχ hc u) =
    gradientLift laplacian (operatorCutoff χ hχ hc hs u)
  have hop : laplacian (operatorCutoff χ hχ hc hs u) = commutatorValue χ hχ hc u :=
    laplacian_formMultiplier χ hχ hc hs u
  rw [← operatorCutoff_value χ hχ hc hs u, ← hop]
  exact laplacianGraphPairMap_eq_of_mem (laplacian.mem_graph (operatorCutoff χ hχ hc hs u))

/-- Genuine continuous local output of the actual weighted cutoff graph. -/
def continuedLocalEvaluation (α : ℝ) (hα : 0 ≤ α)
    (K : Set ℂ) [CompactSpace K]
    (hKU : K ⊆ modularInterior) (hreg : K ⊆ closure (interior K))
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (L : ℝ) (κ : ℂ) : ModularHilbert →L[ℂ] C(K, ℂ) :=
  (laplacianLocalRestriction K hKU hreg).comp (continuedCutoffGraph α hα χ hχ hc L κ)

/-- Operator-norm analyticity with actual continuous-function outputs. -/
theorem continuedLocalEvaluation_analyticAt_zero {α : ℝ} (hα : 0 < α)
    (K : Set ℂ) [CompactSpace K]
    (hKU : K ⊆ modularInterior) (hreg : K ⊆ closure (interior K))
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ) (L : ℝ) :
    AnalyticAt ℂ (continuedLocalEvaluation α hα.le K hKU hreg χ hχ hc L) 0 := by
  let Q : (ModularHilbert →L[ℂ] LaplacianGraphDomain) →L[ℂ]
      (ModularHilbert →L[ℂ] C(K, ℂ)) :=
    ContinuousLinearMap.compL ℂ ModularHilbert LaplacianGraphDomain C(K, ℂ)
      (laplacianLocalRestriction K hKU hreg)
  exact (ContinuousLinearMap.analyticAt (𝕜 := ℂ)
    (E := ModularHilbert →L[ℂ] LaplacianGraphDomain)
    (F := ModularHilbert →L[ℂ] C(K, ℂ)) Q _).comp_of_eq
      (continuedCutoffGraph_analyticAt_zero hα χ hχ hc L) rfl

/-- Every literal observed point yields an analytic bounded source functional. -/
theorem continuedLocalEvaluation_point_analyticAt_zero {α : ℝ} (hα : 0 < α)
    (K : Set ℂ) [CompactSpace K]
    (hKU : K ⊆ modularInterior) (hreg : K ⊆ closure (interior K))
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ) (L : ℝ) (x : K) :
    AnalyticAt ℂ (fun κ => (ContinuousMap.evalCLM ℂ x).comp
      (continuedLocalEvaluation α hα.le K hKU hreg χ hχ hc L κ)) 0 :=
  ((ContinuousLinearMap.compL ℂ ModularHilbert C(K, ℂ) ℂ
    (ContinuousMap.evalCLM ℂ x)).analyticAt _).comp_of_eq
      (continuedLocalEvaluation_analyticAt_zero hα K hKU hreg χ hχ hc L) rfl

/-- Cutoff removal is the proved identity of actual continuous representatives. -/
theorem continuedLocalEvaluation_apply_eq_physical {α : ℝ} (hα : 0 < α)
    (K : Set ℂ) [CompactSpace K]
    (hKU : K ⊆ modularInterior) (hreg : K ⊆ closure (interior K))
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ modularInterior) (hχK : EqOn χ (fun _ => 1) K)
    {L : ℝ} (hL : 0 ≤ L)
    (hH : tsupport χ ⊆ {z : ℂ | z.im ≤ Real.exp L})
    {κ : ℂ} (hκ : 0 < κ.re) (hp : κ ≠ (1 / 2 : ℂ)) (f : ModularHilbert)
    (hu : CuspSchur.actualSchurResolvent (parameter κ)
      (cuspWeightedInput α hα.le f) ∈ laplacian.domain)
    (hAu : laplacian ⟨CuspSchur.actualSchurResolvent (parameter κ)
        (cuspWeightedInput α hα.le f), hu⟩ -
      parameter κ • CuspSchur.actualSchurResolvent (parameter κ)
        (cuspWeightedInput α hα.le f) = cuspWeightedInput α hα.le f) :
    continuedLocalEvaluation α hα.le K hKU hreg χ hχ hc L κ f =
      laplacianLocalRestriction K hKU hreg (gradientLift laplacian
        ⟨CuspSchur.actualSchurResolvent (parameter κ) (cuspWeightedInput α hα.le f), hu⟩) := by
  change laplacianLocalRestriction K hKU hreg (continuedCutoffGraph α hα.le χ hχ hc L κ f) = _
  rw [continuedCutoffGraph_apply_eq_physical hα χ hχ hc hs hL hH hκ hp f hu hAu]
  exact laplacianLocalRestriction_operatorCutoff K hKU hreg χ hχ hc hs hχK _

/-- One actual physical radius works for all weighted Hilbert sources. -/
theorem exists_radius_continuedLocalEvaluation_eq_physical {α : ℝ} (hα : 0 < α)
    (K : Set ℂ) [CompactSpace K]
    (hKU : K ⊆ modularInterior) (hreg : K ⊆ closure (interior K))
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ modularInterior) (hχK : EqOn χ (fun _ => 1) K)
    {L : ℝ} (hL : 0 ≤ L)
    (hH : tsupport χ ⊆ {z : ℂ | z.im ≤ Real.exp L}) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ κ : ℂ, ‖κ‖ < ε → 0 < κ.re → ∀ f : ModularHilbert,
      ∃ hu : CuspSchur.actualSchurResolvent (parameter κ)
          (cuspWeightedInput α hα.le f) ∈ laplacian.domain,
        continuedLocalEvaluation α hα.le K hKU hreg χ hχ hc L κ f =
          laplacianLocalRestriction K hKU hreg (gradientLift laplacian
            ⟨CuspSchur.actualSchurResolvent (parameter κ) (cuspWeightedInput α hα.le f), hu⟩) := by
  obtain ⟨ε, hε, hphysical⟩ := CuspSchur.exists_radius_actualSchur_inverse_physical
  refine ⟨min ε (1 / 2), lt_min hε (by norm_num), ?_⟩
  intro κ hnorm hκ f
  have hn : ‖κ‖ < ε := lt_of_lt_of_le hnorm (min_le_left _ _)
  have hp : κ ≠ (1 / 2 : ℂ) := by
    have hh : ‖κ‖ < (1 / 2 : ℝ) := lt_of_lt_of_le hnorm (min_le_right _ _)
    intro h
    rw [h] at hh
    norm_num at hh
  obtain ⟨hu, hAu⟩ := (hphysical κ hn hκ).1 (cuspWeightedInput α hα.le f)
  exact ⟨hu, continuedLocalEvaluation_apply_eq_physical hα K hKU hreg χ hχ hc hs hχK
    hL hH hκ hp f hu hAu⟩

/-- Every regular compact interior target admits actual analytic local
continuation for all exponentially weighted Hilbert sources. No supplied cutoff,
source support bound, domain witness, or physical equation is an input. -/
theorem exists_analytic_localSchurEvaluation {α : ℝ} (hα : 0 < α)
    (K : Set ℂ) [CompactSpace K]
    (hKU : K ⊆ modularInterior) (hreg : K ⊆ closure (interior K)) :
    ∃ (E : ℂ → ModularHilbert →L[ℂ] C(K, ℂ)) (ε : ℝ),
      0 < ε ∧ AnalyticAt ℂ E 0 ∧
      ∀ κ : ℂ, ‖κ‖ < ε → 0 < κ.re → ∀ f : ModularHilbert,
        ∃ hu : CuspSchur.actualSchurResolvent (parameter κ)
            (cuspWeightedInput α hα.le f) ∈ laplacian.domain,
          E κ f = laplacianLocalRestriction K hKU hreg (gradientLift laplacian
            ⟨CuspSchur.actualSchurResolvent (parameter κ) (cuspWeightedInput α hα.le f), hu⟩) := by
  obtain ⟨χ, V, L, hL, hχ, hc, hs, _hrange, _hV, hKV, _hVU, hχV, hH⟩ :=
    exists_modularInteriorCutoff (isCompact_iff_compactSpace.mpr inferInstance) hKU
  have hχK : EqOn χ (fun _ => 1) K := fun _ hz => hχV (subset_closure (hKV hz))
  obtain ⟨ε, hε, hphysical⟩ := exists_radius_continuedLocalEvaluation_eq_physical
    hα K hKU hreg χ hχ hc hs hχK hL hH
  exact ⟨continuedLocalEvaluation α hα.le K hKU hreg χ hχ hc L, ε, hε,
    continuedLocalEvaluation_analyticAt_zero hα K hKU hreg χ hχ hc L, hphysical⟩

/-- Actual analytic observation on literal nondegenerate interior rectangles. -/
theorem exists_analytic_rectangleSchurEvaluation {α : ℝ} (hα : 0 < α)
    (a b c d : ℝ) (hab : a < b) (hcd : c < d)
    (hK : localEvaluationRectangle a b c d ⊆ modularInterior) :
    ∃ (E : ℂ → ModularHilbert →L[ℂ] C(localEvaluationRectangle a b c d, ℂ)) (ε : ℝ),
      0 < ε ∧ AnalyticAt ℂ E 0 ∧
      ∀ κ : ℂ, ‖κ‖ < ε → 0 < κ.re → ∀ f : ModularHilbert,
        ∃ hu : CuspSchur.actualSchurResolvent (parameter κ)
            (cuspWeightedInput α hα.le f) ∈ laplacian.domain,
          E κ f = laplacianRectangleRestriction a b c d hab hcd hK (gradientLift laplacian
            ⟨CuspSchur.actualSchurResolvent (parameter κ) (cuspWeightedInput α hα.le f), hu⟩) :=
  exists_analytic_localSchurEvaluation hα _ hK (localEvaluationRectangle_regular hab hcd)

end ConjectureD.Analytic.CuspSchurWeighted
