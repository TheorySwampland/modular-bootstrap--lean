# Owner review: Conjecture D formalization

Review packet for [ACCEPTANCE.md](ACCEPTANCE.md). Current work is tracked in [work/STATE.md](work/STATE.md).

## Claim

* Result and trust classification: **incomplete**. No actual counterexample family or unconditional negation of D has been proved.
* The strongest endpoint reduction is `ConjectureD.markerFamily_refutes_uniform : ConjectureD.MarkerFamilyExists → ¬ ConjectureD.UniformConjectureD`. Its family-existence hypothesis is unresolved; the theorem does not qualify as either completion class.
* The tested content and commands are recorded by the [machine verification report](work/verification/report.json). Its precise SHA-256 manifest identifies tested sources even when unrelated work is uncommitted.
* The [generated declaration view](work/verification/declaration.md) and [complete environment export index](work/verification/declaration.json) supply actual types and semantic definition bodies. The index links lossless ordered shards; the [verification guide](work/verification-guide.md#declaration-inspection) explains reconstruction and hash checking. These outputs, rather than this packet's prose, are the type-level review evidence.

The current batch constructs the actual finite-height Schur response, analytic in operator norm through κ=0 and equal to the physical full response when `Re κ > 0`. The [quarter bound](work/modular-quarter-gap.md) excludes positive modular eigenvalues below `1/4`. The [constant-corrected threshold compression](work/cusp-threshold-positive.md) is positive; identification with the required spatial kernel remains separate.

The continued scalar Green response has a genuine [finite-height vertical gradient](work/cusp-green-first-derivative.md), including arbitrary height-supported L² sources. Actual [cutoff domain and commutator identities](work/modular-cutoff.md), [height absorption](work/modular-cutoff-height.md), [interior evaluation](work/modular-local-evaluation.md) and [cutoff evaluation agreement](work/modular-cutoff-evaluation.md) supply the concrete spatial regularity bridge. The [actual graph continuation](work/cusp-local-schur-graph.md) and [local C(K) evaluation](work/local-schur-evaluation.md) are proved, including the threshold and cutoff-free existence endpoint. No unweighted full-resolvent continuation at κ=0 is asserted.

The [local Schur note](work/cusp-local-schur.md) records normalization and physical scope. The [historical review](work/owner-review-history.md) preserves the preceding scope record, including the scalar inverse, threshold denominator, quadrature, scalar-spin continuation, arithmetic, kernel estimates and construction reductions. Their unresolved hypotheses have not been adopted as axioms.

All 68 new proof modules are integrated. Targeted builds, focused new-declaration audits, independent reviews and the fresh complete clean audit passed. The report identifies their exact tested source content; a focused post-audit comparison confirms that content is unchanged. The actual counterexample and unconditional negation of D remain absent.

## Original problem → Lean definition

Original statement: [source and mathematical contract](input/statement.md).

| Original requirement | Meaning to inspect | Delivered declaration |
|---|---|---|
| Chiral charge and characters | c_L=c_R=c; a=(c−1)/12; exact unit vacuum and actual eta/exp formula | `shift`, `qPower`, `primaryCharacter`, `vacuumCharacter`, `partitionFunction` in [Contract.lean](ConjectureD/Contract.lean); exact numerator and absolute convergence in [Character.lean](ConjectureD/Character.lean) |
| Spectrum and multiplicity | Distinct weight pairs, positive integer multiplicities; any unit-node representation is bridged | `Spectrum`, `TorusAdmissible.multiplicity_pos`; finite-fibre `Regrouping.multiplicity_pos`, `hasSum_regroup`, and `tsum_regroup_of_norm` in [Regrouping.lean](ConjectureD/Regrouping.lean); actual public `nodeSpectrum` in [NodeSpectrum.lean](ConjectureD/NodeSpectrum.lean) |
| Pure support | All spins, each finite c; h,hbar≥(c−1)/24, with equality allowed | `PureAdmissible`, `pure_bound_iff_energy_ge_abs_spin`; no exclusion of a nonvacuum state at E=J=0 |
| Local finiteness and thermal sum | Every bounded dimension range; every positive temperature | `TorusAdmissible.locally_finite`, `thermal_summable`; `character_norm_summable` and `numerator_norm_summable` prove the associated complex sums converge |
| Modularity | The same Z obeys S and T on the entire upper half-plane | `TorusAdmissible.invariant_S`, `invariant_T`; actual eta denominator S/T identities in [Eta.lean](ConjectureD/Analytic/Eta.lean), `partitionFunction_modular_of_pointwise_limit` and `nodeSpectrum_pureAdmissible_of_pointwise_limit` in [Convergence.lean](ConjectureD/Convergence.lean). A constructed modular witness is still absent |
| Gap and conjecture | Genuine minimum/attained lower bound; fixed positive margin at unbounded charges | `HasGap`, `HasGap.isLeast`, `HasGap.firstDimension_eq`, `UniformConjectureD`; arithmetic in [Arithmetic.lean](ConjectureD/Arithmetic.lean), conditional reduction in [Reduction.lean](ConjectureD/Reduction.lean) |

The public definitions were compared with the actual frozen S manuscript at `755460af76c93d9468280a52d8010ad09aa78dc6`, including `def:torus`, `def:pure`, and `conj:D`. `firstDimension` is Lean's `sInf` of the dimension image; on a constructed witness, `HasGap` supplies nonemptiness and attainment and proves equality with the source's minimum. The public class was not strengthened by requiring positive energy or nonempty support. The endpoint reduction uses an attained marker gap and thus does not exploit empty-set conventions.

Algebraic `tsum` identities in `Character.lean` are deliberately accompanied by separate summability theorems. The algebraic identities alone are not convergence evidence.

## Verification evidence

From this unit root:

```sh
uv run python script/verify.py --module ConjectureD
```

The verifier preserves the old project build directory, rebuilds the selected import closure, checks frozen blobs and actual shared dependency checkouts, exports complete declaration types and semantic definitions, and inspects every built project's transitive axiom closure. Exit `2` means the implemented checks passed but the actual construction endpoints are absent; it is not acceptance success. Exit `1` means a check failed. The [report](work/verification/report.json) records every command and exit status, tested source hashes, dependency identities, and excluded unbuilt modules. The [axiom export](work/verification/axiom.json) records imported transitive trust inputs.

The current clean audit exports **11,804 declarations** from all 508 project proof modules, the root, five Brouwer modules and 139 elliptic modules (653 local modules). All 22 implemented gates pass, with only the three standard logical axioms, no unsafe/partial declaration, no excluded proof source and no source drift. All 33 artifact/vendor-integrity regressions pass; all 371 command logs and the complete 325-shard declaration export pass the verifier's full readback check. One focused post-audit comparison confirms all 680 source hashes still match. The actual construction endpoint gate is `not_run`, so the full audit correctly exits `2` and the delivery remains incomplete.

Routine recovery is now shorter: historical state entries are preserved verbatim in [execution history](work/execution-history.md), and [STATE.md](work/STATE.md) keeps current scope, evidence and next action. The authoritative full export and artifact checks are preserved. The previous review packet’s complete chronological scope record is also preserved in [review history](work/owner-review-history.md). Passed export evidence and the verifier’s complete readback are reused rather than regenerated in overlapping full audits. The reader reuses one validated index snapshot and canonical digest per report read; both independent checksum anchors and all existing checks remain.

A separately preserved optional query prototype retrieves exact-module declarations through report/index/shard hash anchors. It passed 28 focused tests and independent review; a fresh-report query retrieved the complete local-evaluation endpoint from five selected shards without a whole-archive reload. It is not adopted by the production verifier and does not change any acceptance check.

The first expanded run correctly rejected a compiler-generated partial recursion helper. [The failure and repair record](work/elliptic-application/safety-repair/README.md) preserves that evidence. Explicit primitive recursion keeps both public equations definitional and removes the helper; the full replacement audit uses the same strict safety rule.

## External input

No external computational evidence has been adopted. The axiom allowlist consists only of `propext`, `Classical.choice`, and `Quot.sound`; the verifier rejects additional axioms, `sorryAx`, and unsafe or partial project declarations. The report is authoritative for the tested import closure.

The first additional formal library is the MIT-licensed [Brouwer proof](vendor/fixed-point/README.md), pinned at `770940ddf9878cf61952ed53d910b92bca841838` with a recorded Lean 4.34 compatibility patch. Its source and proof are compiled by Lean; it is not an external mathematical axiom. [PROVENANCE.json](vendor/fixed-point/PROVENANCE.json) records every original and delivered file hash. The verifier checks original commit membership, reconstructs the patch result, and audits the imported proof's actual transitive closure. The final C4 theorem constructs the actual continuous quadrature map and applies this proof through the compact variation-domain correction map.

The second additional formal library is the Apache-2.0 [interior weak-Hessian proof](vendor/elliptic/README.md), pinned at `28ca42c02fd286c8f63a45be3344f6f82d026db3`. Its exact 139-module closure is compiled locally and included in the same full declaration, imported-source and transitive-axiom inspection. The compatibility patch adds a measurability premise only to one auxiliary norm-limit lemma; its sole caller proves it from existing L² data. No extra premise reaches the weak-Hessian or actual modular application endpoint. Both vendored libraries are kernel-checked proof sources, not external mathematical axioms.

Generic intermediary theorems retain ordinary explicit mathematical hypotheses, visible in their complete exported types. In particular, `MarkerFamilyExists` is the unproved family-existence target, not an adopted input and not a computational certificate. Its truth cannot be inferred from an axiom-free proof of the conditional reduction.

## Remaining limitation

The major missing obligations are the matching spatial kernel/spectral identification, nonzero-spin base continuation, full seam regularity and general-parameter spatial smoothness and Fourier output, the continued central arithmetic term and actual spatial positivity, low-band coercivity/inverse and ordinary-mass anchor estimates, construction-specific reference/cell bounds, the layer recurrence, and convergence to the same modular character partition function. The proved scalar constant channel, finite arithmetic identity, form realization and compressed operator retain the scope documented above. They do not supply the unresolved continued kernel or the actual family. Integer endpoint selection and the original scheduled tail reserve still need the construction's actual densities and vacuum approximation error; the exact physical coordinate, signed-residual transport and both tail reserve inequalities are now proved. See [the gradient route](work/gradient-route.md), [spectral route](work/spectral-route.md), and [current state](work/STATE.md). No `kernel_complete` claim is made.
