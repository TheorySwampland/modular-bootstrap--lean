# Owner review: Conjecture D formalization

Review packet for [ACCEPTANCE.md](ACCEPTANCE.md). Current work is tracked in [work/STATE.md](work/STATE.md).

## Claim

* Result and trust classification: **incomplete**. No actual counterexample family or unconditional negation of D has been proved.
* The strongest endpoint reduction is `ConjectureD.markerFamily_refutes_uniform : ConjectureD.MarkerFamilyExists → ¬ ConjectureD.UniformConjectureD`. Its family-existence hypothesis is unresolved; the theorem does not qualify as either completion class.
* The current expanded verifier ended before saving a final report. The [interruption record](work/verification-interruption.md) identifies retained artifacts, lost metadata, and the separate current promotion-identity check. No completed full-audit result is claimed for the new scope.
* The [generated declaration view](work/verification/declaration.md) and [environment export index](work/verification/declaration.json) supply actual types and semantic definition bodies. Recovery found four truncated `complete_type` fields, listed in the interruption record; the original export is incomplete. The index links lossless ordered shards. The separately checked [type supplement](work/verification-recovery/type-supplement/manifest.json) supplies all four complete fields with unchanged pinned source/object identities. These outputs and their explicit limitations, rather than this packet's prose, are the type-level review evidence.

The new batch proves [compact Poincaré continuation](work/poincare-compact-continuation.md) through `s=1/2` for every integer spin at zero energy. On every compact upper-half-plane set it constructs an analytic `C(K)` family with one radius and a bound `C(1+J²)` for all spins. Its values are identified with the actual original series for `Re s>2`.

The actual complementary series now satisfies the full weak residual equation and belongs to the actual Laplacian domain in that common region. Finite-height form approximation, exact compact-core periodization, and the physical Schur inverse discharge those inputs. Weighted parameter continuation also extends to arbitrary compact upper charts, including seams and thin sets. Entire compact high-cusp evaluation and actual physical/threshold overlap agreement complete the compact family.

All 109 new proof modules are integrated after exact hash normalization, complete focused type/axiom checks and independent reviews. The four covering leaf builds and root build pass. The expanded clean verifier ended with shell status `133` before saving its final report. Its declaration artifacts are retained, and the interruption is explicitly recorded. The [historical review](work/owner-review-history.md) preserves the previous delivered scope and completed audit. No unresolved mathematical hypothesis has been adopted as an axiom.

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
uv run --python 3.13 python script/verify.py --module ConjectureD
```

The verifier preserves the old project build directory, rebuilds the selected import closure, checks frozen blobs and actual shared dependency checkouts, exports complete declaration types and semantic definitions, and inspects every built project's transitive axiom closure. Exit `2` means the implemented checks passed but the actual construction endpoints are absent; it is not acceptance success. Exit `1` means a check failed. A successfully finalized report records every command and exit status, tested source hashes, dependency identities, and excluded unbuilt modules. The current interrupted run did not save that report. The [axiom export](work/verification/axiom.json) records imported transitive trust inputs.

The fresh clean audit attempted the fixed 109-module promotion but did not finalize. Its saved export contains 13,903 declarations in 450 shards. Separate recovery validated their storage and all 371 log streams once; content inspection found exactly four truncated type fields, with no forbidden axioms or unsafe/partial declarations. The [recovery receipt](work/verification-recovery/receipt.json) records that scope. Original command statuses/durations, initial snapshots and final gate results remain unknown. Exact source/import checks find 868 local modules, including all 723 project proof modules, the root, five Brouwer modules and 139 elliptic modules. The preceding completed report has SHA256 `4c3ad4da9ed89be507ab19b0d4252d1160d902c9fdd158b6bc4d8475eb29f21f`; all 22 implemented gates passed on that earlier source scope. It does not audit the newly promoted sources. Actual endpoint designations remain absent. The [cadence decision](work/audit-cadence.md) permits an explicitly interim delivery and preserves the complete next/final acceptance audit.

The optional [exact-module query](work/verification-guide.md#declaration-inspection) remains anchored to a known completed report hash. It retains complete declaration fields and explicitly does not revalidate unselected payloads or the whole archive. Installed verifier repairs add incremental canonical hashing, durable incomplete checkpoints and stronger printer settings; the omission and acceptance gates remain unchanged. All 79 production artifact/query/journal fixture tests pass, with exact inputs and outcomes in the [test receipt](work/verification-recovery/production-tests.json). Historical evidence is reused without representing it as a fresh audit of edited sources.

The first expanded run correctly rejected a compiler-generated partial recursion helper. [The failure and repair record](work/elliptic-application/safety-repair/README.md) preserves that evidence. Explicit primitive recursion keeps both public equations definitional and removes the helper; the full replacement audit uses the same strict safety rule.

## External input

No external computational evidence has been adopted. The axiom allowlist consists only of `propext`, `Classical.choice`, and `Quot.sound`; the verifier rejects additional axioms, `sorryAx`, and unsafe or partial project declarations. The report is authoritative for the tested import closure.

The first additional formal library is the MIT-licensed [Brouwer proof](vendor/fixed-point/README.md), pinned at `770940ddf9878cf61952ed53d910b92bca841838` with a recorded Lean 4.34 compatibility patch. Its source and proof are compiled by Lean; it is not an external mathematical axiom. [PROVENANCE.json](vendor/fixed-point/PROVENANCE.json) records every original and delivered file hash. The verifier checks original commit membership, reconstructs the patch result, and audits the imported proof's actual transitive closure. The final C4 theorem constructs the actual continuous quadrature map and applies this proof through the compact variation-domain correction map.

The second additional formal library is the Apache-2.0 [interior weak-Hessian proof](vendor/elliptic/README.md), pinned at `28ca42c02fd286c8f63a45be3344f6f82d026db3`. Its exact 139-module closure is compiled locally and included in the same full declaration, imported-source and transitive-axiom inspection. The compatibility patch adds a measurability premise only to one auxiliary norm-limit lemma; its sole caller proves it from existing L² data. No extra premise reaches the weak-Hessian or actual modular application endpoint. Both vendored libraries are kernel-checked proof sources, not external mathematical axioms.

Generic intermediary theorems retain ordinary explicit mathematical hypotheses, visible in their complete exported types. In particular, `MarkerFamilyExists` is the unproved family-existence target, not an adopted input and not a computational certificate. Its truth cannot be inferred from an axiom-free proof of the conditional reduction.

## Remaining limitation

The compact zero-energy continuation is part of F1. A canonical global full threshold seed, stronger agreement throughout `Re s>1`, and spatial smoothness of the actual energy correction have separate checked scratch packages excluded from this promotion. The previously proved normally convergent entire-energy correction remains an available input; its combination with the continued spinning base and the complete continued spatial/Fourier identification remain outside this batch.

The major missing obligations include the matching spatial kernel/spectral identification, the continued central arithmetic term and actual spatial positivity, low-band coercivity/inverse and ordinary-mass anchor estimates, construction-specific reference/cell bounds, the layer recurrence, and convergence to the same modular character partition function. Integer endpoint selection and the original scheduled tail reserve still require the construction's actual densities and vacuum approximation error. The exact physical coordinate, signed-residual transport and both tail reserve inequalities are proved. See [the spectral route](work/spectral-route.md) and [current state](work/STATE.md). No `kernel_complete` claim is made.
