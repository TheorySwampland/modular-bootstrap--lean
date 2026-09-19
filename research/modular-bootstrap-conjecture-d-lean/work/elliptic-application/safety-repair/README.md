# Descendant recursion safety repair

The first expanded clean audit, based on `5d0023d`, completed on
2026-09-19 at 12:43:37 UTC. Its clean build and complete export of 9582
declarations passed. The strict declaration-safety gate correctly failed:
`Homogenization.descendantsAtDepth._unsafe_rec` had `partial = true`.
Every exported transitive axiom was one of `propext`, `Classical.choice`,
and `Quot.sound`; no additional mathematical axiom was found.

`failed-report.json` is the exact failed report. `failed-axiom.json` is its
exact axiom summary, and `failed-declaration.json` selects the 19 complete
exported records whose names begin with `Homogenization.descendantsAtDepth`.
These are historical evidence, not a second self-contained verification
bundle: relative command-log paths in the failed report refer to its original
archived run. The final authoritative bundle is `work/verification/`.

## Repair

The original structurally recursive definition had the singleton base `{Q}`
and successor step `previous.biUnion childCubes`. The delivered definition
expresses exactly these operations using explicit `Nat.rec`. Its type and
both public defining equations are unchanged; the zero and successor equations
still prove by `rfl`. No mathematical hypothesis or audit exception is added.

At pinned Lean 4.34, structural elaboration creates the checked recursor and
then calls `addAndCompilePartialRec`, which emits a runtime companion with
`DefinitionSafety.partial`. Explicit `Nat.rec` has no self-reference and takes
the nonrecursive elaboration path, so this companion is absent. Relevant
compiler source locations are `Lean/Elab/PreDefinition/Structural/Main.lean`
(lines 194–198), `Lean/Elab/PreDefinition/Basic.lean` (279–297), and
`Lean/Elab/PreDefinition/Main.lean` (38–41 and 299–310) in the pinned toolchain.

## Targeted check

`lake build Homogenization.Geometry.TriadicPartition` passed, rebuilding the
changed source and its downstream defining-equation proofs. The exact
`DescendantsSafetyAudit.lean` and its complete output are preserved here.
It proves both equations by `rfl`, exports the actual definition/type/axioms,
checks every one of the 55 declarations defined in `TriadicCube`, and verifies
that the old partial companion is absent. Every checked declaration is safe
and non-partial.

The repaired source SHA-256 is
`af2b22024fd12f62d06e7662ac80654595302405d42984dcaa1ec826082c7ff6`.
The full 20-file compatibility patch SHA-256 is
`8b29bd7aae6d305aa50c2a7a1ab4c599e03a14ca5413cde353ba973c41e1084c`.
`vendor/elliptic/PROVENANCE.json` records the exact original and delivered
identities. The fresh complete [clean audit](../../verification/report.json) after this repair
passes every implemented check: 9573 declarations, standard3 axioms only and no
unsafe/partial declarations. It exits `2` solely because the actual counterexample
endpoints remain absent. The targeted check did not replace that full audit.
