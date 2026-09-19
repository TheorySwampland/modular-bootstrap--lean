# Cusp cutoff coherence

The module `ConjectureD/Analytic/CuspHorizontalHilbertHeight.lean` constructs `cuspHeightRestrict H K hHK` as a complex continuous linear map between the actual restricted hyperbolic L² spaces. It is the original representative almost everywhere above K, has operator norm at most one, and agrees with direct restriction from `ModularHilbert`.

For 1 ≤ H ≤ K, `cuspHeightRestrict_comp_average` proves commutation with the actual bounded horizontal averaging operator. The proof identifies the literal ordinary-integral formula on smooth automorphic core values, then uses `cuspCoreValue_dense_range` and continuity. `cuspHeightRestrict_comp_residual` gives the corresponding residual identity.

The identities extend by composition to the completed `ModularGradient.FormDomain`: `cuspHeightRestrict_comp_formResidual` and `cuspFormResidual_eq_restrict_one` identify every higher form residual with the restriction of the single height-one baseline residual.

Validation: `lake build ConjectureD.Analytic.CuspHorizontalHilbertHeight` exited 0 (3261 jobs, final module 2.3 seconds). A separate importing Lean file checked the exported types and printed axioms for all 15 new declarations; all depend only on `propext`, `Classical.choice`, and `Quot.sound`. The audit command `lake env lean /tmp/CuspHeightAudit.lean` exited 0; its output is `/tmp/CuspHeightAudit.log`.

This is cutoff coherence only. It does not establish averaging idempotence, an ordinary-integral representative formula on all L² elements, or compactness of the full form embedding. No new axioms or analytic assumptions were introduced.
