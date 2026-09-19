# Orthogonal horizontal cusp average

The existing `cuspAverage H hH` is the bounded extension of the actual ordinary
horizontal average on restrictions of the smooth automorphic core. For every
`H ≥ 1`, the new projection modules prove that this particular extension is
an orthogonal projection on the actual `cuspHilbert H`.

The analytic input is the proved core identity

\[
 \langle A F,G\rangle=\langle A F,A G\rangle.
\]

Both pairings are the actual hyperbolic `L²` pairings above height `H`. Genuine
Bochner transport to the horizontal interval and vertical half-line, followed
by Fubini, reduces the identity to integration of the second factor over the
unit-width horizontal interval. The `L²` bounds supply the cross-term
integrability. The proof does not presume a projection or a formula for an
arbitrary representative.

Continuity and the proved density of the smooth-core restrictions extend this
identity in both arguments. Conjugate symmetry then gives selfadjointness;
testing against all Hilbert vectors gives `A² = A`. In particular:

- The range of `A` is closed and is exactly its fixed space.
- Its kernel is the orthogonal complement of that range.
- `cuspResidual = I − A` is the complementary orthogonal projection. Its
  range is the kernel of `A`, and its kernel is the range of `A`.
- The residual is a contraction, improving the earlier bound `2` to `1`.
- Every cusp vector has the actual orthogonal decomposition
  `f = cuspAverage f + cuspResidual f`, with the exact sum-of-squared-norms
  identity.

The scalar channel here is the closed range of the already constructed
literal-average extension. Identification with a separately represented
weighted vertical-function Hilbert space, and its boundary trace, are not
required for these projection results.

Validation:

- `lake build ConjectureD.Analytic.CuspHorizontalProjection` succeeded,
  3259 jobs; the endpoint module compiled in 2.7 seconds.
- All 34 declarations in the three new modules, including the two private
  measure helpers, passed the axiom audit with only `propext`,
  `Classical.choice`, and `Quot.sound`.
- Principal exported types were checked; the audit is retained in
  `/tmp/CuspHorizontalProjectionAudit.lean` and its `.out` file.
- Placeholder and whitespace checks passed. No heartbeat override was added.

All three projection modules are frozen for root integration.
