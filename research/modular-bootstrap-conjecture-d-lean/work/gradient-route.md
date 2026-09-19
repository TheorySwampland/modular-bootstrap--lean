# Route to the actual modular gradient

The shortest remaining closability argument uses a dense formal divergence domain and [DirichletCore.gradient_isClosable_of_formalAdjoint](../ConjectureD/Analytic/DirichletCore.lean). It does not need a new spectral theorem, a general Sobolev library, or a postulated closed gradient. The concrete local ingredients described below now compile, but the actual automorphic core and its modular-coordinate transport have not yet been constructed.

## Local result

[GradientLocalIBP.lean](../ConjectureD/Analytic/GradientLocalIBP.lean) proves integration by parts for complex-valued functions on an open subset `U` of the complex plane, using real Fréchet derivatives. The hypotheses are `ContDiffOn ℝ 1 f U`, a globally `ContDiff ℝ 1` test `g` with compact support contained in `U`, and an arbitrary direction `v : ℂ`. All three product-integrability obligations are discharged from compact support and local continuity. The endpoint is the actual identity

`∫ z in U, fderiv ℝ f z v * g z = -∫ z in U, f z * fderiv ℝ g z v`.

The pinned library supplies the substantive multidimensional theorem `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable` in `Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts`. Its differentiability hypotheses are local to the support of the other factor. Thus there is no need to extend an automorphic function smoothly across the real axis or introduce a cutoff of that function.

[GradientLocalHyperbolic.lean](../ConjectureD/Analytic/GradientLocalHyperbolic.lean) defines `localHyperbolicMeasure U` as restricted complex Lebesgue measure with density `1 / im(z)^2`. On an upper-half-plane region it proves both ordinary integrability and the exact weight-cancellation identity for the directional gradient `y ∂_v f` tested against `y g`:

`∫ (y ∂_v f)(y g) dμ = -∫ f (y² ∂_v g) dμ`.

The directions `v = 1` and `v = Complex.I` are the horizontal and vertical coordinate derivatives. This is a bilinear identity. To obtain the Hilbert formal-adjoint identity, apply it to the complex conjugate of the core function and commute the real derivative with `Complex.conjCLE`.

[GradientLocalDensity.lean](../ConjectureD/Analytic/GradientLocalDensity.lean) proves that smooth compactly supported real tests separate complex `L²` vectors on any full-measure open set for a locally finite measure. `localTestSpan_dense` proves density of their complex linear span. `weightedLocalTest_L2_eq_zero` also permits a continuous nonvanishing local multiplier, without global boundedness or a weighted `L²` hypothesis. These use the exact pinned declaration `IsOpen.ae_eq_zero_of_integral_contDiff_smul_eq_zero` from `Mathlib.Analysis.Distribution.AEEqOfIntegralContDiff`, together with `MemLp.locallyIntegrable`. The ordinary Hilbert test pairing is identified by `localRealTestL2_inner`.

## Representation

Use raw functions `F : ℂ → ℂ` with `ContDiffOn ℝ ⊤ F upperHalfPlaneSet`. Restrict their values and real directional derivatives to `UpperHalfPlane` only when forming the actual `ModularHilbert` vectors. This keeps the local calculus APIs directly applicable. The existing default upper-half-plane manifold structure is complex; using its complex `ContMDiff` smoothness would impose holomorphic regularity, which is unsuitable for general spectral functions. Requiring global smoothness of `F` on all of `ℂ` would also impose unnecessary real-axis behavior.

The scalar automorphy requirement is the full equality `F (γ • τ) = F τ` for every `γ : SL(2,ℤ)` and `τ : UpperHalfPlane`. The two gradient representatives are

* `τ.im * fderiv ℝ F (τ : ℂ) 1`;
* `τ.im * fderiv ℝ F (τ : ℂ) Complex.I`.

Their codomain is the Hilbert direct sum `WithLp 2 (ModularHilbert × ModularHilbert)`, whose squared norm is the sum of the component squared norms. The raw product norm is unsuitable for this energy identity. The scalar function is automorphic; its gradient components in the chosen frame need not separately be scalar automorphic functions.

A viable smooth finite-energy core consists of the invariant functions above whose value and two gradient representatives belong to the actual modular `L²` spaces. It includes the constant function. An alternative is the smooth core compactly supported on the quotient, followed by a proved cusp-cutoff approximation for the constant. Identifying either choice with the intended geometric form requires an actual density argument, rather than a name for a subspace.

## Remaining construction

1. Let `U = UpperHalfPlane.coe '' ModularGroup.fdo`. Prove the coordinate-measure equality `Measure.map UpperHalfPlane.coe modularMeasure = localHyperbolicMeasure U`, using the actual volume density and the separately proved boundary-null result. The useful pinned interfaces are `UpperHalfPlane.volume_def`, `UpperHalfPlane.volume_eq_lintegral`, `UpperHalfPlane.measurableEmbedding_coe`, `ModularGroup.coe_fdo`, and `ModularGroup.isOpen_fdo`. Representatives can be transported through `UpperHalfPlane.ofComplex`; a full `Lp` isometric equivalence is optional, with `Lp.compMeasurePreserving` available if useful.
2. Parameterize compactly supported formal-adjoint vector tests as `Φ = (y η₁, y η₂)`, with smooth complex tests `η₁,η₂` supported in `U`. Define their divergence image by `SΦ = -y²(∂x η₁ + ∂y η₂)`. The compiled local hyperbolic identity proves the Hilbert adjoint relation after conjugation and coordinate transport. This parametrization avoids differentiating a reciprocal of `y`. In terms of arbitrary smooth components `Φ₁,Φ₂`, the same divergence is `-y ∂x Φ₁ - y ∂y Φ₂ + Φ₂`; the last term must not be omitted.
3. Prove density of the test-vector domain in the two-copy Hilbert space using `weightedLocalTest_L2_eq_zero` with multiplier `y`, which is continuous and positive on `U`. Test and divergence representatives have compact support, so their actual `L²` membership follows from continuity and locally finite measure. Prove independence of representatives through the same distribution-separation argument before defining the partial linear maps.
4. Define the actual gradient on the smooth automorphic core and obtain its densely defined formal adjoint from step 2. Apply `gradient_isClosable_of_formalAdjoint`, then the already compiled graph-closure and `D*D` construction. This proves closability; it does not presuppose it in a record.
5. Prove density of the scalar automorphic core in `ModularHilbert`. The compiled complex-coordinate local density theorem supplies density of smooth tests supported strictly inside `fdo` after the coordinate transport in step 1; a smooth-density endpoint directly in `ModularHilbert` has not yet been proved. The existing modular interior continuous-function density result does not supply smoothness. These smooth tests must then be extended automorphically. Periodization is a concrete route: the pinned `Mathlib.NumberTheory.ModularForms.ProperlyDiscontinuous` supplies `properlyDiscontinuousSL2ZRange`, and `finite_disjoint_inter_image` makes translates of a compact support locally finite. `ModularGroup.eq_one_or_neg_one_of_mem_fdo_mem_fd` gives uniqueness up to the central elements. A sum over `SL(2,ℤ)` counts `±I` twice and needs normalization by two; working over its projective quotient is another option. Real smoothness of the fractional-linear action gives smoothness of the locally finite sum. This periodization has not yet been implemented.

Interior tests serve as the dense formal-adjoint domain and as witnesses for `L²` density. Closing the gradient defined only on bare zero extensions from `C∞c(fdo)` would impose artificial Dirichlet conditions at modular seams and can exclude the constant channel. It is not the intended automorphic form domain. The general pinned `MemLp.exist_eLpNorm_sub_le` and `Lp.dense_hasCompactSupport_contDiff` from `Mathlib.Analysis.Normed.Lp.SmoothApprox` do not by themselves enforce support inside `U`, automorphy, or graph-norm density.

## Verification

`lake build ConjectureD.Analytic.GradientLocalIBP ConjectureD.Analytic.GradientLocalHyperbolic ConjectureD.Analytic.GradientLocalDensity` checks the local ingredients against the pinned library. Each module built successfully. The principal endpoints in all three modules were also inspected with `#print axioms`; only `propext`, `Classical.choice`, and `Quot.sound` occurred. An additional import/declaration check for the listed integration, distribution, smooth-approximation, proper-action, modular-domain and coordinate-measure APIs passed. Missing caches for `Mathlib.NumberTheory.ModularForms.ProperlyDiscontinuous` and its proper-action dependencies were built from the pinned sources. No actual modular gradient, its closability, or its spectral decomposition is claimed by these local modules.
