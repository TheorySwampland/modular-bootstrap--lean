# Computational inputs and the trust boundary

## Design decision

The default objective remains a complete Lean counterexample. Prefer an external search or symbolic computation whose result has a small **Lean-checkable certificate**. The generating program, CAS simplifier, numerical search and its optimization strategy need not be formalized. Only the certificate checker, the certificate's mathematical interpretation and its application to the actual theorem must be justified.

A second, explicitly labelled relative result can be useful when a few precisely stated computational inputs are substantially cheaper to trust than to certify. It does not complete the unconditional target. This design selects **no** such axioms and imposes no new intermediate Owner approval steps. The executor may compare or develop this alternative, exposing the final trust choice in the Owner packet rather than silently changing what “proved” means.

## Task-specific comparison

| Calculation in this construction | Preferred route | Cost and trust consequence of an axiom |
|---|---|---|
| Threshold bookkeeping, the vacuum four-term factorization, integer parameter and telescoping identities | Direct `ring`/`norm_num`-style proofs or compact exact certificates | Little likely saving; adds an unnecessary fact for Owner to trust |
| Finite character sums, a matrix or polynomial identity discovered by CAS | Exact certificate, with Lean checking coefficients and all relevant bounds/domains | May avoid writing a specialized checker, but moves correctness of the entire stated input outside Lean |
| An explicitly bounded finite computation with rational enclosures | Certified rational arithmetic and an error-bound theorem; finite checks do not establish a universal parameter claim | A relative result must state the finite domain and enclosure guarantee, not infer an unbounded family from samples |
| A symbolic Gaussian/Gamma or integral-transform formula | First reuse a formal library theorem; otherwise separate its exact algebra from the analytic domain and convergence lemmas | Potential library-adaptation saving, but universal formula, branch, convergence and normalization become externally trusted wherever not proved |
| Canonical continuation, Gram positivity, the uniform inverse bound, unit-node existence, all-spin convergence | Prove or reuse the actual mathematical theorem | These are core analytic/existence claims, not a finite calculation that can be hidden in a “computation input” |

This is a qualitative engineering comparison, not a measured price forecast. The relevant cost is discovery + certificate checking or trusted-input specification + integration + reproducibility + Owner's residual trust review. An axiom may reduce code while increasing that review burden. The spectral gap and entire infinite construction cannot be replaced by a finite verified prefix.

## A useful certificate boundary

For example, a CAS may supply polynomials qᵢ with the identity `p = ∑ᵢ qᵢ fᵢ`.

Lean checks that finite identity and derives the desired consequence from the already established fᵢ=0. No correctness theorem for the CAS's search algorithm is needed. Similarly, a rational positive-semidefinite certificate must include the hypotheses under which it proves the required statement; it cannot certify the unrelated infinite-dimensional Gram operator.

For parameter-dependent special-function identities, separate the formal symbolic identity from integrability, analytic continuation, choice of branch, exchange of limits and uniformity. A numerical check at many parameter values supplies none of those universal claims by itself.

## Required record for any external input

Use one compact inventory if the relative route is delivered. Each input has a stable declaration name, its complete Lean type and mathematical interpretation (including all quantifiers and domains), the exact source of evidence, a reproduction command or derivation reference, versions and input/output hashes, and the endpoints that depend on it. State what remains trusted after reproduction. A reproducible CAS result is not thereby a kernel certificate.

Export the actual endpoint types and their axiom/dependency closures. Hypotheses packaged as parameters or typeclasses count as external inputs even when `#print axioms` lists no new axioms. Native evaluation and any additional trusted computational mechanism must likewise be disclosed. Broad opaque assumption bundles are not a small computational interface.

## Labels

* `kernel_complete`: every computational leaf used by the actual unconditional endpoint is proved in the accepted Lean environment or checked by a proved certificate mechanism.
* `relative_complete`: the full construction is derived from the exact listed computational inputs; the implication is checked, the inputs are not claimed to be checked by Lean.
* `incomplete`: missing mathematics, integration or verification remains beyond the declared narrow inputs. Do not convert these omissions into a completed result by renaming them axioms.

The [acceptance contract](../ACCEPTANCE.md) applies the labels to the final delivery. The Owner packet lists only the public meaning, actual theorem types, automated evidence and residual trust facts, not the proof implementation or every failed calculation.
