# Higher vacuum remainder

[VacuumRemainder.lean](../ConjectureD/Analytic/VacuumRemainder.lean) isolates the denominator-at-least-two part of the actual four-seed vacuum from [Vacuum.lean](../ConjectureD/Analytic/Vacuum.lean). Its scope is the higher-order entire kernel; the continued zero-order arithmetic contribution remains outside the estimate.

## Actual tail

`vacuumHigherRemainder a e j` is defined by

```lean
vacuumHigherKernel a e j - (vacuumLeading a e j : ℂ)
```

The theorem `vacuumHigherRemainder_eq_tsum` identifies it with the sum of `vacuumHigherTerm a e j (n+1)`, whose denominators are `n+2`. This uses the already proved absolute convergence and the actual leading-term identity. The four seed signs and each product-minus-one bracket are preserved.

The exported endpoint `norm_vacuumHigherKernel_sub_le` states:

```lean
(a e : ℝ) (j : ℤ) (ha : 2 ≤ a) (he : |(j : ℝ)| ≤ e) :
‖vacuumHigherKernel a e j - (vacuumLeading a e j : ℂ)‖ ≤
  64 * Real.pi ^ 2 * (a * e) * Real.exp (2 * Real.pi * Real.sqrt (a * e))
```

## Sharp exponential scale

[CoshBound.lean](../ConjectureD/Analytic/CoshBound.lean) proves

```text
|cosh x cosh y - 1| ≤ ((x²+y²)/2) exp(x+y), x,y≥0.
```

The bound retains the quadratic zero. Its proof derives `sinh r≤r exp r` from `1+r≤exp r` and uses `cosh x-1=2 sinh(x/2)²`. Consequently its exponential depends on the square root of the energy argument, rather than on the squared argument.

[NegativeSeedBound.lean](../ConjectureD/Analytic/NegativeSeedBound.lean) rewrites the actual negative-energy `higherKernelTerm` into its two hyperbolic factors. When both chiral magnitudes `-(E+J)` and `-(E-J)` lie in `[0,a]`, the physical output condition `e≥|j|` bounds their argument sum by `4π√(ae)/(n+1)`. The standard arithmetic norm bound `‖S/(n+1)‖≤1` gives the summand estimate with denominator-square decay.

All four original vacuum seeds satisfy these chiral inequalities for `a≥2`. Their finite signed sum is bounded by the sum of four norms, retaining the outer kernel coefficient `2`. For the tail denominators, `n+2≥2` reduces the exponential to `exp(2π√(ae))`. The reciprocal-square majorant is summable with sum at most `2`, using [MinSeries.lean](../ConjectureD/Analytic/MinSeries.lean).

## Scope

The intended source estimate for the complete induced vacuum also includes the continued zero-order Kloosterman-zeta term. The present endpoint does not assert that its contribution vanishes or already satisfies the required arithmetic bound. No assumption record is substituted for that missing mathematics. The higher-order bound is useful on the entire closed physical output cone, including the scalar origin, with the stronger hypotheses `a≥100` and `e≥max(1,|j|)` of C5 available by specialization.

## Verification

From the research-unit root:

```sh
lake --packages .lake/package-overrides.json build ConjectureD.Analytic.VacuumRemainder
```

The target build exited `0` without warnings. Local `#print axioms` checks for the exact tail identity, full and tail summand estimates, and expanded endpoint exited `0`, reporting only `propext`, `Classical.choice`, and `Quot.sound`.

The additional source closure is `CoshBound`, `NegativeSeedBound`, and `VacuumRemainder`. Project-wide source, declaration, and axiom reports must import this closure before claiming coverage.
