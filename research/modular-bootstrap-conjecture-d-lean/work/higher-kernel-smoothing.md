# Higher-kernel ordinary smoothing

`Analytic/HigherKernelSmoothing.lean` proves ordinary `L¹` smoothing for the actual higher-kernel response and for its already constructed low-band Hilbert operator. The scalar reference measure is still `dE/E`; finite scalar mass is never assumed.

The physical bound `|higherKernel j J e E| ≤ 32π² e E`, together with the actual input moment `∫ E|f(E)| dω_J ≤ B‖f‖₂`, retains a factor of output energy. Finite Hilbert Cauchy gives

`|higherKernelResponse J B f j e| ≤ 32π² e B sqrt(N) ‖f‖`

for physical output `e≥|j|`, where `N` is the number of input rows. The exact reference-energy moment `∫_(|j|,B) e dω_j ≤ B` then proves genuine ordinary integrability and the quantitative row estimate

`∫_(|j|,B) |higherKernelResponse J B f j e| dω_j ≤ 32π² B² sqrt(N) ‖f‖`.

This covers scalar spin, every nonzero square-root threshold, and empty bands. It strengthens the prior removable-origin argument with an explicit real-energy vanishing estimate; no generic analytic majorant is substituted for the actual kernel.

## Operator identity

`higherKernelResponse_memLp_lowBand` also proves actual `L²` membership of the response. `higherKernelLowBandOperator_eq_responseHilbert` identifies its Hilbert equivalence class with the previously constructed Riesz operator using the proved ordinary Fubini pairing. Consequently `higherKernelLowBandOperator_integrable` applies to the actual operator's representatives. `higherKernelLowBandOperator_zeroExtension_integrable` supplies ordinary integrability on the full reference row after zero extension, as needed before forming a finite ordinary density measure.

For `M` output rows the total ordinary mass is at most `32π² B² M sqrt(N) ‖f‖`. `sum_integral_norm_higherKernelLowBandOperator_le` specializes this to the actual Hilbert compression, with `M=N`. Cardinalities remain explicit for arbitrary finite index types, including repeated or empty spin families.

For distinct physical spins `|J_i|<B` and `B≥1`, the source's polynomial scale is proved without a spin-count hypothesis. `physicalLowBand_card_le` injects the spins into the integer interval `[-ceil B,ceil B]` and proves `N≤5B`. `sum_integral_norm_higherKernelLowBandOperator_le_physical` concludes the actual ordinary-mass bound

`∑_i ∫ |higherKernelLowBandOperator J B f i e| dω_(J_i) ≤ 160π²sqrt(5) B³sqrt(B) ‖f‖`.

Thus the higher-kernel component has the required `B^(7/2)` smoothing scale uniformly across scalar and nonzero threshold rows.

## Bounded map

`Analytic/HigherKernelSmoothingOperator.lean` constructs `higherKernelSmoothingOperator`, an actual continuous linear map from the finite `PiLp 2` input Hilbert space to `Lp ℂ 1` of one restricted physical reference row. Its norm is at most `32π² B² sqrt(N)`. Its representative is the actual response and agrees almost everywhere with the existing Hilbert operator in the corresponding spin row.

`higherKernelFiniteSmoothingOperator` combines any finite output family in `PiLp 1`, so its norm is the sum of ordinary absolute response integrals. The norm bound is `32π² B² M sqrt(N)`. These maps are constructed from the integrals and their proved linearity, not supplied as operator hypotheses.

## Boundary

This is the F7 smoothing component for the actual higher kernel. The separately continued central term, scalar rank-one correction, full inverse and anchor remain absent. Ordinary integrability of an arbitrary scalar `L²` input is not claimed; it is the smoothed output that has the proved additional integrability.

## Validation

The targeted build `lake build ConjectureD.Analytic.HigherKernelSmoothingOperator` passes cleanly. Targeted endpoint axiom audits use only `propext`, `Classical.choice`, and `Quot.sound`. The integrated root verifier remains responsible for the final source-manifest, complete declaration and transitive-axiom audit.
