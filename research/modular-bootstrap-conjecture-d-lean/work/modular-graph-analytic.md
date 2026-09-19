# Analytic packaging in the Laplacian graph

`ConjectureD/Analytic/ModularGraphAnalytic.lean` uses the actual closed modular
Laplacian graph, with the Hilbert norm inherited from
`WithLp 2 (ModularHilbert × ModularHilbert)`.
`laplacianGraphProjection` is its orthogonal projection, has norm at most one,
and fixes every graph vector. `laplacianGraphPairMap` accepts the ordinary
product through the existing continuous linear equivalence. Its coordinate
identities require actual membership in `laplacian.graph`.

For any complex normed source space `E`, `laplacianGraphOperator E` is a bounded
linear map from pairs of bounded source operators to graph-valued bounded
operators. It preserves the value and actual Laplacian coordinates when every
source pair belongs to the graph. Both `AnalyticAt` and `AnalyticOnNhd` conclusions
hold in operator norm. The construction does not infer that the original
candidate pair belongs to the graph merely because its projection does.

`laplacianLocalOperator` composes with the proved local continuous restriction
on a fixed compact set inside `modularInterior`, retaining the assumption
`K ⊆ closure (interior K)`. The local output is analytic in the norm of
`E →L[ℂ] C(K, ℂ)`; fixed spatial evaluation is analytic in `E →L[ℂ] ℂ`.
The AE identity is with the actual modular coordinate class of the input value
and again requires genuine graph membership. The complementary
`ModularAnalyticGraphContinuation` theorem supplies a common parameter ball
from physical seed membership; it is separate from this packaging step.

Validation on 2026-09-20: `lake build ConjectureD.Analytic.ModularGraphAnalytic`
exited 0 (3448 jobs). This module emitted no warnings; Lake replayed existing
vendor warnings. `/tmp/ModularGraphAnalyticAudit.lean` checked all 22 complete
declaration types and axiom closures, exit 0; only `propext`, `Classical.choice`
and `Quot.sound` occur. `/root/moment_geometry/moment_functional` independently
reviewed the actual graph, operator-norm analyticity, conditional coordinate
identities and local AE scope, with no issues.

Frozen source SHA-256:
`40b7aa4d618aae1866b044669a2b5926bc389953b18a78b3c6c6b72774e921c7`.
Focused audit output `/tmp/ModularGraphAnalyticAudit.out` SHA-256:
`ce8a6573450d342b360afceb867b0723e4978c7eca0fdf56459e72f8647ff394`.
