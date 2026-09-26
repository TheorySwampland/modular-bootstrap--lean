import ConjectureD.Analytic.Cusp.Green.CuspGreenThreshold
import ConjectureD.Analytic.Cusp.Green.CuspGreenSolutionAnalytic
import Mathlib.Analysis.Calculus.ContDiff.Deriv

/-!
# The cutoff scalar cusp response

Multiplying the actual Green integral by a twice continuously differentiable
cutoff gives the explicit commutator source on the physical interior. Compact
support of the cutoff supplies compact support of the response algebraically;
no extension across the boundary is asserted.
-/

noncomputable section

namespace ConjectureD.Analytic

open Filter Set
open scoped Topology

/-- A position cutoff applied to the actual scalar Green response. -/
def cuspGreenCutoffSolution (t₀ : ℝ) (κ : ℂ) (χ f : ℝ → ℂ) (t : ℝ) : ℂ :=
  χ t * cuspGreenSolution t₀ κ f t

/-- Cutting off the response cannot enlarge the cutoff's topological support. -/
theorem tsupport_cuspGreenCutoffSolution_subset (t₀ : ℝ) (κ : ℂ) (χ f : ℝ → ℂ) :
    tsupport (cuspGreenCutoffSolution t₀ κ χ f) ⊆ tsupport χ :=
  tsupport_mul_subset_left

/-- Compact support is inherited without any smoothness assertion across the boundary. -/
theorem cuspGreenCutoffSolution_hasCompactSupport (t₀ : ℝ) (κ : ℂ) {χ : ℝ → ℂ}
    (hχc : HasCompactSupport χ) (f : ℝ → ℂ) :
    HasCompactSupport (cuspGreenCutoffSolution t₀ κ χ f) :=
  hχc.mul_right

/-- The first derivative is the product rule for the actual Green integral. -/
theorem hasDerivAt_cuspGreenCutoffSolution (t₀ : ℝ) (κ : ℂ) {χ f : ℝ → ℂ}
    (hχ : ContDiff ℝ 2 χ) (hf : Continuous f) (hfc : HasCompactSupport f)
    {t : ℝ} (ht : t₀ < t) :
    HasDerivAt (cuspGreenCutoffSolution t₀ κ χ f)
      (deriv χ t * cuspGreenSolution t₀ κ f t +
        χ t * deriv (cuspGreenSolution t₀ κ f) t) t :=
  ((hχ.differentiable (by norm_num) t).hasDerivAt).mul
    (cuspGreenSolution_differentiableAt_all hf hfc t₀ κ ht).hasDerivAt

/-- The second derivative retains the actual inhomogeneous source term. -/
theorem hasDerivAt_deriv_cuspGreenCutoffSolution (t₀ : ℝ) (κ : ℂ) {χ f : ℝ → ℂ}
    (hχ : ContDiff ℝ 2 χ) (hf : Continuous f) (hfc : HasCompactSupport f)
    {t : ℝ} (ht : t₀ < t) :
    HasDerivAt (deriv (cuspGreenCutoffSolution t₀ κ χ f))
      (deriv (deriv χ) t * cuspGreenSolution t₀ κ f t +
        2 * deriv χ t * deriv (cuspGreenSolution t₀ κ f) t +
        χ t * (κ ^ 2 * cuspGreenSolution t₀ κ f t - f t)) t := by
  have heq : deriv (cuspGreenCutoffSolution t₀ κ χ f) =ᶠ[𝓝 t]
      (fun v => deriv χ v * cuspGreenSolution t₀ κ f v +
        χ v * deriv (cuspGreenSolution t₀ κ f) v) := by
    filter_upwards [Ioi_mem_nhds ht] with v hv
    exact (hasDerivAt_cuspGreenCutoffSolution t₀ κ hχ hf hfc hv).deriv
  have hχ₁ := (hχ.differentiable (by norm_num) t).hasDerivAt
  have hχ₂ := (hχ.differentiable_deriv_two t).hasDerivAt
  have hU₁ := (cuspGreenSolution_differentiableAt_all hf hfc t₀ κ ht).hasDerivAt
  have hU₂ := hasDerivAt_deriv_cuspGreenSolution_all hf hfc t₀ κ ht
  have hd := (hχ₂.mul hU₁).add (hχ₁.mul hU₂)
  apply (hd.congr_of_eventuallyEq heq).congr_deriv
  ring

/-- The forced cutoff equation, including the two explicit commutator terms. -/
theorem cuspGreenCutoffSolution_forcedODE (t₀ : ℝ) (κ : ℂ) {χ f : ℝ → ℂ}
    (hχ : ContDiff ℝ 2 χ) (hf : Continuous f) (hfc : HasCompactSupport f)
    {t : ℝ} (ht : t₀ < t) :
    -deriv (deriv (cuspGreenCutoffSolution t₀ κ χ f)) t +
      κ ^ 2 * cuspGreenCutoffSolution t₀ κ χ f t =
      χ t * f t - deriv (deriv χ) t * cuspGreenSolution t₀ κ f t -
        2 * deriv χ t * deriv (cuspGreenSolution t₀ κ f) t := by
  rw [(hasDerivAt_deriv_cuspGreenCutoffSolution t₀ κ hχ hf hfc ht).deriv]
  unfold cuspGreenCutoffSolution
  ring

/-- At every physical position the cutoff response remains entire in the parameter. -/
theorem differentiable_cuspGreenCutoffSolution_parameter (t₀ t : ℝ) (ht : t₀ ≤ t)
    (χ : ℝ → ℂ) {f : ℝ → ℂ} (hf : Continuous f) (hfc : HasCompactSupport f) :
    Differentiable ℂ (fun κ => cuspGreenCutoffSolution t₀ κ χ f t) :=
  (differentiable_cuspGreenSolution_parameter t₀ t ht hf hfc).const_mul (χ t)

/-- Holomorphy of the actual cutoff response also includes the threshold. -/
theorem analyticAt_cuspGreenCutoffSolution_parameter (t₀ t : ℝ) (ht : t₀ ≤ t)
    (χ : ℝ → ℂ) {f : ℝ → ℂ} (hf : Continuous f) (hfc : HasCompactSupport f) (κ : ℂ) :
    AnalyticAt ℂ (fun z => cuspGreenCutoffSolution t₀ z χ f t) κ :=
  (differentiable_cuspGreenCutoffSolution_parameter t₀ t ht χ hf hfc).analyticAt κ

end ConjectureD.Analytic
