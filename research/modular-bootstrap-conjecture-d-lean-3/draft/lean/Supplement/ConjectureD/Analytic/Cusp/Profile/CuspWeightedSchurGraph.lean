import Supplement.ConjectureD.Analytic.Cusp.Profile.CuspWeightedSchurCutoffPhysical
import ConjectureD.Analytic.Modular.ModularAnalyticGraphContinuation
import ConjectureD.Analytic.Modular.ModularGraphAnalytic

/-!
# Weighted cutoff Schur continuation in the actual Laplacian graph

The weighted physical source has no height-support restriction. Its proved
cutoff graph equation continues to one common complex disk for every ambient
Hilbert source. Bounded graph packaging is analytic in operator norm and
retains both actual continued coordinates on that disk.
-/

noncomputable section
namespace ConjectureD.Analytic.CuspSchurWeighted

open ModularGradient Dirichlet Set
open scoped ContDiff

/-- One complex disk gives true graph membership simultaneously for all weighted sources. -/
theorem exists_ball_continuedCutoff_graph {α : ℝ} (hα : 0 < α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ modularInterior) {L : ℝ} (hL : 0 ≤ L)
    (hH : tsupport χ ⊆ {z : ℂ | z.im ≤ Real.exp L}) :
    ∃ r : ℝ, 0 < r ∧
      AnalyticOnNhd ℂ (continuedCutoffSchur α hα.le χ hχ hc L) (Metric.ball (0 : ℂ) r) ∧
      AnalyticOnNhd ℂ (continuedCutoffLaplacian α hα.le χ hχ hc L) (Metric.ball (0 : ℂ) r) ∧
      ∀ κ : ℂ, ‖κ‖ < r → ∀ f : ModularHilbert,
        (continuedCutoffSchur α hα.le χ hχ hc L κ f,
          continuedCutoffLaplacian α hα.le χ hχ hc L κ f) ∈ laplacian.graph :=
  exists_ball_laplacian_graph_of_physical
    (continuedCutoffSchur α hα.le χ hχ hc L)
    (continuedCutoffLaplacian α hα.le χ hχ hc L)
    (continuedCutoffSchur_analyticAt_zero hα χ hχ hc L)
    (continuedCutoffLaplacian_analyticAt_zero hα χ hχ hc L)
    (exists_radius_continuedCutoff_graph_physical hα χ hχ hc hs hL hH)

/-- The weighted cutoff response packaged in the complete actual Laplacian graph. -/
def continuedCutoffGraph (α : ℝ) (hα : 0 ≤ α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ) (L : ℝ) (κ : ℂ) :
    ModularHilbert →L[ℂ] LaplacianGraphDomain :=
  laplacianGraphOperator ModularHilbert
    (continuedCutoffSchur α hα χ hχ hc L κ, continuedCutoffLaplacian α hα χ hχ hc L κ)

@[simp] theorem continuedCutoffGraph_apply (α : ℝ) (hα : 0 ≤ α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (L : ℝ) (κ : ℂ) (f : ModularHilbert) :
    continuedCutoffGraph α hα χ hχ hc L κ f = laplacianGraphPairMap
      (continuedCutoffSchur α hα χ hχ hc L κ f,
        continuedCutoffLaplacian α hα χ hχ hc L κ f) := rfl

/-- Analyticity is in the operator norm from ambient sources to the complete graph domain. -/
theorem continuedCutoffGraph_analyticAt_zero {α : ℝ} (hα : 0 < α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ) (L : ℝ) :
    AnalyticAt ℂ (continuedCutoffGraph α hα.le χ hχ hc L) 0 :=
  laplacianGraphOperator_analyticAt ModularHilbert
    (continuedCutoffSchur_analyticAt_zero hα χ hχ hc L)
    (continuedCutoffLaplacian_analyticAt_zero hα χ hχ hc L)

theorem continuedCutoffGraph_embedding_of_mem (α : ℝ) (hα : 0 ≤ α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ) (L : ℝ) (κ : ℂ)
    (h : ∀ f : ModularHilbert,
      (continuedCutoffSchur α hα χ hχ hc L κ f,
        continuedCutoffLaplacian α hα χ hχ hc L κ f) ∈ laplacian.graph) :
    (gradientEmbedding laplacian).comp (continuedCutoffGraph α hα χ hχ hc L κ) =
      continuedCutoffSchur α hα χ hχ hc L κ :=
  laplacianGraphOperator_embedding ModularHilbert _ _ h

theorem continuedCutoffGraph_value_of_mem (α : ℝ) (hα : 0 ≤ α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ) (L : ℝ) (κ : ℂ)
    (h : ∀ f : ModularHilbert,
      (continuedCutoffSchur α hα χ hχ hc L κ f,
        continuedCutoffLaplacian α hα χ hχ hc L κ f) ∈ laplacian.graph) :
    (gradientValue laplacian).comp (continuedCutoffGraph α hα χ hχ hc L κ) =
      continuedCutoffLaplacian α hα χ hχ hc L κ :=
  laplacianGraphOperator_value ModularHilbert _ _ h

/-- A common analytic disk preserves both continued coordinates of the weighted response. -/
theorem exists_ball_continuedCutoffGraph_coordinates {α : ℝ} (hα : 0 < α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ modularInterior) {L : ℝ} (hL : 0 ≤ L)
    (hH : tsupport χ ⊆ {z : ℂ | z.im ≤ Real.exp L}) :
    ∃ r : ℝ, 0 < r ∧
      AnalyticOnNhd ℂ (continuedCutoffGraph α hα.le χ hχ hc L) (Metric.ball (0 : ℂ) r) ∧
      ∀ κ : ℂ, ‖κ‖ < r →
        (gradientEmbedding laplacian).comp (continuedCutoffGraph α hα.le χ hχ hc L κ) =
            continuedCutoffSchur α hα.le χ hχ hc L κ ∧
          (gradientValue laplacian).comp (continuedCutoffGraph α hα.le χ hχ hc L κ) =
            continuedCutoffLaplacian α hα.le χ hχ hc L κ := by
  obtain ⟨r, hr, hF, hG, hgraph⟩ :=
    exists_ball_continuedCutoff_graph hα χ hχ hc hs hL hH
  refine ⟨r, hr, laplacianGraphOperator_analyticOnNhd ModularHilbert hF hG, ?_⟩
  intro κ hκ
  exact ⟨continuedCutoffGraph_embedding_of_mem α hα.le χ hχ hc L κ (hgraph κ hκ),
    continuedCutoffGraph_value_of_mem α hα.le χ hχ hc L κ (hgraph κ hκ)⟩

/-- At the threshold the graph coordinates remain the actual continued weighted value and source. -/
theorem continuedCutoffGraph_coordinates_zero {α : ℝ} (hα : 0 < α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ modularInterior) {L : ℝ} (hL : 0 ≤ L)
    (hH : tsupport χ ⊆ {z : ℂ | z.im ≤ Real.exp L}) :
    (gradientEmbedding laplacian).comp (continuedCutoffGraph α hα.le χ hχ hc L 0) =
        continuedCutoffSchur α hα.le χ hχ hc L 0 ∧
      (gradientValue laplacian).comp (continuedCutoffGraph α hα.le χ hχ hc L 0) =
        continuedCutoffLaplacian α hα.le χ hχ hc L 0 := by
  obtain ⟨r, hr, _, hcoordinates⟩ :=
    exists_ball_continuedCutoffGraph_coordinates hα χ hχ hc hs hL hH
  exact hcoordinates 0 (by simpa only [norm_zero] using hr)

end ConjectureD.Analytic.CuspSchurWeighted
