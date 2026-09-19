# Rectangle trace and continuous representative

The five modules `RectangleTrace`, `RectangleTraceUniform`, `RectangleTraceLp`,
`RectangleTraceLimit`, and `RectangleTraceApproximation` now live under
`ConjectureD/Analytic/`. Their namespace is
`ConjectureD.Analytic.RectangleTrace`. The first two promote the previously
checked scratch sources with qualified imports; no audit commands occur in
the proof modules.

For a function `F : ℝ × ℝ → ℂ`, the semantic definitions are actual real
Fréchet derivatives and ordinary Lebesgue integrals:

```
dx F p  = fderiv ℝ F p (1,0)
dy F p  = fderiv ℝ F p (0,1)
dxy F p = fderiv ℝ (dx F) p (0,1)
energy F A B C D = ∫ x in A..B, ∫ y in C..D, ‖F (x,y)‖²
fourEnergy F = energy F + energy (dx F) + energy (dy F) + energy (dxy F)
```

Thus the mixed field is exactly `∂y(Dx F)`, matching the intended `H 0 1`
convention. No interchange of mixed derivatives or third derivative is used.

## Estimate

`left_point_sq_le` applies the local interval trace estimate twice to a
globally `C²` complex function. With `h=b-a>0`, `k=d-c>0`, its four energy
coefficients are `4/(hk)`, `4h/k`, `4k/h`, and `4hk`. All integrals have the
first coordinate outside and the second coordinate inside; this proof needs
no Fubini assumption.

`point_sq_le_fixed_rectangle` enlarges the four nonnegative continuous
energies from the forward rectangle at each point to the fixed rectangle
`R = Icc A B ×ˢ Icc C D`. The bound is uniform for points in
`R₀ = Icc A (B-h) ×ˢ Icc C (D-k)`. The convenient
`point_sq_le_fourEnergy` uses the positive constant
`pointConstant h k = 4/(hk)+4h/k+4k/h+4hk` multiplying their sum.
`uniformCauchySeqOn_of_fourEnergy` gives uniform Cauchy convergence on `R₀`
when the four actual energies of pairwise smooth differences are Cauchy-small.

## Strong approximation

`energy_eq_setIntegral` proves by genuine compact-rectangle integrability and
Fubini that `energy F A B C D` equals `∫ p in R, ‖F p‖²` for continuous
`F` and ordered intervals. `continuous_memLp_rectangle` proves actual local
`MemLp F 2 (volume.restrict R)`. The per-field theorem
`energy_sub_cauchy_of_tendsto_eLpNorm` turns strong L² approximation of a rough
`MemLp` target into Cauchy control of the actual energies of continuous
pairwise differences. It uses the literal L² norm-square identity and metric
Cauchy convergence; no totalized integral replaces an integrability proof.

`fourEnergy_cauchy_of_tendsto_eLpNorm` applies this result to the value,
`dx`, `dy`, and `dxy` fields. The proved subtraction identities ensure the
four differences are actual derivatives of `F m - F n`.

The principal application endpoint is
`exists_continuousOn_ae_eq_of_four_eLpNorm`. Its explicit hypotheses are:

* `F : ℕ → ℝ × ℝ → ℂ`, with every `F n` globally `ContDiff ℝ 2`;
* rough targets `f,fx,fy,fxy`, each `MemLp 2` for `volume.restrict R`;
* convergence to zero of the actual `eLpNorm 2` errors
  `F n-f`, `dx (F n)-fx`, `dy (F n)-fy`, and `dxy (F n)-fxy` on `R`;
* `h,k>0`, `A<B-h`, and `C<D-k`, so the inner rectangle is nondegenerate.

It constructs `g : ℝ × ℝ → ℂ` with

```
ContinuousOn g R₀ ∧ TendstoUniformlyOn F g atTop R₀ ∧
  g =ᵐ[volume.restrict R₀] f.
```

The uniform limit is built using completeness of `ℂ`; continuity follows
from the uniform limit of the actual smooth approximants. Strong L²
convergence restricts to `R₀`, implies convergence in measure, and gives an
almost-everywhere convergent subsequence. Uniqueness of scalar limits then
proves the displayed AE identity. There is no pointwise assertion about an
arbitrary original L² representative or about `g` outside `R₀`.

This is a generic approximation-to-continuity implication. Construction of
the approximating sequence, its four strong convergence proofs from genuine
weak Hessian data, and application to the modular Laplacian are separate
obligations. The interface was coordinated with the actual convex-smoothing
task; no new Sobolev space or assumed analytic record was introduced here.

## Verification

Pinned mathlib APIs were inspected before implementation, including the
interval trace dependencies, derivative composition, compact parametric
integration, `Lp.tendsto_Lp_iff_tendsto_eLpNorm''`, uniform-Cauchy convergence,
and `TendstoInMeasure.exists_seq_tendsto_ae`. No external proof source was
copied or added to the vendor tree.

`lake build ConjectureD.Analytic.RectangleTraceApproximation` terminated with
exit 0, 2959 jobs, no warnings. The targeted audit
`lake env lean /tmp/lacia-rectangle-trace-promoted-audit.lean` terminated with
exit 0. It printed all 27 public declarations with complete types, all
transitive axiom sets, and the six derivative/energy/constant definitions.
The output is `/tmp/lacia-rectangle-trace-promoted-audit.log`. Every public
declaration depends only on `propext`, `Classical.choice`, and `Quot.sound`.
The exact hypotheses, including the four convergence assumptions, appear in
that output; the axiom check is not used to hide them.

Independent read-only review passed the point-estimate constants, derivative
order, genuine integrability/Fubini bridge, maximum-index Cauchy assembly,
uniform-limit construction, and AE identification. No root import, script,
state file, or vendor source was changed by this task. A subsequent whole-unit
clean audit remains the parent task's responsibility.
