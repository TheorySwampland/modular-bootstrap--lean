# Canonical spinning Poincaré seed

The constructed threshold seed now covers every complex input energy and every
integer spin. It is modular and real `C∞` on the whole upper half-plane. Its
compact observations come from a norm-analytic continuation of the literal
original Poincaré series; no seed, PDE witness or derivative family is assumed.

## Definition

The canonical zero-energy value is chosen from a singleton compact observation.
Analytic uniqueness from the original convergent region proves that every
compact continuation gives that same value. Nested compact observations are
coherent on their common connected parameter region. Two-point observations
transfer the original modular relation to threshold.

[`generalThresholdSeed`](../ConjectureD/Analytic/PoincareGeneralThreshold.lean)
is that zero-energy value plus the actual energy-difference series at `s=1/2`.
The difference is summed term by term and converges normally for `Re s>0`.
No subtraction of divergent original series occurs at threshold. The full seed
agrees exactly with the existing scalar continuation when the input spin is zero;
in particular its zero-energy, zero-spin value vanishes.

On every compact `K ⊆ H`, the actual family is norm analytic on
`ball 0 r ∪ {κ | 0 < κ.re ∧ κ ≠ 1/2}`, where `s=1/2+κ` and `0<r≤1/8`.
Its value equals the original series throughout `Re s>1`. The chosen radius
is fixed by `K` before energy or spin. For bounded complex energy, a compact
bound is `C(K,B)(1+J²+‖E‖)`. On the whole nonnegative real energy ray, the
threshold bound is `C(K)(1+J²+E)`; on physical support `E≥|J|`, it becomes
`C(K)(1+E)²`. Norm-entire dependence in energy is also proved for the actual
compact energy correction; the full pointwise threshold seed is entire in energy.

## Smoothness

The zero-energy threshold seed satisfies the actual ordinary compact-test equation

`−Δ_Euclidean M = (M/4 + (2πJ)² P_{0,J}(5/2))/y²`.

All three test integrals are proved integrable. Analytic bounded integral
functionals transfer the genuine common-region equation to threshold. The
threshold weak-Poisson jet, fixed before evaluation, identifies actual local
`H¹` and weak `H²` representatives of the canonical full seed, including seams.

The elliptic proof then constructs every finite local weak derivative order.
Its recursively defined finite regularity predicate contains actual `H¹`
witnesses and their weak gradients. Smooth multiplication uses the literal
Leibniz rule; differentiating the weak equation and applying the proved interior
Hessian estimate gains two orders on smaller cubes. The actual smooth compact
potential and shifted source discharge the inputs to that induction.

A separate finite-order theorem constructs classical `C^m` representatives from
weak order `m+2`. Continuous weak gradients are identified with actual Fréchet
derivatives using genuine mollifier convergence. Continuity of the original
seed removes the representative choice. Each finite order may use its own
neighborhood; no unjustified common neighborhood for all orders is required.

[`contDiffOn_generalThresholdSeed`](../ConjectureD/Analytic/PoincareGeneralSeedSmooth.lean)
adds this actual zero-energy `C∞` result to the actual smooth energy-difference
series. The latter retains the gained orbit-height factor at every derivative
order. No joint analyticity in spatial coordinates is claimed.

## Ordinary superposition

For a signed physical input row `ν`, supported in `[|J|,B]` with respect to its
actual variation, [`rowSeedSuperposition`](../ConjectureD/Analytic/PoincareSignedSuperposition.lean)
is the ordinary scalar signed integral of this same seed. Its integrability,
continuity and modularity are proved. An input Dirac atom gives exactly its
point seed; addition of rows uses proved integrability.

The corresponding `C(K)`-valued signed integral is genuinely norm analytic on
the full connected continuation region. Local energy-strip bounds supply an
ordinary integrable majorant; derivative domination and measurability are proved
inside the signed analytic integral theorem. Evaluation commutes with the two
integrable Jordan parts, so the compact family has exactly the scalar threshold
output and the original convergent-series superposition.

A finite set of spin rows preserves these identities and analyticity. Its compact
bound is `C(K)(1+B)²` times the sum of the ordinary variation masses, with no
separate spin-cardinality factor. No integral of Dirac measures in total-variation
norm is introduced.

## Scope

This proves the canonical smooth-seed part of F1 and the ordinary input
superposition part of F3. The [central arithmetic continuation and joint bound](poincare-central-zeta.md)
are proved in the accompanying arithmetic batch. The complete Fourier–Laplace
output, induced threshold-atom identification and corrected `R` output remain
separate. The matching continued positive spatial kernel, construction estimates and
actual counterexample family remain open. The current source scope and audit
status are recorded in [STATE.md](STATE.md) and its linked verification record.
