# Scalar Green operator on a finite collar

The actual half-line Green kernel now defines compact complex linear operators on a fixed finite logarithmic collar. The Green family is entire in operator norm, including the threshold, and its actual boundary derivative is a bounded functional for every collar L² source.

This advances the finite-collar preparation in [the spectral route](spectral-route.md), using the existing [scalar integral solution](cusp-green-solution.md), [threshold continuation](cusp-green-threshold.md), [boundary identity](cusp-green-trace.md), and [continuous-kernel operator construction](compact-kernel-integral.md). ENTRY and the current execution state were reread. The pinned source convention remains X at commit `09655955244e982cae6344d1ccfdc423b6e14277`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`, `app:spectral-resolution`: κ=s−1/2 and the scalar expression is −∂ₜ²+κ².

## Collar

[CuspGreenOperatorBasic.lean](../ConjectureD/Analytic/CuspGreenOperatorBasic.lean) defines

`CuspGreenCollar t₀ T := {t : ℝ // t ∈ Icc t₀ T}`,

`cuspGreenCollarMeasure t₀ T := volume.comap Subtype.val`.

This is literal unnormalized Lebesgue measure in the logarithmic coordinate. Its mass is `ENNReal.ofReal (T−t₀)`, and its real mass is L=T−t₀ when t₀≤T. Both source and observation collars use this measure. No hyperbolic density or probability normalization is inserted.

The kernel is literally the existing `cuspGreen t₀ t u κ`. The endpoint T truncates source and observation ranges only; there is no imposed Dirichlet boundary at T. These are restrictions of the half-line Dirichlet Green response at t₀, not finite-interval two-boundary resolvents.

## Operator

The constructed operators are

`cuspGreenCollarOperator : Lp ℂ 2 μ →L[ℂ] C(CuspGreenCollar t₀ T, ℂ)`

and its actual continuous-function-to-L² image

`cuspGreenCollarL2Operator : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ`.

Spatial kernel continuity is proved for the actual integral. The existing compact-kernel construction then supplies ordinary integrability of every kernel-source product, the exact ordinary integral representation, complex linearity, boundedness and compactness. The output L² class agrees almost everywhere with that same literal integral. Boundary evaluation at t₀ is zero for every source class.

For continuous ambient sources vanishing above T, `cuspGreenCollarOperator_eq_solution` identifies the response with the previous actual half-line integral. In particular it agrees with the previously proved compact-source scalar solution whenever the source is supported below T.

For ‖κ‖≤R and L=T−t₀≥0, the norm estimates are

`‖cuspGreenCollarOperator κ‖ ≤ sqrt(L)*L*exp(2RL)`,

`‖cuspGreenCollarL2Operator κ‖ ≤ L²*exp(2RL)`.

They also cover the zero-mass collar L=0.

## Operator continuation

[CuspGreenOperatorKernel.lean](../ConjectureD/Analytic/CuspGreenOperatorKernel.lean) proves entire dependence of the actual kernel in the uniform norm on compact position sets. It constructs the numerator using the Banach-algebra exponential of continuous distance functions. Evaluation commutes with that exponential and with the removable divided difference. The actual kernel is therefore one half of the uniform-space divided difference of its genuine exponential numerator; equality includes κ=0.

[CuspGreenOperatorLinear.lean](../ConjectureD/Analytic/CuspGreenOperatorLinear.lean) proves that passage from a continuous kernel to its actual integral operator is itself a complex continuous linear map. Additivity and scalar compatibility use already proved ordinary integrability, and the operator bound is derived from the actual finite measure. The corresponding target-L² kernel map is constructed by genuine continuous-linear postcomposition.

[CuspGreenOperatorAnalytic.lean](../ConjectureD/Analytic/CuspGreenOperatorAnalytic.lean) composes those maps. Its principal endpoints
`differentiable_cuspGreenCollarOperator` and
`differentiable_cuspGreenCollarL2Operator` assert complex differentiability in the actual normed operator spaces at every κ. Analyticity and the κ→0 limit are consequently in operator norm. The threshold operator is the ordinary min-kernel integral

`f ↦ [t ↦ ∫ (min(t,u)−t₀)f(u)du]`.

This is a constructed bounded operator family; no abstract operator continuation premise is assumed.

## Dense source

[CuspGreenOperatorDensity.lean](../ConjectureD/Analytic/CuspGreenOperatorDensity.lean) applies the pinned continuous-function density theorem to the actual finite collar measure. The required regularity instances are supplied for that literal measure. It proves that continuous collar sources map densely into L², identifies the constructed operator with their literal ordinary kernel integrals, and proves uniqueness of the bounded extension from these source values.

Density alone is not used to infer differential trace regularity. That analytic statement is proved directly for every L² source below.

## Derivative trace

[CuspGreenOperatorTrace.lean](../ConjectureD/Analytic/CuspGreenOperatorTrace.lean) constructs the actual bounded source functional

`f ↦ ∫ exp(−κ(u−t₀))f(u)du`

on the collar L² space. It proves ordinary integrability and exact agreement with the previous continuous-source boundary trace. Its operator norm is at most `sqrt(L)*exp(RL)` for ‖κ‖≤R, and at most `sqrt(L)` throughout Re κ≥0. At κ=0 it is exactly the ordinary source integral.

The same module defines the actual Green source integral at every real observation t, proves its convergence, and identifies it with the continuous operator output on the collar. For every L² source and every κ, `hasDerivWithinAt_cuspGreenCollarResponse_boundary` proves that its derivative from the physical half-line at t₀ is exactly the bounded trace functional.

The proof handles the boundary singleton as a null set. Away from that singleton, the actual scalar kernel supplies the pointwise derivative limit. The bound

`‖Gκ(t,u)/(t−t₀)‖ ≤ exp(‖κ‖(1+T−t₀))`

for t₀<t<t₀+1 gives an ordinarily integrable majorant after multiplication by the source norm. Dominated convergence proves the derivative of the actual integral. No smoothness of the L² source, assigned derivative value, or trace oracle is assumed.

[CuspGreenOperatorTraceAnalytic.lean](../ConjectureD/Analytic/CuspGreenOperatorTraceAnalytic.lean) also proves that the actual trace functional is entire in operator norm, with its operator-norm threshold limit. The proof identifies the existing Hilbert-space functional with the evaluated actual kernel operator and uses the Banach exponential and continuous-linear composition.

## Scope

The results are compact finite-collar operators with a true derivative trace and operator-norm entire dependence. They do not supply a bounded inverse on the whole half-line, a weak or classical forced equation for arbitrary L² sources, an unbounded Laplacian domain characterization, matching with modular core traces, a modular rank-one gluing formula, or a continued modular resolvent. The earlier forced equation and scalar Wronskian identities remain available for their continuous compact-source class through the proved source agreement.

## Verification

The source closure consists of `CuspGreenOperatorBasic`, `CuspGreenOperatorKernel`, `CuspGreenOperatorLinear`, `CuspGreenOperatorAnalytic`, `CuspGreenOperatorDensity`, `CuspGreenOperatorTrace`, and `CuspGreenOperatorTraceAnalytic`. The leaf imports are `CuspGreenOperatorAnalytic`, `CuspGreenOperatorDensity`, and `CuspGreenOperatorTraceAnalytic`.

The principal targeted builds exited 0 without warnings. The combined audit inspected the actual measure, ordinary integral representation and convergence, compactness, norm bounds, complete operator-holomorphy types, dense-source uniqueness and actual L² boundary derivative. Every inspected axiom closure contains only `propext`, `Classical.choice`, and `Quot.sound`. Local artifacts are `/tmp/cusp-green-operator-audit.lean` and `/tmp/cusp-green-operator-audit.txt`.

Root imports and the delivery-wide clean source/dependency audit remain parent integration work. This bounded task changed no existing source, root, script, execution-state file or commit.
