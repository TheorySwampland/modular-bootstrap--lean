# Modular volume

[ModularVolume.lean](../ConjectureD/Analytic/ModularVolume.lean) equips the standard modular fundamental domain with mathlib's actual hyperbolic measure. It defines

```lean
modularMeasure : Measure UpperHalfPlane :=
  (volume : Measure UpperHalfPlane).restrict ModularGroup.fd
```

Here `ModularGroup.fd` is the closed set `1 ≤ Complex.normSq τ ∧ |τ.re| ≤ 1/2`; `volume` is the existing upper-half-plane measure with density `dx dy / y²`. The module proves its exact area `π/3`, along with finiteness and positivity. No abstract finite measure or assumed volume identity is substituted.

## Reused declaration

The pinned mathlib files were inspected before implementation. [The modular-domain documentation](https://leanprover-community.github.io/mathlib4_docs/Mathlib/NumberTheory/Modular.html) and [the complex-volume documentation](https://leanprover-community.github.io/mathlib4_docs/Mathlib/MeasureTheory/Measure/Lebesgue/Complex.html) were checked alongside the local source at commit `5ed2965256430c3649e86755f9576b54eca72435`.

| Declaration | Used content |
|---|---|
| `UpperHalfPlane.volume_eq_lintegral` | Exact expression of hyperbolic measure as a weighted complex Lebesgue integral over the coercion image |
| `ModularGroup.isClosed_fd` | Measurability of the standard domain |
| `ModularGroup.three_le_four_mul_im_sq_of_mem_fd` | `3 ≤ 4 * τ.im²` on the domain |
| `Complex.volume_preserving_equiv_real_prod` | Volume-preserving real/imaginary coordinate map |
| `setLIntegral_prod` | Tonelli on the product region |
| `integrableOn_Ioi_rpow_of_lt`, `integral_Ioi_rpow_of_lt` | Convergence and exact value of the positive-height inverse-square tail |
| `Real.hasDerivAt_arcsin`, `Real.sin_pi_div_six` | Derivative and special value for the exact area evaluation |
| `intervalIntegral.integral_eq_sub_of_hasDerivAt` | Fundamental theorem of calculus with proved interval integrability |

## Checked result

`vertical_cusp_integral` proves the exact vertical integral `∫ₕ^∞ y⁻² dy = 1/h` for every positive real `h`, with the NNReal density used by mathlib. `complex_cusp_integral` applies Tonelli to the unit-width strip. Consequently,

```text
volume (cuspStrip h) = ENNReal.ofReal (1/h)  (h > 0).
```

The existing domain geometry implies `τ.im > 1/2`. Containment in `cuspStrip (1/2)` proves `volume_fd_le_two`, hence `volume_fd_lt_top` and the instance `instIsFiniteMeasureModularMeasure`.

For positivity, `(0,2)` lies in the open fundamental domain. Its image is a nonempty open subset of the complex plane, hence has positive Lebesgue measure. The inverse-square density is strictly positive there. `volume_fd_pos` transfers this positive weighted integral to the closed domain. `modularMeasure_univ_pos` and `modularMeasure_real_univ_pos` expose the corresponding ENNReal and real total-mass statements.

For the exact area, `modular_fd_image` proves that the actual domain has Cartesian description `-1/2 ≤ x ≤ 1/2` and `sqrt(1-x²) ≤ y`; the lower height is strictly positive on this interval. Tonelli and `vertical_cusp_integral` reduce its volume to the integral of `1 / sqrt(1-x²)` on `[-1/2,1/2]`. The arcsine derivative and `arcsin(1/2)=π/6` evaluate that integral. The resulting endpoints are:

```text
volume_fd_eq_pi_div_three : volume ModularGroup.fd = ENNReal.ofReal (π/3)
modularMeasure_univ : modularMeasure univ = ENNReal.ofReal (π/3)
modularMeasure_real_univ : modularMeasure.real univ = π/3
constant_spectral_normalization : (-2*π) / modularMeasure.real univ = -6
```

The last identity is the exact area normalization for the target constant term. It does not assert a pretrace decomposition or supply the spectral multiplier `-2π`; those analytic facts remain to be proved.

These declarations give the actual finite positive measure needed by the modular Hilbert-space construction. They do not establish the modular Laplacian's domain, self-adjointness, spectral resolution, or pretrace formula.

## Verification

Commands run from the unit root with Lean `4.34.0` and the pinned mathlib override:

```sh
lake build Mathlib.Analysis.Complex.UpperHalfPlane.Measure Mathlib.Analysis.SpecialFunctions.ImproperIntegrals Mathlib.MeasureTheory.Measure.Lebesgue.Complex
lake build ConjectureD.Analytic.ModularVolume
```

Both completed with exit status `0`; the final exact-area module build completed 3055 jobs. A subsequent `lake env lean --stdin` inspection exported the types and axiom closures of `volume_fd_eq_pi_div_three`, `modularMeasure_univ`, `modularMeasure_real_univ`, and `constant_spectral_normalization`. The inspected closures contain only `propext`, `Classical.choice`, and `Quot.sound`. The earlier finite-volume, positive-volume, and measure-instance inspections likewise passed with only these axioms.

The project module build compiled the current source. The final integration audit remains responsible for the complete source manifest, clean build, declaration-type export, and transitive trust report.
