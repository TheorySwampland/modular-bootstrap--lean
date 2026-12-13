# Owner review: Conjecture D formalization

Historical review packet for the original [acceptance criteria](ACCEPTANCE.md), ending at the incomplete `b2d1730` checkpoint. The retained material and verification scope are recorded in [work/STATE.md](work/STATE.md).

## Claim

* Result and trust classification: **incomplete**. No actual counterexample family or unconditional negation of D has been proved.
* The endpoint reduction remains `ConjectureD.markerFamily_refutes_uniform : ConjectureD.MarkerFamilyExists → ¬ ConjectureD.UniformConjectureD`. Its family-existence hypothesis is unresolved.
* The fixed 181-module promotion (85 canonical-seed modules and 96 arithmetic/spatial modules) is integrated. Targeted covering leaf and root builds pass. Its clean pinned build passed. Owner then stopped exhaustive export; the legacy report remains failed. A subsequent bounded safety repair has a passing incremental root build and separate readable checks. This checkpoint ends in an Owner-directed pause; no prior report is extended to new identities.
* Pushed `0704cd7` preserves the preceding 109-module checkpoint, its interrupted audit, scoped recovery, and four separately checked complete type fields. That audit remains incomplete. The [historical verification summary](work/STATE.md#historical-verification) distinguishes that interrupted audit from the later targeted checks.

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

The final root covers **1,049 local modules**: 904 project proof modules, the root, five Brouwer modules and 139 elliptic modules. The archived verification sequence is summarized in [work/STATE.md](work/STATE.md#historical-verification).

Before the two-file safety repair, the clean pinned build passed. The subsequent exhaustive export was stopped by Owner (exit `143`); the verifier's final status remained **failed**, exit `1`. The [stop receipt](work/promotion-181/owner-stop-result.json) preserves that result. No actual counterexample endpoint was designated.

The [explicit-recursion repair](work/promotion-181/safety-repair/README.md) preserved the definition type and both defining equations, with one downstream definitionally equal goal restatement. Its [incremental root build](work/promotion-181/safety-repair/build.json) and final [readable check](work/promotion-181/targeted-check/command.json) passed. The retained [output](work/promotion-181/targeted-check/stdout.log) contains 21 actual theorem types, four semantic definitions and the transitive axiom check; the [review](work/promotion-181/targeted-check/review.json) records its scope. The [source delta](work/promotion-181/safety-repair/source-delta.json) identifies the two repaired files. A post-repair clean build was not run.

Earlier failed or incomplete audits have not been relabeled. Full historical reports, recovery packets and the retired verification framework remain in Git at `b2d1730`; the cleaned archive retains selected original evidence. Its JSON paths and identities describe the original runs, not the current documentation and script layout.

## External input

No external computational evidence has been adopted. The final readable check found only `propext`, `Classical.choice`, and `Quot.sound`, with no additional axioms, `sorryAx`, or unsafe/partial local declarations in its tested scope.

The first additional formal library is the MIT-licensed [Brouwer proof](vendor/fixed-point/README.md), pinned at `770940ddf9878cf61952ed53d910b92bca841838` with a recorded Lean 4.34 compatibility patch. Its source and proof are compiled by Lean; it is not an external mathematical axiom. [PROVENANCE.json](vendor/fixed-point/PROVENANCE.json) records every original and delivered file hash. The historical verifier checked original commit membership, reconstructed the patch result, and audited the imported proof's actual transitive closure. The final C4 theorem constructs the actual continuous quadrature map and applies this proof through the compact variation-domain correction map.

The second additional formal library is the Apache-2.0 [interior weak-Hessian proof](vendor/elliptic/README.md), pinned at `28ca42c02fd286c8f63a45be3344f6f82d026db3`. Its exact 139-module closure is compiled locally and included in the recorded source/provenance checks and actual transitive-axiom scope. The compatibility patch adds a measurability premise only to one auxiliary norm-limit lemma; its sole caller proves it from existing L² data. No extra premise reaches the weak-Hessian or actual modular application endpoint. Both vendored libraries are kernel-checked proof sources, not external mathematical axioms.

Generic intermediary theorems retain ordinary explicit mathematical hypotheses, visible in their actual types and readable review output. In particular, `MarkerFamilyExists` is the unproved family-existence target, not an adopted input and not a computational certificate. Its truth cannot be inferred from an axiom-free proof of the conditional reduction.

## Remaining limitation

The complete Fourier–Laplace density and induced atom output of the canonical seed remain to be identified. The central arithmetic bound is now proved, but it must be assembled with the actual higher-energy kernel into the corrected `R` output. The continued positive spatial kernel and its matching energy-space pairing, low-band coercivity/inverse, ordinary L1 smoothing and signed anchor remain open.

Actual local repair, reference/vacuum/initial-cell/tail density estimates and ordered parameter choices must then instantiate the finite-slot recursion. The permanent atomic spectrum, thermal summability, and equality with the same full modular character limit are still required. Existing conditional construction and endpoint-selection theorems do not supply those inputs.

Later frozen scratch work, including initial-region operator/Gram positivity and fixed-denominator Fourier–Laplace identities, is excluded from this fixed 181-module promotion. The retained [draft source](draft/README.md) records that unfinished material and its historical review status. This archive makes no `kernel_complete` claim.
