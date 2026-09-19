# Engineering notes for the executor

The [entry](ENTRY.md) fixes the task; [acceptance](ACCEPTANCE.md) fixes what counts as delivery. Everything below is implementation guidance. Astra Ultra chooses representations, proof routes, collaborators, sequencing and integration.

## Search before building

Before investing in substantial infrastructure, search existing Lean libraries and formalization projects. Inspect the exact declaration, domain, normalization, version, licence and transitive assumptions, then test its import in the chosen environment. Keep a brief record of the selected dependency or the specific missing interface; there is no requirement for an exhaustive search report.

These candidates were source-inspected, **not compiled or transitively audited** by this design:

| Candidate | Pinned source and actual interface | Scope limit |
|---|---|---|
| Eta nonvanishing | [mathlib `dec5b2b`, DedekindEta.lean](https://github.com/leanprover-community/mathlib4/blob/dec5b2b780537b6eaf7f5e5f000c12f7387fb24d/Mathlib/NumberTheory/ModularForms/DedekindEta.lean#L117-L118): `eta_ne_zero {z : ℂ} (hz : z ∈ ℍₒ) : η z ≠ 0` | Does not by itself provide all eta transformation identities |
| Lax–Milgram | [same commit, LaxMilgram.lean](https://github.com/leanprover-community/mathlib4/blob/dec5b2b780537b6eaf7f5e5f000c12f7387fb24d/Mathlib/Analysis/InnerProductSpace/LaxMilgram.lean#L105-L114): `IsCoercive.continuousLinearEquivOfBilin` | Real Hilbert-space interface; compare its adaptation cost with the complex Neumann route |
| Brouwer | [harfe/fixed-point-theorems-lean4 `770940d`](https://github.com/harfe/fixed-point-theorems-lean4/blob/770940ddf9878cf61952ed53d910b92bca841838/FixedPointTheorems/brouwer.lean#L17-L36): `brouwer_fixed_point` for continuous self-maps of nonempty compact convex subsets of finite-dimensional real normed spaces | Supplies the fixed-point step, not the prescribed-count quadrature theorem |

Other useful search areas are complex Gamma/Beta identities, geometric series in Banach algebras, weighted L² density, measure transforms, variation bounds, and compact convexity. Existing directory names or a natural-language theorem are not formal dependencies. Pin the versions actually imported; the candidates above do not prescribe the final toolchain.

## Representation choices that can save work

A small public semantic API should make Owner's review independent of proof internals. Internally, repeated unit-node blocks can avoid repeated global deduplication; finite fibres and absolute summability provide the final bridge. Integer layers with two slots per row remove an infinite minimum-front scheduler. Noncomputable choice is sufficient for endpoints and node tuples.

Keep physical kernels separate from holomorphic continuations, and numerators separate from ordinary measures. The typed conventions and nonnegative-real-axis agreement are detailed in [foundation.md](input/foundation.md). A general finite-measure inverse, an optimal bound, a full distributional inversion theory, or a particular finite-dimensional design proof is unnecessary if a smaller actual result closes the target.

Test promising alternatives against the available APIs, then use the less costly route. There is no obligation to implement both Neumann and Lax–Milgram, both quadrature proofs, or both density arguments. Large analytic dependencies should be confronted early, but no fixed milestone sequence or signature-stability gate is imposed.

## Autonomous collaboration and reproducibility

Use the available multiagent runtime where it helps; divide work and handle shared edits as appropriate. The executor remains responsible for the final integrated claim and evidence. Independent semantic review is useful precisely because a valid proof can prove an incorrectly defined proposition. Team size and coordination format are not prescribed.

[Official subagent documentation](https://developers.openai.com/codex/multi-agent) describes the current Codex workflow; actual model and delegation availability are runtime properties, not settings enacted by this document.

Follow the root guide: elan-managed toolchains and, where useful, Lake overrides for shared large dependencies. Lock the source identities underlying those overrides so a fresh environment can reproduce the build. Deliver ordinary commits to main after safe integration; intermediate branches/worktrees are allowed. Keep only enough state for another executor to resume without reconstructing the chat.

## Calculation and cost

Use the [calculation policy](input/computation.md) to compare a kernel-replayed certificate with a narrowly stated external input. No CAS search algorithm needs to be reimplemented merely to check its output.

Optimize completed mathematical work and Owner review burden, not generated line count. Owner's 94%–98% cache-read rate is an optimistic, input-token-weighted planning assumption, not measured usage. When usage is available, include subagents, reasoning output, retries and cache writes; otherwise leave cost unknown. No mandatory per-call ledger or dollar budget is introduced. Stable reusable context, incremental builds and targeted source retrieval are preferable to repeatedly passing the entire manuscript.
