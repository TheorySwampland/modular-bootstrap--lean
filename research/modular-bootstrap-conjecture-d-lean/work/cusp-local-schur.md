# Finite-height Schur continuation

The four `CuspLocalSchur` modules construct an actual bounded-operator continuation, supported by [CuspConstantLocalResponse.lean](../ConjectureD/Analytic/CuspConstantLocalResponse.lean). Let `H = ModularHilbert`, `z(κ)=1/4−κ²` and `P_T=modularLowCut(exp T)`. In [CuspLocalSchurContinuation.lean](../ConjectureD/Analytic/CuspLocalSchurContinuation.lean), `continuedLocalSchur_analyticAt_zero L T` proves genuine operator-norm analyticity of an `H →L[ℂ] H` family at `κ=0`. Its companion limit theorem is also in that norm.

## Formula

[Basic.lean](../ConjectureD/Analytic/CuspLocalSchurBasic.lean) defines the local zero-trace response `Q`, source functional `N` and trace-correction vector `v`. The family is exactly `Q + (D⁻¹ • N).smulRight v`, where `D` is the actual continued global Schur denominator. The source cutoff acts on the whole source functional and zero-trace response. The output cutoff acts on the response and correction vector. The correction uses the global constant source; its source is not cut. The denominator is not locally truncated.

The constrained quarter unit, the entire compressed scalar Green operator, the analytic ordinary constant-pairing functional and the analytic local constant vector supply the terms. Proved nonvanishing of `D` at zero justifies its reciprocal there. The pairing is complex-linear in the source, with the original Schur signs and normalization.

The constant vector is the actual source-isometric lift of the finite logarithmic profile. For `T≥0` its literal AE representative is the physical response on `1<y≤exp T`, zero elsewhere. The `√y` factor is retained, and `T=0` gives zero. Analyticity holds for `κ≠−1/2`; agreement with the actual scalar inverse requires `Re κ>0`.

## Physical scope

For `L,T≥0` and `Re κ>0`, [Physical.lean](../ConjectureD/Analytic/CuspLocalSchurPhysical.lean) proves

`continuedLocalSchur L T κ = P_L ∘ actualSchurResolvent(z(κ)) ∘ P_T`.

[Expansion.lean](../ConjectureD/Analytic/CuspLocalSchurExpansion.lean) is an algebraic identity of the literal totalized maps. Consequently, the displayed equality alone does not assert invertibility at a singular parameter. Actual physical inverse identities use the separate proved regularity conditions in `CuspSchurNearThreshold`.

Sharp cuts establish Hilbert-space values, not form-domain membership. No global form-valued threshold response or unweighted global resolvent continuation follows. The new [scalar horizontal-gradient identity](../ConjectureD/Analytic/CuspScalarHorizontalGradient.lean) and [constrained gradient channels](../ConjectureD/Analytic/CuspLocalSchurGradientBasic.lean) are separate preparation: the latter are the uncut hyperbolic-frame components `y∂x` and `y∂y`. Full Schur gradient assembly and its physical identification are not supplied by those two modules. The counterexample remains unconstructed.

## Evidence

The historical constant-vector audit covered five declarations; the aggregate Schur audit covered eighteen declarations: six definitions, seven analytic endpoints, four physical identities and the expansion theorem. Both recorded exit 0 with only the standard three axioms. Source comparison confirmed preserved statements and proofs after durable import paths, removal of old Scratch qualifiers and comment updates; independent review passed the promoted scope and both gradient-preparation modules.

The one-off records and complete log formerly under `.lake/threshold-next/` were removed during archive cleanup. This note preserves their historical conclusion; the final integrated build and readable-check scope are recorded in [STATE.md](STATE.md#historical-verification).
