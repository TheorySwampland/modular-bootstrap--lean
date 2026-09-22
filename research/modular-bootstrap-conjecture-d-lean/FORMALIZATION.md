# Formalization reference

Historical engineering guidance for the [original task](ENTRY.md), retained as context for the archived proof choices. Library candidates, local tool paths and calculation policies below describe that attempt; current archive usage is in [README.md](README.md).

## Local tool

| Tool | Local entry | Use in this task |
|---|---|---|
| Lean / Lake | `$HOME/.elan/bin/lean`, `$HOME/.elan/bin/lake` | Proofs, declaration inspection, builds, and dependencies |
| Wolfram Language | `$HOME/Project/Home/LocalEnv/bin/WolframKernel -script <file.wl>` | Optional symbolic calculations, exact identities, and certificate generation |
| SageMath | `/usr/local/bin/sage` | Optional exact polynomial and rational-matrix calculations and certificate generation |

## Library candidate

| Candidate | Pinned source and actual interface | Scope limit |
|---|---|---|
| Eta nonvanishing | [mathlib `dec5b2b`, DedekindEta.lean](https://github.com/leanprover-community/mathlib4/blob/dec5b2b780537b6eaf7f5e5f000c12f7387fb24d/Mathlib/NumberTheory/ModularForms/DedekindEta.lean#L117-L118): `eta_ne_zero {z : ℂ} (hz : z ∈ ℍₒ) : η z ≠ 0` | Does not by itself provide all eta transformation identities |
| Lax–Milgram | [same commit, LaxMilgram.lean](https://github.com/leanprover-community/mathlib4/blob/dec5b2b780537b6eaf7f5e5f000c12f7387fb24d/Mathlib/Analysis/InnerProductSpace/LaxMilgram.lean#L105-L114): `IsCoercive.continuousLinearEquivOfBilin` | Real Hilbert-space interface; compare its adaptation cost with the complex Neumann route |
| Brouwer | [harfe/fixed-point-theorems-lean4 `770940d`](https://github.com/harfe/fixed-point-theorems-lean4/blob/770940ddf9878cf61952ed53d910b92bca841838/FixedPointTheorems/brouwer.lean#L17-L36): `brouwer_fixed_point` for continuous self-maps of nonempty compact convex subsets of finite-dimensional real normed spaces | Supplies the fixed-point step, not the prescribed-count quadrature theorem |

Other useful search areas are complex Gamma/Beta identities, geometric series in Banach algebras, weighted L² density, measure transforms, variation bounds, and compact convexity. Compare domain, normalization, version, licence, and assumptions when evaluating an interface.

## Representation

The [gap and multiplicity representations](input/statement.md#gap-and-multiplicity-representations) support repeated unit-node blocks internally, avoiding repeated global deduplication. The [integer-layer construction](input/construction.md#c9-finite-slots-invariants-and-telescoping) uses finite slots rather than an infinite minimum-front scheduler.

Use the [typed analytic conventions](input/foundation.md) when selecting interfaces. A general finite-measure inverse, an optimal bound, or a full distributional inversion theory may cost more than the sufficient special case. Investigating the largest analytic dependencies early can expose that tradeoff.

## Calculation

The [acceptance contract](ACCEPTANCE.md#trust-classification) defines the permitted trust classifications. The following comparisons concern implementation cost within that contract.

| Calculation | Suggested route | Consequence of an external input |
|---|---|---|
| Threshold bookkeeping, vacuum factorization, integer parameter and telescoping identities | Direct `ring`/`norm_num`-style proofs or compact exact certificates | Little likely saving; adds a fact to trust |
| Finite character sums, a matrix or polynomial identity discovered by CAS | Exact certificate checking coefficients, bounds, and domains | May avoid a specialized checker, but correctness of the stated input remains external |
| An explicitly bounded finite computation with rational enclosures | Certified rational arithmetic and an error-bound theorem | The input covers only its stated finite domain; samples do not establish an unbounded family |
| A symbolic Gaussian/Gamma or integral-transform formula | Reuse a formal theorem, or separate algebra from analytic domain and convergence lemmas | Unproved branch, convergence, and normalization claims remain externally trusted |
| Canonical continuation, Gram positivity, uniform inverse bounds, unit-node existence, all-spin convergence | Prove or reuse the mathematical theorem | These are core analytic/existence claims, not finite calculations |

For example, a CAS can supply polynomials qᵢ with `p = ∑ᵢ qᵢ fᵢ`. Lean checks the finite identity and derives the consequence from established fᵢ=0, without formalizing the search algorithm. A rational positive-semidefinite certificate likewise needs the hypotheses connecting it to the desired claim; it cannot certify an unrelated infinite-dimensional Gram operator.

For parameter-dependent special-function identities, separate symbolic algebra from integrability, analytic continuation, branch choices, exchange of limits, and uniformity. Numerical checks at sampled parameters do not establish those universal claims. Compare certificate generation, checking, integration, and reproducibility costs with the residual trust review of an external input.
