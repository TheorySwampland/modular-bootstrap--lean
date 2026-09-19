# Actual bounded-height modular compactness

The bounded-height restriction is the literal continuous complex-linear map

`ModularGradient.truncatedFormEmbedding H : FormDomain →L[ℂ] ModularHilbert`.

It is defined as `modularLowCut H` composed with the actual form embedding. For every completed form vector u, `truncatedFormEmbedding_ae` identifies its representative almost everywhere with the indicator of τ.im ≤ H times the representative of `formEmbedding u`. The height boundary belongs to the low part, and the complementary high part is the existing strict cusp restriction followed by actual zero extension. Both parts are contractions and sum exactly to the original vector.

## Construction

The compact source set is the complex image of the genuine closed fundamental domain truncated at height H. Pinned mathlib proves that this set is compact for every real H, including the empty cases. Its points lie in the upper half-plane.

`exists_upperCutoff_eq_one` uses the pinned smooth Urysohn construction to produce a globally smooth complex cutoff χ, with compact topological support contained in the upper half-plane and χ=1 on the entire truncated closed domain. The cutoff need not avoid identified modular edges.

The existing `upperCutoffOperator` is a proved compact map from the actual completed modular form domain to ordinary Euclidean L² of this compact target. The new `modularTruncatedTransport` changes the literal Euclidean target measure to the actual inverse-square modular measure and extends by zero. Its boundedness follows from the true lower bound on fundamental-domain height, rather than an assumed comparison of measures.

On every genuine smooth graph-core function, this composite is exactly the low-height indicator map: χ equals one wherever the low-height modular measure is supported. The dense graph core and continuity prove equality of the two completed-domain continuous linear maps. Thus compactness belongs to the literal indicator restriction itself, independently of the selected cutoff.

## Endpoint

`isCompactOperator_truncatedFormEmbedding H` states compactness for every real H. `truncatedFormEmbedding_isCompact_closure_image_closedBall H R` states that the closure of the image of every graph-norm ball is compact in the actual modular Hilbert space. No local Sobolev, measure-transport, core-density, cutoff-existence or compactness assumption occurs in these endpoint types.

## Scope

This result concerns restriction to a bounded height. It does not assert compactness of the full form embedding on the unbounded cusp. The separate mean-zero cusp-channel construction may combine this compactness with its actual small-tail estimate. The indicator representative theorem is already valid for every completed form-domain vector; it is not limited to the smooth core.

## Verification

`lake build ConjectureD.Analytic.ModularTruncatedCompact` passes cleanly (3292 jobs), including the actual four-module transport and cutoff/indicator/form dependencies. The complete types of the compact endpoint and completed AE formula, plus the literal definitions of the form restriction and both height cuts, were printed from the compiled environment. The eight principal endpoints were inspected with `#print axioms`; every closure contains only `propext`, `Classical.choice`, and `Quot.sound`. Independent read-only review found no semantic defect in the completed representative identity, dense-core factorization, or scope at arbitrary real heights. No `sorry`, new mathematical axiom, or native evaluation is used. All owned proof sources are frozen; no root module, state, verification script, or commit was edited by this worker.
