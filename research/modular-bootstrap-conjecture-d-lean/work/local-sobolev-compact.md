# Actual local Rellich ingredient

The smooth Euclidean compactness ingredient is now proved, using actual normalized mollification and the constructed compact kernel operator. No compactness, equicontinuity, or derivative estimate is supplied as an unproved application premise.

## Endpoint

`ConjectureD.Analytic.LocalSobolev.totallyBounded_restrictedLp_of_uniform_energy` states the following. Let K and T be compact subsets of ℂ, and let fᵢ : ℂ → ℂ be any indexed family of globally C¹ functions with topological support contained in K. If R,M ≥ 0 and

\[
\int_{\mathbb C}|f_i(z)|^2\,dA(z)\le R^2,\qquad
\int_{\mathbb C}\|D_{\mathbb R}f_i(z)\|_{\mathrm{op}}^2\,dA(z)\le M^2
\]

for every i, then the actual restrictions of fᵢ form a totally bounded subset of L²(T,dA). The target measure is literally `volume.comap Subtype.val`; it is not normalized. The restrictions are actual `ContinuousMap.toLp` classes, and their squared norms equal ordinary Lebesgue integrals over T.

The derivative norm is the real Fréchet derivative's operator norm. No unproved identification with a Hilbert–Schmidt norm is used. Smoothness and compact support independently prove that every displayed energy integral genuinely exists.

## Quantitative approximation

`mollify ρ f` is the actual ordinary convolution with the pinned library's normalized smooth bump:

\[
(\rho*f)(z)=\int_{\mathbb C}\rho(h)f(z-h)\,dA(h).
\]

For every C¹ compactly supported f and every `ρ : ContDiffBump (0 : ℂ)`, `integral_mollify_error_sq_le` proves

\[
\int_{\mathbb C}|(\rho*f)(z)-f(z)|^2\,dA(z)
\le \rho.rOut^2\int_{\mathbb C}\|D_{\mathbb R}f(z)\|_{\mathrm{op}}^2\,dA(z).
\]

`integrable_mollify_error_sq` proves genuine error integrability. `restrictedLp_mollify_error_sq_le` transfers the same inequality to the squared norm of the difference of the actual target L² classes.

## Proof module

- `LocalSobolevCompactTranslation.lean`: ordinary interval FTC and norm-square Jensen give the pointwise segment estimate. Joint integrability, Fubini, and Lebesgue translation invariance yield the squared translation error bound with constant one.
- `LocalSobolevCompactAverage.lean`: ordinary averages of translations by a probability measure concentrated in a radius-r ball have squared L² error at most r² times derivative energy. Every product integrability and exchange of integrals is proved.
- `LocalSobolevCompactMollifier.lean`: `bumpMeasure ρ` is literally `volume.withDensity (ENNReal.ofReal ∘ ρ.normed volume)`. Its mass one and support-radius bound are proved. Evenness identifies the actual translation average with the ordinary convolution.
- `LocalSobolevCompactRestriction.lean`: the compact target has actual unnormalized restricted Lebesgue measure. The continuous-function embedding, representative identity, exact L² norm formula, and restricted approximation estimate are proved. `mollify_eq_setIntegral` identifies the actual source-restricted continuous-kernel integral when the source is supported in K.
- `LocalSobolevCompactRellich.lean`: the actual source L² classes lie in the radius-R ball. For each ε>0 it chooses a literal normalized bump with outer radius ε/(M+1). The fixed mollifier operator has totally bounded image of that ball, and its distance from each target restriction is strictly less than ε. The proved finite-net criterion gives total boundedness.

The Rellich proof imports the independently constructed `CompactKernelIntegralMollifierOperator`, whose compactness follows from Cauchy–Schwarz and Arzelà–Ascoli for the actual continuous kernel field. It also instantiates the root-owned `LocalSobolevCompactCriterion`; its approximation premise is discharged by the actual operators and error estimate, rather than left as a final hypothesis.

## Library inventory

The pinned mathlib has no located Rellich or Kolmogorov–Riesz endpoint. Its distributional Sobolev module uses a Fourier/Bessel-potential representation, and `FunctionalSpaces/SobolevInequality` supplies C¹ compact-support Sobolev inequalities but no ready compact embedding theorem. The construction uses pinned `ConvexOn.map_integral_le`, the ordinary interval FTC, `integrable_prod_iff`, `integral_integral_swap`, Lebesgue translation invariance, `integral_subtype_comap`, and `ContinuousMap.toLp`. No external old-toolchain Sobolev library was adopted.

## Remaining modular application

This is an actual compactness theorem for smooth, compactly supported Euclidean families. It does not yet prove compactness of a truncated modular form-domain ball.

The remaining interfaces are:

1. Prove cutoff multiplication preserves the actual closed-gradient domain in local coordinates, with the product weak derivative and an energy bound.
2. Pass the smooth compactness result through actual graph approximants, using the already proved ordinary weak-derivative and measure-transport identities.
3. Supply seam charts for a full truncated modular region. Interior weak derivatives alone do not establish compactness across side identifications.

No weak-gradient, seam, or modular compactness assumption is hidden in the proved endpoint.

## Verification

`lake build ConjectureD.Analytic.LocalSobolevCompactRellich` builds the complete dependency chain. All five owned modules compile without warnings. Principal translation, averaging, mollifier, restricted-error and Rellich axiom closures contain exactly `propext`, `Classical.choice`, and `Quot.sound`. Endpoint types and the actual definitions of `mollify`, `bumpMeasure`, `restrictedVolume`, and `restrictedLp` were printed from the built environment. No `sorry`, new mathematical axiom, native evaluation, or external library was introduced.

No root import, script, state, or commit was edited by this worker. During the same session, Node's process API served as a serialized build proxy for the separately owned cusp Poincare/measure/slice modules after the normal shell launcher reported a file-descriptor error; their mathematics and ownership remain with the cusp worker.
