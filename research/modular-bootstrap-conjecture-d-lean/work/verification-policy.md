# Verification policy

## Owner instruction

On 2026-09-20 Owner directed Lacia to simplify verification: Lean checks proof terms; stop gigabyte-scale exports, exhaustive internal type/instance/proof-body expansion, printer-limit increases and mathematical refactoring solely for printing. Do not build another audit framework. Prefer incremental builds, readable actual theorem types and hypotheses, and transitive axiom checks. Preserve old evidence and never relabel interrupted audits as passed. Retain a clean pinned build, source identity, and actual endpoint/semantic review for final acceptance.

Owner then instructed: “进行的批次做完之后就先停下来”. Finish the fixed 181-module batch, commit and push it, then pause. Later exploration remains saved at its existing checkpoints; no further exploration or promotion is authorized by this completion step.

This explicit session instruction supersedes older exhaustive-text and audit-cadence requirements in ENTRY.md, ACCEPTANCE.md, FORMALIZATION.md and earlier work notes. Those historical files are retained. The mathematical target and trust boundary remain unchanged.

## Current practice

* Use the pinned compiler and locked dependencies. Incrementally build changed modules and their root; preserve observed command outcomes.
* Inspect readable actual theorem types, including relevant implicit parameters and mathematical hypotheses, and the definitions that determine their meaning. Follow source references when needed; do not expand internal proof terms or instances merely to produce text.
* Use Lean's transitive axiom inspection. Only `propext`, `Classical.choice` and `Quot.sound` are allowed. Preserve the existing rejection of unsafe/partial local declarations. A compiler-generated partial companion is a safety finding, not a reason to weaken that rule.
* Reuse identified evidence within its actual scope. Keep failures, missing observations and superseded source identities explicit. Do not repeatedly reconstruct or scan large historical archives.
* Final acceptance still requires the actual constructed `MarkerFamilyExists`, unconditional `¬ UniformConjectureD`, review of those exact statements and their semantic definitions, and a clean pinned build plus source/dependency identity and trust checks on the delivered source. Current intermediate progress does not meet that endpoint.

## Current evidence

The fixed batch's [legacy run](verification/report.json) completed its clean build and source/dependency comparisons, then stopped exhaustive export on Owner's instruction. Its final status is **failed**, export exit `143`, verifier exit `1`; this status is preserved in [the stop receipt](promotion-181/owner-stop-result.json).

The separate [readable check](promotion-181/targeted-check/Check.lean) checks selected actual types/definitions and emits a compact transitive axiom/safety summary. Its first attempt correctly rejected the generated `weakSobolev._unsafe_rec`. [The bounded repair](promotion-181/safety-repair/README.md) records the explicit recursor, unchanged defining equations, final incremental build and repeat check. The earlier clean build applies to the pre-repair identity; no post-repair clean-build claim is made.
