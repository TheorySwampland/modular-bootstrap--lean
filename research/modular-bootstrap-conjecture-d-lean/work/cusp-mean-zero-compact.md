# Compact constrained cusp response

The ambient modular form embedding is not asserted compact. The actual closed
subspace `cuspMeanZeroForm` consists of completed form vectors whose continuous
horizontal average vanishes on the cusp above height one. Its inclusion into the
actual modular Hilbert space is `meanZeroCuspEmbedding`.

## Compactness

[CuspMeanZeroCompact.lean](../ConjectureD/Analytic/CuspMeanZeroCompact.lean)
defines `meanZeroCuspTruncation H` by composing the genuine bounded-height
restriction with the constrained form inclusion. Each truncation is compact by
[the completed modular truncation theorem](modular-truncated.md). For `H ≥ 1`,
the difference from the full constrained embedding has operator norm at most
`1/H`, by the actual cusp-average constraint and completed tail estimate.
The truncations at heights `n+1` converge in operator norm. Closedness of the
compact operators proves `isCompactOperator_meanZeroCuspEmbedding`. No
compactness or finite-dimensionality premise is imposed on the actual space.

## Weak response

[CuspMeanZeroResolvent.lean](../ConjectureD/Analytic/CuspMeanZeroResolvent.lean)
uses the adjoint of that embedding to construct `cuspMeanZeroWeakSolution` and
the ambient response `cuspMeanZeroWeakResolvent = i i†`. It proves compactness,
positivity, selfadjointness, the genuine gradient-plus-mass weak equation against
every constrained form vector, and uniqueness of that weak solution.
[CuspMeanZeroResolventBound.lean](../ConjectureD/Analytic/CuspMeanZeroResolventBound.lean)
tests the actual equation against the solution and applies Cauchy–Schwarz to
prove the response norm is at most one.

The Hilbert space here is the full ambient modular `L²` space. Density of the
constrained form image in an independently specified ambient constraint kernel
is neither assumed nor established. Its orthogonal complement is retained as
the zero response channel in [the spectral decomposition](compact-form-spectral.md).
The [kernel argument](cusp-mean-zero-kernel.md) excludes fixed vectors of the
response; the separate coercivity module builds on that fact. These results do
not establish continuation of the full modular resolvent, its boundary gluing,
or the required continued pretrace formula.

## Verification

All three modules passed targeted Lake builds on the pinned Lean 4.34 and mathlib
environment. Actual types and transitive axioms are included in the unit's
integrated declaration export and clean verification report. Only the standard
logical axioms are allowed. Explicit canonical instance arguments in the
compact-limit and operator-norm proofs resolve Lean elaboration for the nested
closed submodule without adding a mathematical premise.
