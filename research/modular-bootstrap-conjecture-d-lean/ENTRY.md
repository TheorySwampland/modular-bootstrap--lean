# Formalize the Conjecture D counterexample

## Mission

Act as the executor, Astra Ultra, and deliver a Lean formalization of a counterexample to the original Conjecture D. The design-reviewer is Astra Max; the designer is Astra Pro. This package specifies the task, not an executed proof.

Preserve the [statement contract](input/statement.md): a fixed positive gap margin, unbounded chiral central charges, and spectra satisfying all original conditions, including positive integer multiplicities, local finiteness, convergence at every positive temperature, full S/T invariance, and the finite-charge pure threshold at every spin. The default construction has `cₙ = 12Mn + 1` and `Δ₁ = (M + 1)n` for one fixed integer `M > 100`. That particular sequence and exact gap are optional strengthenings; a simpler genuine counterexample is equally acceptable.

## Sources and freedom

Start with the statement contract, [source map](input/source-map.md), and [acceptance contract](ACCEPTANCE.md). The default Chinese source comment is frozen locally with its metadata and hash; the English expanded manuscript and common C foundations are pinned by commit. The detailed [construction](input/construction.md) and [foundation](input/foundation.md) notes are reference material, not a mandatory implementation plan.

Use available multiagent capabilities, web search, and external Lean libraries. Before substantial new infrastructure, search for existing formal results, inspect their actual declarations and assumptions, and test compatible imports. Choose representations, proof routes, decomposition, scheduling, and integration autonomously. Repair concrete mathematical gaps rather than encoding them as hidden assumptions. No fixed team size, work-package format, or stage-by-stage Owner approval is required.

## Boundaries

Work in `research/modular-bootstrap-conjecture-d-lean/` and isolated temporary space, following the repository guide. Preserve other units, source repositories, issue comments, and the human-maintained root status. Compute and compile locally; do not use GitHub Actions for computation. Deliver to `main` with ordinary commits, preserving concurrent work. Temporary branches or worktrees are allowed and should be cleaned up after safe integration.

The primary target is `kernel_complete`. External software may search for calculations and produce certificates without its algorithm being formalized. A separately labelled result relative to a small, explicit set of computational inputs is permitted under [the trust policy](input/computation.md); it is not an unconditional Lean counterexample. No such input is adopted by this initialization.

## Delivery

Build the actual counterexample and its connection to the original conjecture, not just abstract interfaces. Deliver the compact [Owner review packet](OWNER-REVIEW.md): public semantic definitions, actual final theorem types, a short source-to-definition map, automated verification results, and any external trust inputs. Owner should not need to read proof implementations. The executor owns compilation, dependency/axiom checks, and reproducibility.

Proceed with implementation rather than extending the plan indefinitely. Keep a concise resumable state in `work/STATE.md`. If a real limitation prevents completion, state the checked result and the precise remaining obligation without relabelling a conditional or incomplete result as complete.
