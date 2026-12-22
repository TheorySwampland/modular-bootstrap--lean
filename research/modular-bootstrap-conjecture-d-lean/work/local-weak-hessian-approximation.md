# Local weak-Hessian approximation

This batch constructs a common smooth approximation of meaningful weak-H² data using the already-adopted convex smoothing, then applies the rectangle trace argument to the actual modular Laplacian-domain value. No new dependency or vendor change is required. The adopted source provenance remains in [vendor/elliptic/README.md](../vendor/elliptic/README.md).

## Approximation

[LocalWeakHessianApproximationBase.lean](../ConjectureD/Analytic/LocalWeakHessianApproximationBase.lean) uses the global smooth representative of the convex-domain smoothing at scale εₙ=1/(n+2). Shifting the upstream sequence excludes ε₀=1, so every scale satisfies 0<εₙ<1. The actual weak derivative identity upgrades from almost everywhere to equality on the open domain because both smoothed sides are continuous. Differentiating that local equality gives the literal second derivative identity

DⱼDᵢRεf = (1−ε)² RεHᵢⱼ.

This uses exactly f→gᵢ and gᵢ→Hᵢⱼ as weak derivative inputs; it does not assume a third derivative. The contraction factors are retained. [LocalWeakHessianApproximationLp.lean](../ConjectureD/Analytic/LocalWeakHessianApproximationLp.lean) proves genuine ordinary L² convergence with zero, one, and two such factors. Every norm has the restricted ordinary volume measure, with explicit finite L² membership.

[LocalWeakHessianApproximationComplex.lean](../ConjectureD/Analytic/LocalWeakHessianApproximationComplex.lean) recombines the real and imaginary smoothings into one globally C∞ complex sequence. Its four-convergence theorem has actual first derivatives in directions 0 and 1, and the actual derivative in direction 1 of direction 0. It accepts four L² fields and the six real/imaginary weak identities identifying those fields. In particular, the Hessian convention is H₀₁=∂ᵧ(Dₓf).

[LocalWeakHessianApproximationCoordinate.lean](../ConjectureD/Analytic/LocalWeakHessianApproximationCoordinate.lean) proves the exact measure-preserving conversion between Fin 2 → ℝ and ℝ×ℝ, together with the actual first and ordered second derivative identities. No Jacobian or normalized-volume factor is introduced.

The leaf [LocalWeakHessianApproximation.lean](../ConjectureD/Analytic/LocalWeakHessianApproximation.lean) instantiates all weak identities from two genuine real H1Function values and their HasWeakHessianOn witnesses. Its existence theorem constructs one globally smooth sequence with simultaneous convergence of value, Dₓ, Dᵧ, and ∂ᵧDₓ on every smaller observation set. Its rectangle corollary applies the [rectangle trace bridge](rectangle-trace.md) to produce a continuous representative of the literal combined value on the nondegenerate inner closed rectangle.

## Actual modular application

[ModularEllipticContinuousInput.lean](../ConjectureD/Analytic/ModularEllipticContinuousInput.lean) constructs the two real Sobolev functions and their actual weak Hessians from u : laplacian.domain. It preserves literal identification of their values and gradients with coordinateValue, coordinateDx, and coordinateDy. The centered cube comes from the actual point z∈modularInterior; no fixed-grid boundary exception is introduced.

[ModularEllipticContinuousGeometry.lean](../ConjectureD/Analytic/ModularEllipticContinuousGeometry.lean) supplies a positive closed interior ball and a nondegenerate rectangular neighborhood in that half cube. The centered pair chart preserves ordinary volume exactly.

[ModularEllipticContinuous.lean](../ConjectureD/Analytic/ModularEllipticContinuous.lean) applies the common approximation and rectangle bridge, then transports the continuous limit back through that chart. The final endpoint requires only the actual operator-domain vector and an interior point; it returns an open neighborhood of that point, compact closure inside modularInterior, and a continuous function equal almost everywhere there to the actual coordinateValue.

## Scope

The result is local continuity of the value representative. It does not claim continuity of the merely H¹ gradient or L² Hessian, smoothness of the original field, a differentiated field's membership in the global operator domain, or a uniform graph-norm point-evaluation estimate. The last estimate still needs retained quantitative Hessian control or a proved closed-graph argument. Global continuous-representative gluing and generic local-Poisson application are separate follow-ons.

## Verification

Targeted build of `ConjectureD.Analytic.ModularEllipticContinuous` completed successfully (3443 jobs, including cached dependencies), with all eight new modules compiled. The combined audit of all 64 public declarations exited 0; every declaration used only propext, Classical.choice and Quot.sound. Complete types were printed with pp.all and pp.universes. The [historical audit manifest](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/b2d17308fda1d8f83c4ea431cf5262a1d7ee895d/research/modular-bootstrap-conjecture-d-lean/work/local-weak-hessian-approximation/Audit.json), adjacent `Audit.lean` and losslessly compressed `Audit.log.gz` remain in Git history. They preserve the exact audit source, source hashes, declaration/axiom records and output; the log roundtrip hash was checked.

Independent read-only semantic review passed for every layer, including the final actual application and the final proof-only wrapper delta. The review checked the same centered cube for both projections, literal original value/gradient fields, the nonempty inner rectangle, compact interior closure, exact inverse-chart restricted-volume transport, and the final absence of any extra PDE, smoothing or regularity premise. Review hashes match the source hashes in Audit.json.

At the later checkpoint, all eight source hashes, the audit-source hash, the compressed log hash and the decompressed log hash were checked against the saved manifest and matched; the 64 standard-axiom records and exit status were also verified. This targeted audit retains its original scope. The archived unit's later build and trust checks are described in [STATE.md](STATE.md).
