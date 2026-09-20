# Owner review: Conjecture D formalization

Review packet for [ACCEPTANCE.md](ACCEPTANCE.md). Current work is tracked in [work/STATE.md](work/STATE.md).

## Claim

* Result and trust classification: **incomplete**. No actual counterexample family or unconditional negation of D has been proved.
* The endpoint reduction remains `ConjectureD.markerFamily_refutes_uniform : ConjectureD.MarkerFamilyExists → ¬ ConjectureD.UniformConjectureD`. Its family-existence hypothesis is unresolved.
* The fixed 181-module promotion (85 canonical-seed modules and 96 arithmetic/spatial modules) is integrated. Targeted covering leaf and root builds pass. Its clean pinned build passed. Owner then stopped exhaustive export; the legacy report remains failed. A subsequent bounded safety repair has a passing incremental root build and separate readable checks. This checkpoint ends in an Owner-directed pause; no prior report is extended to new identities.
* Pushed `1872447` preserves the preceding 109-module checkpoint, its interrupted audit, scoped recovery, and four separately checked complete type fields. That audit remains incomplete. [The interruption record](work/verification-interruption.md) states exactly what was retained and what was lost.

The new [canonical seed](work/poincare-canonical-seed.md) is modular and spatially real `C∞` for every complex energy and integer spin. Its compact continuation agrees with the original Poincaré series throughout `Re s>1`. Ordinary signed finite-input superposition has proved integrability and compact norm analyticity. [Actual Fourier unfolding and continuation](work/poincare-spinning-fourier.md) identify the literal ordinary zero-energy coefficients, without claiming convergence of the original denominator sum at threshold.

The [actual central-zeta continuation](work/poincare-central-zeta.md) now satisfies `‖centralZeta j J 0‖ ≤ C |j J|` for one positive constant and all nonzero signed integer pairs. The final theorem has no estimate or continuation premise. The genuine closed-fundamental-domain spin-one bound, height reduction and finite Selberg identity discharge its proof inputs.

The [spatial kernel](work/spatial-orbit-kernel.md) uses the literal point factor `1/4` and half-weighted `SL(2,ℤ)` sum. Absolute convergence at every pair, joint normal convergence/continuity for `Re s>1`, and actual real row/column norm mass `π/(s−1)` are proved. This batch does not assert operator positivity, continued threshold-kernel positivity, or the final construction.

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

Follow [Owner’s revised policy](work/verification-policy.md): pinned incremental builds, readable actual theorem types/hypotheses and semantic definitions, and transitive axiom inspection. Exhaustive internal text exports, higher printer limits and a new audit framework are not required. Final acceptance retains a clean pinned build and source/dependency identity checks on the final actual endpoints.

The exact 85-module and 96-module normalization plans passed their independent token, naming and import reviews. Guarded applications verified their source/provider hashes and targets; all nine covering leaves and both expanded root builds passed. [The promotion receipt](work/promotion-181/preaudit.json) preserves these observations. The root covers **1,049 local modules**: 904 project proof modules, the root, five Brouwer modules and 139 elliptic modules.

The combined legacy run completed a clean pinned build in 693.669 seconds and checked 1,080 source identities before/after, plus dependency identity and vendored provenance. Owner stopped exhaustive export, which exited `143`; [the report](work/verification/report.json) finalized **failed**, exit `1`. [The final stop receipt](work/promotion-181/owner-stop-result.json) records that status. Export-dependent gates are not represented as passed; no actual endpoint was designated.

The separate readable check displays 21 actual theorem types and four relevant definitions. Its first attempt found only the standard three transitive axioms but correctly rejected a generated partial recursion companion. The [explicit-recursion repair](work/promotion-181/safety-repair/README.md) preserves the definition type and both defining equations; one downstream proof goal is restated definitionally. The final incremental root build passes. [The final check](work/promotion-181/targeted-check/command.json) and [semantic review](work/promotion-181/targeted-check/review.json) record the post-repair result. [The source delta](work/promotion-181/safety-repair/source-delta.json) discloses exactly two changed files; the clean build remains evidence for the preceding identities, not an unrun post-repair clean build.

All **91** installed production fixture tests already passed for the unchanged artifact/query/journal/parser change. No native-crash fix is claimed and no new evidence framework is introduced.

The preceding 109-module audit and separately completed four-type supplement remain historical partial evidence at `1872447`. The last completed full report at `096483a` passed its then-implemented gates but was incomplete because actual endpoints were absent. Neither report is relabeled or extended to current sources. Existing large evidence is preserved in Git history and its retained snapshots; routine inspection does not rescan it.

## External input

No external computational evidence has been adopted. The axiom allowlist consists only of `propext`, `Classical.choice`, and `Quot.sound`; the verifier rejects additional axioms, `sorryAx`, and unsafe or partial project declarations. The report is authoritative for the tested import closure.

The first additional formal library is the MIT-licensed [Brouwer proof](vendor/fixed-point/README.md), pinned at `770940ddf9878cf61952ed53d910b92bca841838` with a recorded Lean 4.34 compatibility patch. Its source and proof are compiled by Lean; it is not an external mathematical axiom. [PROVENANCE.json](vendor/fixed-point/PROVENANCE.json) records every original and delivered file hash. The verifier checks original commit membership, reconstructs the patch result, and audits the imported proof's actual transitive closure. The final C4 theorem constructs the actual continuous quadrature map and applies this proof through the compact variation-domain correction map.

The second additional formal library is the Apache-2.0 [interior weak-Hessian proof](vendor/elliptic/README.md), pinned at `28ca42c02fd286c8f63a45be3344f6f82d026db3`. Its exact 139-module closure is compiled locally and included in the recorded source/provenance checks and actual transitive-axiom scope. The compatibility patch adds a measurability premise only to one auxiliary norm-limit lemma; its sole caller proves it from existing L² data. No extra premise reaches the weak-Hessian or actual modular application endpoint. Both vendored libraries are kernel-checked proof sources, not external mathematical axioms.

Generic intermediary theorems retain ordinary explicit mathematical hypotheses, visible in their actual types and readable review output. In particular, `MarkerFamilyExists` is the unproved family-existence target, not an adopted input and not a computational certificate. Its truth cannot be inferred from an axiom-free proof of the conditional reduction.

## Remaining limitation

The complete Fourier–Laplace density and induced atom output of the canonical seed remain to be identified. The central arithmetic bound is now proved, but it must be assembled with the actual higher-energy kernel into the corrected `R` output. The continued positive spatial kernel and its matching energy-space pairing, low-band coercivity/inverse, ordinary L1 smoothing and signed anchor remain open.

Actual local repair, reference/vacuum/initial-cell/tail density estimates and ordered parameter choices must then instantiate the finite-slot recursion. The permanent atomic spectrum, thermal summability, and equality with the same full modular character limit are still required. Existing conditional construction and endpoint-selection theorems do not supply those inputs.

Later frozen scratch work, including initial-region operator/Gram positivity and fixed-denominator Fourier–Laplace identities, is excluded from this fixed 181-module promotion. [The pause handoff](work/pause-handoff.md) records exact local manifests and pending reviews. All work stops after this batch; resume requires a new Owner instruction. No `kernel_complete` claim is made.
