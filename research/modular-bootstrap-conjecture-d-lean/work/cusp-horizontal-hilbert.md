# Horizontal averaging in the cusp Hilbert space

## Result

[CuspHorizontalHilbertBasic.lean](../ConjectureD/Analytic/CuspHorizontalHilbertBasic.lean) defines `cuspHilbert H` as the actual complex `L²` space for `modularMeasure.restrict {τ | H < τ.im}`. Restriction from `ModularHilbert` is a complex-linear contraction. Zero extension by the actual set indicator is an isometry and a right inverse of restriction, so restriction is surjective. The restrictions of the actual smooth automorphic core form a dense range.

[CuspHorizontalHilbertMean.lean](../ConjectureD/Analytic/CuspHorizontalHilbertMean.lean) proves Jensen's inequality for the literal ordinary horizontal integral. For `H ≥ 1`, the averaged core representative has genuine finite squared norm in the restricted cusp measure, bounded by the squared norm of the input on that same cusp. The proof uses the exact hyperbolic-measure conversion from the previous [horizontal estimate](cusp-horizontal-poincare.md).

[CuspHorizontalHilbert.lean](../ConjectureD/Analytic/CuspHorizontalHilbert.lean) constructs the resulting bounded operator `cuspAverage H hH : cuspHilbert H →L[ℂ] cuspHilbert H`, with operator norm at most one. Its agreement with the literal ordinary horizontal integral is proved almost everywhere for every smooth core representative. The residual `cuspResidual H hH := id - cuspAverage H hH` is bounded and agrees with the actual average-subtracted core representative.

[CuspHorizontalHilbertClosed.lean](../ConjectureD/Analytic/CuspHorizontalHilbertClosed.lean) proves, for every vector `u` in the actual closed-gradient domain,

\[
\|\mathrm{cuspResidual}_H(\mathrm{restrict}_H u)\|^2
\le H^{-2}\|\mathrm{closedGradient}\,u\|^2.
\]

It also proves convergence and the matching inequality for the ordinary squared-norm integral of the output class. On the actual complete graph form domain, the resulting continuous linear map `cuspFormResidual H hH` satisfies the stronger energy estimate above and the operator-norm bound

\[
\|\mathrm{cuspFormResidual}_H\|\le H^{-1}.
\]

## Proof

The pinned product-`Lp` and conditional-expectation interfaces were inspected first. `condExpL2` is an actual orthogonal projection, but identifying its height sigma-algebra realization with the requested ordinary horizontal integral would require additional factorization machinery. The proof instead uses `LinearMap.extendOfNorm` on the already proved dense restrictions of the concrete smooth core. This API permits an algebraic source space; no invented norm on raw smooth functions is needed. The ordinary Jensen estimate supplies the required bound, including independence of representatives.

The closed-domain estimate follows from the actual graph closure. The squared energy inequality defines a closed subset of the complete graph form domain because restriction, the residual, and the graph gradient are continuous linear maps. The actual theorem `ModularGradient.coreForm_denseRange` is derived from the proved graph-closure identity and smooth graph approximants. The previous concrete core estimate and this density therefore prove the inequality throughout the form domain. Applying it to the canonical graph lift proves the closed-gradient-domain estimate; the exact mass-plus-energy norm gives the final operator bound.

## Scope

The ordinary horizontal-integral formula is explicitly proved on the dense smooth core. The map on arbitrary cusp `L²` vectors is its bounded extension. No arbitrary-representative slice formula, identification with a conditional expectation, idempotence, selfadjointness, or characterization of the averaging range is asserted. The scalar horizontal mode is retained separately; the estimate supplies suppression of the residual on the completed form domain, not compactness or a spectral gap by itself.

## Verification

`lake build ConjectureD.Analytic.CuspHorizontalHilbertClosed` succeeds, checking all four modules. The separate Lean audit passed for all 50 source declarations, including both private restriction helpers, and printed the exact bounded-operator, closed-domain, ordinary-integral, and form-domain types. Every axiom closure is contained in `{propext, Classical.choice, Quot.sound}`. No new axiom, `sorry`, native evaluation, or increased heartbeat limit is used. The source and note whitespace check is clean.
