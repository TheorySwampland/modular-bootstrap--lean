# Actual threshold positive compression

The nine-module promotion imports through `ConjectureD.Analytic.CuspLocalSchurPositive`. The projected response now lives in `ConjectureD.Analytic.ModularProjected`; the actual near-threshold inverse lemmas live in `ConjectureD.Analytic.CuspSchur`.

For every real T ≥ 0, let P = modularLowCut(exp T). The endpoint `CuspSchurLocal.continuedLocalSchur_threshold_constant_correction_isPositive` proves positivity of

```text
continuedLocalSchur T T 0 + (4 : ℂ) • (P.comp (modularConstantProjection.comp P)).
```

Its only premise is 0 ≤ T. The actual projected inverse is positive for every real spectral parameter below 1/4, by the full quarter-energy bound. The full and Schur inverse formulas agree through their proved operator-domain and two-sided inverse identities. Low-height compression preserves positivity, and the continued corrected family converges in operator norm along positive real parameters. Closedness of scalar diagonal positivity gives the threshold conclusion.

The constant projection is normalized by the modular volume π/3. Its correction corresponds to constant spatial-kernel coefficient 12/π once such a kernel representation is proved. Spatial continued-kernel identification and any Gram representation remain separate. No W-valued threshold inverse, global bounded threshold inverse, or uniform limit as T tends to infinity is claimed.

# Promotion

The exact original bytes came from the immutable `.lake/threshold-next/` and `.lake/threshold-positive-next/` source snapshots. Their manifest hashes are respectively:

- `7f3b5aedb911191e7222ddd2003d54a74b9fa9f4b7c62eb6e3470732258b072e`
- `1a961493e4d65b1047d0e5552413a35f6ceecdd6a0058fbab2d55b066729c7c0`

All nine source hashes were checked before promotion. Changes are limited to durable import paths, `ModularQuarterGapScratch` becoming `ModularQuarterGap`, the two namespace renames, and removal of one obsolete scratch-provenance word in a comment. Mathematical statements and proof steps are preserved. Original focused audits and independent mathematical reviews are reused; this cycle checks the changed public signatures and targeted build. Root's later clean full audit remains authoritative.

The promotion includes `ModularProjectedResponseBasic`, `ModularProjectedResponse`, `ModularProjectedPencilInverse`, `ModularFullProjectedResolvent`, `CuspSchurNearThreshold`, `ModularProjectedInversePositive`, `ModularLowCutPositive`, `CuspSchurProjectedIdentification`, and `CuspLocalSchurPositive`.

# Verification

The final targeted `lake build ConjectureD.Analytic.CuspLocalSchurPositive` passed without warnings (3,526 jobs). It also built the root local-Schur closure. Focused checks of the renamed actual response/inverse signatures and the literal positivity endpoint passed with explicit domain membership, no omitted printed fragments, and only `propext`, `Classical.choice` and `Quot.sound`. Independent promotion review found no collision among the 69 incoming declarations and verified that the nine bodies differ only by the approved mechanical substitutions. All nine proof sources are frozen and all owned compiler processes terminated.

Exact old/new source hashes, command status and focused-check artifact hashes are recorded in `.lake/threshold-positive-promotion.json`; logs and check sources are preserved in `.lake/threshold-positive-promotion/`. The full declaration export is left to the root authoritative clean audit.
