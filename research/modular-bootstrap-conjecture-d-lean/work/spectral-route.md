# Spectral continuation route

The [theta/Mellin construction](theta-continuation.md) proves the canonical scalar-spin seeds, actual automorphy and regularity at one half. The [horizontal Fourier construction](eisenstein-fourier.md) now proves the actual constant coefficient and its threshold derivative, using uniform-norm analytic continuation and ordinary integrals. The [modular Hilbert geometry](modular-hilbert.md), [closed-gradient operator construction](dirichlet-form.md), and [scalar cusp Green formula](cusp-green.md) also supply concrete steps below. The [nonconstant coefficient and threshold Bessel formula](eisenstein-nonconstant.md), [actual modular Laplacian and shifted inverse](modular-laplacian.md), and [compact-source scalar Green solution](cusp-green-solution.md) are now proved. Spatially uniform Fourier reconstruction and the modular spectral/gluing stages remain unproved.

The pinned X source was inspected at commit `09655955244e982cae6344d1ccfdc423b6e14277`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`, in full for `app:eisenstein`, `app:spectral-resolution`, and `app:poincare-continuation`. This note records a new checked arithmetic component and a compatible external operator-theory candidate. Neither establishes the continued automorphic seed or spatial positivity.

## Checked scattering component

[SpectralScattering.lean](../ConjectureD/Analytic/SpectralScattering.lean) uses the actual pinned mathlib `completedRiemannZeta₀` and `completedRiemannZeta`. Write `Λ₀` for the entire pole-removed function. The module defines

```text
spectralXi(s) = s(s−1)Λ₀(s) + 1,
spectralZetaReciprocal(s) = s(s−1)/spectralXi(s),
spectralScattering(s) = [s/(s−1)] spectralXi(2s−1)/spectralXi(2s),
spectralFourierFactor(s) = 2 spectralZetaReciprocal(2s).
```

`spectralXi` is twice the conventional Riemann xi function; its values at zero and one are both one. Away from the two poles, it equals `s(s−1)Λ(s)`. The module proves its entire dependence and reflection law, then uses mathlib's actual zeta zero-free-line theorem to prove nonvanishing for `Re s ≥ 1`.

`spectralScattering_eq_completedZeta_quotient` proves agreement with `Λ(2s−1)/Λ(2s)` when `s` is different from zero, one half, and one. `spectralScattering_analyticAt` proves analyticity at every `Re s ≥ 1/2`, except `s = 1`. In particular `spectralScattering_half` is exactly `−1`. `completedZeta_scattering_quotient_tendsto_half` proves the limit of the original quotient through the punctured threshold is `−1`; it does not read off the totalized completed-zeta values at their poles. `spectralScattering_one_sub` proves the reciprocal reflection law.

The reciprocal completed zeta has value zero and derivative one at one. Consequently `spectralFourierFactor` has value zero and derivative four at one half, with the exact normalization `2/Λ(2s)` away from its endpoint. These are the arithmetic factors in X's proposed Eisenstein Fourier expansion. The Fourier expansion itself has not been proved here.

The library declarations were checked directly in pinned source before reuse: `completedRiemannZeta_eq`, `differentiable_completedZeta₀`, `completedRiemannZeta₀_one_sub`, and `riemannZeta_ne_zero_of_one_le_re`. The [official zeta documentation](https://leanprover-community.github.io/mathlib4_docs/Mathlib/NumberTheory/LSeries/RiemannZeta.html) was also inspected. Local pinned declarations govern the proof.

## External checked candidate

Web research located [Spectra](https://github.com/adambornemann-glitch/Spectra) at commit `8dbaaf6728d1342ae16acf79fd7eef7c59b37e63`. Its [unbounded-resolvent module](https://github.com/adambornemann-glitch/Spectra/blob/8dbaaf6728d1342ae16acf79fd7eef7c59b37e63/Spectra/Resolvent/Meromorphic.lean) and 12 project dependencies compiled against this unit's Lean `4.34.0` and pinned mathlib. The only patch changed an unnecessarily broad import in `Resolvent/Defs.lean`: `Mathlib.Probability.Distributions.Gaussian.Real` became `Mathlib.Analysis.Normed.Algebra.Spectrum` and `Mathlib.Analysis.Complex.Norm`. No proof changed.

`Spectra.Resolvent.resolventOf_analyticOnNhd` proves analyticity of a partially defined operator's actual bounded inverse on its resolvent set. `IsResolvent` requires both inverse identities and range containment in the operator domain. `mem_resolventSet_of_im_ne_zero` supplies existence away from the real axis for an actual self-adjoint operator. These and three inverse/identity declarations have only the standard logical axioms in their checked closure.

The scratch build, source list, full types, and axiom output are at `/tmp/lacia-spectra-meromorphic-v434-20260919/`. This candidate has not been vendored or imported into the unit. Analyticity on the resolvent set does not imply meromorphic continuation through continuous spectrum.

The larger [Spectra spectral theorem](https://github.com/adambornemann-glitch/Spectra/blob/8dbaaf6728d1342ae16acf79fd7eef7c59b37e63/Spectra/SpectralTheory/ResolventForm.lean) was inspected but not compiled: its source closure has 73 project modules. Its endpoint assumes self-adjointness and produces a genuine projection-valued measure with a resolvent representation. A secondary [compact-self-adjoint spectral theorem](https://github.com/abenenson/compact-spectral/blob/72cd62dbdd4c397d26fc0c5777d60fea2211e938/CompactSpectral/Analysis/InnerProductSpace/CompactSelfAdjoint/SpectralTheorem.lean) at commit `72cd62dbdd4c397d26fc0c5777d60fea2211e938` was source-inspected only. Neither repository supplied an automorphic Eisenstein or modular Laplacian implementation in the inspected source.

## Concrete dependency order

1. The actual scalar theta/Mellin family, common-region equality, and automorphy are proved. Its ordinary constant Fourier coefficient is now exactly `y^s+φ(s)y^(1-s)`, and its threshold derivative coefficient is `sqrt(y)*(2log(y)+φ'(1/2))`. The nonconstant coefficient now has a genuine entire theta Mellin formula and exact threshold derivative `4sqrt(y)d(|j|)K₀(2πy|j|)`, including the ordinary integral and differentiation proof. Complete spatially uniform estimates, Fourier reconstruction and full cusp asymptotics. The actual Bessel integral convergence and explicit large-argument bounds are proved in [bessel.md](bessel.md).
2. The actual modular Hilbert space, area `π/3`, constant projection, boundary nullity and interior ambient density are proved. The [concrete modular gradient and Laplacian](modular-laplacian.md) now have proved well-definedness, dense smooth automorphic domain, closability, nonnegative selfadjoint realization, exact `D†D` domain and actual shifted inverse. Closed-domain weak-gradient constancy and further local regularity remain. The checked external resolvent component can now take this actual operator as input if adopted. Interior compact support is useful for ambient density and divergence testing, but its closure alone would impose incorrect Dirichlet seams.
3. Prove the core/cusp compactness needed by the scalar Dirichlet cut, including local compact Sobolev embedding and the nonzero-mode tail estimate. The [scalar coordinate calculation](cusp-coordinate.md) now proves the actual norm substitution `f₀(y)=sqrt(y)u(log y)` and differential expression `−u''+u/4`. The [actual scalar Green formula](cusp-green.md) is entire in `κ`, has threshold value `min(t,u)−t₀`, satisfies the off-diagonal equation and the derivative jump. The [actual integral solution](cusp-green-solution.md) for continuous compact sources now has zero boundary trace, the forced ODE and outgoing decay for `Re κ>0`. Full operator-domain identification, gluing and uniform continuation remain to be proved.
4. Prove the rank-one gluing formula from the two boundary traces and Green's identity. This is the step supplying continuation through the continuous spectrum. It cannot be replaced by abstract resolvent analyticity on its existing resolvent set.
5. Use the actual Eisenstein family and its proved endpoint behavior to identify the open channel, rule out a threshold resonance, and normalize the resolvent jump. Prove the cusp gap using the circle inequality and modular inversion. Only then derive the pretrace kernel and its continued positive multiplier, with point evaluation and dominated convergence justified by local elliptic estimates.
6. Apply that continued resolvent to the compact-collar and decaying source in X's equation for `P_{0,J}`. Identify the result with the existing convergent coset sum before extending to `s = 1/2`; add the already convergent energy difference. The Fourier–Laplace output and threshold atom still require their own calculation.

No contradiction in these pinned arguments was established during this inspection. Several short manuscript transitions encode substantial unresolved constructions, particularly weak elliptic regularity, core/cusp compactness, boundary trace and Green identities, meromorphic gluing, and the spectral jump identification. The checked scattering component discharges the arithmetic endpoint step; it does not silently assume the remaining analytic steps.

## Verification

`lake build Mathlib.NumberTheory.LSeries.Nonvanishing` and `lake build ConjectureD.Analytic.SpectralScattering` completed with exit `0` on 2026-09-19. Separate declaration and axiom inspection completed with exit `0`, checking the main complete types and reporting only `propext`, `Classical.choice`, and `Quot.sound`. The unit-wide clean build and acceptance audit remain the integration check.
