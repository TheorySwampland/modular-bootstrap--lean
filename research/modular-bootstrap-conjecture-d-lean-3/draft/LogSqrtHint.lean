import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent

open Filter Asymptotics

theorem logSqrtHint_core (c : ℝ) (hc : 0 < c) :
    Tendsto (fun a : ℝ => c * Real.sqrt a - 6 * Real.log a) atTop atTop := by
  have hlog : Real.log =o[atTop] Real.sqrt := by
    change Real.log =o[atTop] (fun a : ℝ => Real.sqrt a)
    simpa only [Real.sqrt_eq_rpow] using
      (isLittleO_log_rpow_atTop (r := 1 / 2) (by norm_num))
  have hsmall : (fun a : ℝ => 6 * Real.log a) =o[atTop]
      (fun a : ℝ => c * Real.sqrt a) :=
    (hlog.const_mul_left 6).const_mul_right hc.ne'
  exact (IsEquivalent.refl.sub_isLittleO hsmall).symm.tendsto_atTop
    (Real.tendsto_sqrt_atTop.const_mul_atTop hc)

example (T : ℝ) (hT : 0 < T) :
    Tendsto (fun a : ℝ => Real.sqrt (a * T) / 2 - 6 * Real.log (a + T))
      atTop atTop := by
  have hcore := tendsto_atTop_add_const_right atTop (-6 * Real.log 2)
    (logSqrtHint_core (Real.sqrt T / 2) (by positivity))
  refine tendsto_atTop_mono' atTop ?_ hcore
  filter_upwards [eventually_gt_atTop (0 : ℝ), eventually_ge_atTop T] with a ha haT
  have hl : Real.log (a + T) ≤ Real.log 2 + Real.log a := by
    calc
      Real.log (a + T) ≤ Real.log (2 * a) := Real.log_le_log (by linarith) (by linarith)
      _ = Real.log 2 + Real.log a := Real.log_mul (by norm_num) ha.ne'
  rw [Real.sqrt_mul ha.le]
  nlinarith
