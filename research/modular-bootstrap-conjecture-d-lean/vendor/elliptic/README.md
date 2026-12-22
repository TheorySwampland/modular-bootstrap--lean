# Interior weak-Hessian proof

This directory vendors the exact 139-module source closure of the general-forcing interior weak-Hessian theorem from [CoarseGraining](https://github.com/scottnarmstrong/CoarseGraining/tree/28ca42c02fd286c8f63a45be3344f6f82d026db3), pinned at `28ca42c02fd286c8f63a45be3344f6f82d026db3`, under its [Apache-2.0 licence](LICENSE). The application to actual modular operator-domain fields is proved separately in `ConjectureD.Analytic.ModularEllipticHessian`.

## Source identity

[PROVENANCE.json](PROVENANCE.json) records every original Git blob identity, original SHA-256, delivered SHA-256 and the compatibility patch hash. Every original file was checked against the pinned Git tree, independently of the previous hash-verified source archive. Historical unit verification reconstructed the patch in a temporary directory, checked its exact result, included these sources in the clean build and inspected their declaration and transitive axiom closure. See [the archived state](../../work/STATE.md) for the scope and outcome of each retained check.

The compatibility investigation, exact upstream archive identity, successful compiler records and original target inspection remain in [the historical candidate evidence](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/b2d17308fda1d8f83c4ea431cf5262a1d7ee895d/research/modular-bootstrap-conjecture-d-lean/work/elliptic-candidate/README.md). That record describes the earlier unimported candidate stage; the adopted source and final compatibility patch are retained here.

## Compatibility change

The upstream environment is Lean 4.33.0 with mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`. The delivered environment is the unit's pinned Lean 4.34.0 and mathlib `5ed2965256430c3649e86755f9576b54eca72435`. [lean434.patch](lean434.patch) changes 20 files; the main weak-Hessian target and all other existing declaration statements except the following helper are unchanged.

`Homogenization.tendsto_eLpNorm_zero_of_ae_norm_le_mul_norm` now explicitly takes per-term `AEStronglyMeasurable` witnesses. The pinned library makes the extended norm infinite for nonmeasurable functions, so the former pointwise domination premise alone no longer suffices. Its sole caller proves measurability from the actual existing `L²` data. No new premise reaches the weak-Hessian target or the modular application. Two additional supported-measurability helper proofs keep the original arbitrary-support norm identities valid without weakening them.

The descendant-layer definition now uses explicit `Nat.rec` with the identical singleton base and child-union step. Both public zero/successor equations remain definitional (`rfl`). This avoids Lean generating a partial compiler helper; no termination premise or mathematical statement changes. The strict full audit first caught that helper, and the [historical repair record](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/b2d17308fda1d8f83c4ea431cf5262a1d7ee895d/research/modular-bootstrap-conjecture-d-lean/work/elliptic-application/safety-repair/README.md) preserves the failure and targeted safe-declaration check.

## Scope

The imported theorem derives interior ordinary `L²` weak Hessians from actual first weak derivatives, an actual weak Poisson equation and `L²` forcing. The modular application supplies those inputs and the nested cube/cutoff geometry. It does not assume a regularity record and introduces no mathematical axiom. Classical second derivatives, smooth representatives and seam/global regularity are separate obligations.

See the [unit README](../../README.md) for building the archived project. The original source-reconstruction and audit tooling is available in [Git history](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/b2d17308fda1d8f83c4ea431cf5262a1d7ee895d/research/modular-bootstrap-conjecture-d-lean/script/verify.py).
