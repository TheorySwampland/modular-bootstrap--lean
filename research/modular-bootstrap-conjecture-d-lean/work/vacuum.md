# Vacuum leading term

[Vacuum.lean](../ConjectureD/Analytic/Vacuum.lean) implements the denominator-one estimate in C5 of [the construction handoff](../input/construction.md), using the actual `higherKernelTerm` from [Kloosterman.lean](../ConjectureD/Analytic/Kloosterman.lean). The reference is the pinned English expansion X, `eq:vacuum-seeds`, `eq:leading`, and `lem:vacuum`, at commit `09655955244e982cae6344d1ccfdc423b6e14277`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`; its local Git source was inspected.

## Kernel connection

`vacuumHigherTerm a e j n` is twice the signed combination of the four original seeds at denominator `n+1`:

```text
(-a,0), (1-a,1), (1-a,-1), (2-a,0)
```

with coefficients `1,-1,-1,1`. These are actual `higherKernelTerm` calls, including the finite Kloosterman weights and their intact product-minus-one brackets. `summable_vacuumHigherTerm` and `vacuumHigherKernel_eq_tsum` prove convergence and agreement with the corresponding combination of four entire higher kernels.

The denominator-one Kloosterman weights equal one. `vacuumHigherTerm_zero_factor` proves its exact difference-product factorization while retaining both mixed null subtractions. The bracket constants cancel only in this finite four-term combination. No separately divergent denominator series is introduced.

`cosRoot_neg_ofReal_nonneg` and `cosRoot_neg_four_pi_sq_mul` justify the hyperbolic expressions directly from the entire cosine-root series. The real quantity `vacuumLeading a e j` is defined as the real part of this actual denominator-one combination; `vacuumHigherTerm_zero_eq_ofReal` proves that its imaginary part vanishes on the closed physical output cone.

## Bound

The canonical factor `vacuumDifference a t` in [VacuumFactor.lean](../ConjectureD/Analytic/VacuumFactor.lean) is

```text
D_a(t) = cosh(2π√(at)) - cosh(2π√((a-2)t)).
```

`vacuumLeading_eq` proves the actual leading numerator equals `2 D_a(e+j) D_a(e-j)`. `vacuumLeading_at_spin_edge` proves it is zero at `e=|j|`, so no positive constant incorrectly replaces the edge factor.

The main bounds are:

```lean
vacuumLeading_ge_exp (a e : ℝ) (j : ℤ)
  (ha : 100 ≤ a) (he : |(j : ℝ)| ≤ e) :
  (2 * Real.pi ^ 4 / 625) * (e ^ 2 - (j : ℝ) ^ 2) *
    Real.exp (8 * Real.sqrt (a * e)) ≤ vacuumLeading a e j

vacuumLeading_le_exp (a e : ℝ) (j : ℤ)
  (ha : 2 ≤ a) (he : |(j : ℝ)| ≤ e) :
  vacuumLeading a e j ≤ 2 * Real.exp (4 * Real.pi * Real.sqrt (a * e))
```

All quantifiers here are ordinary real parameters and integer spins. There is no positivity or analytic estimate assumed for an unspecified vacuum kernel.

## Estimate proof

[SinhLower.lean](../ConjectureD/Analytic/SinhLower.lean) proves the elementary inequality `sinh r ≥ (r/100) exp(19r/20)` for `r≥0`. The factor identity

```text
D_a(t) = 2 sinh(π(√a+√(a-2))√t) sinh(π(√a-√(a-2))√t)
```

and `sinh r≥r` give

```text
D_a(t) ≥ (π²/25)t exp((19/20)π(√a+√(a-2))√t).
```

[SpinRadical.lean](../ConjectureD/Analytic/SpinRadical.lean) bounds `√(e+j)+√(e-j)` between `√(2e)` and `2√e`. Rational comparisons checked in Lean, including `π>31/10`, `√(a-2)≥(49/50)√a` for `a≥100`, and `√2≥7/5`, give the exact exponent `8√(ae)`. Multiplying the two scalar factors retains `(e+j)(e-j)=e²-j²`.

## Scope

The separately continued zero-order term is absent. The current theorem does not prove the denominator-at-least-two vacuum remainder, the central arithmetic contribution, canonical modular completion, the marker reference correction, or the constructed family. The leading-term positivity cannot by itself prove positivity of the full vacuum continuum near all spin edges.

## Verification

From the research-unit root:

```sh
lake --packages .lake/package-overrides.json build ConjectureD.Analytic.Vacuum
```

The build exited `0` without warnings. Local `#print axioms` checks for the actual series identity, factorization, spin-edge zero, and both main bounds exited `0` and reported only `propext`, `Classical.choice`, and `Quot.sound`.

The four-module closure consists of `Vacuum`, `VacuumFactor`, `SinhLower`, and `SpinRadical`, in addition to the existing analytic modules and pinned mathlib. The source's numerical constants are proved by Lean arithmetic and standard exponential/hyperbolic inequalities, without external numerical certificates or trusted native evaluation. The delivery-wide audit must import this closure before its complete source and dependency reports cover these declarations.
