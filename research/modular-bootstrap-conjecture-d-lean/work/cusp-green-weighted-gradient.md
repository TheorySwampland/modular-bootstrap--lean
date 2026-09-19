# Weighted local scalar gradient

`Analytic/CuspGreenWeightedFramePhysical.lean` identifies the constructed weighted
local output with the original closed vertical gradient, clipped after
differentiation. For positive real `α`, nonnegative observation/source heights
`L ≤ T`, `Re κ > 0`, and every ambient modular Hilbert source `F`,
`cuspGreenWeightedFrameLocalOutput_eq_physical` gives the vertical component of
`cuspScalarPencilSolution (1/4 - κ²) (cuspWeightedInput α hα.le F)` below `exp L`.

The continuous collar operator is the existing finite-source frame operator
plus an actual rank-one tail. Its observed vector is
`cosh (κ*t) + (1/2)*cuspGreenTailValue t κ`, multiplied by
`tailLaplace T (α + κ)`. The literal tail is `∂t G + (1/2)G` for `u > T ≥ L`;
ordinary derivative integrability is proved before its integral identity.
The threshold vector is `1 + t/2`.

The tail and complete local operators are analytic in operator norm throughout
`Re (α + κ) > 0`, hence through zero when `α > 0`. A uniform parameter-disk
bound gives exponential decay as the source cutoff tends to infinity. An
ordinary FTC cosine identity converts the finite-plus-tail expression into
the global trace-plus-primitive formula, proving source-cutoff independence.
The physical equality then follows by passing actual truncated weighted
sources through the bounded scalar form solution and closed gradient maps.

Eight new modules separate the literal tail kernel, its scalar and measured
primitives, observed vector/operator, weighted source trace, local output, and
physical identity. Their focused leaf build passes without warnings, as do
all 49 public type/axiom checks using only the three standard axioms.
Independent review by `form_riesz` found no mathematical or API defect.
Source hashes and focused evidence are in `.lake/cusp-green-weighted-gradient`.

No global scalar form vector at `κ = 0`, derivative of a sharp cutoff, or
nonzero-spin Poincaré continuation is claimed. The physical form identity
retains `Re κ > 0`; threshold analyticity concerns the finite observation output.
