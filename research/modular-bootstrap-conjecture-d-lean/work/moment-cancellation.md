# Moment cancellation

## Result

The generic holomorphic cancellation estimate in construction C2 is now proved for an actual finite real signed measure, with ordinary real raw moments and the exact stated total-variation constant:

\[
\left\|\int F(x)\,d\nu(x)\right\|
\le \nu_{\mathrm{TV}}(\mathbb R) A
\frac{(d/(2R))^{k+1}}{1-d/(2R)}.
\]

The declaration is [`ConjectureD.Analytic.norm_signedIntegral_le_of_holomorphic_real_moments`](../ConjectureD/Analytic/MomentCancellation.lean). Its assumptions are `R > 0`, `A ≥ 0`, `d ≥ 0`, `d/(2*R) < 1`, holomorphy in the open disk with continuity on its closure, the bound `‖F‖ ≤ A` on the boundary circle, concentration of the total variation on `[c-d/2,c+d/2]`, and vanishing real moments through degree `k`. The theorem derives every needed integrability fact from continuity and compact support. It does not assume a Taylor remainder estimate, polynomial approximation property, or integrability of an unbounded test function.

The [declaration audit](moment-cancellation-audit.txt) contains the actual complete type exported from the built environment, including all parameters, along with transitive axiom output. The integral is mathlib's vector-measure integral `∫ᵛ x, F x ∂<•ν`; the measure acts by real scalar multiplication on complex values. `ν.totalVariation.real Set.univ` is the real mass of the Hahn–Jordan total variation. `signedIntegral_eq_jordan` proves that this integral agrees with the difference of ordinary Bochner integrals of the positive and negative Jordan parts.

The companion `norm_integral_sub_le_of_holomorphic_real_moments` treats two arbitrary finite positive measures with equal real moments. Its mass factor is the sum of the positive masses. This equals total variation when the two measures are the Jordan parts; for other decompositions it is a valid upper bound, not an asserted identity.

## Proof

[`MomentCancellation.lean`](../ConjectureD/Analytic/MomentCancellation.lean) defines the actual Taylor coefficient as `(n.factorial : ℂ)⁻¹ * iteratedDeriv n F c`. Cauchy's derivative estimate gives coefficient norm at most `A/R^n`. On a smaller disk of radius `θR`, each term has norm at most `A*θ^n`. Taylor-series convergence and the geometric series give the remainder after degree `k` with exactly `A*θ^(k+1)/(1-θ)`. The real interval specialization substitutes `θ=d/(2R)`.

[`MomentIntegral.lean`](../ConjectureD/Analytic/MomentIntegral.lean) proves the finite binomial change of center, equality of shifted polynomial integrals from equal raw moments, and the finite positive-measure error bound. Its approximation lemmas explicitly take a uniform error hypothesis; the analytic endpoint supplies that hypothesis from the proved Cauchy–Taylor estimate.

[`SignedMomentIntegral.lean`](../ConjectureD/Analytic/SignedMomentIntegral.lean) proves the actual Jordan integral identity, raw and shifted signed polynomial cancellation, the total-variation remainder estimate, and the real-to-complex signed moment conversion. These are used by the signed analytic endpoint. Signed positivity is never assumed.

## Library search

Before implementing the estimate, the pinned mathlib Cauchy, analytic series, infinite-sum, and vector-measure integral sources were searched and their actual declarations inspected. The proof reuses:

* `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le` from `Mathlib.Analysis.Complex.Liouville`.
* `Complex.hasSum_taylorSeries_on_ball` from `Mathlib.Analysis.Complex.TaylorSeries`.
* `hasSum_nat_add_iff'`, `hasSum_geometric_of_lt_one`, and `HasSum.norm_le_of_bounded` for the exact geometric tail.
* `ContinuousOn.integrableOn_Icc` and `Measure.restrict_eq_self_of_ae_mem` for actual integrability.
* `VectorMeasure.norm_integral_le_of_norm_le_const`, `SignedMeasure.totalVariation_eq_variation`, and the signed-measure integral/Jordan APIs.

The imports were tested in the pinned environment. No new library or external calculation was adopted.

## Verification

`lake build ConjectureD.Analytic.MomentCancellation` exits 0 with Lean 4.34.0 and mathlib `5ed2965256430c3649e86755f9576b54eca72435` (3499 jobs in the build graph). This builds the two supporting project modules through imports. The endpoint type/axiom inspection also exits 0. The analytic remainder, both real-moment endpoints, Jordan identity, and real-to-complex signed moment bridge depend only on `propext`, `Classical.choice`, and `Quot.sound`.

The checked source identities are:

| File | SHA-256 |
|---|---|
| `ConjectureD/Analytic/MomentIntegral.lean` | `9675850b748f23da6aad09c84a4bbf3c93add1f81457f35a84efae99ce010fa3` |
| `ConjectureD/Analytic/SignedMomentIntegral.lean` | `cbb8a506314b293b55de47f77af9764cd719d5a947d7a128525b1a077b07a41f` |
| `ConjectureD/Analytic/MomentCancellation.lean` | `ae3a53d9625bc9e49637f4ef9cbbb7ae655a15d0b9ce92714b8f380197352cd4` |

To repeat the declaration check, import `ConjectureD.Analytic.MomentCancellation` in a scratch Lean file, use `#check @ConjectureD.Analytic.norm_signedIntegral_le_of_holomorphic_real_moments`, and use `#print axioms` on the same declaration. Run `lake env lean <scratch-file>` from the unit root. The [recorded audit](moment-cancellation-audit.txt) includes both the signed and positive-difference endpoint types and the five inspected closures.

## Remaining obligation

This completes the generic cancellation estimate, not all of C2 or the counterexample. Applying it to the local repair still requires the actual holomorphic exterior kernel, the fixed inverse and anchor, and circle bounds giving both source exterior estimates. The source's input-coordinate pushforward must also be connected to the signed measure appearing here. No exterior kernel estimate or final spectrum is asserted by these declarations.
