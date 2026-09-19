# Actual physical Schur inverse

The five modules ending in [CuspSchurOperator](../ConjectureD/Analytic/CuspSchurOperator.lean) promote the preserved scalar-gluing snapshot. Their durable namespace is `ConjectureD.Analytic.CuspSchur`; declaration basenames are unchanged.

`CuspSchurForm` proves the test-first pairing and actual V/W/constant test spanning. `CuspSchurAlgebra` keeps scalar response equations and uniqueness as separate explicit premises. `CuspSchurPhysical` instantiates the genuine scalar pencil response, removing those premises. `CuspSchurOperatorBridge` connects the full weak equation to the true modular Laplacian domain; `CuspSchurOperator` proves both inverse identities.

The main maps are `actualSchurSolution z : ModularHilbert →L[ℂ] FormDomain` and `actualSchurResolvent z : ModularHilbert →L[ℂ] ModularHilbert`. For `z.im ≠ 0 ∨ z.re < 0`, the source map uniquely solves the full test-first equation, its embedded value lies in `ModularGradient.laplacian.domain`, and the latter map is a left and right inverse of `A−z`. At `z=−1`, both agree with the original shifted Riesz maps. The totalized definitions outside this region carry no asserted inverse identity.

For `B` the sum of the actual V and W responses, the literal constant coordinate has

\[
D(z)=-z\pi/3-z^2\langle1,iB(z)1\rangle,\qquad
c=\frac{\langle1,f\rangle+z\langle1,iB(z)f\rangle}{D(z)}.
\]

No conjugate of `z` occurs in this test-first formula. Nonvanishing on the stated region follows from actual form energy and the trace-one homogeneous correction.

## Validation

All eight preserved Schur source/note/audit hashes match `.lake/scalar-gluing-next/manifest.json`. Canonical Algebra source SHA-256 is `943d89e8c6ac335d22fa0654277d2b14e6b26257a2e46ab7a94c022362a1964a`; Actual source is `2a3e97aaf6398b223aefc0b157c68ed00bb8cb2e1055600e229de3579b61223d`. Independent promotion comparison confirms every declaration and proof is preserved; only namespace, module boundaries, imports and documentation changed. The prior mathematical reviews therefore apply unchanged.

Targeted `lake build ConjectureD.Analytic.CuspSchurOperator` passed without warnings (3418 jobs). Focused complete-type and axiom inspection of 13 endpoints passed with only `propext`, `Classical.choice`, and `Quot.sound`; local evidence is `/tmp/CuspSchurPromotionAudit.lean` and `.log`. Root owns the later integrated clean audit.

## Threshold route

The separate actual constant-response identification for `Re κ>0`, together with its ordinary pairing, gives the scalar term `1/(κ+1/2)^2` in the Schur denominator at `z=1/4−κ²`. A continued scalar denominator near `κ=0` must use this rational pairing explicitly. It must not evaluate the totalized W pencil at `z=1/4` and call that a continuation.

The actual gap now supplies V regularity and nonnegative constant pairing at `1/4`. The continued denominator at zero is

\[
-\pi/12-\tfrac1{16}\bigl(\langle1,iV(1/4)1\rangle+4\bigr),
\]

which is strictly negative. Analyticity of the V response gives local scalar nonvanishing. This is a scalar continuation route only: the explicit threshold profile behaves as `4 sqrt(y)−4` and has divergent unweighted mass/energy. No W-valued continuation at `κ=0`, continued full kernel, or threshold spectral jump is proved by this batch.

## Scalar denominator endpoint

[CuspSchurDenominator](../ConjectureD/Analytic/CuspSchurDenominator.lean) now defines `continuedDenominator κ` directly from the actual constrained constant pairing and the polynomial contribution `−(κ−1/2)^2`. The W response is absent from this definition. `actualSchurDenominator_eq_continued` proves agreement on `Re κ>0` using the actual constant-response pairing and exact cancellation; scalar agreement needs no V-unit assumption.

`continuedDenominator_zero` gives the exact displayed threshold value above. `continuedDenominator_zero_re_neg` and `_zero_ne_zero` require the explicit nonnegativity of the actual V quarter pairing. These do not assert an actual W form vector at threshold. [CuspSchurDenominatorAnalytic](../ConjectureD/Analytic/CuspSchurDenominatorAnalytic.lean) proves analyticity at every actual constrained unit, its threshold specialization, and local nonvanishing under the explicit quarter-unit and pairing premises. `CuspMeanZeroGap` now supplies their actual geometric discharge. The two new modules build without warnings; the seven theorem endpoints and literal definition passed a focused type/axiom audit with only the standard three axioms (`/tmp/CuspSchurDenominatorAudit.lean` and `.log`).

Independent reviews passed the cancellation, physical identity scope, threshold signs, and complex-linear analytic functional. The conditional denominator modules are frozen. [CuspSchurThreshold](../ConjectureD/Analytic/CuspSchurThreshold.lean) now discharges both premises with the actual geometric gap. Its six public corollaries prove a negative real part and nonzero value at threshold, scalar analyticity and local nonvanishing, an analytic reciprocal, and nearby nonvanishing of the actual physical Schur denominator. Their types carry no remaining gap, unit, or positivity premise.

The final threshold leaf built without warnings (3450 jobs). Its six complete endpoint types and axiom closures passed inspection with only the standard three axioms; evidence is `/tmp/CuspSchurThresholdAudit.lean` and `.log`. These are scalar statements, not a W-valued continuation or an unweighted full resolvent at threshold.

Independent final review passed unconditional premise discharge and all six scalar scope boundaries. All owned Schur proof sources are frozen; no build or audit process remains live.
