# Theta continuation

The actual scalar zero-energy Poincaré series now has a constructed continuation, obtained from its determinant-one lattice theta function. The normalized continuation is modular, regular at `s = 1/2`, and zero there. Adding the already convergent energy difference gives canonical scalar-spin seeds for every complex energy. The input spin in this result is exactly `J = 0`; the nonzero-spin continuation and the ordinary Fourier–Laplace output remain open.

## Series

The shared [LatticeHeight module](../ConjectureD/Analytic/LatticeHeight.lean) defines, for an integer row `v : Fin 2 → ℤ`,

```text
Q_z(v) = |v₀ z + v₁|² / Im z.
```

[LatticeTheta.lean](../ConjectureD/Analytic/LatticeTheta.lean) defines the actual sum

```text
latticeTheta z t = ∑' v, exp(−π t Q_z(v)).
```

Its Gaussian majorant comes from the proved coercive lower bound for `Q_z`, followed by the product of two ordinary integer Gaussian sums. `summable_latticeThetaTerm` and `latticeTheta_hasSum` certify convergence for every `t > 0`. The partial sums converge uniformly on every positive-time half-line bounded away from zero. This proves `continuousOn_latticeTheta` on `(0,∞)`.

The nonzero integer rows have a uniform positive energy gap for each lattice. Factoring half of the Gaussian exponent gives exponential decay after subtracting the unique zero-row contribution. `isBigO_latticeTheta_sub_one_rpow` supplies every real-power decay estimate needed by the Mellin functional-equation theorem.

`latticeTheta_smul` proves full modular invariance by the actual integer-row equivalence `v ↦ vᵥ*g`. The normalization uses the Möbius imaginary-part formula and the exact unimodular transformation law of `Q_z`; it does not infer invariance from a formal theta-like symbol.

## Inversion

[ThetaTransform.lean](../ConjectureD/Analytic/ThetaTransform.lean) proves

```lean
∀ (z : UpperHalfPlane) {t : ℝ}, 0 < t →
  latticeTheta z (1 / t) = t * latticeTheta z t
```

The proof specializes the pinned `Complex.tsum_exp_neg_quadratic` to a shifted positive Gaussian. One Poisson transformation rewrites the actual theta series as a twisted rectangular Gaussian double sum. Its phase has norm one, so the product Gaussian majorant proves absolute convergence. Interchanging the two integer coordinates exchanges the two positive Gaussian coefficients and yields the inversion law, including its exact square-root prefactor. The coordinate bridge to the original `Fin 2 → ℤ` sum uses its proved summability.

The relevant pinned Gaussian, Jacobi-theta, infinite-sum, and Mellin declarations were inspected before implementation. No abstract theta inversion hypothesis is supplied to the final result.

## Mellin normalization

[ThetaContinuation.lean](../ConjectureD/Analytic/ThetaContinuation.lean) constructs `latticeThetaFEPair z : WeakFEPair ℂ` from the proved actual theta properties. Its weight, root number, and two constant terms are respectively `1`, `1`, `1`, and `1`. Every analytic field is proved; the record is data for an existing theorem, not an assumption replacing the required construction.

`completedLatticeEisenstein z s` is one half of the resulting continued Mellin transform. Its pole-subtracted version is entire, its two possible poles occur at zero and one with residues `−1/2` and `1/2`, and its functional equation is `s ↦ 1−s`.

For `Re s > 1`, the actual `HasMellin` theorem includes integrability. Termwise Mellin integration, the gamma integral, and the independently proved [lattice-to-coset bridge](lattice-eisenstein.md) establish

```text
completedLatticeEisenstein z s
  = π^(−s) Γ(s) latticeDirichletSeries z s / 2
  = completedRiemannZeta(2s) * complexPoincareSeries 0 0 s z.
```

The factor two comes from the two signs of each primitive row. It is explicitly cancelled by the one-half Mellin normalization, rather than absorbed into an unspecified scalar.

The normalized `scalarEisenstein z s` multiplies this completion by the actual analytic reciprocal `spectralZetaReciprocal (2*s)` from [SpectralScattering.lean](../ConjectureD/Analytic/SpectralScattering.lean). It equals `complexPoincareSeries 0 0 s z` for `Re s > 1`. It is analytic at each point with `Re s ≥ 1/2`, except `s = 1`, and its value at one half is zero because the reciprocal completed zeta has its proved simple zero at one. `scalarEisenstein_smul` proves full modularity through equality of the actual theta functional-equation pairs.

## Scalar seed

[ScalarSeedContinuation.lean](../ConjectureD/Analytic/ScalarSeedContinuation.lean) defines

```text
scalarPoincareContinuation E s z
  = scalarEisenstein z s + complexPoincareEnergyDifference E 0 s z,
continuedScalarSeed E z = scalarPoincareContinuation E (1/2) z.
```

`scalarPoincareContinuation_eq_series` identifies this expression with the original convergent coset series for every complex `E` and `Re s > 1`. The exponent is analytic at every `Re s ≥ 1/2`, except one, and the energy is entire. The continuation and its threshold value are fully modular.

At one half, `continuedScalarSeed_eq_difference` and `continuedScalarSeed_hasSum` identify the seed with the actual absolutely convergent energy-difference series. `continuedScalarSeed_normal_on_compact` and `continuedScalarSeed_tendstoLocallyUniformly` give a summable majorant and local uniform convergence jointly in complex energy and the spatial point. The nonnegative real-energy ray has a compact-spatial uniform `C E` bound. The scalar origin seed vanishes identically. Negative and complex energies are included in the entire-energy and convergence assertions.

## Verification

The final `lake build ConjectureD.Analytic.ScalarSeedContinuation` completed with exit `0` on 2026-09-19, rebuilding the changed theta, transform, continuation, and scalar-seed source. Individual development builds also passed. Separate complete-type and transitive-axiom inspections cover the actual inversion, Mellin/Poincaré equality, normalized continuation, modularity, scalar seed, compact convergence, and growth endpoints. They report only `propext`, `Classical.choice`, and `Quot.sound`.

An independent source review checked the factor-two normalization, convergence domain, `HasMellin` integrability field, reciprocal-zeta endpoint, and scalar seed identification. It found no semantic discrepancy. These checks precede the unit-wide clean build and source-manifest audit and do not replace them.

## Remaining obligation

The new continuation is scalar-spin only. In particular it does not continue the `J = ±1` zero-energy sources needed for the spinning vacuum terms. The explicit Fourier–Laplace measure, scalar threshold coefficient, support, absence of edge atoms, and induced kernel identification are still unproved. Spatial smoothness and the differentiated compact estimates required by the spectral argument also remain separate obligations. No modular Laplacian spectral resolution, outgoing resolvent continuation, pretrace identity, or spatial positivity theorem is supplied by these modules.
