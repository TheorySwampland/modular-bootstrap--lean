# Physical bound

[PhysicalBound.lean](../ConjectureD/Analytic/PhysicalBound.lean) proves the F2 growth estimate for the actual nonzero-order kernel defined in [Kloosterman.lean](../ConjectureD/Analytic/Kloosterman.lean). Its hypotheses are exactly the physical-cone inequalities `|(j : ℝ)| ≤ e` and `|(J : ℝ)| ≤ E`, allowing equality and zero energy.

The main endpoint is `ConjectureD.Analytic.norm_higherKernel_physical_le_sqrt`:

```lean
(j J : ℤ) (e E : ℝ)
(he : |(j : ℝ)| ≤ e) (hE : |(J : ℝ)| ≤ E) :
‖higherKernel j J e E‖ ≤ 64 * Real.pi ^ 2 * Real.sqrt (e * E)
```

This conclusion concerns the actual convergent series of finite Kloosterman sums and intact cosine-root product-minus-one brackets. No bound hypothesis for an unspecified kernel is introduced.

## Proof

The standard real cosine inequality `1 - x²/2 ≤ cos x` supplies `‖cosRoot x - 1‖ ≤ x/2` for nonnegative real `x`. Together with `‖cosRoot x‖ ≤ 1`, it bounds the bracket by both `2` and half the sum of its two real arguments. The physical spin inequalities imply `jJ ≤ eE`, giving the term estimates

```text
‖higherKernelTerm j J e E n‖ ≤ 2
‖higherKernelTerm j J e E n‖ ≤ 8π² eE/(n+1)².
```

The arithmetic weight is the actual `kloostermanSum j J n / (n+1)` and has norm at most one. The resulting majorant is `8π² min(1,eE/(n+1)²)`.

[MinSeries.lean](../ConjectureD/Analytic/MinSeries.lean) proves summability and the bound `∑ min(1,x/(n+1)²) ≤ 4√x` for every nonnegative real `x`. Its proof uses the smooth telescoping majorant

```text
min(1,t²/(n+1)²) ≤ 4t²/(n+t) - 4t²/(n+1+t),  t > 0.
```

Finite sums telescope; the nonnegative series is proved summable before its `tsum` is used. The explicit outer factor `2` in `higherKernel` yields `64π²√(eE)`.

## Scalar endpoint

`norm_higherKernel_physical_le_mul` independently establishes

```text
‖higherKernel j J e E‖ ≤ 32π² eE.
```

This follows from the stronger term bound and `∑ 1/(n+1)² ≤ 2`, also proved by a finite telescoping argument in `MinSeries.lean`. In scalar rows or columns it retains linear vanishing in the scalar energy instead of discarding that information into a square-root bound.

## Scope

The continued zero-order Kloosterman-zeta term is absent from `higherKernel` and is not covered by this proof. Neither its continuation nor its joint arithmetic bound is assumed. The rank-one correction, the complete Fourier output, modular continuation, positivity, and the ultimate concrete family remain separate obligations. Negative-energy vacuum seeds do not satisfy the physical hypotheses of these estimates.

## Verification

Run from the research-unit root:

```sh
lake --packages .lake/package-overrides.json build ConjectureD.Analytic.MinSeries
lake --packages .lake/package-overrides.json build ConjectureD.Analytic.PhysicalBound
```

Both build commands exited `0` without warnings with the pinned Lean 4.34.0 and shared mathlib source override. A local `#print axioms` check of both kernel bounds and both series bounds also exited `0`, reporting only `propext`, `Classical.choice`, and `Quot.sound`. The project-wide audit must include these new modules before the delivery's complete dependency and source reports cover them.
