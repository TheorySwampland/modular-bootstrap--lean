import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.Average
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Group.Indicator
import Mathlib.Algebra.Star.BigOperators
import Mathlib.Tactic.Ring

noncomputable section
namespace ConjectureD.Analytic.KernelLocalizedQuadraticScratch

open Set MeasureTheory

variable {X : Type*} [MeasurableSpace X] {n : ℕ}

/-- The literal normalized indicator used to localize one point. -/
def normalizedIndicator (μ : Measure X) (S : Set X) (x : X) : ℂ :=
  S.indicator (fun _ => (((μ.real S)⁻¹ : ℝ) : ℂ)) x

/-- The actual finite complex test function built from normalized indicators. -/
def localizedTest (μ : Measure X) (S : Fin n → Set X) (c : Fin n → ℂ) (x : X) : ℂ :=
  ∑ i, c i * normalizedIndicator μ (S i) x

theorem localizedTest_eq_sum_indicator (μ : Measure X) (S : Fin n → Set X)
    (c : Fin n → ℂ) (x : X) :
    localizedTest μ S c x =
      ∑ i, (S i).indicator (fun _ => c i * (((μ.real (S i))⁻¹ : ℝ) : ℂ)) x := by
  apply Finset.sum_congr rfl
  intro i _
  by_cases hx : x ∈ S i <;> simp [normalizedIndicator, hx]

theorem measurable_localizedTest (μ : Measure X) {S : Fin n → Set X}
    (hS : ∀ i, MeasurableSet (S i)) (c : Fin n → ℂ) :
    Measurable (localizedTest μ S c) := by
  exact Finset.measurable_fun_sum Finset.univ fun i _ =>
    measurable_const.mul (measurable_const.indicator (hS i))

theorem norm_localizedTest_le (μ : Measure X) (S : Fin n → Set X)
    (c : Fin n → ℂ) (x : X) :
    ‖localizedTest μ S c x‖ ≤
      ∑ i, ‖c i * (((μ.real (S i))⁻¹ : ℝ) : ℂ)‖ := by
  rw [localizedTest_eq_sum_indicator]
  exact (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ =>
    norm_indicator_le_norm_self _ _)

theorem bounded_localizedTest (μ : Measure X) (S : Fin n → Set X)
    (c : Fin n → ℂ) : ∃ B : ℝ, 0 ≤ B ∧ ∀ x, ‖localizedTest μ S c x‖ ≤ B :=
  ⟨_, Finset.sum_nonneg fun _ _ => norm_nonneg _, norm_localizedTest_le μ S c⟩

omit [MeasurableSpace X] in
private theorem indicator_quadratic_expansion (S : Fin n → Set X) (a : Fin n → ℂ)
    (K : X → X → ℂ) (p : X × X) :
    star (∑ i, (S i).indicator (fun _ => a i) p.1) * K p.1 p.2 *
        (∑ j, (S j).indicator (fun _ => a j) p.2) =
      ∑ i, ∑ j, (S i ×ˢ S j).indicator
        (fun q : X × X => star (a i) * K q.1 q.2 * a j) p := by
  simp only [star_sum, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  by_cases hi : p.1 ∈ S i <;> by_cases hj : p.2 ∈ S j <;> simp [hi, hj]

variable [TopologicalSpace X] [BorelSpace X] [SecondCountableTopology X]
variable (μ : Measure X) [IsFiniteMeasure μ]
variable {K : X → X → ℂ} {M : ℝ}

theorem integrable_kernel (hK : Continuous (Function.uncurry K))
    (hbound : ∀ x y, ‖K x y‖ ≤ M) :
    Integrable (Function.uncurry K) (μ.prod μ) :=
  Integrable.of_bound hK.aestronglyMeasurable M
    (Filter.Eventually.of_forall fun p => hbound p.1 p.2)

private theorem integrable_indicator_pair {S : Fin n → Set X}
    (hS : ∀ i, MeasurableSet (S i)) (a : Fin n → ℂ)
    (hK : Continuous (Function.uncurry K)) (hbound : ∀ x y, ‖K x y‖ ≤ M)
    (i j : Fin n) :
    Integrable ((S i ×ˢ S j).indicator
      (fun p : X × X => star (a i) * K p.1 p.2 * a j)) (μ.prod μ) :=
  (((integrable_kernel μ hK hbound).const_mul (star (a i))).mul_const (a j)).indicator
    ((hS i).prod (hS j))

/-- The actual product integrand is integrable, so Fubini applies to the double integral. -/
theorem integrable_localizedTest_quadratic {S : Fin n → Set X}
    (hS : ∀ i, MeasurableSet (S i)) (c : Fin n → ℂ)
    (hK : Continuous (Function.uncurry K)) (hbound : ∀ x y, ‖K x y‖ ≤ M) :
    Integrable (fun p : X × X => star (localizedTest μ S c p.1) * K p.1 p.2 *
      localizedTest μ S c p.2) (μ.prod μ) := by
  simp_rw [localizedTest_eq_sum_indicator, indicator_quadratic_expansion]
  apply integrable_finsetSum Finset.univ
  intro i _
  exact integrable_finsetSum Finset.univ fun j _ =>
    integrable_indicator_pair μ hS
      (fun k => c k * (((μ.real (S k))⁻¹ : ℝ) : ℂ)) hK hbound i j

/-- The outer integral of the genuine inner integral is itself integrable. -/
theorem integrable_localizedTest_quadratic_outer {S : Fin n → Set X}
    (hS : ∀ i, MeasurableSet (S i)) (c : Fin n → ℂ)
    (hK : Continuous (Function.uncurry K)) (hbound : ∀ x y, ‖K x y‖ ≤ M) :
    Integrable (fun x => ∫ y, star (localizedTest μ S c x) * K x y *
      localizedTest μ S c y ∂μ) μ :=
  (integrable_localizedTest_quadratic μ hS c hK hbound).integral_prod_left

/-- The localized quadratic integral is exactly the finite matrix quadratic
form of the actual normalized rectangle averages. -/
theorem localizedTest_quadratic_eq_sum_setAverage {S : Fin n → Set X}
    (hS : ∀ i, MeasurableSet (S i)) (c : Fin n → ℂ)
    (hK : Continuous (Function.uncurry K)) (hbound : ∀ x y, ‖K x y‖ ≤ M) :
    (∫ x, ∫ y, star (localizedTest μ S c x) * K x y * localizedTest μ S c y ∂μ ∂μ) =
      ∑ i, ∑ j, star (c i) *
        (⨍ p in S i ×ˢ S j, K p.1 p.2 ∂μ.prod μ) * c j := by
  rw [← integral_prod _ (integrable_localizedTest_quadratic μ hS c hK hbound)]
  simp_rw [localizedTest_eq_sum_indicator, indicator_quadratic_expansion]
  rw [integral_finsetSum Finset.univ (fun i _ =>
    integrable_finsetSum Finset.univ (fun j _ =>
      integrable_indicator_pair μ hS
        (fun k => c k * (((μ.real (S k))⁻¹ : ℝ) : ℂ)) hK hbound i j))]
  apply Finset.sum_congr rfl
  intro i _
  rw [integral_finsetSum Finset.univ (fun j _ =>
    integrable_indicator_pair μ hS
      (fun k => c k * (((μ.real (S k))⁻¹ : ℝ) : ℂ)) hK hbound i j)]
  apply Finset.sum_congr rfl
  intro j _
  rw [integral_indicator ((hS i).prod (hS j)), integral_mul_const, integral_const_mul,
    setAverage_eq, measureReal_prod_prod]
  simp only [star_mul, Complex.star_def, Complex.conj_ofReal, Complex.real_smul,
    mul_inv_rev, Complex.ofReal_mul]
  ring

end ConjectureD.Analytic.KernelLocalizedQuadraticScratch
