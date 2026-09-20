# Audit cadence

## Current decision

[Owner's 2026-09-20 instruction](verification-policy.md) supersedes the earlier plan for exhaustive declaration exports. Use incremental builds, readable actual theorem/hypothesis and semantic-definition review, and compact transitive axiom checks. No gigabyte-scale internal expansion, raised printer limits, printing-driven mathematical refactoring or new audit framework.

The fixed 85+96 promotion completed its clean pinned build and before/after source/dependency checks. Owner then stopped exhaustive export; the legacy run honestly finalized as failed. The one-off readable check found one compiler-generated partial companion; an explicit `Nat.rec` repair with one definitionally equal downstream proof-goal adjustment preserves the original defining equations and is checked by a subsequent incremental root build and readable trust check. These are separate observations, not a relabeling of the stopped audit.

Finish this batch, commit and push, then pause all work. Later scratch packages stay excluded. The final constructed family, unconditional refutation, clean pinned build, exact source identity and endpoint/semantic trust review remain required before `kernel_complete` can ever be claimed.

## Historical decision

[The preceding cadence note](promotion-181/audit-cadence.before-policy.md) preserves the original batching/export plan, recovery work and parser rationale. The already completed 91 artifact/query/journal/parser regression tests remain valid for that unchanged script change. No new framework or large export is being added.
