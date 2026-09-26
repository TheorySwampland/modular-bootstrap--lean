import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdSmoothTerm
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# Smoothness from the coupled threshold derivative equations

Simultaneous induction proves every finite differentiability order for both
families. The derivative equations and the positive-height domain are explicit
hypotheses; the actual Fourier families instantiate them in the reconstruction.
The conclusion uses smooth order `∞`, not analytic order `ω`.
-/

noncomputable section
namespace ConjectureD.Analytic
open Set
open scoped Topology

private theorem contDiffOn_thresholdCoordinateDerivative {n : ℕ∞}
    {s : Set (ℝ × ℝ)} {A B : (ℝ × ℝ) → ℂ}
    (hA : ContDiffOn ℝ n A s) (hB : ContDiffOn ℝ n B s) :
    ContDiffOn ℝ n (fun z => thresholdCoordinateDerivative (A z) (B z)) s := by
  have h₁ := ((ContinuousLinearMap.smulRightL ℝ (ℝ × ℝ) ℂ)
    (ContinuousLinearMap.fst ℝ ℝ ℝ)).contDiff.comp_contDiffOn hA
  have h₂ := ((ContinuousLinearMap.smulRightL ℝ (ℝ × ℝ) ℂ)
    (ContinuousLinearMap.snd ℝ ℝ ℝ)).contDiff.comp_contDiffOn hB
  exact h₁.add h₂

private theorem contDiffOn_thresholdPotential (n : ℕ∞) :
    ContDiffOn ℝ n (fun z : ℝ × ℝ => 1 / (4 * (z.2 : ℂ) ^ 2)) {z | 0 < z.2} := by
  have hy : ContDiffOn ℝ n (fun z : ℝ × ℝ => (z.2 : ℂ)) {z | 0 < z.2} :=
    (Complex.ofRealCLM.contDiff.comp contDiff_snd).contDiffOn
  have hden : ContDiffOn ℝ n (fun z : ℝ × ℝ => 4 * (z.2 : ℂ) ^ 2) {z | 0 < z.2} :=
    contDiffOn_const.mul (hy.pow 2)
  simpa only [one_div] using! hden.inv (fun z hz =>
    mul_ne_zero (by norm_num : (4 : ℂ) ≠ 0)
      (pow_ne_zero 2 (Complex.ofReal_ne_zero.mpr (ne_of_gt hz))))

private theorem threshold_contDiffOn_succ_of_hasFDerivAt (n : ℕ)
    {f : (ℝ × ℝ) → ℂ} {f' : (ℝ × ℝ) → (ℝ × ℝ) →L[ℝ] ℂ}
    (hd : ContDiffOn ℝ n f' {z | 0 < z.2})
    (hf : ∀ z : ℝ × ℝ, 0 < z.2 → HasFDerivAt f (f' z) z) :
    ContDiffOn ℝ (n + 1 : ℕ) f {z | 0 < z.2} := by
  have hopen : IsOpen {z : ℝ × ℝ | 0 < z.2} := isOpen_lt continuous_const continuous_snd
  have h := (contDiffOn_succ_iff_hasFDerivWithinAt_of_uniqueDiffOn
    (n := (n : WithTop ℕ∞)) hopen.uniqueDiffOn).mpr
      ⟨by simp, f', hd, fun z hz => (hf z hz).hasFDerivWithinAt⟩
  simpa using h

/-- The coupled coordinate derivative equations force every finite smoothness order. -/
theorem contDiffOn_threshold_coupled_system
    (F G : ℕ → (ℝ × ℝ) → ℂ)
    (hF : ∀ p z, 0 < z.2 → HasFDerivAt (F p)
      (thresholdCoordinateDerivative (F (p + 1) z) (G p z)) z)
    (hG : ∀ p z, 0 < z.2 → HasFDerivAt (G p)
      (thresholdCoordinateDerivative (G (p + 1) z)
        (-F (p + 2) z - (1 / (4 * (z.2 : ℂ) ^ 2)) * F p z)) z) :
    (∀ p, ContDiffOn ℝ (⊤ : ℕ∞) (F p) {z | 0 < z.2}) ∧
      (∀ p, ContDiffOn ℝ (⊤ : ℕ∞) (G p) {z | 0 < z.2}) := by
  have hall : ∀ n : ℕ, ∀ p, ContDiffOn ℝ n (F p) {z | 0 < z.2} ∧
      ContDiffOn ℝ n (G p) {z | 0 < z.2} := by
    intro n
    induction n with
    | zero =>
        intro p
        exact ⟨contDiffOn_zero.mpr (fun z hz => (hF p z hz).continuousAt.continuousWithinAt),
          contDiffOn_zero.mpr (fun z hz => (hG p z hz).continuousAt.continuousWithinAt)⟩
    | succ n ih =>
        intro p
        constructor
        · exact threshold_contDiffOn_succ_of_hasFDerivAt n
            (contDiffOn_thresholdCoordinateDerivative (ih (p + 1)).1 (ih p).2) (hF p)
        · apply threshold_contDiffOn_succ_of_hasFDerivAt n _ (hG p)
          apply contDiffOn_thresholdCoordinateDerivative (ih (p + 1)).2
          exact (ih (p + 2)).1.neg.sub ((contDiffOn_thresholdPotential n).mul (ih p).1)
  exact ⟨fun p => contDiffOn_infty.mpr (fun n => (hall n p).1),
    fun p => contDiffOn_infty.mpr (fun n => (hall n p).2)⟩

end ConjectureD.Analytic
