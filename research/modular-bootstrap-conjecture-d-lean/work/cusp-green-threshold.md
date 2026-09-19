# Scalar cusp response at the threshold

The actual compact-source Green response now satisfies the forced equation and the Dirichlet trace for every complex parameter, including zero. It is entire in the parameter at every physical observation point, has an explicit bound uniform on finite observation/source collars and parameter disks, and admits an actual compact cutoff with the exact commutator source.

This advances item 3 and the scalar preparation for item 4 of [the spectral route](spectral-route.md). The parameter convention remains the pinned X source: commit `09655955244e982cae6344d1ccfdc423b6e14277`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`, `app:spectral-resolution` immediately before `eq:cusp-gluing`. With κ=s−1/2, the scalar expression is −∂ₜ²+κ². The unit entry and current execution state were reread for this cycle.

## Threshold equation

[CuspGreenThreshold.lean](../ConjectureD/Analytic/CuspGreenThreshold.lean) identifies the already defined ordinary half-line integral `cuspGreenSolution` at κ=0 with

`∫[t₀,t] (u−t₀)f(u)du + (t−t₀)∫[t,T] f(u)du`,

where the cutoff T lies above both the observation point and the compact source. The first derivative is the remaining source integral; the second is −f. The proof connects this finite formula to the actual min-kernel integral before transferring the differential statements through local equality.

For continuous compactly supported complex f and every complex κ, the endpoints
`cuspGreenSolution_differentiableAt_all`,
`hasDerivAt_deriv_cuspGreenSolution_all`, and
`cuspGreenSolution_forcedODE_all` give actual first differentiability, the second-derivative certificate, and

`−U″(t)+κ²U(t)=f(t)` for t>t₀.

The boundary endpoints `cuspGreenSolution_continuousWithinAt_boundary_all` and `cuspGreenSolution_tendsto_boundary_all` prove continuity and zero trace from the physical half-line at all κ. Ordinary convergence was already established in the earlier [integral-solution development](cusp-green-solution.md); no new integrability or ODE premise is introduced.

## Entire response

[CuspGreenSolutionAnalyticBound.lean](../ConjectureD/Analytic/CuspGreenSolutionAnalyticBound.lean) bounds the actual finite integral defining the kernel:

`‖Gκ(t,u)‖ ≤ (min(t,u)−t₀) exp(‖κ‖(t+u−2t₀))`

for t,u≥t₀. Consequently, for t₀≤t≤T, f(u)=0 when u>U, and ‖κ‖≤R,

`‖cuspGreenSolution t₀ κ f t‖ ≤ (T−t₀) exp(R(T+U−2t₀)) ∫[t₀,∞) ‖f(u)‖du`.

Here f is continuous and compactly supported, and the norm integral is an ordinary convergent integral. The theorem `norm_cuspGreenSolution_on_collar_le` is uniform in the stated position and parameter ranges, and remains valid at κ=0.

[CuspGreenSolutionAnalytic.lean](../ConjectureD/Analytic/CuspGreenSolutionAnalytic.lean) constructs an ordinary local majorant from this bound and compact support. The previously proved generic entire-integral theorem then gives `differentiable_cuspGreenSolution_parameter` and `analyticAt_cuspGreenSolution_parameter` for the actual response, at every t≥t₀. `hasDerivAt_cuspGreenSolution_parameter` proves differentiation under the source integral and integrability of the derivative integrand. The threshold limit is exactly the actual min-kernel source integral.

These are pointwise parameter holomorphy plus an explicit uniform collar estimate. This module does not assert a bounded-operator-valued or continuous-function-valued holomorphic resolvent family.

## Source moment

[CuspGreenSolutionAnalyticThreshold.lean](../ConjectureD/Analytic/CuspGreenSolutionAnalyticThreshold.lean) differentiates the actual finite exponential integral at zero. The derivative bound on a parameter neighborhood is proved and integrable, so this calculation also uses an ordinary parameter-integral theorem. It yields

`∂κGκ(t,u)|κ=0 = −(t−t₀)(u−t₀)`.

After the proved interchange with the compact source integral,

`∂κUκ(t)|κ=0 = −(t−t₀) M(f)`,

where `M(f)=∫[t₀,∞) (u−t₀)f(u)du`. The source moment is explicitly proved integrable. If the source vanishes above U≥t₀, its norm satisfies

`‖M(f)‖ ≤ (U−t₀)∫[t₀,∞)‖f(u)‖du`.

Beyond any source cutoff, the threshold response equals M(f) exactly. Thus `cuspGreenSolution_zero_tendsto_zero_iff` proves threshold decay precisely when this moment vanishes. The previous positive-real-part outgoing decay theorem is not extended to zero without this necessary condition. The rank-one identity is a scalar source-moment calculation; it is not the modular rank-one gluing formula.

## Cutoff

[CuspGreenThresholdCutoff.lean](../ConjectureD/Analytic/CuspGreenThresholdCutoff.lean) defines the actual product V=χU. For `ContDiff ℝ 2 χ`, it proves both ordinary derivative certificates and

`−V″+κ²V = χf−χ″U−2χ′U′`

at every physical interior point, for every κ. Topological support is contained in the support of χ, so a compactly supported χ gives a compactly supported V. Parameter dependence remains entire at each physical position. No smooth extension through t₀ is inferred; such an extension needs a cutoff vanishing near the boundary or separate trace matching.

## Scope

The sources remain global continuous compactly supported functions; smooth compact sources are included. No assumed Green solution or ODE record appears. The results do not yet identify unbounded operator domains, prove a weighted Hilbert-space inverse, construct modular boundary traces, prove compactness, glue the core to the cusp, or continue the modular resolvent. General decaying noncompact sources remain outside this source class.

## Verification

The new source closure consists of `CuspGreenThreshold`, `CuspGreenThresholdCutoff`, `CuspGreenSolutionAnalyticBound`, `CuspGreenSolutionAnalytic`, and `CuspGreenSolutionAnalyticThreshold`. From the unit root:

`lake build ConjectureD.Analytic.CuspGreenSolutionAnalyticThreshold ConjectureD.Analytic.CuspGreenThresholdCutoff`

The combined targeted build exited 0 without warnings. The explicit audit of the forced ODE, threshold second derivative, boundary trace, entire response, parameter derivative integral, collar bound, exact threshold derivative and moment criterion, and cutoff equation exited 0. Every inspected axiom closure contains only `propext`, `Classical.choice`, and `Quot.sound`. Complete principal endpoint types were printed from the compiled environment. Local audit artifacts are `/tmp/cusp-green-threshold-audit.lean` and `/tmp/cusp-green-threshold-audit.txt`.

The root import and delivery-wide source/dependency audit remain integration work. No root, script, execution-state, existing source or commit was changed by this bounded task.
