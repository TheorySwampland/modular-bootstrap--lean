# Actual compact scalar profile core

The six modules `ModularPeriodizationUpper`, `CuspProfileSeed`,
`ModularParabolicTranslation`, `CuspOrbitHeight`, `CuspProfileCore` and
`CuspProfileGradientPairing` promote the previously isolated preparation into
actual project imports and add the genuine gradient pairing.

A globally smooth compact profile `b : ℝ → ℂ`, with `tsupport b ⊆ (1,∞)`,
produces `cuspProfileCore b hb hc hs : ModularGradient.smoothCore`. The
construction uses the full SL₂(ℤ) orbit sum with factor one half. Its horizontal
seed weight is `transition(x+1/2)−transition(x−1/2)`; exactly translations zero
and one contribute on the closed fundamental strip and their weights sum to
one. The two central matrix copies give the required normalization.

The actual periodized function equals `b(τ.im)` at every point of the closed
fundamental domain. This includes vertical seams, the circular boundary and
height one. Nonparabolic translates of domain points have height at most one,
where the profile vanishes. Equality with the profile is not asserted at
arbitrary upper-half-plane points.

The function belongs to the original smooth automorphic core: compact seed
support anywhere in the upper half-plane gives locally finite smooth orbit
sums; a uniform orbital height bound gives a zero cusp tail; a genuine compact
smooth cutoff transfers actual value and derivative L² membership. No separate
Sobolev regularity or core-density premise is supplied by the caller.

The actual Hilbert value is a.e. `b(y)`, and its hyperbolic directional field
is a.e. `y*(v.im • b'(y))`. For every genuine smooth core F, the actual full
gradient pairing is

\[
 \langle D\operatorname{profileCore}(b),DF\rangle
 =\int_1^\infty\overline{b'(y)}\,
       \frac{d}{dy}\operatorname{avg}_x F(x+iy)\,dy.
\]

The ordinary integral is proved integrable. The proof starts from actual L²
component products, transports their Bochner integrability through the
inverse-square cusp measure, cancels both frame factors and invokes the
proved derivative of the actual horizontal average. No PDE or integration-by-
parts identity is assumed in this module.

## Verification

The promoted core aggregate builds with 3267 jobs; the gradient pairing leaf
builds with 3279 jobs and no warnings. `.lake/ScalarCoreAudit.lean` exports every
complete type, including private/compiler declarations from these six modules,
and checks safety and transitive axioms. Its 54 declarations pass with only
`propext`, `Classical.choice` and `Quot.sound`. Independent read-only review
passes the seam/normalization argument and the genuine gradient pairing.
The integrated clean audit for the full new batch remains a separate gate.

The matrix classification retains its pinned mathlib attribution and Apache-2.0
notice. The new ordinary scalar-mass transport in `CuspAverageScalarNorm`
provides true weighted integrability and the average's contraction bound. The
actual trace subtraction in `CuspTraceFree` preserves the gradient and gives
smooth zero-trace approximants to every vector in the completed trace kernel.
These are ingredients for the subsequent graph-limit scalar lift, not a
substitute for that construction.
