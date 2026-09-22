# Historical draft

This directory preserves unintegrated mathematics from the former `.lake/` checkpoints. It belongs to this historical research unit and is excluded from the main `ConjectureD.lean` import closure. Neither the original conjecture nor the outstanding review is completed by this archive cleanup.

* [source/](source/) contains 130 modules preserving unintegrated mathematics or broader historical interfaces.
* [dependency/](dependency/) contains 194 modules needed by their original raw-module imports. Many have since been absorbed into `ConjectureD/`, but the draft still uses their historical module names and namespaces. Each required source is kept once.
* [source-map.json](source-map.json) maps all 324 files to their former locations and SHA-256 hashes. Every saved Lean file is byte-for-byte unchanged; the total source size is 1,276,439 bytes.

Imports between these two directories have a complete source closure. Imports beginning with `ConjectureD`, `Homogenization`, `FixedPointTheorems` or `Mathlib` use the formal project, vendor and pinned dependencies. These are historical source files, not an additional Lake target: the cleanup checked source identity and import availability, without rebuilding the draft or claiming compatibility with every current transitive import. Old `.olean` files, machine-specific search paths, audit exports and failed API probes are not part of the archive.

## Mathematical entry

* [SpatialOrbitOperatorScratch](source/SpatialOrbitOperatorScratch.lean), [SpatialOrbitFormOperatorScratch](source/SpatialOrbitFormOperatorScratch.lean) and [SpatialOrbitPositiveGramScratch](source/SpatialOrbitPositiveGramScratch.lean) organize the actual spatial kernel, Schur operator, completed form, weak equation, strong approximation and positivity work. The point-source and mean-zero extensions are listed below.
* [ModularContinuousWeakDomainScratch](source/ModularContinuousWeakDomainScratch.lean) and [ModularClosedWeakDomainScratch](source/ModularClosedWeakDomainScratch.lean) bridge actual completed forms and distributional equations. Their representative identities and form-domain hypotheses remain explicit.
* [KernelIntegralGramScratch](source/KernelIntegralGramScratch.lean) records the generic passage from positive quadratic integrals to finite Gram matrices; [PositiveRecurrenceLimitScratch](source/PositiveRecurrenceLimitScratch.lean) records positivity from commuting positive contractions, recurrence and strong limits. These generic statements retain their hypotheses.
* [PoincareGeneralFourierScratch](source/PoincareGeneralFourierScratch.lean) and [PoincareEnergyFourierThresholdScratch](source/PoincareEnergyFourierThresholdScratch.lean) identify ordinary Fourier coefficients of the actual energy continuation with a convergent correction kernel. They preserve the diagonal term, Kloosterman regrouping, norm summability and analytic dependence; the central contribution stays separate at the threshold.
* [CosRootHalfLaplaceScratch](source/CosRootHalfLaplaceScratch.lean) and [CosRootFixedDenominatorScratch](source/CosRootFixedDenominatorScratch.lean) relate that correction kernel to the cosRoot density at one fixed denominator. The scalar asymptotic entry points are in the checkpoint table.
* Three additional historical sources were recovered from `/tmp`: [BesselSmoothMomentBoundScratch](source/BesselSmoothMomentBoundScratch.lean) gives an arbitrary-order factorial majorant for the exponential Bessel integrand; [EllipticTestDerivativeScratch](source/EllipticTestDerivativeScratch.lean) gives mixed directional derivative identities in general real normed spaces; [CuspLogCrossIntegrable](source/CuspLogCrossIntegrable.lean) gives shifted-energy integrability for an arbitrary real shift. They retain their original proofs and were not rebuilt during cleanup.

## Final checkpoint

The following eleven packets were excluded from the final formal promotion. The status below summarizes the saved handoff and producing-agent records; it is historical evidence, not a new audit. Source files and their required old interfaces are preserved above, while repetitive process receipts have been removed.

| Original packet | Source entry | Saved result and review status |
|---|---|---|
| `spatial-orbit-form-next` | [SpatialOrbitFormOperatorScratch](source/SpatialOrbitFormOperatorScratch.lean) | The actual orbit operator lands in the original completed form domain; independently reviewed. |
| `spatial-orbit-positive-next` | [SpatialOrbitPositiveScratch](source/SpatialOrbitPositiveScratch.lean) | Actual domain/PDE identities and recurrence prove positivity for real `s > 1`; source reviewed. |
| `spatial-orbit-positive-gram-next` | [SpatialOrbitPositiveGramScratch](source/SpatialOrbitPositiveGramScratch.lean) | Unconditional finite Gram positivity for the actual kernel at real `s > 1`. |
| `spatial-orbit-weighted-analytic-next` | [SpatialOrbitWeightedAnalyticScratch](source/SpatialOrbitWeightedAnalyticScratch.lean) | Weighted source norm analyticity; independent source review remained pending. |
| `spatial-orbit-point-identity-next` | [SpatialOrbitPointResolventScratch](source/SpatialOrbitPointResolventScratch.lean) | Actual point-source form/domain/PDE identity for `Re s > 1`; independent review of the two parent modules remained pending. |
| `modular-mean-zero-resolvent-checkpoint` | [ModularMeanZeroResolventBasicScratch](source/ModularMeanZeroResolventBasicScratch.lean), [ModularMeanZeroResolventCommuteScratch](source/ModularMeanZeroResolventCommuteScratch.lean) | Actual projected resolvent positivity, domain identities and projection absorption for real `a < 1/4`. Both files had warning-free builds and readable type/axiom checks. The commutation leaf was independently source-reviewed; the new Basic wrapper was not. |
| `spatial-orbit-mean-zero-next` | [SpatialOrbitMeanZeroScratch](source/SpatialOrbitMeanZeroScratch.lean) | Positive compression and the actual almost-everywhere kernel `K_s − 3/(s − 1)`; eleven readable checks passed, but independent review of the new mean-zero leaf remained pending. |
| `poincare-scalar-normalization-next` | [PoincareScalarFourierAsymptoticScratch](source/PoincareScalarFourierAsymptoticScratch.lean) | Actual spin-zero scalar asymptotic `−1` and its energy correction. |
| `poincare-nonzero-scalar-normalization-next` | [PoincareNonzeroScalarAsymptoticScratch](source/PoincareNonzeroScalarAsymptoticScratch.lean) | Actual nonzero-spin scalar asymptotic `2 d(\|J\|)`. |
| `cosroot-half-laplace-next` | [CosRootHalfLaplaceScratch](source/CosRootHalfLaplaceScratch.lean) | Ordinary half-Laplace identity and integrability. |
| `cosroot-fixed-denominator-next` | [CosRootFixedDenominatorScratch](source/CosRootFixedDenominatorScratch.lean) | Actual fixed-denominator energy-kernel identity, including output spin zero; independently reviewed. |

Threshold positivity at `s = 1/2` after the constant correction, the infinite-denominator Fourier–Laplace interchange, induced atom/output identification, the full repair recursion and the actual counterexample family remained open. The mean-zero resolvent checkpoint also left the passage of commutation through the orbit strong limit and positivity of the projected-resolvent/orbit product unwritten.

## Cleanup boundary

The former `work/tmp/` files were all absorbed implementations or API probes. The elliptic inventory was covered by the formal vendor source, provenance and patch. Unneeded absorbed draft copies, failed elaboration attempts superseded by the saved final source, and standalone audit/printing tools were omitted. Distinct source versions needed by the selected import closure were checked before deduplication; no differing byte versions share a module name within this closure.

The original general formulations in [CuspFourierCutoffFactorScratch](source/CuspFourierCutoffFactorScratch.lean), [CuspGreenLiftSmoothCheck](source/CuspGreenLiftSmoothCheck.lean) and [CuspProjectionAlgebraCheck](source/CuspProjectionAlgebraCheck.lean) are also retained from `/tmp/`. Their proof steps were used in specialized formal results, while these copies preserve the broader hypotheses and interfaces. They were copied unchanged without a new build.
