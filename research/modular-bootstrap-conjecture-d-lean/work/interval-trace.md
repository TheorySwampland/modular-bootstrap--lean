# Local interval trace

`ConjectureD/Analytic/IntervalTrace.lean` proves actual complex interval trace
estimates in namespace `ConjectureD.Analytic.IntervalTrace`. For `a < b`, the
hypotheses are `ContinuousOn g (Icc a b)`, `ContinuousOn g' (Icc a b)`, and
`∀ t ∈ Ioo a b, HasDerivAt g (g' t) t`. No regularity outside the interval,
endpoint derivative, Sobolev record, or assumed approximation is required.

The public endpoints are:

* `integral_sq_le_length_mul_integral_sq`: real scalar integral Cauchy inequality
  with local continuity and length factor `b-a`.
* `left_sub_le_integral`: displacement from the left endpoint bounded by the
  actual integral of the continuous derivative norm.
* `left_sub_mean_sq_le`: endpoint minus normalized ordinary interval mean has
  squared norm at most `(b-a) * ∫ ‖g'‖²`.
* `left_norm_sq_le`: endpoint squared norm is bounded by
  `(2/(b-a)) * ∫ ‖g‖² + 2*(b-a) * ∫ ‖g'‖²`.

Continuity on the compact interval proves all needed integrability. The proof
uses pinned mathlib's `intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`,
`ContinuousOn.intervalIntegrable_of_Icc`, interval integral monotonicity, and
the integral norm inequality. The scalar square argument is a local-continuity
adaptation of this project's earlier `CuspHorizontalPoincare.lean`; no external
source was vendored. Mathlib is the existing v4.34.0 dependency, commit
`5ed2965256430c3649e86755f9576b54eca72435`.

Validation: `lake build ConjectureD.Analytic.IntervalTrace` terminated with
exit 0, 2661 jobs, no warnings. A separate
`lake env lean /tmp/lacia-interval-trace-audit.lean` terminated with exit 0 and
printed all four complete public types and transitive axiom dependencies into
`/tmp/lacia-interval-trace-audit.log`. Each depends only on `propext`,
`Classical.choice`, and `Quot.sound`. Independent read-only semantic review
confirmed local hypotheses, integrability, and length normalization. The
module itself does not construct a completed Sobolev trace; that is the next
application step.
