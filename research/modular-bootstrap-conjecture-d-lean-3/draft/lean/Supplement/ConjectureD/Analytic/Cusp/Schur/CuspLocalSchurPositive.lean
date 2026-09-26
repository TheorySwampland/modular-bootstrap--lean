import ConjectureD.Analytic.Cusp.Schur.CuspSchurProjectedIdentification
import ConjectureD.Analytic.Cusp.Schur.CuspLocalSchurContinuation
import ConjectureD.Analytic.Modular.ModularProjectedInversePositive
import Supplement.ConjectureD.Analytic.Modular.ModularLowCutPositive

noncomputable section
namespace ConjectureD.Analytic.CuspSchurLocal
open ModularGradient ModularProjected Filter
open scoped Topology

/-- The finite-height local response with its literal constant-channel correction. -/
def correctedLocalSchur (T : ℝ) (κ : ℂ) : ModularHilbert →L[ℂ] ModularHilbert :=
  continuedLocalSchur T T κ + (parameter κ)⁻¹ •
    ((modularLowCut (Real.exp T)).comp
      (modularConstantProjection.comp (modularLowCut (Real.exp T))))

/-- The threshold coefficient is exactly four. -/
theorem correctedLocalSchur_zero (T : ℝ) :
    correctedLocalSchur T 0 = continuedLocalSchur T T 0 + (4 : ℂ) •
      ((modularLowCut (Real.exp T)).comp
        (modularConstantProjection.comp (modularLowCut (Real.exp T)))) := by
  norm_num [correctedLocalSchur, parameter]

/-- In the physical region where the two actual inverses agree, the correction
is precisely the compression of the projected inverse. -/
theorem correctedLocalSchur_eq_projected_compression {T : ℝ} (hT : 0 ≤ T)
    {κ : ℂ} (hκ : 0 < κ.re)
    (heq : fullResolvent (parameter κ) = CuspSchur.actualSchurResolvent (parameter κ)) :
    correctedLocalSchur T κ =
      ((modularLowCut (Real.exp T)).comp
        (projectedWeakResolvent.comp (Ring.inverse (projectedPencil (parameter κ))))).comp
          (modularLowCut (Real.exp T)) := by
  unfold correctedLocalSchur
  rw [continuedLocalSchur_eq_physical hT hT hκ, ← heq]
  apply ContinuousLinearMap.ext
  intro f
  change modularLowCut (Real.exp T) (fullResolvent (parameter κ)
      (modularLowCut (Real.exp T) f)) + (parameter κ)⁻¹ •
        modularLowCut (Real.exp T)
          (modularConstantProjection (modularLowCut (Real.exp T) f)) = _
  rw [fullResolvent_apply, map_sub, map_smul]
  exact sub_add_cancel _ _

/-- The corrected family still has a genuine operator-norm limit at threshold. -/
theorem correctedLocalSchur_continuousAt_zero (T : ℝ) :
    ContinuousAt (correctedLocalSchur T) 0 := by
  have hp := (parameter_analyticAt 0).continuousAt
  have hpinv := hp.inv₀ (by norm_num [parameter] : parameter 0 ≠ 0)
  exact (continuedLocalSchur_analyticAt_zero T T).continuousAt.add
    (hpinv.smul continuousAt_const)

/-- Along small positive real parameters the corrected finite-height response
is positive, by the actual projected inverse and its actual low-cut compression. -/
theorem correctedLocalSchur_eventually_isPositive {T : ℝ} (hT : 0 ≤ T) :
    ∀ᶠ κ : ℝ in 𝓝[>] 0, (correctedLocalSchur T (κ : ℂ)).IsPositive := by
  have hcast : Tendsto (fun κ : ℝ => (κ : ℂ)) (𝓝[>] (0 : ℝ)) (𝓝 (0 : ℂ)) := by
    simpa only [Complex.ofReal_zero] using
      (Complex.continuous_ofReal.continuousAt (x := (0 : ℝ))).tendsto.mono_left
        nhdsWithin_le_nhds
  have heq := hcast.eventually fullResolvent_eventually_eq_actualSchur_near_zero
  have hsmall : ∀ᶠ κ : ℝ in 𝓝[>] 0, κ < 1 / 2 := by
    have hs : ∀ᶠ κ : ℝ in 𝓝 0, κ < 1 / 2 :=
      isOpen_Iio.mem_nhds (by norm_num : (0 : ℝ) ∈ Set.Iio (1 / 2))
    exact hs.filter_mono nhdsWithin_le_nhds
  filter_upwards [heq, hsmall, self_mem_nhdsWithin] with κ heq hsmall hpos
  have hpos' : 0 < κ := hpos
  have hκ : 0 < (κ : ℂ).re := hpos'
  have hhalf : (κ : ℂ) ≠ 1 / 2 := by
    intro h
    have hr := congrArg Complex.re h
    norm_num at hr
    linarith
  rw [correctedLocalSchur_eq_projected_compression hT hκ (heq hκ hhalf)]
  have hpar : parameter (κ : ℂ) = ((1 / 4 - κ ^ 2 : ℝ) : ℂ) := by
    push_cast
    rfl
  apply modularLowCut_comp_isPositive
  rw [hpar]
  exact projectedInverse_isPositive_real (by nlinarith [sq_pos_of_pos hpos'])

/-- The actual continued local response, with the actual constant projection
correction, is positive at the threshold. -/
theorem correctedLocalSchur_isPositive_zero {T : ℝ} (hT : 0 ≤ T) :
    (correctedLocalSchur T 0).IsPositive := by
  have hcast : Tendsto (fun κ : ℝ => (κ : ℂ)) (𝓝[>] (0 : ℝ)) (𝓝 (0 : ℂ)) := by
    simpa only [Complex.ofReal_zero] using
      (Complex.continuous_ofReal.continuousAt (x := (0 : ℝ))).tendsto.mono_left
        nhdsWithin_le_nhds
  exact modular_isPositive_of_tendsto (correctedLocalSchur_eventually_isPositive hT)
    ((correctedLocalSchur_continuousAt_zero T).tendsto.comp hcast)

/-- Literal finite-height threshold positivity, with no kernel or Gram identity
among its premises. -/
theorem continuedLocalSchur_threshold_constant_correction_isPositive {T : ℝ}
    (hT : 0 ≤ T) :
    (continuedLocalSchur T T 0 + (4 : ℂ) •
      ((modularLowCut (Real.exp T)).comp
        (modularConstantProjection.comp (modularLowCut (Real.exp T))))).IsPositive := by
  rw [← correctedLocalSchur_zero T]
  exact correctedLocalSchur_isPositive_zero hT

end ConjectureD.Analytic.CuspSchurLocal
