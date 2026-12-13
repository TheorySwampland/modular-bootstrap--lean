# Half-line scalar source

[CuspHalfLineSource](../ConjectureD/Analytic/CuspHalfLineSource.lean) imports the actual scalar source isometry from `Lp ℂ 2 (volume.restrict (Ioi 0))` into `ModularHilbert`. Its representative is `if 1 < τ.im then Real.sqrt τ.im • f (Real.log τ.im) else 0`, with exactly the original half-line norm. The proof uses the width-one modular cusp and the exponential Jacobian, proves extended squared-integral equality and genuine integrability, and transports null exceptional sets through the logarithmic coordinate.

The adjoint `cuspHalfLineSourceCoefficient` is a contraction, recovers every embedded source, and gives an orthogonal residual. The actual finite-collar inclusion is isometric and satisfies `cuspHalfLineSourceEmbedding_collarInclusion`; its adjoint recovers the existing collar coefficient. The literal source indicator `Iic T` lifts to `modularLowCut (Real.exp T)` for every real `T`, including the boundary and nonpositive heights. `cuspHalfLineSourceTruncationCLM` packages this indicator as a bounded linear contraction.

These are ambient Hilbert-space results. They do not assert scalar form-domain membership, a pointwise formula for arbitrary horizontal averages, a global Green bound, or threshold continuation for unbounded sources.

## Promotion

The frozen package at `.lake/weighted-source-next/embedding/source/` was promoted from baseline `31bfb5d` with the following exact filename mapping into `ConjectureD/Analytic/`:

| Frozen file | Durable file |
|---|---|
| `CuspHalfLineSourceMeasureScratch.lean` | `CuspHalfLineSourceMeasure.lean` |
| `CuspHalfLineSourceAEScratch.lean` | `CuspHalfLineSourceAE.lean` |
| `CuspHalfLineSourceEmbeddingScratch.lean` | `CuspHalfLineSourceEmbedding.lean` |
| `CuspHalfLineSourceCollarScratch.lean` | `CuspHalfLineSourceCollar.lean` |
| `CuspHalfLineSourceTruncationScratch.lean` | `CuspHalfLineSourceTruncation.lean` |
| `CuspHalfLineSourceScratch.lean` | `CuspHalfLineSource.lean` |

Only scratch imports were replaced by qualified durable imports, and the helper namespace `ConjectureD.Analytic.CuspHalfLineSourceScratch` and its open reference became `ConjectureD.Analytic.CuspHalfLineSource`. Public embedding, coefficient and truncation names are unchanged. No proof or comment was edited. All six frozen hashes match the preserved manifest; reversing the normalization reproduces every frozen source byte for byte. Exact path mappings and SHA-256 comparisons are recorded in `.lake/half-line-source-promotion/normalized-source-comparison.json`.

## Verification

`lake build ConjectureD.Analytic.CuspHalfLineSource` passed without warnings. A direct Lean audit of all 55 public declarations also passed: printed type and axiom output matches the frozen audit after the helper namespace rename and whitespace normalization. Only `propext`, `Classical.choice`, and `Quot.sound` occur. Local promotion evidence is in `.lake/half-line-source-promotion/`; the repository acceptance audit remains the authority for integration and final completion.

The promotion reuses the frozen independent reviews of measure normalization, representative independence, isometry, adjoint construction, collar density and exact cutoff conventions. It introduces no new mathematical premise or result beyond that reviewed package.
