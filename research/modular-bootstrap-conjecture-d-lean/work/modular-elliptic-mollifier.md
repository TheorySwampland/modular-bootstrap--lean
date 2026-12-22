# Actual modular weak-equation mollification

The four modules prove a concrete first step toward local elliptic regularity for the actual constructed modular Laplacian. No regularity record, unproved spectral theorem, or external dependency is introduced.

## Checked result

`WeakLaplacianMollifier.lean` defines the ordinary convolution

\[
(\eta*g)(y)=\int_{\mathbb C}\eta(y-t)g(t)\,dt.
\]

For a real smooth compactly supported kernel and an ordinary locally integrable complex function, the pinned differentiation theorem gives both actual directional derivatives. Their sum yields the Euclidean Laplacian identity \(\Delta(\eta*g)=(\Delta\eta)*g\), with convergent ordinary integrals. The reflected test \(\eta(y-t)\) has the same second-order Laplacian as the translated kernel: its two chain-rule minus signs cancel.

The module then localizes an ordinary weak equation \(-\Delta f=h\) to the closed ball of radius \(3r\). Normalized bumps of radius less than \(r\), centered at points in the ball of radius \(r\), give admissible tests supported in the ball of radius \(2r\). Thus their actual smooth convolutions satisfy \(\Delta f_\varepsilon=-h_\varepsilon\) on the inner ball.

`ModularEllipticMollifier.lean` instantiates every weak-equation input with the existing actual modular operator theorem. For `u : laplacian.domain`, the value is its actual coordinate representative and the source is the actual function \((Au)/y^2\). Their compact localizations are proved ordinarily integrable from local integrability on the modular interior.

The endpoint `laplacian_mollified_weak_equation` proves all of the following together:

* The kernel's ordinary integral is exactly one.
* Both mollified value and source are globally \(C^\infty\).
* Both defining convolution integrands are ordinarily integrable.
* The pointwise equation \(\Delta u_\varepsilon=-h_\varepsilon\) holds on the inner ball.

The explicit sequence `ellipticShrinkingBump` has radius \(r/(n+2)\), inner radius half that, and no externally supplied convergence assumption. The final `exists_laplacian_smooth_local_approximation` constructs smooth value/source sequences satisfying the equation and converging almost everywhere to both actual representatives on a neighborhood of every point of `modularInterior`.

## Actual local elliptic input

The later `ModularEllipticLocalL2.lean` and `ModularEllipticWeakPoisson.lean` modules close two application obligations without depending on the external library.

`laplacian_coordinate_fields_memLp_on_compact` proves ordinary Lebesgue \(L^2\) membership of the actual coordinate value, both Euclidean weak derivatives, and \((Au)/y^2\), on every compact subset of the modular interior. The proof cancels the actual inverse-square density in the norm-square integral; continuous inverse height powers are bounded on such a compact chart.

`laplacian_first_order_weak_identity` proves

\[
\int (\partial_x\varphi)D_xu+(\partial_y\varphi)D_yu
=\int\varphi\,(Au)/y^2
\]

for every real smooth compact interior test. It follows by using first derivatives of the test in the existing actual weak-gradient identities, then applying the proved weak-Laplacian equation. `laplacian_first_order_test_integrable` separately certifies ordinary integrability of both pairings.

These are local \(H^1\)/\(L^2\)-forcing inputs, not weak second derivatives or regularity of the original vector. Both promoted modules build cleanly; explicit type inspection and all five audited endpoints use only the standard logical axioms. An independent read-only review confirmed the actual measures, source/gradient representatives, density cancellation, weak-equation sign and ordinary integrability, with no findings.

## Scope

The conclusion concerns genuine smooth approximations. It does not assert smoothness of an arbitrary operator-domain vector: its source is initially only locally integrable (and ultimately has local \(L^2\) control), so such an unconditional smoothness claim would be unjustified. Passing to weak second derivatives needs a uniform interior estimate and a closedness/compactness argument; bootstrapping further needs additional source regularity or an eigenfunction/smooth-potential equation. No global seam, cusp, resolvent-continuation, or kernel-completeness result is inferred.

## Library search

Pinned mathlib has compact-kernel convolution differentiation and almost-everywhere approximation. Its `HarmonicAt.analyticAt` theorem is not a Weyl lemma: `HarmonicAt` already includes a \(C^2\) premise.

A primary external candidate at this stage was [CoarseGraining's genuine local weak-Hessian theorem](https://github.com/scottnarmstrong/CoarseGraining/blob/28ca42c02fd286c8f63a45be3344f6f82d026db3/Homogenization/Sobolev/Foundations/CubeCalderonZygmund/HarmonicInteriorHessian.lean). Its pinned commit is `28ca42c02fd286c8f63a45be3344f6f82d026db3`, with Apache-2.0 licence, Lean 4.33.0, and mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The general \(L^2\)-forcing endpoint is in `CubeNeumannW22CZ/WeakInteriorDQ/LimitHessianPointwise.lean`. It accepts a genuine \(H^1\) weak solution and constructs actual weak \(L^2\) Hessian fields, rather than assuming the desired regularity.

The minimal local import closure contains 139 modules and 56,061 original source lines. Its bounded scratch compatibility port compiled all 139 modules against this unit’s pinned Lean/mathlib, including the actual general-forcing weak-Hessian target. Exact type inspection and its transitive axiom audit reported only `propext`, `Classical.choice`, and `Quot.sound`. The target’s assumptions and conclusion are unchanged.

The candidate compatibility patch changed 19 files. Most edits adapt mathlib APIs. Two substantive points are explicit: a new private supported-measurability proof preserves the original arbitrary-support norm equalities, and one auxiliary convergence estimate takes an a.e. measurability premise necessitated by the pinned norm definition. Its sole caller proves that premise from existing actual L² data, so no premise is added to the target or any downstream theorem. Independent review verified every original/patched source hash, reconstructed the patch exactly, and confirmed this is the only existing declaration-header change.

The [historical candidate evidence](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/b2d17308fda1d8f83c4ea431cf5262a1d7ee895d/research/modular-bootstrap-conjecture-d-lean/work/elliptic-candidate/README.md) preserves the upstream identity/license, exact minimal source list and hashes, compatibility patch, successful compiler output, reproduction commands, and type/axiom output. It records the pre-adoption stage. The library was subsequently [vendored](../vendor/elliptic/README.md), with a further recursion safety repair in the final 20-file patch, and the [actual modular weak-Hessian application](modular-elliptic-hessian.md) was integrated.

At the candidate stage, the local L² and first-order weak-Poisson inputs above were proved, while external matching still required centered measure-preserving coordinate transport to real dimension two, real and imaginary H¹ packaging, and nested cutoff geometry. An arbitrary center must be translated to the origin before selecting a small triadic cube: one fixed triadic grid does not furnish arbitrarily small open neighborhoods of its boundary points. These bridges are supplied by the later modular weak-Hessian application.

## Verification

`lake build ConjectureD.Analytic.ModularEllipticMollifier` passes, building both modules. Explicit type inspection and axiom audits cover the actual convolution Laplacian, reflected signs, localized identity, actual modular endpoint, both almost-everywhere approximation theorems, and the final concrete sequence theorem. Their closures contain only `propext`, `Classical.choice`, and `Quot.sound`.
