# Conjecture D: Lean formalization task

Start at [ENTRY.md](ENTRY.md).

The implementation is **incomplete**. [ConjectureD.lean](ConjectureD.lean) imports all current proofs; [the generated declaration view](work/verification/declaration.md) exposes their actual types and hypotheses. Run `uv run python script/verify.py --module ConjectureD` for a clean project build, source/dependency checks, and axiom/type export. Exit `2` records passing implemented checks with the concrete construction still absent. See [the Owner review packet](OWNER-REVIEW.md) and [execution state](work/STATE.md) for scope and remaining work.

| File | Purpose |
|---|---|
| [ENTRY.md](ENTRY.md) | Task, execution permissions, and workspace boundaries |
| [ACCEPTANCE.md](ACCEPTANCE.md) | Completion criteria, verification evidence, and trust classifications |
| [OWNER-REVIEW.md](OWNER-REVIEW.md) | Final review packet to populate with the delivered result |
| [FORMALIZATION.md](FORMALIZATION.md) | Optional library, representation, and calculation guidance |
| [lakefile.toml](lakefile.toml) | Lean package and pinned mathlib dependency |
| [input/statement.md](input/statement.md) | Exact mathematical target and public semantic contract |
| [input/source-map.md](input/source-map.md) | Frozen/default source, pinned English expansion, and construction differences |
| [input/foundation.md](input/foundation.md) | Analytic proof route, types, and normalization boundaries |
| [input/construction.md](input/construction.md) | Marker, local repair, moments, integer layers, and limiting spectrum |
| [input/source-manifest.json](input/source-manifest.json) | Source identities, snapshot integrity, and candidate-library scope |
| [work/STATE.md](work/STATE.md) | Current progress, decisions, and next action |
