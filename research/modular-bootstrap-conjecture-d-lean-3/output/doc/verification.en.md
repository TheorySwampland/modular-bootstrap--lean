# Verification

This guide is retained with the research unit. Its verification commands apply to the [standalone Lean repository](https://github.com/ReikoAntoneva/modular-bootstrap-lean).

[中文](verification.md) · [Project](../README.md)

The release baseline combines a fresh build, an axiom dependency audit, and human comparison of the main statements with the paper. These checks answer different questions and should be reported separately.

## Environment

Install Git, Bash, and [elan](https://github.com/leanprover/elan); make `elan`, `lean`, and `lake` available on the command line. The repository pins Lean in `lean-toolchain` and mathlib in `lakefile.toml` and `lake-manifest.json`. The Lean toolchain is `leanprover/lean4:v4.35.0-rc3`. Preserve these pins during reproduction. Network access is required to obtain the toolchain, dependencies, and any matching public dependency cache.

Clone a new working directory without copying another checkout's `.lake` directory or project `.olean` files, then run:

```sh
git clone https://github.com/ReikoAntoneva/modular-bootstrap-lean.git
cd modular-bootstrap-lean
./script/verify.sh
```

The repository is public and can be cloned directly. A cached build of the exact pinned public dependency is allowed; the project's own proofs must be built from this checkout. A completely source-built dependency is a stronger and more expensive reproduction choice, rather than a prerequisite for the ordinary workflow.

## Build and axiom audit

`./script/verify.sh` builds the project and runs its audit entry points. It rejects axiom dependencies outside `propext`, `Classical.choice`, and `Quot.sound` for the audited results. In particular, `sorryAx` and new mathematical axioms are not accepted. The public theorem inspection entry point is [Audit/Summary.lean](../Audit/Summary.lean).

The main declarations are `GapFamily.gap_families` and `BTZEntropy.smoothBTZEntropy_fixedGap`. Inspect their full types and expand the definitions in the statement guides; a suggestive declaration name is not sufficient evidence of correspondence with a paper.

A successful build checks the Lean proofs against their declared types. The axiom audit reports which foundational assumptions those declarations use. Neither step by itself verifies that the types faithfully express the intended mathematics; that is the purpose of the [Theorem 2.2](human-review-gap-family.en.md) and [Proposition 2.3](human-review-btz-entropy.en.md) correspondence review.

## Kernel replay

Lake's `check` command is an additional kernel replay of compiled declarations. It is separate from the default verification script because this pinned Lean version's sandboxed execution depends on Linux `bubblewrap`.

On a Linux system supporting that sandbox, run:

```sh
lake check
```

Run this optional check after the build and axiom audit. On macOS, where the Linux sandbox is unavailable, the explicit non-sandboxed alternative is:

```sh
lake check --inadvisably-no-sandbox
```

Report that choice as **non-sandboxed kernel replay**. Do not describe it as a sandboxed check or as isolation from untrusted code. Run it only on source and dependencies being intentionally evaluated. The distinction concerns execution isolation; it does not change which paper statement was encoded.

## Statement review

The review should cover at least:

* Real, sufficiently large parameters; both gap families and the endpoint $\delta=0$.
* The complete spectrum class and actual character partition function.
* Attained exact primary gap, shifted-energy convention, and the stronger scalar witness.
* A single fixed-gap family selected before the smoothing kernel and finite expansion order.
* All spins, vacuum and descendant states, and exact center $E=\lambda c$.
* Uniform remainder on positive compact energy-ratio intervals.
* The coefficient algorithm and its connection to the specified BTZ reference integral.

The paper is available at [arXiv:2609.39930](https://arxiv.org/abs/2609.39930). The guides identify representation differences and their supporting declarations; statement review still relies on the adopted paper version and actual Lean source.

## Additional checker

Comparator and other experimental checker integrations are not release acceptance criteria. A comparison that reuses implementation-side definitions can retain a shared statement-encoding error. Even an independently implemented kernel checker would not, by itself, certify that Lean definitions match the paper. Any future optional integration must state what input it checks, which definitions it shares, and what its result establishes.

## Recording a result

For a reproducibility report, record the checkout commit, toolchain, operating system, exact commands, exit status, and axiom output. Distinguish the default build/audit from sandboxed or non-sandboxed kernel replay. A successful run applies to the checked revision and environment; these instructions do not certify an untested future checkout. The paper is intended to link to the repository homepage, while a review record may still identify the exact commit it checked.
