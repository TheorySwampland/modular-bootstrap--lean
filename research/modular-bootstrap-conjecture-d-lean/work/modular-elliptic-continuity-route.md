# Local continuity route

This is a read-only implementation proposal, not a proved new result. No Lean source was changed or built during the full audit. The inspected interfaces support the following route from the actual local weak H² theorem to a continuous representative, without new Fourier machinery.

## Rectangle estimate

[IntervalTrace.left_norm_sq_le](../ConjectureD/Analytic/IntervalTrace.lean) already accepts complex-valued functions, continuous value/derivative fields on a closed interval, and the actual derivative identity on its interior. Its constants are `2/length` and `2*length`.

Fix positive widths `h,k` and compact rectangles `R₀,R` such that `[x,x+h]×[y,y+k] ⊆ R` for every `(x,y)∈R₀`. For a smooth complex function, applying the interval estimate in `x`, then in `y` to both `f` and `fₓ`, should give

\[
|f(x,y)|^2 \le
\frac{4}{hk}\|f\|_{L^2(R)}^2+
\frac{4h}{k}\|f_x\|_{L^2(R)}^2+
\frac{4k}{h}\|f_y\|_{L^2(R)}^2+
4hk\|\partial_y f_x\|_{L^2(R)}^2.
\]

Fixed forward intervals avoid first generalizing the existing left-endpoint trace theorem. Integrate the two slice inequalities, use Fubini and enlarge the moving rectangle by nonnegative integral monotonicity. Continuity on the compact rectangle supplies genuine integrability throughout. This does not require differentiation under a parameterized integral or an L²-valued derivative. Relevant pinned APIs include `intervalIntegral.integral_mono_on`, `integral_mono_interval`, `MeasureTheory.setIntegral_prod` and `Measure.prod_restrict`.

The mixed field is precisely `H 0 1 = ∂y(Dx f)` in the existing Hessian convention. No weak Hessian symmetry or third derivative is needed. The first bounded implementation target is **`RectangleTrace.lean`**, proving this estimate and its uniform-Cauchy consequence for differences of smooth functions.

## Existing smoothing route

The smallest available route uses the adopted convex-domain smoothing. These files are already inside the checked 139-module closure; no further external library is needed.

* [SmoothRepresentative.lean](../vendor/elliptic/Homogenization/Sobolev/W1p/ConvexApproxSmoothing/SmoothRepresentative.lean) supplies `convexApproxSmoothRepresentative`, its global smoothness for actual Lᵖ input, and `convexApproxSmoothRepresentative_eq_convexApproxSmoothing_of_mem` on the open bounded convex domain.
* [Continuity.lean](../vendor/elliptic/Homogenization/Sobolev/W1p/ConvexApproxSmoothing/Continuity.lean) supplies `ae_eq_fderiv_convexApproxSmoothRepresentative_apply_basisVec`. Given the actual weak derivative `f → gᵢ` and Lᵖ membership of both fields, it proves `DᵢRεf =ᵐ (1−ε)Rεgᵢ`. It requires a positive closed interior ball and `0<ε<1`.
* [Convergence.lean](../vendor/elliptic/Homogenization/Sobolev/W1p/ConvexApproxSmoothing/Convergence.lean) supplies `tendsto_eLpNorm_sub_zero_unitConvexApproxSequence_of_memLpOn` for `1≤p<∞`, and the companion theorem including one factor `1−ε`.

Both sides of the derivative identity are smooth, so `MeasureTheory.eqOn_open_of_ae_eq` upgrades it to equality on the open domain. Apply the same identity to `gᵢ → Hᵢⱼ`, then differentiate the first local equality. The proposed resulting identity is

\[
D_jD_i R_\varepsilon f=(1-\varepsilon)^2R_\varepsilon H_{ij}.
\]

Apply existing L² convergence separately to `f,gₓ,gᵧ,H₀₁`. Handling the squared scalar factor is a small additional L² estimate; recombine real and imaginary parts and restrict to the fixed rectangle. A focused **`LocalWeakHessianApproximation.lean`** should prove these four simultaneous convergence statements from actual weak derivative data. The second-derivative identity and this packaging have not yet been formalized.

Applying the rectangle bound to approximation differences then gives uniform Cauchy convergence on `R₀`. Pinned `UniformCauchySeqOn`, completeness of `ℂ`, and `TendstoUniformlyOn.continuousOn` yield a continuous limit. Its L² limit agrees almost everywhere with the original field. Continuous equality from a.e. equality on open full-support neighborhoods supplies uniqueness and gluing. A later **`ModularEllipticContinuous.lean`** can instantiate this with the actual local Hessian theorem. This gives continuity of the original H² value; it does not give continuity of its merely H¹ gradient or L² Hessian.

## Literal normalized bump alternative

The project's existing `ellipticShrinkingBump` sequence has proved a.e. convergence, not the needed strong L² convergence for all four fields. `LocalSobolevCompactMollifier.integral_mollify_error_sq_le` assumes classical C¹ input and therefore cannot be applied directly to the rough Hessian field.

Keeping that exact mollifier would require two additional bridges: strong L² approximate-identity convergence for arbitrary L² input, and weak-derivative convolution transfer. Existing `kernelConvolution_fderiv_apply`, `fderiv_reflected_kernel`, and `normed_reflected_kernel_tsupport_subset_ball` nearly assemble the latter. Use a compact localization `closedBall x (3r)`, evaluate on `ball x r`, and require kernel radius `<r`, so every reflected test is supported in `ball x (2r)`. Do not identify the derivative of an indicator extension with the indicator extension of the derivative globally: the boundary term is excluded only by this margin. Young contraction plus smooth L² density, or translation continuity plus Jensen/Fubini, could supply strong L² convergence. The existing convex smoothing avoids both larger additions.

## Point evaluation versus continuity

A continuous representative alone is not a uniform operator graph-norm point-evaluation estimate. The current actual Hessian theorem discarded the quantitative upstream bound; the rectangle estimate still contains `‖H₀₁‖₂`.

Two distinct follow-ons are available:

1. Retain `halfCube_weakHessian_bound` and bound its explicit terms uniformly on a fixed chart by the actual value, gradient and source norms. Height bounds and the operator energy identity can then control these by `‖u‖+‖Au‖`.
2. Prove that the unique local representative is linear and has closed graph into `C(K,ℂ)`, then use `LinearMap.continuous_of_seq_closed_graph` or `ContinuousLinearMap.ofSeqClosedGraph`. The existing `Dirichlet.gradientGraph laplacian` is the correct complete domain: `gradientGraph_completeSpace` applies using `laplacian_isClosed`, and its norm square is `‖u‖²+‖Au‖²`. The inherited L² norm on `laplacian.domain` is not a substitute.

For the second route choose `K` as a nondegenerate closed rectangle, the closure of its interior. Graph convergence gives local L² convergence; uniform convergence in `C(K)` gives the same L² limit; a.e. equality on the full-support interior and continuity then identify the limit on all of `K`. An arbitrary thin compact set does not support that identification from its restricted L² class alone. Smaller compact targets can subsequently be reached by restriction. Both routes need the actual uniqueness/linearity proof; neither uniform estimate is currently proved.

## Generic local Poisson input

The current final wrapper assumes `u : laplacian.domain`. Differentiating a local solution does not prove that its derivative belongs to that global operator domain. A reusable **`LocalWeakPoissonHessian.lean`** should instead accept an open planar domain, actual locally L² value/gradient/source fields, their genuine weak-first-derivative identities, and the ordinary local weak-Poisson equation. The existing scalar projection, centered chart, canonical cutoff and complex recombination proofs can then be factored around those inputs. This is a local PDE theorem; its hypotheses must be proved for each new application.

In particular, `cuspMeanZeroPencilSolution_equation` presently tests only against `cuspMeanZeroForm`. It does not itself establish the unrestricted local test equation required by elliptic regularity. Local test admissibility or the appropriate projected forcing identity must first be proved. Do not infer full Laplacian-domain membership, differentiated-source L² regularity, or regularity across the height-one constraint interface from the constrained variational equation alone.
