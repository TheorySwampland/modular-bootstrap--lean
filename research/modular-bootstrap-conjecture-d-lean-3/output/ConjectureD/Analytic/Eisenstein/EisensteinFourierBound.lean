import ConjectureD.Analytic.Foundation.LatticeTheta

/-!
# A uniform horizontal lattice majorant

At a fixed positive height, every horizontal point in the closed unit interval
shares a coercive quadratic majorant. Its Gaussian sum is convergent and its
nonzero rows have a common positive gap.
-/

noncomputable section

namespace ConjectureD.Analytic

open Filter Set Asymptotics
open scoped Real Topology

/-- A coercivity constant uniform over the closed horizontal unit interval. -/
def horizontalLatticeConstant (y : ℝ) (hy : 0 < y) : ℝ :=
  (EisensteinSeries.r (⟨⟨1, y⟩, hy⟩ : UpperHalfPlane)) ^ 2 / y / 2

theorem horizontalLatticeConstant_pos (y : ℝ) (hy : 0 < y) :
    0 < horizontalLatticeConstant y hy := by
  exact div_pos (div_pos (sq_pos_of_pos (EisensteinSeries.r_pos _)) hy) (by norm_num)

/-- A quadratic form independent of the horizontal coordinate. -/
def horizontalLatticeEnergy (y : ℝ) (hy : 0 < y) (v : Fin 2 → ℤ) : ℝ :=
  horizontalLatticeConstant y hy * ((v 0 : ℝ) ^ 2 + (v 1 : ℝ) ^ 2)

@[simp] theorem horizontalLatticeEnergy_zero (y : ℝ) (hy : 0 < y) :
    horizontalLatticeEnergy y hy 0 = 0 := by simp [horizontalLatticeEnergy]

theorem horizontalLatticeEnergy_nonneg (y : ℝ) (hy : 0 < y) (v : Fin 2 → ℤ) :
    0 ≤ horizontalLatticeEnergy y hy v := by
  exact mul_nonneg (horizontalLatticeConstant_pos y hy).le
    (add_nonneg (sq_nonneg _) (sq_nonneg _))

/-- Every nonzero integer row has at least one coordinate of absolute value one. -/
theorem one_le_lattice_coordinate_sq {v : Fin 2 → ℤ} (hv : v ≠ 0) :
    1 ≤ (v 0 : ℝ) ^ 2 + (v 1 : ℝ) ^ 2 := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
  have hi' : v i ≠ 0 := hi
  have habs : (1 : ℝ) ≤ |(v i : ℝ)| := by exact_mod_cast Int.one_le_abs hi'
  have hs : (1 : ℝ) ≤ (v i : ℝ) ^ 2 := by
    nlinarith [sq_abs (v i : ℝ)]
  fin_cases i
  · change 1 ≤ (v 0 : ℝ) ^ 2 at hs
    nlinarith [sq_nonneg (v 1 : ℝ)]
  · change 1 ≤ (v 1 : ℝ) ^ 2 at hs
    nlinarith [sq_nonneg (v 0 : ℝ)]

theorem horizontalLatticeEnergy_gap (y : ℝ) (hy : 0 < y)
    {v : Fin 2 → ℤ} (hv : v ≠ 0) :
    horizontalLatticeConstant y hy ≤ horizontalLatticeEnergy y hy v := by
  exact le_mul_of_one_le_right (horizontalLatticeConstant_pos y hy).le
    (one_le_lattice_coordinate_sq hv)

/-- A concrete common lower bound for every horizontal lattice quadratic form. -/
theorem horizontalLatticeEnergy_le (y : ℝ) (hy : 0 < y) {x : ℝ}
    (hx : x ∈ Icc (0 : ℝ) 1) (v : Fin 2 → ℤ) :
    horizontalLatticeEnergy y hy v ≤
      latticeEnergy (⟨⟨x, y⟩, hy⟩ : UpperHalfPlane) v := by
  let z : UpperHalfPlane := ⟨⟨x, y⟩, hy⟩
  have hz : z ∈ UpperHalfPlane.verticalStrip 1 y := by
    exact ⟨by simpa only [z, UpperHalfPlane.re, abs_of_nonneg hx.1] using hx.2, le_rfl⟩
  have hr := EisensteinSeries.r_lower_bound_on_verticalStrip z hy hz
  have hrpos := EisensteinSeries.r_pos (⟨⟨1, y⟩, hy⟩ : UpperHalfPlane)
  refine le_trans ?_ (latticeEnergy_coordinate_lower z v)
  exact mul_le_mul_of_nonneg_right
    (div_le_div_of_nonneg_right
      (div_le_div_of_nonneg_right (pow_le_pow_left₀ hrpos.le hr 2) hy.le) (by norm_num))
    (add_nonneg (sq_nonneg _) (sq_nonneg _))

/-- Uniform coercivity stated without the named majorant. -/
theorem exists_horizontal_latticeEnergy_coordinate_lower (y : ℝ) (hy : 0 < y) :
    ∃ c : ℝ, 0 < c ∧ ∀ x ∈ Icc (0 : ℝ) 1, ∀ v : Fin 2 → ℤ,
      c * ((v 0 : ℝ) ^ 2 + (v 1 : ℝ) ^ 2) ≤
        latticeEnergy (⟨⟨x, y⟩, hy⟩ : UpperHalfPlane) v := by
  exact ⟨horizontalLatticeConstant y hy, horizontalLatticeConstant_pos y hy,
    fun _ hx v => horizontalLatticeEnergy_le y hy hx v⟩

/-- A positive-time Gaussian bound uniform over the horizontal interval. -/
theorem latticeThetaTerm_le_horizontalLatticeGaussian (y : ℝ) (hy : 0 < y) {x : ℝ}
    (hx : x ∈ Icc (0 : ℝ) 1) {t : ℝ} (ht : 0 ≤ t) (v : Fin 2 → ℤ) :
    latticeThetaTerm (⟨⟨x, y⟩, hy⟩ : UpperHalfPlane) t v ≤
      Real.exp (-Real.pi * horizontalLatticeEnergy y hy v * t) := by
  apply Real.exp_le_exp.mpr
  have h := mul_le_mul_of_nonneg_left (horizontalLatticeEnergy_le y hy hx v)
    (mul_nonneg Real.pi_pos.le ht)
  nlinarith

/-- The standard product of two one-dimensional Gaussian sums. -/
theorem summable_coordinate_gaussian {a : ℝ} (ha : 0 < a) :
    Summable (fun v : Fin 2 → ℤ =>
      Real.exp (-Real.pi * a * ((v 0 : ℝ) ^ 2 + (v 1 : ℝ) ^ 2))) := by
  have hs := summable_gaussian_int ha
  have hprod := hs.mul_of_nonneg hs (fun _ => (Real.exp_pos _).le)
    (fun _ => (Real.exp_pos _).le)
  have h := hprod.comp_injective (finTwoArrowEquiv ℤ).injective
  simpa [Real.exp_add, mul_add, Function.comp_def, finTwoArrowEquiv, piFinTwoEquiv] using h

/-- Gaussian summability of the horizontal majorant at any positive time. -/
theorem summable_horizontalLatticeGaussian (y : ℝ) (hy : 0 < y)
    {t : ℝ} (ht : 0 < t) :
    Summable (fun v : Fin 2 → ℤ =>
      Real.exp (-Real.pi * horizontalLatticeEnergy y hy v * t)) := by
  convert summable_coordinate_gaussian (mul_pos (horizontalLatticeConstant_pos y hy) ht)
    using 1
  ext v
  congr 1
  unfold horizontalLatticeEnergy
  ring

/-- The horizontal majorant has a summable tail after removing its zero row. -/
theorem summable_horizontalLatticeGaussian_nonzero (y : ℝ) (hy : 0 < y) :
    Summable (fun v : {v : Fin 2 → ℤ // v ≠ 0} =>
      Real.exp (-Real.pi * horizontalLatticeEnergy y hy v)) := by
  simpa only [mul_one, Function.comp_def] using
    (summable_horizontalLatticeGaussian y hy zero_lt_one).subtype (fun v => v ≠ 0)

/-- Uniform exponential tail bound for each nonzero horizontal lattice row. -/
theorem latticeThetaTerm_le_horizontal_gap_factor (y : ℝ) (hy : 0 < y) {x : ℝ}
    (hx : x ∈ Icc (0 : ℝ) 1) {t : ℝ} (ht : 2 ≤ t)
    {v : Fin 2 → ℤ} (hv : v ≠ 0) :
    latticeThetaTerm (⟨⟨x, y⟩, hy⟩ : UpperHalfPlane) t v ≤
      Real.exp (-Real.pi * horizontalLatticeConstant y hy * t / 2) *
        Real.exp (-Real.pi * horizontalLatticeEnergy y hy v) := by
  exact (latticeThetaTerm_le_horizontalLatticeGaussian y hy hx (by linarith) v).trans
    (exp_neg_mul_le_gap_factor (horizontalLatticeConstant_pos y hy).le
      (horizontalLatticeEnergy_gap y hy hv) ht)

/-- The actual theta tail is uniformly dominated by the common Gaussian tail. -/
theorem latticeTheta_sub_one_le_horizontalLatticeGaussian (y : ℝ) (hy : 0 < y)
    {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) {t : ℝ} (ht : 0 < t) :
    latticeTheta (⟨⟨x, y⟩, hy⟩ : UpperHalfPlane) t - 1 ≤
      ∑' v : {v : Fin 2 → ℤ // v ≠ 0},
        Real.exp (-Real.pi * horizontalLatticeEnergy y hy v * t) := by
  let z : UpperHalfPlane := ⟨⟨x, y⟩, hy⟩
  have heq (v : Fin 2 → ℤ) :
      latticeThetaTerm z t v = Real.exp (-Real.pi * latticeEnergy z v * t) := by
    unfold latticeThetaTerm
    congr 1
    ring
  have hs : Summable (fun v : Fin 2 → ℤ =>
      Real.exp (-Real.pi * latticeEnergy z v * t)) :=
    (summable_latticeThetaTerm z ht).congr heq
  change (∑' v, latticeThetaTerm z t v) - 1 ≤ _
  simp_rw [heq]
  rw [gaussian_tsum_sub_one 0 (latticeEnergy_zero z) hs]
  apply Summable.tsum_le_tsum _ (hs.subtype (fun v => v ≠ 0))
    ((summable_horizontalLatticeGaussian y hy ht).subtype (fun v => v ≠ 0))
  intro v
  change Real.exp (-Real.pi * latticeEnergy z v * t) ≤ _
  rw [← heq]
  exact latticeThetaTerm_le_horizontalLatticeGaussian y hy hx ht.le v

/-- A common exponentially decaying bound for the full horizontal theta tail. -/
theorem latticeTheta_sub_one_le_horizontal_gap_factor (y : ℝ) (hy : 0 < y)
    {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) {t : ℝ} (ht : 2 ≤ t) :
    latticeTheta (⟨⟨x, y⟩, hy⟩ : UpperHalfPlane) t - 1 ≤
      Real.exp (-Real.pi * horizontalLatticeConstant y hy * t / 2) *
        ∑' v : {v : Fin 2 → ℤ // v ≠ 0},
          Real.exp (-Real.pi * horizontalLatticeEnergy y hy v) := by
  exact (latticeTheta_sub_one_le_horizontalLatticeGaussian y hy hx (by linarith)).trans
    (tsum_gaussian_le_gap_factor (horizontalLatticeConstant_pos y hy).le
      (fun v => horizontalLatticeEnergy_gap y hy v.property)
      (summable_horizontalLatticeGaussian_nonzero y hy) ht)

/-- The same majorant gives every polynomial rate of decay for the nonzero tail. -/
theorem isBigO_horizontalLatticeGaussian_tail_rpow (y : ℝ) (hy : 0 < y) (r : ℝ) :
    (fun t => ∑' v : {v : Fin 2 → ℤ // v ≠ 0},
      Real.exp (-Real.pi * horizontalLatticeEnergy y hy v * t)) =O[atTop]
        (fun t => t ^ r) := by
  exact isBigO_gaussian_tail_rpow (horizontalLatticeConstant_pos y hy)
    (fun v => horizontalLatticeEnergy_gap y hy v.property)
    (summable_horizontalLatticeGaussian_nonzero y hy) r

end ConjectureD.Analytic
