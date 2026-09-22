# Acceptance contract

Historical acceptance criteria for the original attempt, retained at the incomplete `bd33d69` checkpoint. This is not an active verification schedule; archive usage and the retained evidence are described in [README.md](README.md) and [work/STATE.md](work/STATE.md).

The mathematical target and required bridges are defined in [input/statement.md](input/statement.md).

## Delivery

Deliver the Lean sources, locked toolchain and dependencies, reproducible local verification commands and their outputs, and the completed [Owner review packet](OWNER-REVIEW.md).

The public endpoints must establish the concrete family and refute the original D. Export their **actual complete Lean types**, including explicit, implicit, section, and typeclass parameters, together with the project-defined semantic definitions needed to interpret them. Expand custom semantic aliases to standard pinned library concepts. Collect them in one compact review view with direct declaration links. The review packet maps the original requirements to these declarations and identifies any external trust inputs. Owner checks their mathematical meaning and trust scope; proof bodies and build integrity are checked mechanically.

## Verification

Verification must cover the following checks on the same delivered sources. Use the normal Lean/Lake build and declaration-inspection facilities; the organization of commands, scripts, and reports is an implementation choice.

* Build the public-contract modules and actual endpoints. Verify that the constructed family, its admissibility and gap, and the negation of D are connected to the public definitions; unused helper theorems are insufficient.
* Export declaration identities, complete types, and semantic definitions from the built environment. The review packet must refer to these outputs, rather than handwritten weaker substitutes.
* Inspect the transitive axiom/dependency closure, including imported libraries. Report standard logical axioms and every additional trust input; reject `sorryAx` and unlisted assumptions. Check the full endpoint types as well: `H → conclusion` can assume H without adding an axiom to `#print axioms`.
* Verify a clean local build from the recorded sources, with pinned Lean, mathlib, third-party sources, and source identities behind any Lake overrides. Matching dependency caches may be reused; stale project build artifacts cannot establish success.
* Verify frozen-input and computational-evidence hashes. Record commands, exit statuses, theorem names, dependency identities, and the tested commit or precise content manifest. Missing checks are `not_run` or `failed`.

Source integrity and a successful build do not establish that a definition faithfully expresses the original problem. Semantic correspondence remains part of Owner's review.

## Trust classification

**`kernel_complete` — primary completion.** The actual counterexample and negation of D use only the standard logical foundations of the selected Lean/library environment, normally `propext`, `Classical.choice`, and `Quot.sound`. No new mathematical axioms, unresolved hypotheses, or additional trusted evaluation mechanisms are allowed. External calculations are compatible with this class when Lean checks a certificate; the generating algorithm need not be formalized.

**`relative_complete` — conditional delivery.** The complete construction is derived from a small, explicitly enumerated set of computational inputs. This checks the implication, not those inputs, and does not complete the primary target. Core analytic or existence obligations cannot be replaced wholesale by an assumption record and relabelled computational inputs. Calculation tradeoffs are discussed in [FORMALIZATION.md](FORMALIZATION.md#calculation).

For each external input, provide its stable declaration name, complete type and mathematical interpretation with all quantifiers and domains, evidence source, reproduction command or derivation reference, versions and input/output hashes, dependent endpoints, and remaining trust. Parameters and typeclass hypotheses count as inputs. Native evaluation or any other additional trusted mechanism must also be disclosed.

**`incomplete` / `not_started`.** Use these when necessary mathematics, integration, builds, or audits remain absent. Report the strongest checked result and the precise remaining obligation.
