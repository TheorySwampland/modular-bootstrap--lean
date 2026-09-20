# Verification guide

Follow [Owner's verification policy](verification-policy.md). Routine work uses pinned incremental Lean builds, readable theorem/semantic checks and transitive axiom inspection. Final acceptance retains clean-build and source/dependency identity requirements; exhaustive internal text export is no longer required or recommended.

## Build

From the research unit root:

```sh
lake --packages .lake/package-overrides.json build ConjectureD
```

For a bounded change, build its affected leaf first when useful, then the root. Use the pinned `lean-toolchain`, Lake lock and existing exact package overrides. Do not edit sources during a recorded check. A clean build removes the selected project's prior build artifacts from use while retaining pinned dependency caches; preserve previous artifacts by moving them to a distinct backup, without overwriting them.

The current batch's pre-repair clean build and source/dependency identities are recorded in [the failed legacy run](verification/report.json). Its failed export does not erase the successful build, and its successful build does not make the export pass. The subsequent two-file safety repair has a separate incremental build and source-delta receipt.

## Declaration inspection

A small Lean file importing the actual root can use `#check @name`, a readable `#print` of semantic definitions, and `#print axioms name`. Preserve mathematical hypotheses and relevant parameters. Lean checks proof terms during elaboration/build; do not request exhaustive internal expression or typeclass expansion, increase printer budgets, or refactor mathematics merely for printing.

The fixed batch's one-off example is [Check.lean](promotion-181/targeted-check/Check.lean): 21 selected theorem types, four semantic definitions, and a compact transitive axiom/safety summary over all 1,049 local modules. Its saved command/log is evidence of the actual run; reading it requires no rerun.

Only `propext`, `Classical.choice` and `Quot.sound` are permitted. The existing unsafe/partial-local-declaration rule remains. Inspect actual hypotheses separately: an axiom-free proof of `MarkerFamilyExists → ¬ UniformConjectureD` does not construct a family.

## Identity

Record the compiler, dependency locks/overrides, exact selected source identities and actual import scope. Vendored proof identity includes original pinned Git blobs, provenance and the compatibility patch; neither vendored library is a mathematical axiom. A recorded source delta must not silently inherit a clean-build claim from earlier bytes.

Final acceptance requires a clean pinned build and source/dependency checks on the final delivered identities, plus actual endpoint/semantic and transitive-axiom review. A helper build or a partial historical report cannot substitute for the missing construction.

## Historical evidence

`script/verify.py` and its exhaustive declaration driver are retained as legacy evidence tooling, not the routine command under the new policy. Do not launch their full-text path for this paused task. [The preceding guide](promotion-181/verification-guide.before-policy.md) documents that superseded behavior. Existing report statuses and evidence remain intact in their recorded snapshots and Git history.

The current stopped run is `8701e3d066df4ba5bb64773f24af4e99`, final report failed, export exit `143`, verifier exit `1`. The preceding 109-module interruption and four-type supplement remain documented in [the historical recovery](verification-interruption.md); they were not promoted to a passing full audit.

For a specific old declaration, the existing optional `script/verification_query.py` can read selected shards against a known report hash. Reuse the prior whole-archive validation; do not reconstruct or rescan the entire archive for routine inspection. Stored logs, source manifests and original failed attempts must retain their original scope and status.
