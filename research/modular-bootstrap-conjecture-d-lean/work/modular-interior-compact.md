# Actual modular cutoff compactness

A smooth compact cutoff supported anywhere in the upper half-plane now defines a proved compact operator from the actual completed modular form domain to ordinary Euclidean L² on any compact target, including cutoffs crossing modular seams. No local Sobolev estimate, graph-core density, or compactness premise is assumed. The original interior-supported result remains available with its stronger value-only bound.

## Endpoint

In `ConjectureD.Analytic.ModularGradient`,

`isCompactOperator_upperCutoffOperator χ hχ hc hs T`

proves compactness of the actual continuous complex-linear map

\[
\operatorname{upperCutoffOperator}_{\chi,T}:\operatorname{FormDomain}\longrightarrow
L^2(T,dA).
\]

Here χ : ℂ → ℂ is globally smooth, has compact support, and satisfies `tsupport χ ⊆ upperHalfPlaneSet`. The target T is any compact subset of ℂ. Its measure is literally `LocalSobolev.restrictedVolume T = volume.comap Subtype.val`, with no normalization.

The operator is constructed as the continuous extension of literal multiplication χF on the genuine smooth automorphic finite-energy core. `upperCutoffOperator_coreForm` identifies that extension exactly with the ordinary cutoff's actual L² class. `upperCutoffOperator_isCompact_closure_image_closedBall` proves compact closure of the image of every form-norm ball.

## Actual estimate

For a cutoff supported anywhere in the upper half-plane, `exists_upperCutoff_energy_bound` constructs B>0 so that both the ordinary squared value integral and the squared real derivative operator-norm integral of χF are bounded by

\[
B^2\bigl(\|\operatorname{value}F\|^2+\|\operatorname{coreGradient}F\|^2\bigr).
\]

This uses `exists_compact_euclidean_graphEnergy_bound` from `ModularSeamCoordinate` (in the `ModularGradient` namespace): the finite cover by translated **closed** fundamental domains gives the genuine local energy estimate, and exact hyperbolic-to-Euclidean measure transport cancels the height weight. The cutoff product and derivative estimates then produce a uniform constant independent of F.

The original interior-supported bound is stronger for the value term:

`exists_cutoff_energy_bound` constructs B>0 from bounds for χ and its derivative on their actual compact support. For every `F : smoothCore`,

\[
\int_{\mathbb C}|\chi F|^2\,dA\le B^2\|\operatorname{value}F\|^2,
\]
\[
\int_{\mathbb C}\|D_{\mathbb R}(\chi F)\|_{\rm op}^2\,dA
\le (2B)^2\bigl(\|\operatorname{value}F\|^2+
\|\operatorname{coreGradient}F\|^2\bigr).
\]

The global cutoff function is genuinely smooth even though raw core functions are only required to be smooth on the upper half-plane: off the cutoff's topological support, the product vanishes on a neighborhood. The global product derivative formula is proved using that fact. Ordinary integrability follows from global smoothness and compact support.

The energy proof uses the literal inverse-square coordinate measure. Multiplication by y² cancels its density. The full Euclidean real derivative is bounded by its two coordinate directions, and their hyperbolic scaled energies are exactly the two actual Hilbert component norms. No assumed equivalence of Sobolev norms appears.

## Completed-domain passage

`ModularInteriorCompactCore` proves actual graph-core approximation directly from the proved identity `closedGradient.graph = closure gradient.graph`. It constructs `coreForm : smoothCore →ₗ[ℂ] FormDomain`, proves dense range in the mass-plus-energy norm, and supplies approximants Fₙ with

\[
\operatorname{coreForm}(F_n)\to u,\qquad
\|\operatorname{coreForm}(F_n)\|\le\|u\|+1.
\]

For the form unit ball these approximants have norm at most two. The actual Euclidean Rellich theorem makes their cutoff classes totally bounded. Continuity of the constructed cutoff operator places every completed-domain unit-ball image in the compact closure of that same core image. This proves `IsCompactOperator` on the actual completed domain, rather than only a compactness statement about raw smooth functions.

## Proof module

- `ModularInteriorCompactSmooth`: global cutoff regularity, support, product derivative, and coordinate derivative norm bounds.
- `ModularInteriorCompactWeight`: exact real-valued measure cancellation and literal core Hilbert-energy identities.
- `ModularInteriorCompactEnergy`: uniform value and derivative-energy bounds with a constructed finite constant.
- `ModularInteriorCompactCore`: actual dense graph core, convergent approximants and uniform graph-norm control.
- `ModularInteriorCompactOperator`: the raw cutoff linear map, its proved value/form bounds, continuous extension and exact core agreement.
- `ModularInteriorCompactRellich`: actual total boundedness of cutoffs of every bounded core graph family.
- `ModularInteriorCompact`: compactness of the completed-domain operator and compact closure of bounded-ball images.

The seam-crossing chain is `ModularInteriorCompactUpperSmooth`, `ModularInteriorCompactUpperEnergy`, `ModularInteriorCompactUpperOperator`, `ModularInteriorCompactUpperRellich`, and `ModularInteriorCompactUpper`. It reuses the actual graph-core approximation without changing the seven original modules.

## Scope

The strongest endpoint requires only compact cutoff support inside the upper half-plane; identified modular edges may lie in that support. It does not yet package a compact embedding of the entire truncated modular domain, or assert compactness of the full cusp form-domain embedding. The constant cusp channel remains a separate noncompact end analysis.

The completed map is identified through its exact dense-core agreement and continuous extension in the actual graph norm. No separate theorem about a selected pointwise representative of an arbitrary completed-domain class is asserted here.

## Verification

`lake build ConjectureD.Analytic.ModularInteriorCompact` builds the seven original modules without warnings. `lake build ConjectureD.Analytic.ModularInteriorCompactUpper` builds the full seam-crossing endpoint cleanly (3279 jobs). The smooth cutoff, actual energy bound, bounded graph approximation, exact extension agreement, and final compact-operator axiom closures were printed and contain only `propext`, `Classical.choice`, and `Quot.sound`. The final type and literal extension definition were printed from the built environment. The eight principal seam-crossing endpoints, including the exact core AE identity, uniform energy bound, total boundedness, completed compact operator, and compact closure of every bounded-ball image, were also audited with the same standard axiom closure. No `sorry`, new mathematical axiom, or native evaluation is used. No root import, script, state, or commit was edited by this worker.
