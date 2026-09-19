# Actual core cusp-average trace

`CuspAverageTraceSlice.lean`, `CuspAverageTraceIntegral.lean`, and
`CuspAverageTraceCore.lean` connect the local estimates in `IntervalTrace.lean`
to genuine smooth automorphic functions in the actual modular gradient core.
They use the actual ordinary collar-energy interfaces from
`CuspCollarIntegral.lean`, not an assumed trace or assumed energy bound.

The public core map is
`cuspAverageTraceCore : ModularGradient.smoothCore →ₗ[ℂ] ℂ`, with literal
value `cuspHorizontalAverage F.val 1`. The horizontal integration interval is
`(-1/2)..(1/2)`, of length one, so no additional horizontal normalization is
present. The principal checked bounds are:

* `cuspAverageTraceCore_norm_sq_le`: squared trace is at most
  `8 * ‖value F‖² + 2 * ‖coreGradient F‖²`.
* `cuspAverageTraceCore_norm_le`: trace norm is at most `4 * ‖coreForm F‖`,
  using the actual completed graph's mass-plus-energy norm identity.
* `cuspAverageTraceCore_mean_error_sq_le`: for every real `ε > 0`, squared
  error between this trace and
  `ε⁻¹ • ∫ y in 1..1+ε, cuspHorizontalAverage F.val y`
  is at most `ε * ‖coreGradient F‖²`.

The scalar `ε⁻¹` in the last expression acts over `ℝ` on `ℂ`. It agrees with
complex multiplication by `(ε : ℂ)⁻¹`. There is no upper bound on `ε` in
this error endpoint. The norm bound uses the fixed collar of width one.

The slice module proves the derivative identity
`HasDerivAt (fun y => F (Complex.mk x y)) (fderiv ℝ F (Complex.mk x y) I) y`
at each positive height. Both value and derivative continuity are local to
the upper half-plane. The integral helper proves horizontal continuity of
vertical collar integrals by a continuous positive-height extension
`y ↦ max 1 y`, which agrees with the integrand on the interval. All energy,
error, and Fubini integrands in the actual application have continuity on
compact intervals or rectangles; no totalized integral substitutes for an
unproved convergence fact. Fubini comes from the root's actual collar helper.

Validation: `lake build ConjectureD.Analytic.CuspAverageTraceCore` terminated
with exit 0, 3266 jobs, no warnings. The independent slice target also built.
`lake env lean /tmp/lacia-cusp-average-trace-core-audit.lean` terminated with
exit 0 and printed all twelve public declarations from these three modules
with complete types and axiom dependencies into
`/tmp/lacia-cusp-average-trace-core-audit.log`. Every declaration depends only
on `propext`, `Classical.choice`, and `Quot.sound`. The four generic interval
declarations have their separate audit recorded in `interval-trace.md`.
Independent read-only semantic review confirmed local smoothness,
integrability, the width-one normalization, the `8/2` energy constants,
the conservative norm constant `4`, and the arbitrary-positive-width mean
error. No external proof source was copied.

Scope: these modules construct and bound the literal smooth-core trace. The
unique extension to the actual completed form domain, its agreement with
collar-mean functionals, and its vanishing on the constrained cusp-average
kernel are subsequent application steps owned by the parent task.
