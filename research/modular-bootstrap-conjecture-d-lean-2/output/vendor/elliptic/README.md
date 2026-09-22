# Interior weak-Hessian proof

139 adapted modules from [CoarseGraining](https://github.com/scottnarmstrong/CoarseGraining/tree/28ca42c02fd286c8f63a45be3344f6f82d026db3), commit `28ca42c02fd286c8f63a45be3344f6f82d026db3`, under its Apache-2.0 license. The source and already-applied [compatibility patch](lean434.patch) are included.

Upstream used Lean 4.33.0 and mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`; the included source uses this unit's pinned Lean 4.34.0 environment. The helper `Homogenization.tendsto_eLpNorm_zero_of_ae_norm_le_mul_norm` now explicitly takes per-term `AEStronglyMeasurable` witnesses, provided by its caller's L² data. No new premise reaches the weak-Hessian target. The descendant-layer definition uses explicit `Nat.rec` with unchanged defining equations.

The theorem derives interior L² weak Hessians from first weak derivatives, a weak Poisson equation and L² forcing. The application is [ModularEllipticHessian.lean](../../ConjectureD/Analytic/Modular/Elliptic/ModularEllipticHessian.lean); classical derivatives, smooth representatives and global regularity require their own results. These sources build with the normal Lake project.
