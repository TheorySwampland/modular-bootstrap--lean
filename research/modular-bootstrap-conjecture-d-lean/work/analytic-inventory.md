# Analytic inventory

The latest [theta continuation](theta-continuation.md) constructs the scalar-spin seeds and supersedes the former blanket zero-energy continuation gap. New [propagation](propagation.md), [vacuum remainder](vacuum-remainder.md), [finite-spin density](finite-laplace-density.md), [weighted form](weighted-moment.md) and [integral positivity](positive-kernel-integral.md) results further narrow the obligations. [STATE.md](STATE.md) is authoritative for the current remaining scope.

The current cycle adds [complex Poincaré analysis](poincare-analytic.md), [scattering arithmetic and a concrete spectral route](spectral-route.md), [vacuum leading bounds](vacuum.md), [signed holomorphic cancellation](moment-cancellation.md), and [actual weighted Laplace-test density](laplace-test.md). The search record below is historical; these newer notes and [STATE.md](STATE.md) govern current scope.

The later [kernel-analytic note](kernel-analytic.md) records the proved normal convergence, joint complex differentiability, and separate entire dependence of the actual higher kernel. [physical-bound.md](physical-bound.md) records its `64π² sqrt(eE)` and `32π² eE` bounds. [poincare.md](poincare.md) records the actual convergent cusp-quotient series, full modularity for real `s>1`, and energy-subtraction convergence for real `s>0`. These additions close the corresponding elementary/convergent-region obligations below; canonical continuation of the full seeds, the central continued arithmetic term and spatial positivity remain unproved.

This inventory records the analytic search and checked interfaces on 2026-09-19. The counterexample remains incomplete: none of the reusable interfaces below supplies the canonical continued point seed or the spatial positivity theorem required by F1 and F4.

## Source identity

The tested environment is Lean `4.34.0`, with mathlib commit `5ed2965256430c3649e86755f9576b54eca72435` at `/Users/Reiko/.local/share/lean/mathlib/v4.34.0`, selected through the unit's Lake package override. `git rev-parse HEAD` returned that exact commit. The relevant inspected source hashes are:

| File relative to mathlib | SHA-256 |
|---|---|
| `Mathlib/NumberTheory/ModularForms/DedekindEta.lean` | `12025975810dd12592bbcfb722a52fc9a446d1b88e96de08cfc9e93df1904886` |
| `Mathlib/NumberTheory/ModularForms/Discriminant.lean` | `22e4f197de50b674c52e894403eae660c5ddf894fd2e4a4029b884775887ac79` |
| `Mathlib/Analysis/InnerProductSpace/LaxMilgram.lean` | `eba401b4723e7107cb57769a28232f1f1d1eb670eaca647f7cdc66a9c67091cb` |

The frozen mathematical handoff was read in full: [entry](../ENTRY.md), [acceptance](../ACCEPTANCE.md), [statement](../input/statement.md), [foundation](../input/foundation.md), and [source map](../input/source-map.md). No new mathematical source baseline or external computational input was adopted.

## Search evidence

Local search covered all pinned mathlib `.lean` files for `selberg`, `pretrace`, `kloosterman`, `maass`, and Poincaré-series spellings; module inventories covered `NumberTheory/ModularForms`, spectral/resolvent files, Gamma/Beta, polynomial approximation, and continuous-function density in Lp. The only substantive local Selberg match was `Mathlib/NumberTheory/SelbergSieve.lean`, an upper-bound sieve unrelated to the pretrace formula or finite Kloosterman divisor identity. `Analysis/Normed/Algebra/Spectrum.lean` studies spectra in normed algebras; its resolvent results do not give the unbounded modular Laplacian's spectral resolution. No suitable canonical continuation or pretrace declaration was found.

Web searches included `Lean mathlib Dedekind eta modular transformation eta_S eta_T`, `Lean formalization Selberg trace formula Poincare series Kloosterman spectral`, quoted `Lean`/`pretrace`, `Lean4`/`Selberg`/`trace formula`, `Lean`/`Kloosterman`/`formalization`, and `Lean`/`Poincaré series`/`formalization`, with additional GitHub and mathlib-documentation queries. They identified no reusable checked Lean pretrace or canonical point-seed continuation implementation. This is a search result, not a proof that no implementation exists. No unrelated repository or theorem stated with an analytic axiom was accepted as a dependency.

The search did locate a stronger eta result than the original handoff advertised: [the pinned Discriminant module](https://github.com/leanprover-community/mathlib4/blob/5ed2965256430c3649e86755f9576b54eca72435/Mathlib/NumberTheory/ModularForms/Discriminant.lean) proves the actual eta S transformation. Its [documentation](https://leanprover-community.github.io/mathlib4_docs/Mathlib/NumberTheory/ModularForms/Discriminant.html#ModularForm.eta_comp_eq_csqrt_I_inv) was inspected, then the pinned local declaration and its proof were checked. The proof uses the E2 transformation, logarithmic derivatives, connectedness of the upper half-plane, and evaluation at `I`; the transformation is not an assumption parameter.

## Checked interface

The machine-generated full types and transitive axiom lists are in [analytic-inspection.log](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/7d2ce431c896df3baa8c6ef49458dd0ffc512827/research/modular-bootstrap-conjecture-d-lean/work/analytic-inspection.log), reproduced from [analytic-inspection.lean](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/7d2ce431c896df3baa8c6ef49458dd0ffc512827/research/modular-bootstrap-conjecture-d-lean/work/analytic-inspection.lean). These are candidate and bridge checks; they do not establish the counterexample endpoint.

| Requirement | Actual available declaration | Scope |
|---|---|---|
| Actual eta nonvanishing | `ModularForm.eta_ne_zero` | Every complex argument in `UpperHalfPlane.upperHalfPlaneSet`; eta is the actual infinite product |
| Actual eta S transformation | `ModularForm.eta_comp_eq_csqrt_I_inv` | `eta (-1/z) = (sqrt I)⁻¹ * sqrt z * eta z` on the upper half-plane, principal complex square root |
| Inversion after coercivity | `IsCoercive.continuousLinearEquivOfBilin` | A bounded real bilinear form on a complete real Hilbert space, with an explicit coercivity hypothesis; supplies neither coercivity nor a complex-linear inverse |
| Complex Neumann route | `IsUnit.one_sub_of_norm_lt_one`, `hasSum_geom_series_inverse` | Normed ring with `HasSummableGeomSeries`, including complete operator algebras; still requires the strict contraction estimate |
| Gamma/Beta integral | `Complex.betaIntegral_eq_Gamma_mul_div` | Both arguments have positive real part; does not automatically justify continued spectral integrals |
| Compact Lp density | `ContinuousMap.toLp_denseRange` | Compact normal Borel domain, weakly regular finite measure, `1 ≤ p < ∞`, and the displayed topological/scalar assumptions |
| Polynomial uniform density | `polynomialFunctions.topologicalClosure` | Polynomial real-valued functions on a compact subset of the real line |

The new [Eta module](../ConjectureD/Analytic/Eta.lean) proves `eta_add_one`, `eta_neg_inv`, `eta_ne_zero`, `eta_norm_sq_pos`, the squared-norm transformation under the public `ModularGroup.S` and `ModularGroup.T` actions, and positivity and S/T invariance of

```text
etaInvariantDenominator τ = Real.sqrt τ.im * ‖ModularForm.eta τ‖ ^ 2.
```

This is the exact factor needed to convert a reduced modular completion into a character partition function. The module introduces no new eta-like function or assumed modular multiplier. Its checked axiom closure contains only `propext`, `Classical.choice`, and `Quot.sound`.

The [ScalarNormalization module](../ConjectureD/Analytic/ScalarNormalization.lean) proves ordinary integrability of `E ^ (-1/2) * exp (-2πyE)` on `Ioi 0` for every `y > 0`, evaluates its integral as `1 / sqrt (2*y)`, and proves the F3 normalization after multiplication by `sqrt y`. It separately evaluates the thermal transform of `Measure.dirac 0` as `sqrt y`. These distinguish the constant rank-one density contribution from the scalar threshold atom without inferring integrability from Hilbert membership. The proof reuses the pinned `Real.integral_rpow_mul_exp_neg_mul_Ioi`, `integrableOn_rpow_mul_exp_neg_mul_rpow`, and `Real.Gamma_one_half_eq` with their positive-parameter hypotheses; all four new declarations have only standard logical axioms in their closure.

The [CosRoot module](../ConjectureD/Analytic/CosRoot.lean) defines the exact entire series `∑' n, (-1)^n * z^n / (2*n)!`, proves summability, constructs its `FormalMultilinearSeries` with infinite radius, and proves `AnalyticAt ℂ cosRoot z` at every `z`. `cosRoot_ofReal_nonneg` identifies it with the real square-root cosine only under `0 ≤ x`; no global complex square-root identity is used. The source and [official documentation](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/SpecialFunctions/Trigonometric/Series.html#Complex.hasSum_cos) of `Complex.hasSum_cos` were inspected before reuse. The elementary coefficient bound compares `(2*n)!` with `n!` and uses the exponential-series summability theorem.

The same module proves `‖cosRoot z - 1‖ ≤ ‖z‖ * exp ‖z‖`, an intact product-minus-one bound, its scaled bound, and absolute summability over positive squared denominators. `summable_weighted_cosRoot_mul_sub_one` allows coefficients `a n` satisfying the explicit local hypothesis `∀ n, ‖a n‖ ≤ 1`. The Kloosterman module below now proves that bound for the actual arithmetic weights. These are pointwise higher-kernel summability results. Parameter-local normal convergence, the zero-order arithmetic term, and canonical Poincaré continuation are not claimed. Every audited declaration has only the three standard logical axioms.

## Finite arithmetic and higher kernel

The [Kloosterman module](../ConjectureD/Analytic/Kloosterman.lean) defines the finite sum over `(ZMod (n + 1))ˣ` using the actual standard additive character. Before implementation, local declaration search and [official CircleAddChar documentation](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/SpecialFunctions/Complex/CircleAddChar.html#ZMod.stdAddChar_coe) identified `ZMod.stdAddChar_coe` as the bridge to `exp (2 * π * I * k / ℓ)`, `AddChar.norm_apply` for its unit norm on a finite group, and `Fintype.card_le_of_injective` with `Units.val_injective` for the unit-count bound. The pinned modules `Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar` and `Mathlib.Analysis.Normed.Ring.Finite` were compiled before use.

`kloostermanPhase_eq_exp` fixes the normalization using integer representatives of the unit and its unit-group inverse. `norm_kloostermanSum_le` proves `|S(j,J;n+1)| ≤ n+1`; `kloostermanPhase_zero` and `kloostermanSum_zero` prove the denominator-one phase and sum equal one. There is no primality, coprimality, or nonzero-spin hypothesis on these endpoints.

`higherKernelTerm` contains the two exact arguments `4π²(E+J)(e+j)` and `4π²(E−J)(e−j)`, divided by `(n+1)²`, and multiplies the intact product-minus-one by `S(j,J;n+1)/(n+1)`. `higherKernel` includes the overall factor two. The declarations `summable_higherKernelTerm`, `summable_norm_higherKernelTerm`, and `higherKernel_hasSum` prove genuine pointwise convergence for every pair of complex energies and integer spins, using the proved arithmetic bound rather than a bounded-weight hypothesis. `higherKernelTerm_physical` proves agreement with the two real square-root cosines on `e ≥ |j|`, `E ≥ |J|`. The scalar input and output origin vanishing identities are also proved.

The higher kernel is only the nonzero-order series. No continued Kloosterman-zeta central term or canonical point seed is defined here. Uniform convergence on parameter compacts and full-kernel physical reality remain separate obligations.

## Verification command

Commands are run from the unit root. The following completed with exit status `0`:

```sh
lake build Mathlib.NumberTheory.ModularForms.Discriminant
lake build ConjectureD.Analytic.Eta
lake build ConjectureD.Analytic.ScalarNormalization
lake build ConjectureD.Analytic.CosRoot
lake build Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar Mathlib.Analysis.Normed.Ring.Finite
lake build ConjectureD.Analytic.Kloosterman
lake build Mathlib.Analysis.InnerProductSpace.LaxMilgram Mathlib.Analysis.SpecialFunctions.Gamma.Beta Mathlib.MeasureTheory.Function.ContinuousMapDense Mathlib.Topology.ContinuousMap.StoneWeierstrass
lake env lean work/analytic-inspection.lean > work/analytic-inspection.log 2>&1
```

The project build compiled the delivered eta source. This local module check is not the acceptance contract's final clean endpoint build, content manifest, or complete audit; those remain the integration verification's responsibility.

The Kloosterman source build completed with exit `0` (3330 jobs). A subsequent `lake env lean --stdin` inspection of `kloostermanPhase_eq_exp`, `norm_kloostermanSum_le`, `kloostermanSum_zero`, `higherKernelTerm_physical`, `summable_norm_higherKernelTerm`, and `higherKernel_hasSum` also completed with exit `0`; `#print axioms` reported only `propext`, `Classical.choice`, and `Quot.sound`. The earlier `analytic-inspection.log` predates this module; the full integration audit must discover and export its declarations with the other delivered sources.

## Remaining proof route

The actual quotient, energy-subtracted series, joint compact normal convergence, and entire higher kernel are now proved. Canonical continuation is still required for the zero-energy base seeds, followed by the complete Fourier–Laplace identity and separately continued central/threshold terms. [spectral-route.md](spectral-route.md) gives the concrete construction order and distinguishes a checked external resolvent candidate from the missing automorphic continuation.

F2 still needs the weak joint continued-zeta bound and Selberg finite divisor identity. The higher-kernel physical bounds and denominator-one vacuum factorization are proved; those do not supply the continued central term or full vacuum remainder.

F4 remains the largest missing component: a matching spectral/pretrace theorem must establish positivity of the actual continued spatial kernel. F5 now has real reference measures, regularized weighted finiteness, actual point-seed finite-difference identities, and controlled one-row Laplace density. The continued pairing, horizontal integration of positivity, finite-spin assembly, and quadratic-form continuity remain.

F6–F8 require quantitative propagation, coercivity on the actual low-band operator, its inverse, ordinary L1 smoothing, and the typed threshold anchor. Generic inverse results and the new cancellation estimates do not establish those hypotheses. The current construction-specific obligations are listed in [STATE.md](STATE.md).
