# Modular gradient kernel

## Checked result

`ModularGradientKernelGeometry.lean` proves that the actual open fundamental
region `modularInterior` is star-convex about `2 * Complex.I`, hence path
connected and connected. Its coordinate characterization is

```lean
z ∈ modularInterior ↔
  0 < z.im ∧ 1 < Complex.normSq z ∧ |z.re| < 1 / 2
```

For a segment point `a • (2 * I) + b • z`, with nonnegative coefficients
and `a + b = 1`, the existing fundamental-domain height bound gives
`z.im > 1 / 2`. Therefore its squared norm is at least
`b² + 2ab + 4a² = 1 + 3a²`; the endpoint `a = 0` uses the original strict
circle inequality. The strict side and positive-height inequalities are
preserved as well. No convexity of the entire fundamental region is assumed.

`ModularGradientKernelCore.lean` proves the genuine smooth-core statement

```lean
ConjectureD.Analytic.ModularGradient.gradient_kernel_eq_constantSpace :
  gradient.ker = modularConstantSpace
```

Its intermediate endpoints are:

- `core_fderiv_eqOn_zero_of_component_eq_zero`: a vanishing actual component
  class forces the literal derivative to vanish at every point of the open
  fundamental region. This uses continuity of the derivative, positivity of
  height, and the previously proved equality of hyperbolic and Euclidean null
  sets on that region.
- `core_fderiv_eq_zero_of_coreGradient_eq_zero`: the directions `1` and `I`
  span the real tangent space, so both zero components give zero full derivative.
- `core_eq_const_on_interior_of_coreGradient_eq_zero`: connectedness and the
  classical mean-value theorem give one literal constant on the region.
- `value_mem_constantSpace_of_coreGradient_eq_zero`: the resulting actual
  modular `L²` vector belongs to the span of `modularConstant`.

This is a statement about `gradient`, before graph closure. Graph closure
alone does not justify the reverse inclusion for the closed operator. That
additional result is now separately proved as
`ModularGradient.closedGradient_kernel_eq_constantSpace` in
`ModularGradientKernelClosed.lean`, using the genuine weak-constancy theorem
documented in [the weak-gradient note](weak-gradient-constant.md).

## Actual weak interface

`ModularGradientDistribution.lean` supplies the ordinary Euclidean weak
derivatives of every `u : closedGradient.domain`. Its `coordinateValue u`
is the actual inverse image under `modularCoordinateEquiv`; `coordinateDx u`
and `coordinateDy u` are the actual gradient components divided by height.
All three are locally integrable on `modularInterior` for ordinary volume.
For every real smooth compactly supported test with topological support in
the region, its two identities are exactly

```lean
(∫ z in modularInterior, (φ z : ℂ) * coordinateDx u z) =
  -(∫ z in modularInterior,
    (fderiv ℝ φ z 1 : ℂ) * coordinateValue u z)

(∫ z in modularInterior, (φ z : ℂ) * coordinateDy u z) =
  -(∫ z in modularInterior,
    (fderiv ℝ φ z Complex.I : ℂ) * coordinateValue u z)
```

The module separately proves integrability of every displayed product. Thus
these are ordinary integrals with actual analytic content, rather than
consequences of totalized divergent integrals. If `closedGradient u = 0`,
both weak derivatives are zero almost everywhere. `WeakGradientConstant.lean`
now proves that a locally integrable complex function on a connected open
subset of the real plane with those two zero weak derivatives is almost
everywhere a single constant. `ModularGradientKernelClosed.lean` transfers
that conclusion through the actual coordinate measure equivalence to the
modular constant channel.

## Pinned API inventory

Search used Mathlib at `v4.34.0` and the local analytic modules. No direct
multidimensional open-domain weak-constancy theorem was found.

1. `Mathlib/Analysis/Calculus/MeanValue.lean` provides

   ```lean
   IsOpen.exists_is_const_of_fderiv_eq_zero
     (hs : IsOpen s) (hs' : IsPreconnected s)
     (hf : DifferentiableOn 𝕜 f s)
     (hf' : s.EqOn (fderiv 𝕜 f) 0) :
     ∃ a, ∀ x ∈ s, f x = a
   ```

   It is used in the new smooth-core theorem. The differentiability premise
   prevents applying it directly to an arbitrary `L²` representative.

2. `Mathlib/Analysis/Distribution/AEEqOfIntegralContDiff.lean` provides

   ```lean
   IsOpen.ae_eq_zero_of_integral_contDiff_smul_eq_zero
     (hU : IsOpen U) (hf : LocallyIntegrableOn f U μ)
     (h : ∀ g : E → ℝ, ContDiff ℝ ∞ g → HasCompactSupport g →
       tsupport g ⊆ U → ∫ x, g x • f x ∂μ = 0) :
     ∀ᵐ x ∂μ, x ∈ U → f x = 0
   ```

   This separates all test functions; it does not assert that annihilating
   derivative tests forces constancy. `Distribution.ofFun_injective` has the
   same separation role at the distribution level.

3. `Mathlib/Analysis/Calculus/ContDiff/Convolution.lean` supplies
   `HasCompactSupport.hasFDerivAt_convolution_right` and its left version.
   The right version takes a compactly supported `ContDiff 𝕜 1` kernel and
   a globally locally integrable other factor, and identifies the full
   derivative with convolution against the kernel derivative. The left
   version also uses negation invariance of the measure. Ordinary volume
   has the required invariances.

4. `Mathlib/Analysis/Calculus/BumpFunction/Convolution.lean` supplies

   ```lean
   ContDiffBump.ae_convolution_tendsto_right_of_locallyIntegrable
     (hφ : Tendsto (fun i ↦ (φ i).rOut) l (𝓝 0))
     (h'φ : ∀ᶠ i in l, (φ i).rOut ≤ K * (φ i).rIn)
     (hg : LocallyIntegrable g μ) :
     ∀ᵐ x₀ ∂μ, Tendsto
       (fun i ↦ ((φ i).normed μ ⋆[lsmul ℝ ℝ, μ] g) x₀)
       l (𝓝 (g x₀))
   ```

   Its finite-dimensional real normed-domain and additive-Haar-measure
   assumptions apply to the complex coordinate plane with ordinary volume;
   the output may be complex. The locally integrable factor is global, so
   a cutoff/localization step is still necessary for the modular region.

## External search

The [Spectra regularity source](https://github.com/adambornemann-glitch/Spectra/blob/8dbaaf6728d1342ae16acf79fd7eef7c59b37e63/Spectra/QuantumMechanics/Hydrogen/RadialProblem/Equation/Regularity.lean#L49)
at commit `8dbaaf6728d1342ae16acf79fd7eef7c59b37e63` contains a genuine
one-dimensional du Bois–Reymond proof:

```lean
Spectra.RadialRegularity.ae_eq_const_of_integral_deriv_mul_eq_zero
  (f : ℝ → ℝ) (hf : LocallyIntegrable f volume)
  (h : ∀ g : ℝ → ℝ, ContDiff ℝ ∞ g → HasCompactSupport g →
    ∫ x, deriv g x * f x = 0) :
  ∃ c : ℝ, ∀ᵐ x, f x = c
```

Its helper constructs a compactly supported primitive for a smooth compactly
supported function of integral zero. Subtracting a normalized bump then
reduces weak constancy to Mathlib's test separation. Both unchanged proof
bodies were extracted to the temporary audit file
`/tmp/lacia-spectra-du-bois-check.lean` and compile under the current pin,
with axioms only `propext`, `Classical.choice`, and `Quot.sound`. Three
Mathlib imports suffice. This is a verified proof template, not a project
dependency: no external implementation was copied into the project. Its
whole-line real-valued scope still requires localization and a genuine
two-dimensional argument before it applies here.

The external [DeGiorgi project](https://github.com/scottnarmstrong/DeGiorgi)
also has an actual weak-gradient theorem
`poincare_unitBall_W1p_public`, with dimension two and exponent two allowed.
At inspected commit `4c1b3077d3782b24065184df4ba59501b2e56fc7`, its transitive
source import closure contains 25 modules and 13,817 lines and uses Lean
`4.29.0-rc6`. This is a possible reference, not a checked drop-in dependency.

## Completed proof route

The new proof uses only pinned Mathlib: localize the representative by the
indicator of a larger closed ball, convolve with shrinking normalized bumps,
and use the actual weak identities to prove zero derivatives on a smaller
ball. The classical theorem makes each convolution constant there.
Almost-everywhere convolution convergence then makes the original function
almost everywhere constant on that ball. Overlap positivity and connectedness
glue these local constants; second countability supplies the countable cover
needed for the almost-everywhere conclusion. All support and integrability
steps are explicit in the new `WeakGradientConstant*` modules.

The two new modules were checked with `lake env lean` individually and
`lake build ConjectureD.Analytic.ModularGradientKernelGeometry
ConjectureD.Analytic.ModularGradientKernelCore`. No root import, existing
module, validation script, dependency manifest, or commit was changed by
this bounded task.
