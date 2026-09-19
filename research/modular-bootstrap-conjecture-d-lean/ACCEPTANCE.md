# Acceptance contract

The mathematical target is [the original statement](input/statement.md). Acceptance separates what Owner must interpret from what the executor must verify mechanically. This initialization has no Lean build or certificate.

## 1. The Owner-facing deliverable

Populate [OWNER-REVIEW.md](OWNER-REVIEW.md) as the sole review entry. It must expose:

* The public mathematical claim and its **actual complete Lean type**, including explicit, implicit, section, and typeclass parameters.
* The project-defined semantic definitions needed to understand that type: charges, characters or the equivalent partition formula, spectrum membership, gap, and Conjecture D. Collect their readable definitions in a small public API or a generated declaration view. Expand custom semantic aliases until the boundary is standard pinned library concepts; no unexplained `Admissible`, `GoodSpectrum`, or hidden proposition fields.
* A short original-statement-to-Lean-definition table, linked to the exact declarations, and one concise trust section listing every external input or stating none.
* An automated verification summary for the same source revision and theorem names, with reproducible commands and links to machine-readable results.

Owner checks the meaning of these definitions, quantifiers, and trust exceptions. Owner is not asked to inspect proof bodies, repeat library searches, or approve intermediate stages. Tool checks establish derivability and build integrity; they do not establish that an arbitrary Lean definition faithfully expresses the intended mathematics. A semantic review remains explicit rather than being advertised as automated.

## 2. Mathematical fidelity

The public contract must retain the unique prescribed vacuum, positive integer degeneracies, integer spin, local finiteness, all-temperature convergence, full upper-half-plane S/T invariance, and `h, hbar ≥ (c−1)/24` at each finite charge and every spin. Repeated unit nodes are allowed internally, with a proved bridge to distinct weight pairs and their finite positive integer multiplicities. The constructed spectral sum and modular-function limit must be proved equal.

A gap representation must include its lower-bound and attainment meaning, not an arbitrary numeric field. The fixed positive margin must work at arbitrarily large charges. It is sufficient to refute the source's equivalent uniform epsilon–C statement, with an explicit bridge from the original statement; the exact marker sequence is not mandatory. The public class must not exclude a state merely because this particular construction does not use it.

## 3. Automated evidence owned by the executor

Provide one documented local verification entry point, with machine-readable output, that performs or invokes the following checks on the delivered source and locked dependencies:

* Build the real endpoint and public-contract modules. Check the concrete family, its admissibility and gap, and the theorem refuting D are connected to the declared public definitions; exporting unused helper theorems is insufficient.
* Export the actual declaration types and project semantic-definition list from the built environment, including full parameters and declaration identities. Check the Owner packet refers to those outputs rather than a handwritten weaker substitute.
* Inspect the transitive axiom/dependency closure of every claimed endpoint, including imported libraries. Report standard logical axioms, all additional axioms, and unresolved assumptions. Reject `sorryAx` and any unlisted trust input. Text search is supplementary; it cannot replace an environment/dependency check.
* Rebuild in a clean local environment, or provide equivalent clean-build evidence, with pinned Lean, mathlib, third-party sources, and any Lake overrides. Matched caches may be reused; uncommitted sources or stale project artifacts may not establish success.
* Verify frozen-input and computational-evidence hashes. Record commands, exit statuses, theorem names, toolchain/dependency identities, and the tested commit or a precise content manifest. A missing check is `not_run` or `failed`, never an inferred pass.

The implementation of this checker is the executor's choice. Lean already exposes transitive axiom inspection via `#print axioms`; checking the full type is additionally necessary because a theorem `H → conclusion` can have no extra axioms while still assuming H. Machine results should summarize evidence without claiming automatic semantic equivalence or independent proof of external assumptions.

## 4. Trust classification

**`kernel_complete` — primary completion.** The actual counterexample and negation of D are unconditional with respect to new mathematical inputs. Only the standard logical foundations of the selected Lean/library environment are used (normally `propext`, `Classical.choice`, and `Quot.sound`). There is no `sorryAx`, custom mathematical axiom, undeclared evaluator trust, or unresolved canonical/positivity/inverse/quadrature/convergence hypothesis. Certificate-producing external calculations are compatible with this class when Lean verifies the certificate.

**`relative_complete` — a distinct claim.** A complete derivation may be supplied relative to a small, explicitly enumerated set of computational inputs under [input/computation.md](input/computation.md). Export their exact types, evidence and reproduction instructions, and show the endpoint's actual dependence on them. This certifies the implication, not those inputs. It is not labelled an unconditional counterexample or completion of the primary target. The final Owner packet makes the remaining trust choice visible without requiring intermediate approvals.

**`incomplete` / `not_started`.** Use these when necessary proofs, integrations, builds or audits are absent. Do not classify a scaffold as `relative_complete` by putting the entire analytic construction into an assumption record. Native execution or any nonstandard trusted mechanism must be disclosed; it cannot appear in the primary certificate under the guise of a kernel-replayed calculation.

No computational axioms are selected by the designer in this package. The comparison policy permits a useful alternative without silently weakening the objective.

## 5. Repository delivery

Deliver the Lean sources, locked dependencies, public review packet, verification entry point and results, and an accurate resumable state. Use local computation, not GitHub Actions. Integrate safely to `main`; preserve unrelated work.

There is no requirement to compute a decimal M, optimize the gap, enumerate enormous node arrays, reproduce unrelated numerical spectra, or formalize OPE/higher-genus data. An incomplete delivery identifies the strongest checked result and the precise first unclosed obligation. Design-only validation is never reported as Lean execution.
