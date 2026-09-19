# Consequence of the explicit constrained gap

`CuspMeanZeroGapNorm` and `CuspMeanZeroGapConsequence` apply to the existing
actual constrained form space and its Riesz response. The geometric premise
is kept explicit in every endpoint that uses it:

\[
 \forall v\in V,\qquad
 M(v):=\|\mathrm{meanZeroCuspEmbedding}\,v\|^2
 \le \tfrac52\|\mathrm{cuspMeanZeroGradient}\,v\|^2=:\tfrac52 E(v).
\]

Together with the actual inherited form norm `M+E`, this gives the squared
embedding bound `5/7`. The response is exactly the embedding composed with
its adjoint, so its operator norm is the squared embedding norm and is at
most `5/7`. The quarter pencil therefore has perturbation norm at most
`(5/4)(5/7)=25/28<1` and is a unit by the Neumann criterion. This deduction
does not use a compactness or an ambient-domain density argument.

The same premise gives
`E−M/4 ≥ (3/28)(E+M)`. The actual quarter weak equation, tested against its
own solution, identifies the response pairing with the real quantity
`E−M/4`. This proves `IsPositive` of the actual ambient response
`meanZeroCuspEmbedding.comp (cuspMeanZeroPencilSolution (1/4))`, and in
particular

\[
 0\le\langle\mathrm{modularConstant},
   \mathrm{meanZeroCuspEmbedding}
   (\mathrm{cuspMeanZeroPencilSolution}(1/4)\,
     \mathrm{modularConstant})\rangle.
\]

The last inequality uses the complex order, hence includes both reality and
nonnegativity of the pairing. It does not assert strict positivity. The
geometric premise must still be supplied by the independent projected-core,
boundary and lower-fiber estimates; these two modules do not assume that
work has already been completed. No scalar cusp form vector at its continuous
spectrum threshold is introduced.

Validation: the aggregate target
`lake build ConjectureD.Analytic.CuspMeanZeroGapConsequence` passes without
warnings (3323 jobs). All ten public declaration types and transitive axiom
closures were checked in `/tmp/AuditCuspMeanZeroGapConsequence.lean`, with
output `/tmp/AuditCuspMeanZeroGapConsequence.out`. Only `propext`,
`Classical.choice`, and `Quot.sound` occur. The complete types retain the
explicit geometric premise; the adjoint norm identity alone is unconditional.
Independent review checked all constants, the test-first inner-product
orientation, actual operator positivity, and the exact constant pairing.
