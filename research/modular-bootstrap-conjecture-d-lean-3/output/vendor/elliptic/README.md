# Interior weak-Hessian proof

139 adapted modules from [CoarseGraining](https://github.com/scottnarmstrong/CoarseGraining/tree/28ca42c02fd286c8f63a45be3344f6f82d026db3), commit `28ca42c02fd286c8f63a45be3344f6f82d026db3`, under its Apache-2.0 license, plus one shared lemma module. The source and already-applied [compatibility patch](lean434.patch) are included.

Upstream used Lean 4.33.0 and mathlib `db584cd6d46c92f209a44c0f1c829460d327499d`; the included source uses this unit's pinned Lean 4.34.0 environment. The helper `Homogenization.tendsto_eLpNorm_zero_of_ae_norm_le_mul_norm` now explicitly takes per-term `AEStronglyMeasurable` witnesses, provided by its caller's L² data. No new premise reaches the weak-Hessian target. The descendant-layer definition uses explicit `Nat.rec` with unchanged defining equations.

The identical weak-derivative restriction and smooth-function lemmas formerly declared in both `H1/BasicLemmas.lean` and `W1p/BasicLemmas.lean` now live in [WeakDerivativeLemmas.lean](Homogenization/Sobolev/WeakDerivativeLemmas.lean). Both modules import it, preserving the four public theorem names, statements and proofs while avoiding duplicate declarations. This adaptation is appended to the compatibility patch.

The theorem derives interior L² weak Hessians from first weak derivatives, a weak Poisson equation and L² forcing. Its local applications are [LocalWeakHessianApproximation.lean](../../ConjectureD/Analytic/Elliptic/LocalWeakHessianApproximation.lean) and [PoincareHighCuspHessian.lean](../../ConjectureD/Analytic/Poincare/PoincareHighCuspHessian.lean). These sources build with the normal Lake project.
