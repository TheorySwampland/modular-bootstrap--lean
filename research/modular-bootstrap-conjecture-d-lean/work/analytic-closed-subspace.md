# Analytic continuation in a closed subspace

`ConjectureD/Analytic/AnalyticClosedSubspace.lean` continues membership in a closed
complex submodule along a preconnected analytic parameter set. The seed premise
is membership on an actual ambient neighborhood of a point in that set. Applying
the result to a closed `LinearPMap` graph gives literal domain membership and the
operator equation for an analytic value/operator-value pair. The quotient is
separated because the submodule is closed. No completeness, boundedness, density,
or separate vector-regularity assumption is added; an application must supply its
analytic pair and seed graph membership.

All three public names, imports and proof bytes are unchanged from
`.lake/threshold-next/source/AnalyticClosedSubspace.lean`. SHA-256:
`6d2a11818cff3a13cbef281731129cd1d75983da12050c3ebfbc57e2f80b0fe8`.
Preserved full-type/axiom output, independent review, compiler statuses and stream
hashes are in `.lake/threshold-next/evidence/analytic-closed-subspace/`.
The artifact hashes were checked against the preservation manifest, and the
audited stdin has this exact proof source as its prefix. The prior three-theorem
audit uses only `propext`, `Classical.choice` and `Quot.sound`.

On 2026-09-20, the combined targeted build of this module and
`ConjectureD.Analytic.ModularMeanZeroForm` completed with exit 0 and no warnings
(3360 jobs). Public-name collision inspection found no conflict. Source identity
permits reuse of the focused review and type evidence; the root's forthcoming
integrated audit remains unchanged.
