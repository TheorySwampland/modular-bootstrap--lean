# Actual completed cusp-average boundary trace

[CuspAverageTrace.lean](../ConjectureD/Analytic/CuspAverageTrace.lean) constructs
`cuspAverageTrace : FormDomain →L[ℂ] ℂ` from the literal horizontal average at
height one on the dense smooth automorphic core. Its operator norm is at most
four. Its core agreement, value on every constant, surjectivity and uniqueness
as a continuous extension are proved.

## Actual bound

[The interval trace estimate](interval-trace.md) is applied on vertical lines
and then integrated across the width-one horizontal interval. The actual
inverse-square modular measure gives ordinary collar value energy at most
`4‖value F‖²` and vertical derivative energy at most `‖coreGradient F‖²`.
[CuspCollarIntegral.lean](../ConjectureD/Analytic/CuspCollarIntegral.lean)
proves genuine compact-rectangle integrability, measure transport and Fubini.
[The core trace proof](cusp-average-trace-core.md) yields
`‖trace F‖² ≤ 8‖value F‖² + 2‖coreGradient F‖²`, and hence the norm bound used
to construct the extension on the actual completed gradient graph.

## Constraint

[CuspAverageTraceZero.lean](../ConjectureD/Analytic/CuspAverageTraceZero.lean)
composes the [actual collar-mean functional](cusp-collar-mean.md) with the
modular restriction and form embedding. For every positive collar width ε,
the completed trace differs from that normalized ordinary mean by squared norm
at most `ε‖formGradient u‖²`. This estimate extends through the proved graph-core
density. Each collar mean vanishes when the actual horizontal cusp average
vanishes. Taking ε to zero proves
`cuspMeanZeroForm_le_trace_ker` with no additional trace condition in the
definition of the constrained form space.

The result supplies an actual bounded boundary functional for the scalar channel.
It does not identify all finite-energy representatives pointwise, equate the
trace kernel with the stricter vanishing-average subspace, or prove the modular
gluing/domain decomposition. Those remain separate obligations.

## Verification

The collar energy and integral modules, core estimates, collar functional and
completed trace chain passed targeted builds on the pinned environment. The
collar geometry/energy argument and core trace estimates passed independent
semantic reviews. The unit's integrated export supplies their actual complete
types and transitive axiom closures.
