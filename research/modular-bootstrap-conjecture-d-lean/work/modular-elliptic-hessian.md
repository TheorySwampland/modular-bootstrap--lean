# Actual local weak Hessian of the modular operator

The theorem `ModularGradient.laplacian_exists_local_weakHessian` proves local complex weak H² regularity for every vector in the domain of the actual constructed modular Laplacian. Its only inputs are `u : laplacian.domain`, a complex coordinate `z`, and `z ∈ modularInterior`. No weak-solution package, cutoff, Hessian, convergence or regularity witness is assumed.

## Endpoint

For each such point the theorem constructs an open set `V` containing `z`, with compact closure contained in `modularInterior`. The actual original coordinate value and both actual Euclidean weak derivatives belong to ordinary Lebesgue L² on `V`. It constructs four complex fields `H i j`, each in ordinary L² on `V`, satisfying

\[
\int_V (D_i u)\,\partial_j\varphi
=-\int_V H_{ij}\,\varphi
\]

for every real smooth compactly supported test whose topological support lies in `V`. The theorem separately proves ordinary integrability of both displayed test products. Index `i` selects the original weak gradient component, and `j` selects its weak derivative direction. The directions are exactly `![1, Complex.I]`; `ellipticCoordinateGradient` is literally the pair of the existing `coordinateDx` and `coordinateDy` functions.

The original value is never replaced by an unrelated Sobolev representative. The projected H¹ packages are built from that value and its actual proved weak derivatives. The weak-Hessian theorem returns the same gradient functions, and those literal equalities identify the fields differentiated in the final conclusion.

## Construction

`ModularEllipticChart` uses the centered affine coordinate map

\[
(v_0,v_1)\longmapsto z+v_0+i v_1.
\]

The chart and its inverse are smooth and preserve ordinary, unnormalized Lebesgue measure exactly. Their derivative identities send the coordinate basis to `1` and `I`. The product-space norm is not identified with the complex Euclidean norm; no isometry assertion is needed. `ModularEllipticChartWeak` returns actual L² fields and their weak derivative identities through the chart.

`ModularEllipticScalar` projects the existing actual weak-gradient and weak-Poisson identities through a real continuous linear map. Every use of projection through an integral is justified by ordinary integrability first. `ModularEllipticH1` then constructs the external H¹ record on a chart domain contained in a compact interior set and proves its actual weak-Poisson equation. Taking the real and imaginary projections supplies both scalar equations.

The source in those equations is the literal pullback of `coordinateSource u`, namely `(A u)/y²`. The already-proved equation is `−Δu = (A u)/y²`, so its first-order form has the positive source pairing `∫∇φ·∇u = ∫φ(Au)/y²`. The single minus sign in the final weak-Hessian identity comes from differentiating a gradient component. Neither projection nor chart transport introduces a conjugation or Jacobian factor.

`ModularEllipticCubeSelection` chooses a sufficiently small origin-centered triadic cube inside the preimage of the modular interior. Centering the chart at the requested point ensures that its origin lies in the inner half cube, including points that would lie on boundaries of an unshifted fixed grid. The full closed cube has compact image strictly inside the interior.

`ModularEllipticCube` constructs the canonical inner cutoff with radii `1/2, 5/8`, uses the intermediate domain of radius `3/4`, and constructs the outer cutoff with radii `7/8, 15/16`. These fixed strict margins discharge every geometric input of the checked weak-Hessian theorem. `ModularEllipticHessianComplex` recombines the resulting real and imaginary Hessians as actual complex L² fields. The final module applies the estimate to the actual modular packages and returns the fields to the original complex coordinates.

## Provenance

The external theorem and its exact 139-module import closure come from CoarseGraining commit `28ca42c02fd286c8f63a45be3344f6f82d026db3`, under Apache-2.0. The [adopted source record](../vendor/elliptic/README.md) gives the pinned original identities, compatibility patch and integration checks. The archive SHA-256 is `193633b4937ea5ac45500b984aa23b261f89ccb7f8a113be5931e9c344da11ca`; the checked compatibility patch SHA-256 is `8b29bd7aae6d305aa50c2a7a1ab4c599e03a14ca5413cde353ba973c41e1084c`.

The compatibility port preserves the actual general-forcing weak-Hessian theorem's hypotheses and conclusion. Its one changed auxiliary statement adds a measurability premise necessitated by the pinned Lp norm semantics; the sole use proves that premise from actual L² data. Two new private supported-measurability helpers preserve the original arbitrary-support norm identities. No additional mathematical axiom is introduced. The earlier [candidate evidence](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/b2d17308fda1d8f83c4ea431cf5262a1d7ee895d/research/modular-bootstrap-conjecture-d-lean/work/elliptic-candidate/README.md) remains in Git history as the pre-adoption compatibility test.

## Verification

All eight application modules passed their targeted strict builds and complete-type/axiom inspection. The actual final theorem's transitive axiom closure is exactly `propext`, `Classical.choice` and `Quot.sound`. Independent read-only review checked the chart, cube geometry, actual H¹ packages, real/imaginary recombination and terminal original-field theorem without a concrete finding.

The [historical isolated application audit](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/b2d17308fda1d8f83c4ea431cf5262a1d7ee895d/research/modular-bootstrap-conjecture-d-lean/work/elliptic-application/README.md) includes a `pp.all` export of the complete endpoint and its actual coordinate definitions, compiler command and source identities. Its 1,702,587-byte output was retained as a 35,160-byte gzip artifact and checked for exact reconstruction. This records the successful scratch application before promotion. The archived unit's later source/dependency and trust checks retain their separate scope in [STATE.md](STATE.md).

## Scope

This is weak H² regularity on neighborhoods compactly contained in the modular interior. It does not assert a continuous or smooth representative, a classical or symmetric pointwise Hessian, boundary traces, regularity across modular seams, or global cusp estimates. Further source regularity and bootstrap/embedding arguments remain necessary for smoothness. No resolvent continuation or completed central kernel follows from this local result alone.
