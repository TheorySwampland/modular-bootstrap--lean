# Quantile

## Status

[Quantile.lean](../ConjectureD/Quadrature/Quantile.lean) constructs the actual cumulative distribution and inverse quantile from a positive continuous normalized density on a compact real interval. It proves the joint continuity, exact integral substitution, and sharp midpoint estimate needed by C4's quantile route. A prescribed-moment density family and the final fixed-point application remain separate obligations.

## Construction

For a real density `ρ` continuous and strictly positive on `Icc a b`, with `a ≤ b` and `∫ x in a..b, ρ x = 1`, `cumulative ρ a x` is the actual interval integral `∫ t in a..x, ρ t`. Positivity of each nontrivial interval integral makes this strictly increasing. Primitive continuity and the intermediate value theorem prove surjectivity onto `[0,1]`.

`cumulativeOrderIso` packages this map as `Icc a b ≃o Icc 0 1`. Its `.toHomeomorph` is the associated interval homeomorphism supplied by mathlib's order topology. `quantile` is its actual inverse, extended constantly outside `[0,1]` by `Set.projIcc`. The proofs establish both inverse identities, continuity, strict monotonicity on `[0,1]`, endpoint values `a` and `b`, and membership in `[a,b]` for every real argument.

`cumulative_joint_continuous` applies to an arbitrary topological parameter space `P`. Its only density premise is `ContinuousOn (Function.uncurry density) (Set.univ ×ˢ Set.Icc a b)`. The endpoint moves continuously, including at `a` and `b`. The proof changes variables to the fixed interval `[0,1]`, curries the jointly continuous integrand into the space `C(Icc 0 1, ℝ)`, and composes with a proved Lipschitz integral functional. No uniform lower bound or first-countability premise is required.

`quantile_joint_continuous` additionally assumes `CompactSpace P` and `T2Space P`, together with positivity and unit mass for every parameter. The actual map `(p,x) ↦ (p,cumulative (ρ p) a x)` is a continuous bijection between compact Hausdorff spaces and therefore a homeomorphism. Its inverse is definitionally the previously constructed quantile in each fibre. Thus inverse continuity is proved from the density premises; no continuous inverse or quantile-selection assumption is supplied.

## Integral and midpoint

`cumulative_hasDerivAt` proves the fundamental-theorem derivative on `(a,b)`. The library's nonnegative-derivative substitution theorem then proves

\[
\int_0^1 f(Q(t))\,dt=\int_a^b f(x)\rho(x)\,dx.
\]

`integral_quantile` states this exact identity. For a continuous test function on `[a,b]`, `intervalIntegrable_comp_quantile` and `intervalIntegrable_mul_density` separately prove convergence of both sides; the application does not depend on totalized values of divergent integrals.

`quantile_midpoint_error` connects this substitution to the existing variation estimate. For every positive natural `n` and every continuous test function of bounded variation,

\[
\left|\frac1n\sum_{i=0}^{n-1}f\!\left(Q\!\left(\frac{i+1/2}{n}\right)\right)
-\int_a^b f(x)\rho(x)\,dx\right|
\le\frac{\operatorname{Var}_{[a,b]}(f)}{2n}.
\]

The nodes are values of the constructed quantile and belong to the original interval. `quantile_midpoint_continuous` proves continuity of each resulting scalar sample functional in the compact density parameter. Applying this coordinatewise gives the continuous approximate moment map once an actual prescribed-moment density family is supplied.

## Library reuse

The relevant declarations were inspected in the pinned mathlib sources before implementation:

* `intervalIntegral.integral_pos` requires an ordered nontrivial interval, continuity, nonnegativity on its half-open interior, and positivity at one point.
* `intervalIntegral.continuousOn_primitive_interval'` takes an `IntervalIntegrable` function and a basepoint in the closed interval.
* `ContinuousOn.surjOn_Icc` gives the intermediate-value surjectivity between endpoint values on an order-connected domain.
* `StrictMono.orderIsoOfSurjective` constructs the order isomorphism from strict monotonicity and surjectivity.
* `ContinuousMap.continuous_of_continuous_uncurry` proves continuity into the compact-open function space from joint continuity.
* `intervalIntegral.smul_integral_comp_mul_add` provides the affine substitution used for the moving endpoint.
* `Equiv.toHomeomorphOfContinuousClosed` and `Continuous.isClosedMap` prove joint inverse continuity on the compact parameter product.
* `intervalIntegral.integral_comp_mul_deriv_of_deriv_nonneg` takes continuity of the cumulative function on the closed interval and its nonnegative derivative on the open interval. It permits the exact substitution without assuming differentiability at the endpoint of a merely continuous-on density.

## Verification

From the research-unit root, run `lake build ConjectureD.Quadrature.Quantile`. The targeted build uses the project's pinned Lean 4.34.0 and mathlib revision. Declaration inspection of the constructed quantile, inverse identities, joint-continuity theorem, substitution theorem, integrability lemmas, and both midpoint theorems reports only `propext`, `Classical.choice`, and `Quot.sound`. No new mathematical axiom, native evaluation, or computational input is introduced. The unit's full verification report remains the authority for the integrated source manifest and endpoint audit.

## Remaining obligation

This module accepts an actual continuous positive probability density family. It does not construct that family from the abstract signed polynomial functional in C4, establish the functional's interior reserve, or conclude that any midpoint nodes have exactly the requested moments. Those steps and their integration with the fixed-point theorem remain necessary.
