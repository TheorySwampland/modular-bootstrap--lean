# Spatial orbit kernel

The literal spatial kernel in F4 is now constructed in its convergence half-plane `Re s>1`. Its defining series is absolutely convergent at every pair of upper-half-plane points, has an explicit local summable majorant, and is jointly continuous in the spatial variables. Its ordinary modular row and column masses have the prescribed normalization. This note covers the fixed 96-module follow-up; later operator and weak-PDE packages are outside that scope.

## Normalization

For upper points `z,w`, [`pointParameter` and `pointKernel`](../ConjectureD/Analytic/SpatialPointKernelBasic.lean) are literally

\[
q(z,w)=1+\frac{|z-w|^2}{4\,\Im z\,\Im w},
\qquad k_s(z,w)=\frac14 q(z,w)^{-s}.
\]

The base is positive, so the principal complex power has no branch ambiguity here. The factor `1/4` is independent of `s`. The point kernel is symmetric, jointly real `C∞` in its upper spatial arguments, and invariant under simultaneous `SL(2,ℝ)` action by [`pointKernel_smul`](../ConjectureD/Analytic/SpatialPointKernelCovariance.lean).

[`spatialOrbitKernel_eq_half_tsum_right`](../ConjectureD/Analytic/SpatialOrbitKernelBasic.lean) identifies the actual definition with

\[
A_s(z,w)=\frac12\sum_{\gamma\in SL(2,\mathbb Z)}k_s(z,\gamma w).
\]

The half-weight removes the central pair `γ,−γ`, giving the source's effective `PSL(2,ℤ)` normalization. Inversion and covariance identify the equivalent sum acting on the left variable. Symmetry and modularity in each variable are proved for this same definition. These algebraic `tsum` identities alone do not establish convergence outside the stated half-plane.

The ordinary negative hyperbolic Laplacian of the individual point kernel also satisfies the exact identity

\[
(\Delta-s(1-s))k_s=s^2k_{s+1},
\qquad \Delta=-y^2(\partial_x^2+\partial_y^2),
\]

for every complex `s`, by [`pointKernel_laplacian_recurrence`](../ConjectureD/Analytic/SpatialPointKernelRecurrence.lean). This is an identity for the point kernel; this batch does not pass spatial derivatives through the orbit series.

## Convergence

Whole-half-plane ordinary integrability of the point kernel first supplies summable integral norms for its modular translates. The existing tile theorem counts the full matrix group twice. It yields genuine almost-everywhere absolute convergence of the orbit series, rather than an assumption about the sum.

[`summable_norm_spatialOrbit`](../ConjectureD/Analytic/SpatialOrbitSummable.lean) strengthens this to every `z,w : UpperHalfPlane` whenever `1<s.re`. The proof uses two-sided local comparison of point-kernel norms: summability is locally constant as a predicate in the first point. A witness from the positive modular measure then propagates across the connected upper half-plane. It does not assume that the restricted modular measure has full support throughout the upper half-plane.

[`exists_pointKernel_orbit_joint_majorant`](../ConjectureD/Analytic/SpatialOrbitNormal.lean) fixes a real `σ>1` and a summable sequence

\[
64^\sigma\,|k_\sigma(z_0,\gamma w_0)|
\]

that dominates the actual terms on a neighborhood of `(s₀,z₀,w₀)` with `Re s₀>1`. The accompanying finite-sum theorem proves uniform convergence on that neighborhood. [`continuous_spatialOrbitKernel`](../ConjectureD/Analytic/SpatialOrbitContinuity.lean) proves joint spatial continuity for each such complex `s`, with ordinary measurability corollaries. No continued orbit sum at `s=1/2` follows from these convergence-region results.

## Measure

The volume on `UpperHalfPlane` is the actual hyperbolic measure `dx dy/y²`. [`modularMeasure`](../ConjectureD/Analytic/ModularVolume.lean) restricts it to the standard closed modular fundamental domain. Cayley transport, an ordinary disk integral and real-group invariance prove whole-half-plane integrability and, for real `s>1`,

\[
\int_{\mathbb H} k_s(z,w)\,d\mu(z)=\frac{\pi}{s-1},
\]

in [`integral_pointKernel`](../ConjectureD/Analytic/SpatialPointKernelMassAll.lean). Complex point-kernel integrability holds for `Re s>1` by the exact norm identity with exponent `Re s`.

Ordinary unfolding cancels the tile theorem's factor two against the orbit sum's half-weight. [`integral_spatialOrbitKernel`](../ConjectureD/Analytic/SpatialOrbitKernelBasic.lean) therefore gives the same mass `π/(s−1)` over the modular region, for every fixed upper point and real `s>1`. In that real range the actual sum has nonnegative real value and zero imaginary part. [`integral_norm_spatialOrbitKernel` and its column theorem](../ConjectureD/Analytic/SpatialOrbitReal.lean) prove that both ordinary norm masses equal `π/(s−1)`, with separate integrability proofs.

## Scope

These results construct the convergent spatial object and its normalization needed by F4. Pointwise nonnegative values and symmetric row/column masses do not establish positive semidefiniteness on finite point tests. Within this fixed batch there is no associated bounded or self-adjoint integral-operator theorem, no operator-domain or resolvent identification, and no continued spatial kernel at threshold. The matching Fourier–Laplace identity with the same Poincaré parameter, spectral/pretrace identification, and positivity of `A₁/₂+6` remain separate obligations. Substituting `s=1/2` into the convergence-region mass formula is not a continuation proof.

The canonical F1 seed and ordinary coefficient results are described in [the seed note](poincare-canonical-seed.md) and [the Fourier note](poincare-spinning-fourier.md). The central arithmetic result has its own [F2 note](poincare-central-zeta.md). Source integration, the completed bounded checks and the Owner-directed pause are recorded in [STATE.md](STATE.md), under [the revised verification policy](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/b2d17308fda1d8f83c4ea431cf5262a1d7ee895d/research/modular-bootstrap-conjecture-d-lean/work/verification-policy.md).
