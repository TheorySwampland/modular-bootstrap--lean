import ConjectureD.Construction.ThermalEnvelope

open Filter
open scoped Topology

namespace ThermalTailLimitProbe

theorem tendsto_exp_mul (t C : ℝ) (ht : 0 < t) :
    Tendsto (fun R : ℝ => Real.exp (-(t / 2) * R) * C) atTop (𝓝 0) := by
  have harg : Tendsto (fun R : ℝ => -(t / 2) * R) atTop atBot :=
    tendsto_id.const_mul_atTop_of_neg (by linarith)
  simpa using (Real.tendsto_exp_atBot.comp harg).mul_const C

theorem tendsto_of_bound (f : ℝ → ℝ) (t C : ℝ) (ht : 0 < t)
    (hnonneg : ∀ R, 0 ≤ f R)
    (hbound : ∀ R, f R ≤ Real.exp (-(t / 2) * R) * C) :
    Tendsto f atTop (𝓝 0) := by
  exact squeeze_zero hnonneg hbound (tendsto_exp_mul t C ht)

theorem tendsto_nat_of_bound (f : ℝ → ℝ) (t C : ℝ) (ht : 0 < t)
    (hnonneg : ∀ R, 0 ≤ f R)
    (hbound : ∀ R, f R ≤ Real.exp (-(t / 2) * R) * C) :
    Tendsto (fun n : ℕ => f n) atTop (𝓝 0) := by
  exact (tendsto_of_bound f t C ht hnonneg hbound).comp tendsto_natCast_atTop_atTop

theorem tendsto_shift_nat_of_bound (f : ℝ → ℝ) (T t C : ℝ) (ht : 0 < t)
    (hnonneg : ∀ R, 0 ≤ f R)
    (hbound : ∀ R, f R ≤ Real.exp (-(t / 2) * R) * C) :
    Tendsto (fun n : ℕ => f (T + n)) atTop (𝓝 0) := by
  exact (tendsto_of_bound f t C ht hnonneg hbound).comp
    (tendsto_atTop_add_const_left atTop T tendsto_natCast_atTop_atTop)

end ThermalTailLimitProbe
