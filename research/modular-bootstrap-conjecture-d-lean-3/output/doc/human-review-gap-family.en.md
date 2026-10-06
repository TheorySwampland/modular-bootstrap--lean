# Theorem 2.2: statement correspondence

[中文](human-review-gap-family.md) · [Project](../README.md)

**Paper:** [arXiv:2609.39930](https://arxiv.org/abs/2609.39930). References to Definition 2.1 and Theorem 2.2 below identify the intended paper statements. This guide explains the mathematical encoding; the Lean source and a reproducible build remain the objects to inspect.

## Entry point

[GapFamily/GapFamily.lean](../GapFamily/GapFamily.lean) proves

```lean
theorem gap_families : ProportionalGapFamilyExists ∧ FixedGapFamilyExists
```

The paper describes partition functions $Z$. Lean represents a family by primary spectrum data and obtains its partition function with `partitionFunction`. The full contracts are in [GapFamilyContract.lean](../GapFamily/GapFamilyContract.lean), and the spectrum definitions are in [Contract.lean](../GapFamily/Contract.lean).

## Proportional gap

Theorem 2.2(i) requires a common $\kappa_0>0$ such that, for each fixed $0<\kappa<\kappa_0$, a family exists for all sufficiently large real $a$, with

$$
c=12a+1,\qquad b=\kappa a,\qquad
\widehat E_1=b,\qquad \Delta_1=a+b,
\qquad \frac{\Delta_1}{c}\longrightarrow\frac{1+\kappa}{12}>\frac1{12}.
$$

The Lean contract is

```lean
def ProportionalGapFamilyExists : Prop :=
  ∃ κ₀ : ℝ, 0 < κ₀ ∧ ∀ κ : ℝ, 0 < κ → κ < κ₀ →
    ∃ a₀ : ℝ, 1 ≤ a₀ ∧ ∃ family : ℝ → Spectrum,
      (∀ a, a₀ ≤ a → RealizesGap a (κ * a) (family a)) ∧
      Filter.Tendsto (fun a => firstDimension (family a) / gapFamilyCharge a)
        Filter.atTop (nhds ((1 + κ) / 12)) ∧ 1 / 12 < (1 + κ) / 12
```

The common bound `κ₀` is chosen before `κ`; the threshold and family may depend on `κ`. The family has domain `ℝ`, not `ℕ`. Its spectral properties are required only above `a₀`, and no continuity of the family is imposed. Requiring `a₀ ≥ 1` does not change an eventual existence claim: a threshold may be increased.

`Filter.Tendsto ... Filter.atTop (nhds ...)` is convergence as the real parameter tends to positive infinity. The ratio in the limit uses the same chosen family. The strict inequality for the limit is included explicitly.

## Spectrum class

The central charge and realization predicate are

```lean
def gapFamilyCharge (a : ℝ) : ℝ := 12 * a + 1

def RealizesGap (a g : ℝ) (s : Spectrum) : Prop :=
  PureAdmissible (gapFamilyCharge a) s ∧ HasUnitScalarGap s (a + g)
```

`PureAdmissible` corresponds to the paper's class $\mathcal U_c$. A `Spectrum` consists of `support : Set (ℝ × ℝ)` and `multiplicity : (ℝ × ℝ) → ℕ`. Its support consists of distinct weight pairs $(h,\bar h)$; multiplicity supplies their degeneracies. The definitions `dimension p = p.1 + p.2`, `spin p = p.1 - p.2`, and `shift c = (c - 1) / 12` fix the conventions.

| Definition 2.1 requirement | Lean encoding |
| --- | --- |
| $c>1$ | `TorusAdmissible.charge_gt_one` |
| Positive weights | `weight_pos` |
| Positive integral degeneracies | Natural-valued `multiplicity` together with `multiplicity_pos` |
| Integral spin | `spin_integral`, exhibiting `j : ℤ` with `spin p = (j : ℝ)` |
| Finitely many primaries below each dimension bound, counting multiplicity | `locally_finite`, with the equivalent occurrence-counting formulation below |
| Thermal summability for each positive inverse-temperature parameter | `thermal_summable` |
| Modular $S$ and $T$ invariance on the upper half-plane | `invariant_S` and `invariant_T` |
| $h,\bar h\ge(c-1)/24$ | The two inequalities `shift c / 2 ≤ p.1` and `shift c / 2 ≤ p.2` in `PureAdmissible` |

The uncensored bounds retain equality at the endpoint. With $c>1$ they also imply the separately listed strict positivity of the weights.

`locally_finite` states that the set of distinct support pairs with dimension at most `D` is finite. This is equivalent to finiteness counting multiplicities, since each multiplicity is a finite natural number. [SpectralClass.lean](../GapFamily/SpectralClass.lean) makes the relation explicit:

```lean
def Spectrum.PrimaryBelow (s : Spectrum) (D : ℝ) :=
  (p : {p : ℝ × ℝ // p ∈ s.support ∧ dimension p ≤ D}) × Fin (s.multiplicity p)
```

`finite_primaryBelow_iff` proves the equivalence under positive multiplicity, already supplied by the spectral class. `Fin n` labels the `n` occurrences of each weight pair.

The thermal condition uses $e^{-2\pi y\Delta}$ for all $y>0$. The paper uses $e^{-t\Delta}$ for all $t>0$. `thermal_summable_iff` in the same file proves equivalence under the substitution $t=2\pi y$. When `s.support` occurs as a type, it means the subtype of pairs that actually belong to the support.

## Character partition function

The modular invariance fields refer to the following function, rather than an unspecified partition function:

```lean
def partitionFunction (c : ℝ) (s : Spectrum) (τ : ℍ) : ℂ :=
  vacuumCharacter c τ * star (vacuumCharacter c τ) +
    ∑' p : s.support, (s.multiplicity p : ℂ) *
      primaryCharacter c p.val.1 τ * star (primaryCharacter c p.val.2 τ)
```

Here `ℍ` is the upper half-plane and `star` on complex numbers is conjugation. The vacuum occurs once, outside the primary sum. Both chiral factors use the same `c`, matching $c_L=c_R=c$ rather than replacing each chiral charge by $2c$.

[Contract.lean](../GapFamily/Contract.lean) defines

$$
q^r=\exp(2\pi i r\tau),\qquad
\chi_h=\frac{q^{h-a/2}}{\eta(\tau)},\qquad
\chi_0=\frac{q^{-a/2}(1-q)}{\eta(\tau)},\qquad a=\frac{c-1}{12}.
$$

These are `qPower`, `primaryCharacter`, and `vacuumCharacter`, using mathlib's `ModularForm.eta`. Conjugating the right-moving character supplies the antiholomorphic dependence, so only one upper-half-plane argument is passed explicitly.

Lean's `∑'` is the totalized infinite sum `tsum`. Its intended convergent meaning here is justified by `TorusAdmissible.character_norm_summable` in [Character.lean](../GapFamily/Character.lean): under the existing spectral-class assumptions, the norms of the character summands are summable for every `τ : ℍ`. No additional convergence hypothesis is required from the final theorem's user.

## Exact gap and stronger witness

The paper defines $\Delta_1$ as the infimum of nonvacuum primary dimensions and $\widehat E_1=\Delta_1-a$. Lean defines `firstDimension s = sInf (dimension '' s.support)` and records attainment explicitly:

```lean
def HasGap (s : Spectrum) (g : ℝ) : Prop :=
  (∀ p ∈ s.support, g ≤ dimension p) ∧
    ∃ p ∈ s.support, dimension p = g
```

This supplies both a lower bound and a primary attaining it. In particular, the support is nonempty; the statement does not exploit a convention for the infimum of the empty set. Multiplicity does not change the infimum and no spin restriction enters this definition.

The actual constructed witness satisfies a stronger predicate:

```lean
structure HasUnitScalarGap (s : Spectrum) (d : ℝ) : Prop where
  hasGap : HasGap s d
  scalar_mem : (d / 2, d / 2) ∈ s.support
  multiplicity_one : s.multiplicity (d / 2, d / 2) = 1
  eq_scalar : ∀ p ∈ s.support, dimension p = d → p = (d / 2, d / 2)
```

The lowest primary is scalar, has multiplicity one, and is the only weight pair at that dimension. These properties are proved for the existential witness; they are not extra assumptions imposed on Theorem 2.2. Logically, existence of a spectrum satisfying the paper's conditions together with these extra properties implies existence satisfying the paper's conditions. This result does not formalize arbitrary prescribed lowest-level spin or multiplicity configurations.

`RealizesGap.firstDimension_eq` proves `firstDimension s = a + g` from `RealizesGap a g s`. Consequently, taking `g = κ * a` gives the exact dimension required in part (i), and hence the ratio used in its limit.

## Fixed gap

Theorem 2.2(ii) fixes any real $\delta\ge0$, including zero, before choosing a family and threshold. The contract is

```lean
def FixedGapFamilyExists : Prop :=
  ∀ δ : ℝ, 0 ≤ δ → ∃ a₀ : ℝ, 1 ≤ a₀ ∧ ∃ family : ℝ → Spectrum,
    (∀ a, a₀ ≤ a → RealizesGap a δ (family a)) ∧
    Filter.Tendsto (fun a => firstShiftedEnergy (gapFamilyCharge a) (family a))
      Filter.atTop (nhds δ) ∧
    Filter.Tendsto
      (fun a => firstShiftedEnergy (gapFamilyCharge a) (family a) / a)
      Filter.atTop (nhds 0)
```

`firstShiftedEnergy c s = firstDimension s - shift c` is the primary shifted energy, not cylinder energy. `shift_gapFamilyCharge` proves `shift (gapFamilyCharge a) = a`; `RealizesGap.firstShiftedEnergy_eq` then proves that the exact shifted gap is `g`. In the fixed-gap family it is exactly $\delta$, not merely asymptotic to it.

The two limits are $\widehat E_1\to\delta$ and $\widehat E_1/a\to0$, and both use the same selected family. The two parts of `gap_families` have their own thresholds and witnesses: the conjunction does not claim that they arise as two limits of a single family.

## Audit

The release acceptance criterion permits only `propext`, `Classical.choice`, and `Quot.sound` in the main theorem's axiom dependencies. It excludes `sorryAx` and additional mathematical axioms. See [Audit/Summary.lean](../Audit/Summary.lean) and the [verification guide](verification.en.md) for reproducible inspection. Axiom inspection checks the proof's assumptions; it does not replace the statement correspondence explained above.
