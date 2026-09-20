# Weak Sobolev recursion safety repair

The first readable check completed 21 actual theorem types, four semantic definitions and transitive axiom inspection of 15,252 local declarations. It found only the standard three axioms, but correctly returned exit `1` because `ConjectureD.Analytic.EllipticSobolev.weakSobolev._unsafe_rec` was partial. [The complete failed attempt](../targeted-check/first-attempt/command.json) is retained unchanged.

Pinned Lean 4.34 structural elaboration calls `addAndCompilePartialRec` in `Lean/Elab/PreDefinition/Structural/Main.lean:198`; `PreDefinition/Basic.lean:280` creates its runtime companion with `DefinitionSafety.partial`. The original mathematical recursor is kernel checked. The existing project rule also rejects partial local companions, so this finding requires a bounded safety repair rather than an axiom exception.

## Repair

`WeakSobolevOrder.lean` now writes the identical zero/successor recursion with explicit `Nat.rec`. Its public type, zero/successor statements and their `Iff.rfl` proofs remain unchanged. `WeakSobolevMultiplier.lean` adds one `change` restoring the named, definitionally equal successor goal before simplification. No theorem hypothesis changes. This is a safety repair, not a response to printer size or truncation.

[The exact patch](repair.patch), two original source files and [source delta](source-delta.json) preserve the exception to the original token-only promotion. Frozen scratch packages and sealed application receipts remain unchanged. Exactly two of the preceding 1,080 source identities differ; the remaining 1,078 match.

The [first incremental build](first-build/build.json) correctly failed at the downstream simplification before that explicit `change` was added. Its logs remain failed. The [final incremental root build](build.json) passed, including the original defining-equation proofs and all downstream modules.

## Final check

The [final readable check](../targeted-check/command.json) passed and explicitly confirms that the generated companion is absent. Its compact trust summary covers every declaration owned by the actual 1,049 imported local modules, with only `propext`, `Classical.choice` and `Quot.sound`, no other axioms and no unsafe/partial declarations. [The review](../targeted-check/review.json) compares the module list with the recorded source closure and confirms that all 21 readable theorem types and four semantic definition outputs are byte-identical to the first attempt.

The prior clean pinned build applies to the pre-repair sources. This repair has incremental build and targeted-check evidence; no fresh post-repair clean build or complete counterexample acceptance is claimed. The Owner-directed pause follows the current batch’s commit and push.
