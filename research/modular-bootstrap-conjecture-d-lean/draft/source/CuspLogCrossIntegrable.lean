import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.InnerProductSpace.Continuous
import Mathlib.MeasureTheory.Integral.IntegrableOn
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic

noncomputable section
open MeasureTheory Set

namespace CuspLogCrossScratch

theorem cross_integrable {v : ℝ → ℂ} (hv : ContDiff ℝ 1 v)
    (hm : IntegrableOn (fun t => ‖v t‖ ^ 2) (Ioi 0))
    (hd : IntegrableOn (fun t => ‖deriv v t‖ ^ 2) (Ioi 0)) :
    IntegrableOn (fun t => inner ℝ (v t) (deriv v t)) (Ioi 0) := by
  apply (hm.add hd).mono'
    ((hv.continuous.inner hv.continuous_deriv_one).aestronglyMeasurable)
  filter_upwards with t
  exact (norm_inner_le_norm (v t) (deriv v t)).trans (by
    dsimp only [Pi.add_apply]
    nlinarith [sq_nonneg (‖v t‖ - ‖deriv v t‖), sq_nonneg ‖v t‖,
      sq_nonneg ‖deriv v t‖])

theorem shifted_norm_sq (d z : ℂ) (a : ℝ) :
    ‖d + a • z‖ ^ 2 = ‖d‖ ^ 2 + (2 * a) * inner ℝ z d + a ^ 2 * ‖z‖ ^ 2 := by
  rw [norm_add_sq_real, real_inner_smul_right, real_inner_comm d z,
    norm_smul, mul_pow, Real.norm_eq_abs, sq_abs]
  ring

theorem shifted_energy_integrable {v : ℝ → ℂ} (hv : ContDiff ℝ 1 v)
    (hm : IntegrableOn (fun t => ‖v t‖ ^ 2) (Ioi 0))
    (hd : IntegrableOn (fun t => ‖deriv v t‖ ^ 2) (Ioi 0)) (a : ℝ) :
    IntegrableOn (fun t => ‖deriv v t + a • v t‖ ^ 2) (Ioi 0) := by
  have h := (hd.add ((cross_integrable hv hm hd).const_mul (2 * a))).add
    (hm.const_mul (a ^ 2))
  apply h.congr
  filter_upwards with t
  exact (shifted_norm_sq (deriv v t) (v t) a).symm

#print axioms cross_integrable
#print axioms shifted_energy_integrable

end CuspLogCrossScratch
