# Higher-kernel analytic bridge

[KernelAnalytic.lean](../ConjectureD/Analytic/KernelAnalytic.lean) proves the local normal convergence and holomorphic energy dependence of the actual intact higher-order series defined in [Kloosterman.lean](../ConjectureD/Analytic/Kloosterman.lean). The spins `j J : ℤ` are arbitrary and fixed. Both energies range over the whole complex plane, including the negative real input energies used by the vacuum seeds.

## Bound

If `B` bounds the sum of the norms of the two chiral energy arguments, `norm_higherKernelTerm_le_majorant` bounds the norm of the denominator-`n+1` summand by `B * exp B / (n+1)^2`. This uses the actual arithmetic estimate `‖S(j,J;n+1)/(n+1)‖ ≤ 1`; the product-minus-one bracket remains intact. `summable_higherKernelMajorant` proves summability of this majorant.

`higherKernelTerm_normal_on_compact` supplies one summable majorant for every compact subset of `ℂ × ℂ`. `higherKernelTerm_normal_on_bounded` extends this to bounded subsets by taking their compact closure. `norm_higherKernelTerm_tendstoUniformlyOn_compact` proves uniform convergence of the absolute-value series itself. `higherKernel_tendstoUniformlyOn_compact` and `higherKernel_tendstoLocallyUniformly` identify the limit of the actual partial sums, including their factor two, with the previously defined `higherKernel`.

## Holomorphy

`differentiable_higherKernel` has the unconditional type

```lean
∀ (j J : ℤ),
  Differentiable ℂ (fun p : ℂ × ℂ => higherKernel j J p.1 p.2)
```

The proof is joint complex Fréchet differentiability. On a unit ball around a given energy pair, the compact majorant on the concentric radius-two ball gives a summable derivative bound by the complex Schwarz estimate. The smooth-series theorem then differentiates the sum. This does not assume a separate-to-joint holomorphy theorem.

`higherKernel_analyticAt_input` and `higherKernel_analyticAt_output` prove `AnalyticAt ℂ` at every value of either energy with the other fixed. `differentiable_higherKernel_comp` permits composition with any pair of entire scalar energy curves. `higherKernel_comp_tendstoLocallyUniformly_deriv` proves local uniform convergence of the first derivatives of these partial sums to the derivative of the actual kernel composition.

The pinned library declarations inspected before use were `tendstoUniformlyOn_tsum_nat`, `tendstoLocallyUniformly_iff_forall_isCompact`, `Complex.norm_fderiv_le_div_of_mapsTo_ball`, `hasFDerivAt_tsum_of_isPreconnected`, and `TendstoLocallyUniformlyOn.deriv`. The Schwarz bound works for a general complex normed domain, allowing the joint proof on `ℂ × ℂ`.

## Verification

On 2026-09-19, `lake build ConjectureD.Analytic.KernelAnalytic` completed with exit `0`. A separate `lake env lean` declaration-inspection file imported the built module and checked the full explicit types of the compact and bounded normal-convergence results, actual uniform and local uniform convergence results, joint differentiability, scalar analyticity, and derivative convergence. Axiom inspection of the main results reported only `propext`, `Classical.choice`, and `Quot.sound`, with exit `0`.

The inspection can be reproduced with `#check @ConjectureD.Analytic.<declaration>` and `#print axioms ConjectureD.Analytic.<declaration>` after importing this module. These local checks do not replace the unit's clean build, complete declaration export, source-identity check, or endpoint audit.

## Remaining obligation

These theorems concern the higher-order kernel only. They do not define or continue the zero-order Kloosterman-zeta term; prove the canonical Poincaré continuation at `s = 1/2`; identify its complete Fourier–Laplace output and threshold atom; or give the compact uniformity in the modular parameter and continuation parameter. The uniform bounds here fix the spins, and do not supply the weak arithmetic estimate uniform in unbounded `j,J` or the physical square-root growth bound in unbounded energies. Joint power-series analyticity on `ℂ × ℂ` is not separately exported; joint holomorphy and scalar power-series analyticity are proved.
