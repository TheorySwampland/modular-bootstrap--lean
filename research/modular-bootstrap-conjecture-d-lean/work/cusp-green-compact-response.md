# Scalar Green response to compact modular sources

[CuspGreenCompactResponse](../ConjectureD/Analytic/CuspGreenCompactResponse.lean)
extends the [actual collar-source response](cusp-green-scalar-response.md) to
arbitrary modular Hilbert sources with finite upper-height support. It assumes
neither horizontal constancy nor continuity nor smoothness of the source.

The actual coefficient map `cuspGreenSourceCoefficient T` is the Hilbert adjoint
of the proved source isometry `J_T = cuspGreenSourceEmbedding T`. Its contraction,
left-inverse, residual orthogonality and ordinary compact-test coefficient are
proved in [CuspGreenCoefficient](../ConjectureD/Analytic/CuspGreenCoefficient.lean).
The [source representative](../ConjectureD/Analytic/CuspGreenSourceRepresentative.lean)
then identifies `J_T J_T†` on compact scalar tests with their literal height cutoff.
Cutoff symmetry and the closed scalar-form test density discharge the source
pairing needed for actual physical uniqueness.

For `T ≥ 0`, `Re κ > 0` and
`modularHighCut (Real.exp T) F = 0`, the principal endpoint is

```lean
cuspScalarPencilSolution (1/4 - κ^2) F =
  cuspGreenScalarFormOperator T κ (cuspGreenSourceCoefficient T F)
```

This is `cuspScalarPencilSolution_eq_greenCoefficient`; its `_greenCoefficient_ae`
companion gives the literal ordinary Green representative. The theorem
`exists_cuspScalarPencilSolution_greenCoefficient_of_compact` supplies one collar
for every physical κ from an actual compact set `K` and the standard support
condition `∀ᵐ τ ∂modularMeasure, τ ∉ K → F τ = 0`. Low-domain source contributions
are allowed. The coefficient is characterized by proved Hilbert/ordinary test
pairings; no pointwise horizontal-average formula for a chosen rough
representative is asserted.

## Verification

Promotion starts from `f3fde0e`. All five sources match both preservation anchors
under `.lake/threshold-next/`. Import qualification and removal of audit commands
are the only changes; proof text and signatures are unchanged. The identity records
are `.lake/cusp-green-threshold-promotion-identity.json` and
`.lake/cusp-green-threshold-promotion-proof-identity.json`. The preserved
22-declaration complete-type/axiom audit and independent support/Jacobian/pairing
review are reused; only the standard three axioms occur. Targeted project builds
pass. Root's authoritative integrated audit remains the delivery check.

The archived source, original detailed note and focused evidence remain preserved
under `.lake/threshold-next/`. These results are scalar Dirichlet cusp-form results
for `Re κ > 0`; they do not assert global form-valued threshold continuation or
unrestricted modular seam gluing. Bounded local continuation is recorded in the
[bounded-output note](cusp-green-bounded-output.md).
