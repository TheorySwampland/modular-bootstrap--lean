# Weak equation for the actual collar Green response

For every ordinary finite-collar L² source, the already constructed Green response now solves −U″+κ²U=f in the distributional test pairing, including tests extending across the source cutoff. The proof also retains the full boundary formula and constructs the actual L² second weak-derivative data. All statements include κ=0.

This continues the [finite-collar operator](cusp-green-operator.md) and [scalar boundary identity](cusp-green-trace.md) toward the [spectral route](spectral-route.md). ENTRY and the current execution state were reread. The pinned X convention remains κ=s−1/2, giving −∂ₜ²+κ²; source commit `09655955244e982cae6344d1ccfdc423b6e14277`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`, `app:spectral-resolution` before `eq:cusp-gluing`.

## Literal source and response

The source space remains `Lp ℂ 2 (cuspGreenCollarMeasure a b)`, with literal unnormalized Lebesgue measure on the subtype `Icc a b`. The response is the existing function

`U(t)=∫[a,b] cuspGreen(a,t,u,κ) f(u)du`.

Every such integral is ordinarily convergent. Its restriction to the observation collar is the actual continuous operator output. No source continuity or differentiability is required in this development. The endpoint b truncates the source and observation collar; it does not impose an upper Dirichlet boundary.

## Kernel identity

[CuspGreenOperatorWeakKernel.lean](../ConjectureD/Analytic/CuspGreenOperatorWeakKernel.lean) proves the scalar test identity directly from the actual Green kernel, for every κ and every source point u∈[a,b], including both endpoints. Two ordinary fundamental-theorem-of-calculus identities are applied to the actual left and right Wronskians; the proved derivative jump gives the source value ψ(u).

For a globally C² complex test ψ, the full identity is

`∫[a,b] G(t,u)(−ψ″(t)+κ²ψ(t))dt`

`=ψ(u)+G′right(b,u)ψ(b)−G(b,u)ψ′(b)−G′left(a,u)ψ(a)`.

Ordinary integrability follows from actual kernel continuity and the C² test. A lower derivative condition on ψ is unnecessary because G(a,u)=0.

## L² pairing

[CuspGreenOperatorWeakPairing.lean](../ConjectureD/Analytic/CuspGreenOperatorWeakPairing.lean) proves that the actual double kernel/source/test integrand is integrable before applying Fubini. A continuous product-collar kernel is bounded; the finite-collar L² source is ordinarily L¹. The resulting bilinear pairing moves the symmetric Green kernel between the test and source sides.

[CuspGreenOperatorWeakEquation.lean](../ConjectureD/Analytic/CuspGreenOperatorWeakEquation.lean) applies the scalar identity to that justified pairing. For every globally C² complex ψ and every source f in the actual collar L² space,

`∫[a,b] U(t)(−ψ″(t)+κ²ψ(t))dt`

`=∫[a,b] ψ(u)f(u)du − U(b)(κψ(b)+ψ′(b)) − trace(f)ψ(a)`.

Here `trace(f)` is the existing actual inward derivative functional `∫exp(−κ(u−a))f(u)du`. The upper term is retained with its outgoing Robin coefficient. This formula neither sets U(b) to zero nor assumes an unproved solution or domain record.

For C² tests whose topological support lies inside (a,b), all boundary terms vanish. `cuspGreenCollarResponse_weakODE` states the genuine distributional pairing, and `cuspGreenCollarResponse_weakODE_interval` gives the same equation in the ordinary real-coordinate interval integral. The collected endpoint includes integrability of both sides. Smooth compact tests are a special case of this C² test class.

The pairing is complex bilinear; no conjugation convention is implicit. Its equation is exactly the complex-valued distributional equation −U″+κ²U=f.

## Weak derivative data

[CuspGreenOperatorWeakSecond.lean](../ConjectureD/Analytic/CuspGreenOperatorWeakSecond.lean) defines the actual L² class

`cuspGreenCollarWeakSecondDerivative = κ² • cuspGreenCollarL2Operator κ f − f`.

Its almost-everywhere representative is exactly κ²U−f, and its actual L² membership is proved. The ordinary test identity

`∫ U ψ″ = ∫ (cuspGreenCollarWeakSecondDerivative f) ψ`

identifies this class as the second weak derivative on (a,b). The response itself also has proved ordinary L² membership. The second-derivative data are supplied by an actual bounded complex linear map, with norm at most

`‖κ‖² ‖cuspGreenCollarL2Operator κ‖ + 1`.

Combining this with the existing explicit collar-operator bound gives a fully quantitative source bound. This is concrete L² second weak-derivative data; an H¹ first-derivative representative and a full H² or unbounded-operator domain characterization are not inferred automatically.

## Exterior

[CuspGreenOperatorWeakExterior.lean](../ConjectureD/Analytic/CuspGreenOperatorWeakExterior.lean) extends the previous scalar outgoing calculation to every collar L² source. For t≥b,

`U(t)=exp(−κ(t−b))*U(b)`.

Thus the actual derivative from the exterior at b is −κU(b), and the ordinary derivative above b has the same expression. The exact norm is `exp(−Re(κ)(t−b))*‖U(b)‖`, giving decay when Re κ>0. At κ=0 the entire exterior response is constant. No unrestricted threshold decay is claimed.

## Observation interval

[CuspGreenOperatorWeakHalfline.lean](../ConjectureD/Analytic/CuspGreenOperatorWeakHalfline.lean) allows the observation interval to extend from a to any D≥b. It proves ordinary interval integrability of the test pairing, then combines the finite-collar identity with the actual exterior Wronskian identity. The boundary terms at the source cutoff b cancel exactly.

The resulting full formula is

`∫[a,D] U(−ψ″+κ²ψ)=∫[a,b]ψf−U(D)(κψ(D)+ψ′(D))−trace(f)ψ(a)`.

For a C² test with topological support inside (a,D), the remaining boundary terms vanish. The endpoint `cuspGreenCollarResponse_weak_halflineODE` therefore proves source reproduction for compact tests that cross b, for every κ. The source integral remains on its literal original collar. This establishes the local half-line test equation without adding a source at the cutoff or imposing U(b)=0.

## Endpoint and scope

[CuspGreenOperatorWeak.lean](../ConjectureD/Analytic/CuspGreenOperatorWeak.lean) collects the actual value L² membership, zero lower boundary value, genuine lower derivative trace, genuine upper exterior derivative, actual second weak-derivative L² membership, and integrable weak-equation pairings. Its only inputs are a≤b, an arbitrary complex κ, and an actual collar L² source.

The upper derivative certified here is from the exterior half-line. Ordinary interior first differentiability, matching the two derivative traces, solution uniqueness, an H² domain identification, full modular trace matching and modular resolvent gluing remain separate. No assumed weak equation or smooth-source premise is used for the all-L² result.

## Verification

The new source closure consists of `CuspGreenOperatorWeakKernel`, `CuspGreenOperatorWeakPairing`, `CuspGreenOperatorWeakEquation`, `CuspGreenOperatorWeakSecond`, `CuspGreenOperatorWeakExterior`, `CuspGreenOperatorWeakHalfline`, and the `CuspGreenOperatorWeak` interface. The interface build exited 0 without warnings.

The combined type and axiom audit covers the actual scalar Green identity, double-integral convergence, Fubini pairing, full L² boundary formula, both weak-equation forms, weak-second-derivative identity and bounded operator, exterior derivative and decay, and the collected endpoint. It exited 0; all inspected axiom closures contain only `propext`, `Classical.choice`, and `Quot.sound`. Local audit artifacts are `/tmp/cusp-green-operator-weak-audit.lean` and `/tmp/cusp-green-operator-weak-audit.txt`.

Root imports and the complete delivery-wide clean audit remain parent integration work. This bounded task changed no existing source, root, execution-state file, script or commit.
