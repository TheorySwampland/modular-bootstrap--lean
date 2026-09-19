# Bessel integral

[Bessel.lean](../ConjectureD/Analytic/Bessel.lean) proves ordinary integrability and explicit large-argument bounds for the actual `K₀` integral used in F2 of [the analytic handoff](../input/foundation.md).

## Definition

[BesselBasic.lean](../ConjectureD/Analytic/BesselBasic.lean) defines

```lean
besselK0Integrand (t v : ℝ) := Real.exp (-t * v) / Real.sqrt (v ^ 2 - 1)
besselK0 (t : ℝ) := ∫ v : ℝ in Set.Ioi 1, besselK0Integrand t v
```

The function is the specified ordinary Lebesgue integral. `besselK0_integrable (ht : 0 < t)` proves `IntegrableOn (besselK0Integrand t) (Set.Ioi 1)`; the definition's totalized integral value does not supply convergence.

The auxiliary shifted integrand is

```text
exp(-tw) / sqrt(w(w+2)).
```

[BesselShift.lean](../ConjectureD/Analytic/BesselShift.lean) proves the exact translation identity

```text
K₀(t) = exp(-t) ∫₀∞ exp(-tw)/sqrt(w(w+2)) dw
```

and equivalence of the direct and shifted ordinary integrability statements. The proof uses actual measure preservation under translation, restricted to the corresponding half-lines.

## Bound

The exported endpoint `besselK0_bounds` has the actual complete type

```lean
{t : ℝ} (ht : 1 ≤ t) :
  (Real.exp (-1) / Real.sqrt 3) * (Real.exp (-t) / Real.sqrt t) ≤ besselK0 t ∧
  besselK0 t ≤ (Real.sqrt Real.pi / Real.sqrt 2) *
    (Real.exp (-t) / Real.sqrt t)
```

`besselK0_pos ht` supplies strict positivity in this range. The lower bound is not asserted for every positive `t`: such an extension would be false as `t` tends to zero. The upper estimate `besselK0_le` does hold for all `t>0`.

[BesselUpper.lean](../ConjectureD/Analytic/BesselUpper.lean) compares the shifted integrand on `w>0` with

```text
(1/sqrt 2) w^(-1/2) exp(-tw).
```

The standard pinned mathlib Gamma integral and its value at `1/2` prove both integrability and the exact majorant integral `sqrt π/(sqrt 2 sqrt t)`.

[BesselLower.lean](../ConjectureD/Analytic/BesselLower.lean) uses `0<w≤1/t`. When `t≥1`, this interval has length `1/t`, its numerator is at least `exp(-1)`, and its denominator is at most `sqrt(3/t)`. The integral over this interval is therefore at least `exp(-1)/(sqrt 3 sqrt t)`. Ordinary integrability and nonnegativity justify its comparison with the whole shifted integral. No asymptotic input or numerical calculation is assumed.

## Interface

The scalar Fourier development may use this real integral normalization. A future equality with a Mellin integral involving `u+u⁻¹`, or with a complex-order Bessel function, still requires its own substitution theorem. These files do not claim that equality or the canonical point-seed Fourier expansion.

## Verification

From the research-unit root:

```sh
lake --packages .lake/package-overrides.json build ConjectureD.Analytic.Bessel
```

The target build exited `0` without warnings. Local `#print axioms` checks for ordinary integrability, the two-sided endpoint, and strict positivity exited `0`; each reports only `propext`, `Classical.choice`, and `Quot.sound`.

The new source closure is `BesselBasic`, `BesselShift`, `BesselUpper`, `BesselLower`, and `Bessel`. The delivery-wide source and declaration audit must import `Bessel` before its reports cover this closure.
