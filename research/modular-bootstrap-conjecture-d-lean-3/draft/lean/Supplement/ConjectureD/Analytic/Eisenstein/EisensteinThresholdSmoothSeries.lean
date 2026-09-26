import Supplement.ConjectureD.Analytic.Eisenstein.EisensteinThresholdSmoothNormal
import Mathlib.Analysis.Calculus.SmoothSeries

/-!
# Joint differentiation of the actual threshold Fourier families

Every horizontal frequency weight remains normally summable above a positive
height. The first joint derivatives of both coupled families are therefore
their actual Fréchet derivatives, with the Bessel equation closing the system.
-/

noncomputable section

namespace ConjectureD.Analytic

open Complex Set Filter
open scoped Topology

def eisensteinThresholdSmoothSumF (p : ℕ) (z : ℝ × ℝ) : ℂ :=
  ∑' j : ℤ, eisensteinThresholdSmoothF p j z

def eisensteinThresholdSmoothSumG (p : ℕ) (z : ℝ × ℝ) : ℂ :=
  ∑' j : ℤ, eisensteinThresholdSmoothG p j z

theorem tendstoUniformlyOn_eisensteinThresholdSmoothSumF (p : ℕ) {Y : ℝ} (hY : 0 < Y) :
    TendstoUniformlyOn
      (fun S : Finset ℤ => fun z : ℝ × ℝ => ∑ j ∈ S, eisensteinThresholdSmoothF p j z)
      (eisensteinThresholdSmoothSumF p) atTop {z : ℝ × ℝ | Y ≤ z.2} := by
  obtain ⟨u, hu, h⟩ := eisensteinThresholdSmoothF_normal p hY
  exact tendstoUniformlyOn_tsum hu h

theorem tendstoUniformlyOn_eisensteinThresholdSmoothSumG (p : ℕ) {Y : ℝ} (hY : 0 < Y) :
    TendstoUniformlyOn
      (fun S : Finset ℤ => fun z : ℝ × ℝ => ∑ j ∈ S, eisensteinThresholdSmoothG p j z)
      (eisensteinThresholdSmoothSumG p) atTop {z : ℝ × ℝ | Y ≤ z.2} := by
  obtain ⟨u, hu, h⟩ := eisensteinThresholdSmoothG_normal p hY
  exact tendstoUniformlyOn_tsum hu h

private theorem hasFDerivAt_tsum_coordinate
    {f a b : ℤ → (ℝ × ℝ) → ℂ} {Y : ℝ} {z : ℝ × ℝ}
    (hz : Y < z.2) {u v : ℤ → ℝ} (hu : Summable u) (hv : Summable v)
    (ha : ∀ j w, Y < w.2 → ‖a j w‖ ≤ u j)
    (hb : ∀ j w, Y < w.2 → ‖b j w‖ ≤ v j)
    (hf : ∀ j w, Y < w.2 →
      HasFDerivAt (f j) (thresholdCoordinateDerivative (a j w) (b j w)) w)
    (hf0 : Summable (fun j => f j z)) :
    HasFDerivAt (fun w => ∑' j, f j w)
      (thresholdCoordinateDerivative (∑' j, a j z) (∑' j, b j z)) z := by
  have hs : IsOpen (univ ×ˢ Ioi Y : Set (ℝ × ℝ)) := isOpen_univ.prod isOpen_Ioi
  have hc : IsPreconnected (univ ×ˢ Ioi Y : Set (ℝ × ℝ)) :=
    ((convex_univ : Convex ℝ (univ : Set ℝ)).prod (convex_Ioi Y)).isPreconnected
  have hmem : z ∈ (univ ×ˢ Ioi Y : Set (ℝ × ℝ)) := ⟨mem_univ _, hz⟩
  have h := hasFDerivAt_tsum_of_isPreconnected (hu.add hv) hs hc
    (fun j w hw => hf j w hw.2)
    (fun j w hw => (norm_thresholdCoordinateDerivative_le _ _).trans
      (add_le_add (ha j w hw.2) (hb j w hw.2))) hmem hf0 hmem
  have hsa := hu.of_norm_bounded (fun j => ha j z hz)
  have hsb := hv.of_norm_bounded (fun j => hb j z hz)
  convert h using 1
  exact (tsum_thresholdCoordinateDerivative hsa hsb).symm

/-- Joint Fréchet derivative of every actual horizontal derivative series. -/
theorem eisensteinThresholdSmoothSumF_hasFDerivAt (p : ℕ) {z : ℝ × ℝ}
    (hz : 0 < z.2) :
    HasFDerivAt (eisensteinThresholdSmoothSumF p)
      (thresholdCoordinateDerivative (eisensteinThresholdSmoothSumF (p + 1) z)
        (eisensteinThresholdSmoothSumG p z)) z := by
  have hY : 0 < z.2 / 2 := half_pos hz
  obtain ⟨u, hu, hFu⟩ := eisensteinThresholdSmoothF_normal (p + 1) hY
  obtain ⟨v, hv, hGv⟩ := eisensteinThresholdSmoothG_normal p hY
  exact hasFDerivAt_tsum_coordinate (by linarith) hu hv
    (fun j w hw => hFu j w hw.le) (fun j w hw => hGv j w hw.le)
    (fun j w hw => eisensteinThresholdSmoothF_hasFDerivAt p j (hY.trans hw))
    (summable_eisensteinThresholdSmoothF p hz)

/-- The Bessel ODE closes the joint derivative of the height-derivative family. -/
theorem eisensteinThresholdSmoothSumG_hasFDerivAt (p : ℕ) {z : ℝ × ℝ}
    (hz : 0 < z.2) :
    HasFDerivAt (eisensteinThresholdSmoothSumG p)
      (thresholdCoordinateDerivative (eisensteinThresholdSmoothSumG (p + 1) z)
        (-eisensteinThresholdSmoothSumF (p + 2) z -
          (1 / (4 * (z.2 : ℂ) ^ 2)) * eisensteinThresholdSmoothSumF p z)) z := by
  have hY : 0 < z.2 / 2 := half_pos hz
  obtain ⟨u, hu, hGu⟩ := eisensteinThresholdSmoothG_normal (p + 1) hY
  obtain ⟨v, hv, hFv⟩ := eisensteinThresholdSmoothF_normal (p + 2) hY
  obtain ⟨w, hw, hFw⟩ := eisensteinThresholdSmoothF_normal p hY
  have hb (j : ℤ) (t : ℝ × ℝ) (ht : z.2 / 2 < t.2) :
      ‖-eisensteinThresholdSmoothF (p + 2) j t -
        (1 / (4 * (t.2 : ℂ) ^ 2)) * eisensteinThresholdSmoothF p j t‖ ≤
          v j + (1 / (4 * (z.2 / 2) ^ 2)) * w j := by
    have ht0 : 0 < t.2 := hY.trans ht
    have hratio : ‖(1 : ℂ) / (4 * (t.2 : ℂ) ^ 2)‖ ≤
        (1 : ℝ) / (4 * (z.2 / 2) ^ 2) := by
      simp only [norm_div, norm_one, norm_mul, norm_ofNat, norm_pow, Complex.norm_real,
        Real.norm_of_nonneg ht0.le]
      gcongr
    apply (norm_sub_le _ _).trans
    rw [norm_neg, norm_mul]
    exact add_le_add (hFv j t ht.le)
      (mul_le_mul hratio (hFw j t ht.le) (norm_nonneg _) (by positivity))
  have h := hasFDerivAt_tsum_coordinate (by linarith) hu
    (hv.add (hw.mul_left (1 / (4 * (z.2 / 2) ^ 2))))
    (fun j t ht => hGu j t ht.le) hb
    (fun j t ht => eisensteinThresholdSmoothG_hasFDerivAt p j (hY.trans ht))
    (summable_eisensteinThresholdSmoothG p hz)
  convert h using 1
  congr 1
  rw [Summable.tsum_sub ((summable_eisensteinThresholdSmoothF (p + 2) hz).neg)
    ((summable_eisensteinThresholdSmoothF p hz).mul_left _), tsum_neg, tsum_mul_left]
  rfl

end ConjectureD.Analytic
