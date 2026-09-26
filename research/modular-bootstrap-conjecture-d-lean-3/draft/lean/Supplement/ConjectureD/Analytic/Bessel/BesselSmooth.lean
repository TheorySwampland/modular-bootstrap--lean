import Supplement.ConjectureD.Analytic.Bessel.BesselODE
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.IteratedDeriv.Defs

/-!
# All-order smoothness of the actual Bessel integral

The proved Bessel equation expresses the second derivative as the original
function minus its first derivative divided by the positive argument. Joint
induction for the function and its first derivative therefore upgrades their
established continuity to every finite differentiability order.
-/

noncomputable section

namespace ConjectureD.Analytic

open Set
open scoped ContDiff

private theorem contDiffOn_besselK0_and_deriv_nat (n : ℕ) :
    ContDiffOn ℝ n besselK0 (Ioi 0) ∧ ContDiffOn ℝ n (deriv besselK0) (Ioi 0) := by
  induction n with
  | zero =>
      exact ⟨contDiffOn_zero.mpr continuousOn_besselK0,
        contDiffOn_zero.mpr continuousOn_deriv_besselK0⟩
  | succ n ih =>
      have hsecond : ContDiffOn ℝ n (deriv (deriv besselK0)) (Ioi 0) := by
        apply (ih.1.sub (ih.2.div contDiffOn_id (fun t ht => ne_of_gt ht))).congr
        intro t ht
        exact deriv_deriv_besselK0 ht
      constructor
      · simpa only [Nat.cast_add, Nat.cast_one] using
          (contDiffOn_succ_iff_deriv_of_isOpen isOpen_Ioi).mpr
            ⟨differentiableOn_besselK0, by simp, ih.2⟩
      · simpa only [Nat.cast_add, Nat.cast_one] using
          (contDiffOn_succ_iff_deriv_of_isOpen isOpen_Ioi).mpr
            ⟨differentiableOn_deriv_besselK0, by simp, hsecond⟩

/-- The actual defining Bessel integral is smooth to every order on the positive real axis. -/
theorem contDiffOn_besselK0 : ContDiffOn ℝ ∞ besselK0 (Ioi 0) :=
  contDiffOn_infty.mpr fun n => (contDiffOn_besselK0_and_deriv_nat n).1

/-- Its actual first derivative has the same all-order regularity. -/
theorem contDiffOn_deriv_besselK0 : ContDiffOn ℝ ∞ (deriv besselK0) (Ioi 0) :=
  contDiffOn_infty.mpr fun n => (contDiffOn_besselK0_and_deriv_nat n).2

theorem contDiffAt_besselK0 {t : ℝ} (ht : 0 < t) : ContDiffAt ℝ ∞ besselK0 t :=
  contDiffOn_besselK0.contDiffAt (Ioi_mem_nhds ht)

theorem contDiffAt_deriv_besselK0 {t : ℝ} (ht : 0 < t) :
    ContDiffAt ℝ ∞ (deriv besselK0) t :=
  contDiffOn_deriv_besselK0.contDiffAt (Ioi_mem_nhds ht)

/-- Every ordinary iterated derivative is itself smooth at positive arguments. -/
theorem contDiffOn_iteratedDeriv_besselK0 (n : ℕ) :
    ContDiffOn ℝ ∞ (iteratedDeriv n besselK0) (Ioi 0) := by
  induction n with
  | zero => simpa only [iteratedDeriv_zero] using contDiffOn_besselK0
  | succ n ih =>
      rw [iteratedDeriv_succ]
      exact ih.deriv_of_isOpen isOpen_Ioi (by simp)

end ConjectureD.Analytic
