# Higher kernel response

The modules `Analytic/CosRootSqrtBound.lean` and `Analytic/HigherKernelResponseBound.lean` prove a compact bound for the actual convergent Kloosterman higher kernel. No continued zero-order arithmetic term is included.

For physical input `|(J : ℝ)| ≤ E ≤ b` and complex output `‖e‖ ≤ R`, the endpoint `norm_higherKernel_complex_output_on_band_le` proves

`‖higherKernel j J e E‖ ≤ higherKernelCompactBound j b R * E`,

where `higherKernelCompactBound j b R` is exactly `16 * π ^ 2 * (R + |(j : ℝ)|) * exp (8 * π * sqrt ((R + |(j : ℝ)|) * b))`.

The input energy remains outside the coefficient. This retains the cancellation required to integrate the scalar channel against `dE / E`.

The proof compares the entire cosine series with the hyperbolic cosine series at the square root of the argument norm. Its remainder is bounded by half the argument norm times the corresponding exponential. The intact product-minus-one then has a denominator-square majorant. The actual normalized Kloosterman weights have norm at most one, and the convergent reciprocal-square sum is at most two.

The endpoint `norm_higherKernel_scaled_output_on_band_le` additionally proves that `|j| ≤ b` and `‖e‖ ≤ κ * b`, with nonnegative `κ`, give the bound

`16 * π ^ 2 * (κ + 1) * b * exp (8 * π * sqrt (κ + 1) * b) * E`.

Thus output disks whose radius is proportional to the low-band width have exponential growth linear in that width. This is the scale needed for the propagation estimate; no positivity or inverse theorem is asserted here.

## Verification

* `lake build ConjectureD.Analytic.CosRootSqrtBound`: passed.
* `lake build ConjectureD.Analytic.HigherKernelResponseBound`: passed without warnings.
* The product denominator bound, compact-band endpoint, and scaled-band endpoint have only `propext`, `Classical.choice`, and `Quot.sound` in their axiom closure.

## Ordinary response

`Analytic/HigherKernelResponseMoment.lean` proves the exact first energy moment of the actual restricted reference measure, `∫ E dω_j = sqrt(B²-j²)` when the band is nonempty, and the uniform second moment bound `∫ E² dω_j ≤ B²`. Cauchy–Schwarz then gives ordinary integrability and `∫ E|f(E)| dω_j ≤ B‖f‖₂` for every actual low-band row, including scalar spin. No finite scalar reference mass is assumed.

`Analytic/HigherKernelResponseIntegral.lean` derives derivative measurability from the punctured difference quotient, derives an integrable derivative majorant from Cauchy's estimate, and proves actual differentiation under the integral. Its hypotheses are measurable slices, almost-everywhere entire dependence, and a locally uniform integrable bound. Both the original integral and its derivative integral are proved integrable.

`Analytic/HigherKernelResponse.lean` applies these results to the actual higher kernel and low-band Hilbert data. `higherKernelRowResponse_integrable` certifies every row integral at each complex output energy. `differentiable_higherKernelResponse` proves that the finite spin sum is entire. Its explicit bound is

`‖response(e)‖ ≤ card(ι) * higherKernelCompactBound j B R * B * ‖f‖` for `‖e‖ ≤ R`.

The actual quadratic parametrization is `higherKernelScaledResponse J B f j z = response(|j| + B*z²)`. For `|j|≤B` and `|z|≤R`, `norm_higherKernelScaledResponse_le_exp` bounds it by

`card(ι) * 16π²(R²+2) * B² * exp(8π*sqrt(R²+2)*B) * ‖f‖`.

The radius is arbitrary, so it can be specialized to the exact propagation radius `16384`. The input spin set is any finite type; the cardinality is explicit rather than silently identified with the number of physical spins.

`higherKernelScalarNormalizedResponse` uses the derivative slope to define the removable scalar quotient. Away from zero it equals `higherKernelScaledResponse(...,0,z)/z`; it is entire and its value at zero is proved to be zero. An explicit closed-disk bound follows from Schwarz's lemma on the radius enlarged by one. No global complex square-root identity is used.

Finally, `higherKernelLowBandOperator` instantiates the actual bounded compression with the proved higher-kernel weak bound. `inner_higherKernelLowBandOperator` identifies its Hilbert pairing with the ordinary integrals against the response. Fubini and the required integrabilities are proved, so this identification does not rely on the convention for nonintegrable integrals.

## Boundary

The full arithmetic kernel still requires the separately continued zero-order term. These response functions also exclude the scalar rank-one correction. No positivity of the higher kernel alone, strict coercivity, inverse, anchor, or completed counterexample family is asserted.

The final `lake build ConjectureD.Analytic.HigherKernelResponse` and targeted endpoint axiom audit check all response modules. The root verifier remains responsible for source-manifest and complete integrated declaration coverage.
