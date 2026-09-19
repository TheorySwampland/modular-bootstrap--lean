# Scalar cusp boundary trace

The actual compact-source scalar Green integral now has a certified derivative trace, its interior derivative tends to that trace, prescribed boundary data have an explicit Dirichlet-to-derivative formula, and moving the Dirichlet cut gives an exact rank-one comparison. All of these identities include the threshold κ=0.

This continues the scalar part of [the spectral route](spectral-route.md), using the existing [integral solution](cusp-green-solution.md) and [threshold continuation](cusp-green-threshold.md). The source convention remains X, commit `09655955244e982cae6344d1ccfdc423b6e14277`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`, `app:spectral-resolution` before `eq:cusp-gluing`: κ=s−1/2 and the scalar differential expression is −∂ₜ²+κ². ENTRY and the current execution state were reread for this cycle.

## Trace

[CuspGreenTrace.lean](../ConjectureD/Analytic/CuspGreenTrace.lean) defines the actual source integral

`cuspGreenBoundaryTrace(t₀,κ,f) = ∫[t₀,∞) exp(−κ(u−t₀))f(u)du`.

For continuous compactly supported complex f, the weighted integrand is ordinarily integrable on the whole real line and hence on the physical half-line. The finite cutoff identity is proved from actual source support. Comparing the derivative of the genuine finite Green formula with this integral proves

`HasDerivWithinAt (cuspGreenSolution t₀ κ f) (cuspGreenBoundaryTrace t₀ κ f) (Ici t₀) t₀`.

The theorem `derivWithin_cuspGreenSolution_boundary` identifies the literal within derivative. The orientation is increasing t, into the half-line. An outward normal derivative uses the opposite sign. At κ=0 the derivative trace is the ordinary total source integral.

[CuspGreenTraceFlux.lean](../ConjectureD/Analytic/CuspGreenTraceFlux.lean) proves the actual interior first-order identity

`U′(t)+κU(t)=cuspGreenBoundaryTrace(t,κ,f)`,

where U is the already defined Green integral with boundary t₀ and t>t₀. The moving trace itself is differentiable with derivative `κ*trace−f(t)`. Its continuity and the genuine zero Dirichlet limit show that U′ tends to the certified derivative trace as t decreases to t₀. Thus the trace is also the limit of ordinary interior derivatives, rather than only a separately assigned boundary value.

## Bound

[CuspGreenTraceAnalytic.lean](../ConjectureD/Analytic/CuspGreenTraceAnalytic.lean) proves entire dependence on κ by ordinary dominated parameter integration. It also proves integrability of the parameter derivative integrand and actual differentiation under the source integral.

If f vanishes above U and ‖κ‖≤R, the exact disk estimate is

`‖trace(t₀,κ,f)‖ ≤ exp(R(U−t₀)) ∫[t₀,∞)‖f(u)‖du`.

On the closed right half-plane Re κ≥0, the stronger estimate is

`‖trace(t₀,κ,f)‖ ≤ ∫[t₀,∞)‖f(u)‖du`.

No assumed analytic trace map or continuation record is introduced. These are scalar holomorphy and explicit ordinary source-norm estimates; an operator-valued trace-space realization remains separate.

## Boundary datum

[CuspGreenBoundaryData.lean](../ConjectureD/Analytic/CuspGreenBoundaryData.lean) defines

`U_g(t)=cuspGreenSolution(t₀,κ,f,t)+g exp(−κ(t−t₀))`.

It proves the actual boundary value and right limit g, the forced ODE for every κ on t>t₀, ordinary derivative certificates, and the inward derivative formula

`∂ₜU_g(t₀+)=cuspGreenBoundaryTrace(t₀,κ,f)−κg`.

Thus the homogeneous Dirichlet-to-inward-derivative multiplier is −κ. The lifted solution is entire in κ at each physical position and decays at infinity when Re κ>0. The theorem does not assert outgoing decay at κ=0 for arbitrary g.

## Cut height

[CuspGreenBoundaryHeight.lean](../ConjectureD/Analytic/CuspGreenBoundaryHeight.lean) first proves the exact kernel identities above and below the new boundary. Actual interval splitting and ordinary compact-source integrability then give, for a≤b≤t and every complex κ,

`U_a(t)=U_b(t)+exp(−κ(t−b))*U_a(b)`.

The coefficient is the complete actual source integral U_a(b). No premise makes the source vanish between a and b; that removed source interval contributes to this coefficient. This is a rank-one comparison between two constructed scalar Green responses, including the removable threshold. It is not a comparison of the unconstructed modular cut resolvents.

## Boundary identity

[CuspGreenBoundaryIdentity.lean](../ConjectureD/Analytic/CuspGreenBoundaryIdentity.lean) defines h(t)=exp(−κ(t−t₀)) and the actual weighted flux W(t)=h(t)*trace(t,κ,f). On the physical interior it equals the bilinear Wronskian

`W(t)=h(t)U′(t)−h′(t)U(t)`.

Ordinary differentiation and the fundamental theorem of calculus prove

`∫[a,b] h(t)f(t)dt=W(a)−W(b)`.

The weighted source is continuous and interval-integrable. At t=t₀, W is exactly the derivative trace. This sign agrees with the existing equation −U″+κ²U=f.

Beyond a source cutoff B≥t₀, the same actual cut-height identity gives the all-parameter outgoing coefficient formula

`U(t)=exp(−κ(t−B))*U(B)` for t≥B,

and the ordinary interior derivative satisfies U′=−κU there. No division by κ is used, so at κ=0 this is the already established constant exterior source moment, without an unsupported decay assertion.

## Scope

Every analytic solution endpoint concerns actual functions and ordinarily convergent integrals of global continuous compactly supported sources. The half-line derivative orientation and physical interior conditions are explicit. No uniqueness theorem, weighted Hilbert-space inverse, modular boundary trace, unbounded-operator domain identification, core/cusp compactness, operator-valued continuation, or modular gluing theorem is inferred.

## Verification

The new source closure contains `CuspGreenTrace`, `CuspGreenTraceAnalytic`, `CuspGreenTraceFlux`, `CuspGreenBoundaryData`, `CuspGreenBoundaryHeight`, and `CuspGreenBoundaryIdentity`. Importing the two leaf modules `CuspGreenBoundaryIdentity` and `CuspGreenTraceAnalytic` covers this closure.

All targeted builds exited 0 without warnings. The combined declaration/axiom audit of trace integrability, the within derivative, interior derivative limit, flux identity, cut-height relation, prescribed-data equation, boundary Wronskian identity, exterior coefficient, entire trace and both norm estimates exited 0. Every inspected axiom closure contains only `propext`, `Classical.choice`, and `Quot.sound`. Complete endpoint types were checked from the compiled environment. Local audit artifacts are `/tmp/cusp-green-trace-audit.lean` and `/tmp/cusp-green-trace-audit.txt`.

The delivery-wide root import and clean source/dependency audit remain parent integration work. This bounded task changed no existing source, root, script, execution-state file, or commit.
