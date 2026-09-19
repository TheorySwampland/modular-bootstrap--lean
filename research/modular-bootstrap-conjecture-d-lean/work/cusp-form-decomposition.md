# Actual form decomposition

`ConjectureD.Analytic.cuspFormDecomposition` is a continuous complex linear
equivalence

```text
FormDomain ≃L[ℂ] (cuspMeanZeroForm × cuspScalarForm) × ℂ.
```

All three spaces are the previously constructed actual spaces. The constrained
space is the kernel of completed horizontal averaging, and the scalar space is
the form-norm closed complex span of genuine compact scalar profiles. The last
coordinate is the actual boundary-average trace at height one.

For `c₁ = coreForm (constantCore 1)`, the coordinate formula is

```text
Q u = u − trace(u) c₁
T₀ u = cuspScalarFormLift u
u ↦ ((Q u − T₀ u, T₀ u), trace(u)).
```

The completed scalar lift has the proved literal embedding identity
`i(T₀u) = P(i(Qu))`. Idempotence of the actual ambient scalar projection gives
`Q u − T₀ u ∈ cuspMeanZeroForm`. The lift fixes every actual scalar form vector,
annihilates every actual constrained vector, and annihilates `c₁`. Both subspaces
have zero boundary trace; the trace of `c₁` is one. These identities prove both
inverse directions for the explicit bounded assembly map
`((v,w),c) ↦ v+w+c c₁`, and the unique decomposition theorem.

The maps are bounded in the genuine mass-plus-gradient norm. This is a form
space decomposition. It neither asserts that the constant complement is mass
orthogonal nor supplies an inverse or a block decomposition of the full
Laplacian. The already proved scalar/constrained mass and energy orthogonality
is available separately in `CuspScalarForm`.

## Validation

The leaf build `lake build ConjectureD.Analytic.CuspFormDecomposition` passes
without warnings (3358 jobs). The root imports this leaf, the explicit
constant-response application, the logarithmic transport, and actual modular
local continuity. The expanded clean audit in `verification/report.json` passed all implemented
gates and is the authoritative evidence for the delivered source manifest, all
complete types and transitive axiom closures. Independent read-only review
passed both actual inverse identities and their precise form-space scope. A
duplicate standalone component export was superseded by that full audit.

## Next bridge

Construct and verify the actual scalar weak inverse, combine it with the actual
constrained weak inverse on the two zero-trace summands, and discharge the
remaining constant test through the rank-one Schur formula. The proposal and
normalization checks are recorded in [the Schur route](cusp-schur-route.md).
