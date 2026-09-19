# Local Schur gradient and cutoff equation

The actual continued gradient family is assembled in [CuspLocalSchurGradient.lean](../ConjectureD/Analytic/CuspLocalSchurGradient.lean). Its two components are bounded operators on `ModularHilbert`, analytic in operator norm at `κ=0`. The [physical cutoff theorem](../ConjectureD/Analytic/CuspLocalSchurCutoffPhysical.lean) then places the smooth-cutoff value and its computed Laplacian in the graph of the actual modular Laplacian on one physical neighborhood, uniformly for all Hilbert sources.

## Gradient

Write `λ(κ)=1/4−κ²` and `P_L=modularLowCut(exp L)`. The constrained components are the literal uncut form-gradient components of the constrained pencil solution, defined in [GradientBasic.lean](../ConjectureD/Analytic/CuspLocalSchurGradientBasic.lean). The scalar component has zero horizontal derivative on the entire completed scalar form space, by [CuspScalarHorizontalGradient.lean](../ConjectureD/Analytic/CuspScalarHorizontalGradient.lean), using the closed kernel of the actual continuous gradient map and the compact-profile generators.

The zero-trace gradient consists of the constrained gradient plus the scalar Green vertical-frame output. The trace-correction gradient has the factor `λ(κ)` multiplying the constrained constant-source gradient and, vertically, the actual local constant-response derivative. The full family adds the same rank-one coefficient `(continuedDenominator κ)⁻¹ • localNumerator T κ` as the value family. In particular, the constant summand has gradient zero, while its response retains its derivative. The vertical frame is `y∂y`, not the bare logarithmic derivative of the transformed Green profile: the scalar conversion includes `√y(V′+V/2)`.

All gradients are taken before height restriction. The maps `P_L` and `P_T` occur as bounded operators; no derivative of a sharp height indicator is asserted. [GradientPhysical.lean](../ConjectureD/Analytic/CuspLocalSchurGradientPhysical.lean) identifies the family with `P_L` applied to the actual uncut solution gradient for `Re κ>0`: the horizontal identity assumes `T≥0`, and the vertical identity assumes `L,T≥0`.

## Cutoff

For smooth compactly supported real `χ`, [Cutoff.lean](../ConjectureD/Analytic/CuspLocalSchurCutoff.lean) defines the continued value and candidate Laplacian as actual bounded operators. If `tsupport χ` lies below `exp L`, the output height cuts disappear under the supported coefficient multipliers. The candidate is exactly

`χ P_T f + λχu − y²(χ_xx+χ_yy)u − 2[(yχ_x)D_xu + (yχ_y)D_yu]`,

where `D_x=y∂x`, `D_y=y∂y` and `u` is the uncut physical response. These are the signs and factor two of the existing positive modular-Laplacian commutator.

The physical helper's domain membership and equation premises are explicit. The final theorem `exists_radius_continuedCutoff_graph_physical` discharges both from the actual Schur inverse theorem. Its radius is chosen before the parameter and source, and works for every `f : ModularHilbert`. Equality of `operatorForm u` with the actual form solution follows from injectivity of the actual form embedding, not an assumed graph identity. With `tsupport χ ⊆ modularInterior`, the independently proved smooth-cutoff theorem supplies actual domain membership and the graph equation.

## Scope

The endpoint of this four-module review is physical graph membership for `‖κ‖<ε` and `Re κ>0`, together with operator-norm analytic gradient maps at zero. Passing that graph identity through zero uses the separate closed-graph analytic-continuation step. The smooth cutoff has compact support strictly inside the modular interior; this result does not establish sharp-cut form membership, a global threshold response, or the counterexample.

## Evidence

A focused complete-type and axiom export covered all 20 public declarations in the four new root modules: one scalar horizontal identity, four constrained-gradient declarations, twelve full-gradient declarations and three physical-cutoff theorems. The [driver](../.lake/cusp-local-schur-gradient-review/Audit.lean), [compressed complete output](../.lake/cusp-local-schur-gradient-review/Audit.stdout.log.gz), [stderr](../.lake/cusp-local-schur-gradient-review/Audit.stderr.log) and [evidence record](../.lake/cusp-local-schur-gradient-review/Evidence.json) retain the exact command, exit status, ordered names, source hashes and output hashes. The run exited 0; every declaration uses only `propext`, `Classical.choice` and `Quot.sound`, with no unsafe or partial declaration or printed omission. The saved compressed output was decompressed and checked against the recorded complete-output hash.

Independent source review found no blocker in gradient placement, normalization, the source-independent radius, the actual-form identification or commutator signs. Its [record](../.lake/cusp-local-schur-gradient-review/Review.md) is retained alongside the export. Previously preserved promotion exports were not repeated. The later integrated clean audit remains the definitive current-source check.
