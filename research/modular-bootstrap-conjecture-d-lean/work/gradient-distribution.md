# Closed modular gradient as a Euclidean weak derivative

The actual graph closure now has ordinary distributional derivatives on the open fundamental region. This does not require a dense-domain hypothesis.

## Endpoint

In `ConjectureD.Analytic.ModularGradient`, for an actual `u : closedGradient.domain`:

- `coordinateValue u` is the coordinate L² representative of u.
- `coordinateDx u` and `coordinateDy u` are the coordinate representatives of the two closed-gradient components divided by height.
- `coordinateValue_locallyIntegrableOn`, `coordinateDx_locallyIntegrableOn`, and `coordinateDy_locallyIntegrableOn` prove their local integrability for ordinary Lebesgue measure on `modularInterior`.
- `coordinateDx_weak_identity` and `coordinateDy_weak_identity` prove the usual integration-by-parts equations against every real smooth compact test supported in that interior. The derivative directions are 1 and I, respectively.
- The test products on both sides are actually integrable, by `coordinateDx_test_integrable`, `coordinateDy_test_integrable`, and `coordinateValue_derivativeTest_integrable`.

The identities are ordinary Bochner integrals of complex-valued functions with respect to `volume.restrict modularInterior`. Real tests are sufficient for a complex-valued distribution; complex tests follow mathematically by real and imaginary decomposition but that extension is not asserted as a separate Lean theorem here.

## Proof

`ModularGradientWeak` supplies the genuine Hilbert pairing identity for the graph closure. The frame test yφ yields φ times the gradient component divided by y after cancellation of the hyperbolic density 1/y². The divergence test −y²∂φ yields −∂φ times the value. Integrability first follows from L² inner-product integrability and then the exact inverse-square measure conversion.

The companion `ModularCoordinateLocal` proves local Lebesgue integrability for every actual coordinate L² representative. On a compact interior subset, multiplication by the bounded continuous factor y² converts the finite-measure hyperbolic L¹ bound into Lebesgue L¹. Division by y preserves local integrability because height is strictly positive in the interior.

## Scope

This is an interior distributional statement for the actual closed operator, with no assumed weak derivative or abstract closed-gradient record. It does not establish Sobolev compactness at side identifications, the cusp estimate, a spectral gap, or domain density. Those remain separate analytic steps. The earlier review of ModularCoordinate, ModularGradientCore, ModularGradientTest, and ModularGradientClosed found no mathematical defect: the quotient is well-defined, the formal divergence and conjugation convention are correct, and the closure is single-valued without silently invoking density.

## Verification

`lake build ConjectureD.Analytic.ModularCoordinateLocal ConjectureD.Analytic.ModularGradientDistribution` passes without warnings. No sorry, added axiom, or native evaluation is used in either module.
