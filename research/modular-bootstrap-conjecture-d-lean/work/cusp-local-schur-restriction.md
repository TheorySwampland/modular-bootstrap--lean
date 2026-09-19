# Observation restriction for local Schur evaluation

`CuspLocalSchurRestriction` defines the actual continuous linear restriction
`C(K₂,ℂ) →L[ℂ] C(K₁,ℂ)` for compact sets `K₁ ⊆ K₂`. For regular compact
sets inside `modularInterior`, it intertwines the actual Laplacian graph
restriction maps. Both maps evaluate the same constructed continuous
representative; no representative or continuity premise is added.

With the same cutoff and heights, restriction commutes exactly with
`continuedLocalEvaluation` for every complex parameter and arbitrary real
heights. With different admissible cutoffs and output heights, the families
agree as germs at zero after observation restriction, and therefore agree at
threshold. This uses the proved cutoff coherence on the smaller set. The
source cap is the same `T ≥ 0`; both output caps are nonnegative and bound the
respective compact supports. The result does not construct a global spatial
family or extend observations across fundamental-domain seams.

## Promotion and validation

The frozen `.lake/local-coherence-next/restriction/CuspLocalSchurRestrictionScratch.lean`
was promoted as `ConjectureD.Analytic.CuspLocalSchurRestriction` on baseline
`6e17586bceb3f609773a2e43a6db45482a11052d`. Namespace
`CuspSchurRestrictionScratch` becomes `CuspSchurRestriction`; the parent import
and references become `ConjectureD.Analytic.CuspLocalSchurCoherence` and
`CuspSchurCoherence`. Only this mechanical normalization changed. All six
declaration shortnames, signatures, premises, and proofs remain identical
under the mapping.

Frozen source SHA-256:
`ed745e97c480b3210e815f721bb28d4908dddd05aed46b73eec19a18e95e5e14`.
The immutable child manifest remains
`493df98c0b9d47c8537cad6cfe54b8c3828c19342341bf4c892c1acbe367aaee`.
The original complete-type/axiom audit and independent semantic review cover
all six declarations. Independent promotion review verified exact reversible
normalization and unchanged preservation files.

`lake build ConjectureD.Analytic.CuspLocalSchurRestriction` completed with
exit 0, 3747 jobs. The new module had no warnings; existing vendor deprecations
were replayed. `/tmp/PowerRestrictionPromotionCheck.lean` checked the four
principal promoted signatures and the threshold axiom closure, exiting 0
with only the standard three axioms. Evidence paths and exact source hashes
are recorded in `/tmp/PowerRestrictionPromotionEvidence.json`; build/check
logs are retained in `/tmp`. No duplicate full export was run. Root's later
full audit remains authoritative for this promoted batch.
