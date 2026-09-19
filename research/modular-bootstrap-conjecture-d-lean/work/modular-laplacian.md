# Actual modular Laplacian

The concrete modular gradient, its dense automorphic domain, its genuine graph closure and the nonnegative selfadjoint operator `D†D` are now constructed. No closedness, density or selfadjointness hypothesis remains in these application endpoints. This realizes the energy-form stage of X, `app:spectral-resolution`; it does not establish the subsequent spectral continuation or pretrace formula.

## Coordinate

[ModularCoordinate.lean](../ConjectureD/Analytic/ModularCoordinate.lean) uses `modularInterior = UpperHalfPlane.coe '' ModularGroup.fdo`. The literal measure identity `map_coe_modularMeasure` transports the hyperbolic fundamental-domain measure to restricted complex Lebesgue measure with density `1/im(z)^2`. Boundary nullity is proved in the preceding boundary module. `modularCoordinateEquiv` is an actual surjective complex linear isometry between the two `L²` spaces, with explicit almost-everywhere representative identities and ordinary integral transport.

Equality of continuous representatives in the modular `L²` space implies pointwise equality on the open interior. Equal germs then have equal real Fréchet derivatives there; the boundary-null theorem gives the needed almost-everywhere derivative equality. This is the descent argument, rather than an assumed representative-independence premise.

## Gradient

[ModularGradientCore.lean](../ConjectureD/Analytic/ModularGradientCore.lean) defines `smoothCore` using raw functions `F : ℂ → ℂ`, real `C∞` smoothness on the upper half-plane, invariance under every `SL(2,ℤ)` element, and actual `MemLp 2` conditions for the value and the two representatives `y ∂x F`, `y ∂y F`. The gradient target is `WithLp 2 (ModularHilbert × ModularHilbert)`, so its energy is the sum of the two squared norms. The raw scalar function is automorphic; separate scalar automorphy of the frame components is not imposed.

`value_ker_le_coreGradient_ker` proves that the derivative descends to the actual value range. The partial linear map `gradient` is constructed through this quotient, and `gradient_apply_value` identifies its value with the genuine derivatives. The constant function belongs to the domain and has gradient zero.

[ModularGradientTest.lean](../ConjectureD/Analytic/ModularGradientTest.lean) uses real smooth compact tests `φ` supported in the interior. The frame test is `y φ` and its divergence representative is `−y² ∂v φ`. Actual ordinary integration by parts gives their Hilbert pairing with the core value and gradient. The real-valued tests handle the conjugate-linear first Hilbert argument without an omitted conjugation. `frameTest_separates` proves these tests separate ambient vectors.

[ModularGradientClosed.lean](../ConjectureD/Analytic/ModularGradientClosed.lean) extends both pairing identities to the topological graph closure. Every vertical vector in that closure pairs to zero with all frame tests, hence vanishes. Thus `gradient_isClosable` is unconditional, and `closedGradient` is the genuine graph closure, excluding the library's fallback branch. It retains the actual derivative values and constant mode.

[ModularGradientWeak.lean](../ConjectureD/Analytic/ModularGradientWeak.lean) proves the weak identities on this closed domain. Subtracting the actual ordinary average preserves domain and gradient. [The distribution bridge](gradient-distribution.md) further identifies the components divided by height with locally Lebesgue-integrable Euclidean weak derivatives.

## Density

[The periodization proof](modular-periodization.md) constructs a locally finite smooth automorphic extension of every compact interior test. It normalizes the full `SL(2,ℤ)` sum by one half to account for `±I`. The extension agrees exactly with the test on the closed fundamental domain, and its derivatives agree on interior germs. This proves value and derivative `L²` membership, then unconditional `gradient_dense_domain` and `closedGradient_dense_domain` using actual smooth-test density and the coordinate isometry.

Interior tests witness ambient density. The gradient itself is defined on the full smooth finite-energy automorphic core, so the construction does not impose zero boundary values at modular seams.

## Operator

[ModularResolvent.lean](../ConjectureD/Analytic/ModularResolvent.lean) constructs the actual complete graph form space. Its embedding `i` is injective and contractive, and its squared norm is exactly mass plus gradient energy. `weakSolution = i†` satisfies the actual energy-plus-mass equation uniquely. `weakResolvent = i i†` is a positive selfadjoint bounded operator of norm exactly one, fixes constants, preserves the ordinary integral and commutes with the mean-zero projection. Positivity here is Hilbert-operator positivity; no positivity-preserving integral kernel is claimed.

[ModularLaplacian.lean](../ConjectureD/Analytic/ModularLaplacian.lean) applies the previously proved form construction to the actual closed dense gradient. The principal endpoints are:

* `laplacian_isSelfAdjoint`, `laplacian_isClosed`, `laplacian_dense_domain`, and `laplacian_nonnegative`.
* `laplacian_representation`: the operator represents the actual gradient energy.
* `laplacian_domain_iff` and `laplacian_value`: the exact `D†D` domain and value.
* `laplacian_resolvent` and `resolvent_laplacian`: both actual inverse identities for `A+I` and the constructed weak resolvent.
* `laplacian_modularConstant`, `laplacian_integral`, and `laplacian_meanZeroProjection`: constants have value zero, every operator value has ordinary integral zero, and removing the average leaves its value unchanged.

`laplacian_kernel` identifies the kernel with that of the closed gradient, and constants are included in it. The [new weak-gradient constancy proof](weak-gradient-constant.md) now proves the reverse inclusion for the closed gradient. [The local PDE and kernel application](modular-laplacian-pde.md) identifies the actual one-dimensional Laplacian kernel, its range closure, compact-test differential expression and full-domain distributional equation.

## Verification

All new modules build against the pinned Lean/mathlib environment. Independent review checked the coordinate measure, quotient descent, frame/divergence signs, real smoothness, two-copy Hilbert energy, periodization normalization and form/operator domain. The full unit audit supplies the authoritative tested hashes, complete declarations and axiom closures.

Core/cusp compactness, elliptic regularity, boundary trace, rank-one gluing, continuation through continuous spectrum, threshold exclusion and the actual spectral/pretrace normalization remain separate obligations. Neither selfadjointness nor the shifted inverse establishes them.
