# Analytic cutoff Schur families

`CuspLocalSchurCutoff.lean` defines two actual bounded operator families on
`ModularHilbert` for a real globally smooth compactly supported coefficient
`χ`. Their parameters `L,T : ℝ` are arbitrary; the source is projected by the
actual `modularLowCut (exp T)`.

In namespace `CuspSchurLocal`, `continuedCutoffSchur χ hχ hc L T κ` is
`valueMultiplier χ hχ hc` composed with the actual continued local Schur
response. `continuedCutoffLaplacian` is the bounded family

\[
 M_χ P_T + (1/4-κ^2) M_χ S_{L,T}(κ)
 + (M_{-y^2χ_{xx}}+M_{-y^2χ_{yy}})S_{L,T}(κ)
 -2(M_{yχ_x}G^x_{L,T}(κ)+M_{yχ_y}G^y_{L,T}(κ)).
\]

Here every multiplier is the existing actual continuous linear multiplication
operator; directions `1` and `Complex.I` mean real horizontal and vertical
derivatives. Each second multiplier already includes its minus sign. The
gradient fields are the continued restrictions of gradients before the sharp
output height cut, not derivatives of a sharply truncated function.

The two `_analyticAt_zero` theorems assert analyticity in the bounded-operator
norm at `κ=0`. The proof uses bounded postcomposition, addition, subtraction,
and scalar multiplication of the proved local value/gradient families. The
coefficient maps and source projection are independent of `κ`.

Only `ContDiff ℝ ∞ χ` and `HasCompactSupport χ` are assumed. No interior-support,
height-support, nonnegative-height, or physical inverse premise is needed
for these definitions and analyticity statements. The second family is a
candidate for the actual Laplacian value. Identifying it as that value and
proving actual operator-domain membership require the separate physical
cutoff/height-absorption argument; this module does not assert them.

## Validation

`lake build ConjectureD.Analytic.CuspLocalSchurCutoff` terminated with exit 0,
3536 jobs, and no warnings. The log is `/tmp/CuspLocalSchurCutoffBuild.log`.
The bounded postcomposition proof was also checked independently against the
existing continuation imports.

`/tmp/CuspLocalSchurCutoffAudit.lean` prints the complete types and axiom
closures of all four public declarations and both semantic operator
definitions. It terminated with exit 0 and no diagnostics; all four axiom
closures contain only `propext`, `Classical.choice`, and `Quot.sound`. Output
is retained in `/tmp/CuspLocalSchurCutoffAudit.log`.

An independent read-only review confirms the source projection, spectral
sign, derivative directions, second-coefficient signs, factor two,
postcomposition order, and separation from physical-domain membership.
No prior source, root import, state file, script, or preservation manifest was
changed. The root's later full audit remains authoritative for the batch.
