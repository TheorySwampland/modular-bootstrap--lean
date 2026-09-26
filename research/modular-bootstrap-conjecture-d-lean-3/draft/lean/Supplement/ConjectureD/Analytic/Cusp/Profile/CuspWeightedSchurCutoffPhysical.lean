import Supplement.ConjectureD.Analytic.Cusp.Profile.CuspWeightedSchurCutoff
import ConjectureD.Analytic.Cusp.Profile.CuspWeightedSchurGradientPhysical
import ConjectureD.Analytic.Cusp.Schur.CuspSchurNearThreshold
import ConjectureD.Analytic.Modular.Geometry.ModularCutoffCoordinate

noncomputable section
namespace ConjectureD.Analytic.CuspSchurWeighted
open ModularGradient ModularGradient.InteriorCutoff CuspSchurLocal Set
open scoped ContDiff

theorem continuedCutoffSchur_eq_physical {α : ℝ} (hα : 0 < α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    {L : ℝ} (hL : 0 ≤ L) (hH : tsupport χ ⊆ {z : ℂ | z.im ≤ Real.exp L})
    {κ : ℂ} (hκ : 0 < κ.re) (hp : κ ≠ (1 / 2 : ℂ)) (f : ModularHilbert) :
    continuedCutoffSchur α hα.le χ hχ hc L κ f = valueMultiplier χ hχ hc
      (CuspSchur.actualSchurResolvent (parameter κ) (cuspWeightedInput α hα.le f)) := by
  rw [continuedCutoffSchur, continuedLocalSchur_eq_physical hα hL hL le_rfl hκ hp]
  simp only [ContinuousLinearMap.comp_apply]
  exact valueMultiplier_lowCut χ hχ hc (Real.exp L) hH _

theorem continuedCutoffLaplacian_eq_commutatorValue {α : ℝ} (hα : 0 < α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    {L : ℝ} (hL : 0 ≤ L) (hH : tsupport χ ⊆ {z : ℂ | z.im ≤ Real.exp L})
    {κ : ℂ} (hκ : 0 < κ.re) (hp : κ ≠ (1 / 2 : ℂ)) (f : ModularHilbert)
    (hu : CuspSchur.actualSchurResolvent (parameter κ)
      (cuspWeightedInput α hα.le f) ∈ laplacian.domain)
    (hAu : laplacian ⟨CuspSchur.actualSchurResolvent (parameter κ)
        (cuspWeightedInput α hα.le f), hu⟩ -
      parameter κ • CuspSchur.actualSchurResolvent (parameter κ)
        (cuspWeightedInput α hα.le f) = cuspWeightedInput α hα.le f) :
    continuedCutoffLaplacian α hα.le χ hχ hc L κ f = commutatorValue χ hχ hc
      ⟨CuspSchur.actualSchurResolvent (parameter κ) (cuspWeightedInput α hα.le f), hu⟩ := by
  let u : laplacian.domain :=
    ⟨CuspSchur.actualSchurResolvent (parameter κ) (cuspWeightedInput α hα.le f), hu⟩
  have hform : operatorForm u =
      CuspSchur.actualSchurSolution (parameter κ) (cuspWeightedInput α hα.le f) := by
    apply formEmbedding_injective
    rfl
  have hA : laplacian u = cuspWeightedInput α hα.le f + parameter κ • (u : ModularHilbert) :=
    sub_eq_iff_eq_add.mp hAu
  have hx := continuedLocalSchurGradientX_apply_eq_physical hα.le L L hκ hp f
  have hy := continuedLocalSchurGradientY_apply_eq_physical hα hL hL le_rfl hκ hp f
  simp only [continuedCutoffLaplacian, add_apply, sub_apply, smul_apply,
    ContinuousLinearMap.comp_apply]
  rw [continuedCutoffSchur_eq_physical hα χ hχ hc hL hH hκ hp f,
    continuedLocalSchur_eq_physical hα hL hL le_rfl hκ hp]
  simp only [ContinuousLinearMap.comp_apply,
    secondMultiplier_lowCut χ hχ hc 1 (Real.exp L) hH,
    secondMultiplier_lowCut χ hχ hc Complex.I (Real.exp L) hH]
  rw [hx, hy, derivativeMultiplier_lowCut χ hχ hc 1 (Real.exp L) hH,
    derivativeMultiplier_lowCut χ hχ hc Complex.I (Real.exp L) hH]
  change _ = commutatorValue χ hχ hc u
  rw [commutatorValue, hA, map_add, map_smul, hform]
  abel

/-- One physical neighborhood works for every weighted Hilbert source. -/
theorem exists_radius_continuedCutoff_graph_physical {α : ℝ} (hα : 0 < α)
    (χ : ℂ → ℝ) (hχ : ContDiff ℝ ∞ χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ modularInterior) {L : ℝ} (hL : 0 ≤ L)
    (hH : tsupport χ ⊆ {z : ℂ | z.im ≤ Real.exp L}) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ κ : ℂ, ‖κ‖ < ε → 0 < κ.re → ∀ f : ModularHilbert,
      (continuedCutoffSchur α hα.le χ hχ hc L κ f,
       continuedCutoffLaplacian α hα.le χ hχ hc L κ f) ∈ laplacian.graph := by
  obtain ⟨ε, hε, hphysical⟩ := CuspSchur.exists_radius_actualSchur_inverse_physical
  refine ⟨min ε (1 / 2), lt_min hε (by norm_num), ?_⟩
  intro κ hnorm hκ f
  have hp : κ ≠ (1 / 2 : ℂ) := by
    have hn := hnorm.trans_le (min_le_right ε (1 / 2))
    intro he
    subst κ
    norm_num at hn
  obtain ⟨hu, hAu⟩ :=
    (hphysical κ (hnorm.trans_le (min_le_left _ _)) hκ).1 (cuspWeightedInput α hα.le f)
  let u : laplacian.domain :=
    ⟨CuspSchur.actualSchurResolvent (parameter κ) (cuspWeightedInput α hα.le f), hu⟩
  have hv := continuedCutoffSchur_eq_physical hα χ hχ hc hL hH hκ hp f
  have hA := continuedCutoffLaplacian_eq_commutatorValue hα χ hχ hc hL hH hκ hp f hu hAu
  rw [hv, hA]
  change (valueMultiplier χ hχ hc u, commutatorValue χ hχ hc u) ∈ laplacian.graph
  rw [← operatorCutoff_value χ hχ hc hs u]
  have hop : laplacian (operatorCutoff χ hχ hc hs u) = commutatorValue χ hχ hc u :=
    laplacian_formMultiplier χ hχ hc hs u
  rw [← hop]
  exact laplacian.mem_graph _

end ConjectureD.Analytic.CuspSchurWeighted
