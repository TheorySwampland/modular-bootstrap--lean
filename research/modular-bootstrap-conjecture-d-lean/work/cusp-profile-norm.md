# Exact scalar profile norm

The new norm modules concern the actual `cuspProfileCore b hb hc hs`, where
`b : ℝ → ℂ` is smooth, compactly supported, and its topological support lies
strictly above height one. This is the genuine smooth automorphic core function
constructed by modular periodization; its three `MemLp` obligations are proved
in the core construction.

`CuspProfileNormIntegral` transports an integrable scalar field through the
actual modular measure. The ordinary weighted integral and its convergence are
derived from complex Bochner product transport and the unit horizontal width.
The helper's field-integrability input is discharged from the actual profile
core, not postulated as a norm identity.

`CuspProfileNorm` proves convergence of both scalar integrals and the exact
identities

\[
 \|\operatorname{value}(\operatorname{cuspProfileCore}b)\|^2
 =\int_1^\infty |b(y)|^2y^{-2}\,dy,
\]

\[
 \|\operatorname{coreGradient}(\operatorname{cuspProfileCore}b)\|^2
 =\int_1^\infty |b'(y)|^2\,dy.
\]

The horizontal component is exactly zero. The vertical component has the
literal almost-everywhere representative `y * b′(y)`. Its topological support
stays in the profile support, and inverse-square measure transport cancels the
frame factor exactly.

`CuspProfileNormDifference` identifies profile subtraction in the actual value,
gradient, and completed form vectors. In particular, for two admissible
profiles `b,c`,

\[
 \|\operatorname{coreForm}(\operatorname{cuspProfileCore}b)
   -\operatorname{coreForm}(\operatorname{cuspProfileCore}c)\|^2
 =\int_1^\infty|b-c|^2y^{-2}\,dy
  +\int_1^\infty|b'-c'|^2\,dy.
\]

This is an actual graph-norm Cauchy criterion for the subsequent completed
scalar lift. It does not itself assume or assert membership of an arbitrary
weighted half-line profile in the modular form domain.

Validation: `lake build ConjectureD.Analytic.CuspProfileNormDifference`
succeeded, 3277 jobs. All 13 norm-module declarations, including the private
transport helper, passed complete-type and axiom inspection with only
`propext`, `Classical.choice`, and `Quot.sound`. Together with the promoted
derivative module, `/tmp/CuspProfileNormAudit.lean` audits all 21 declarations.
Independent review checked the weighting, actual core membership, and quotient
and graph subtraction. Placeholder and whitespace checks passed; no heartbeat
override was added. All three norm modules are frozen for integration.
