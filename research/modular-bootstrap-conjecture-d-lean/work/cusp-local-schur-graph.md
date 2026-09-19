# Continued cutoff Schur graph

`ConjectureD/Analytic/CuspLocalSchurGraph.lean` applies the proved physical cutoff
graph equation and the closed-graph identity principle to the actual continued
cutoff value and Laplacian families. `exists_ball_continuedCutoff_graph` gives
one positive radius for every Hilbert source, with operator-norm analyticity
and genuine Laplacian graph membership throughout the full complex disk.
The radius can depend on the fixed cutoff and height parameters. The explicit
hypotheses retain smooth compact support inside `modularInterior`, nonnegative
height parameters, and the cutoff support bound by `exp L`.

`continuedCutoffGraph` is the literal bounded graph-operator projection of those
two families and is analytic at zero in operator norm. The theorem
`exists_ball_continuedCutoffGraph_coordinates` recovers both original coordinates
on a common disk; `continuedCutoffGraph_coordinates_zero` gives the threshold
identities. Conditional coordinate lemmas retain actual graph membership as
their premise outside that disk. No global parameter identity or removal of
the source-height truncation is asserted.

Validation on 2026-09-20: the targeted Lake build completed with exit 0 on its
first attempt (3741 jobs). This module emitted no warnings; only existing vendor
warnings were replayed. `/tmp/CuspLocalSchurGraphAudit.lean` checked all eight
complete declaration types and axiom closures, exit 0, with only `propext`,
`Classical.choice` and `Quot.sound`. Independent source review by
`/root/moment_geometry/moment_functional` passed the common-radius quantifiers,
actual physical instantiation, graph projection scope and threshold identities.

Frozen source SHA-256:
`76cc49a17a12f4cfeed424cb5ff2b1e84d974f8f4160b645bf0d475aa4569207`.
Focused audit output `/tmp/CuspLocalSchurGraphAudit.out` SHA-256:
`af00082a06d051a7be9fd748a55c7782739299c8ed4477f7738ad7ace7b32e9c`.
