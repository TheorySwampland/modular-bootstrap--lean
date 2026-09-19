# Weighted cusp Green response

The actual scalar response now admits a bounded local continuation for noncompact
weighted Hilbert sources. For every `α > 0`, `0 ≤ L ≤ T`, the constructed map
`cuspGreenWeightedLocalOutput α hα.le L T κ`, composed with the actual global
coefficient `cuspHalfLineSourceCoefficient`, is analytic in operator norm on
`Re κ > -α`. For `Re κ > 0` its value on every ambient modular Hilbert source
`F` is exactly

```
modularLowCut (Real.exp L)
  (scalarCuspEmbedding
    (cuspScalarPencilSolution (1/4 - κ^2) (cuspWeightedInput α hα.le F)))
```

The source has no compact-support, smoothness, range, or supplied representative
premise. The output is observed below height `exp L`; this theorem does not
construct a global unweighted inverse at the threshold.

The construction uses the literal half-line Hilbert space with Lebesgue measure.
Its continuous output on `[0,L]` is the sum of the existing finite-collar Green
operator, applied to the actual restriction of `exp(-αt) f(t)`, and the genuine
rank-one Laplace tail. The observed tail vector is
`exp(κt) * cuspGreen 0 t t κ`, whose removable value at zero is `t`. The exact
kernel factorization holds for every complex `κ` and `t ≤ u`. The left-branch
logarithmic derivative has the corresponding exponential/cosh factorization;
its use as an actual derivative is restricted to `t < u`.

For every half-line `L²` source and `Re(α+κ) > 0`, both the finite piece and the
tail are ordinarily integrable. Their sum equals the ordinary integral over
`(0,∞)`, proving independence of the auxiliary source cutoff. An explicit
exponentially decaying remainder bound proves convergence of the ordinary
finite integrals as the cutoff tends to infinity. No improper-integral
convention supplies these identities.

The physical identification uses finite-height actual scalar equations,
`cuspGreenSourceCoefficient_lowCut`, and the proved operator-norm convergence
of the weighted modular inputs. The actual tail operator tends to zero in
operator norm. Uniqueness of the Hilbert-space limit then proves the displayed
identity for every ambient source, rather than only sources in the range of
the half-line isometry.

The supporting collar representative theorem identifies the existing Hilbert
adjoint with literal restriction for every real cutoff, including degenerate
collars. It also proves inclusion–restriction equals actual truncation and
finite coefficient extraction absorbs the same modular height cutoff. A
separate unweighted half-line truncation theorem proves strong convergence to
the original source and records the exact squared-error tail integral.

Focused builds and full-signature axiom checks are preserved in
`.lake/local-bound-promotion/`, `.lake/halfline-collar-representative/`, and
`.lake/halfline-source-limit/`. These checks are preparation for the integrated
repository audit, not a replacement for it. The full construction target
remains incomplete.
