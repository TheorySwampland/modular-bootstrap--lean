# Actual local Laplace equation

The constructed modular Laplacian now has its geometric differential expression on smooth compact interior tests and satisfies the corresponding ordinary distributional equation on its full operator domain. Its zero eigenspace is also identified exactly. These results connect the earlier form realization to concrete local PDE and spectral statements.

## Test domain

[ModularLaplacianTest.lean](../ConjectureD/Analytic/ModularLaplacianTest.lean) defines the actual modular Hilbert class `realTest φ` of a real smooth compact test, and its smooth automorphic representative `realTestCore φ` by the already proved normalized periodization. The support is contained in the open fundamental region.

The closed gradient of this test has components `y ∂xφ` and `y ∂yφ`. Applying the actual closed-gradient pairing to the two derivative tests gives the energy representation by `realTestLaplacian φ`. The latter is the sum of the two concrete divergence vectors, so it has an actual finite `L²` norm. This proves membership in the adjoint-gradient domain, rather than assuming every smooth core vector is in the second-order domain.

The checked endpoints are `realTest_mem_laplacian_domain`, `laplacian_realTest`, and `laplacian_realTest_ae`. The last identifies the actual value almost everywhere with

`−y² (∂x²φ + ∂y²φ)`.

There is no additional first-order term in this two-dimensional hyperbolic scalar Laplacian. The proof keeps the real test and conjugate-linear first Hilbert argument consistent throughout.

## Weak equation

[ModularLaplacianDistribution.lean](../ConjectureD/Analytic/ModularLaplacianDistribution.lean) defines `coordinateSource u` to be the transported actual operator value `Au`, divided by `y²`. It proves local ordinary Lebesgue integrability and actual integrability of each displayed compact test product.

`laplacian_weak_identity` says that every actual operator-domain vector satisfies

`∫ φ (Au/y²) dz = −∫ (∂x²φ + ∂y²φ) u dz`

on `modularInterior`. The coordinate value of `u` is the same actual `L²` representative transported through `modularCoordinateEquiv`, not a separately chosen solution.

`weakResolvent_weak_identity` applies both proved inverse identities to the constructed shifted inverse `v = (A+I)⁻¹f`. It yields the actual ordinary equation

`−Δv + v/y² = f/y²`

in distributions. All source, mass and second-derivative test integrals have explicit convergence lemmas. These local statements do not assert classical regularity, a trace at the modular seams, or a global elliptic estimate.

## Zero channel

[Weak-gradient constancy](weak-gradient-constant.md) supplies the missing reverse inclusion in the closed-gradient kernel. [ModularLaplacianKernel.lean](../ConjectureD/Analytic/ModularLaplacianKernel.lean) then proves:

* `laplacian_kernel_eq_constantSpace` and `laplacian_kernel_finrank`: the actual Laplacian kernel is exactly the one-dimensional constant channel.
* `laplacian_meanZero_injective`: equality of operator values forces equality of mean-zero domain vectors.
* `laplacian_range_orthogonal` and `laplacian_range_closure`: the actual range has constant annihilator and closure equal to the mean-zero space.
* `weakResolvent_eq_self_iff`: the fixed vectors of the constructed shifted inverse are exactly constants.

The range-closure proof uses genuine selfadjointness and the exact adjoint-domain criterion. It does not assert that the range is closed or that the unshifted operator has a bounded inverse. Quantitative coercivity and a spectral gap require further arguments.

## Verification

All three modules build against the pinned toolchain. Independent review checked the compact-test domain argument, hyperbolic factor, weak-equation signs and ordinary integral scope. The full unit audit records source identities, complete declarations and transitive axiom closures.
