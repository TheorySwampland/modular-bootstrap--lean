# Owner review: Conjecture D formalization

Review packet for [ACCEPTANCE.md](ACCEPTANCE.md). Current work is tracked in [work/STATE.md](work/STATE.md).

## Claim

* Result and trust classification: **incomplete**. No actual counterexample family or unconditional negation of D has been proved.
* The strongest endpoint reduction is `ConjectureD.markerFamily_refutes_uniform : ConjectureD.MarkerFamilyExists → ¬ ConjectureD.UniformConjectureD`. Its family-existence hypothesis is unresolved; the theorem does not qualify as either completion class.
* The tested content and commands are recorded by the [machine verification report](work/verification/report.json). Its precise SHA-256 manifest identifies tested sources even when unrelated work is uncommitted.
* The [generated declaration view](work/verification/declaration.md) and [complete environment export](work/verification/declaration.json) supply actual types and semantic definition bodies. These outputs, rather than this packet's prose, are the type-level review evidence.
* The abstract C4 existence theorem is now proved: `ConjectureD.Quadrature.exists_unit_nodes_of_variation_reserve` constructs exactly `Fin N` unit nodes matching all polynomials through degree `k`, from `L(1)=N>0` and the original variation reserve with `β>1/2`. Its complete exported type has no assumed density or continuous node family. [The source-correspondence note](work/unit-node.md) records the proof and its adaptation.
* C3's polynomial bounds now feed C4 directly: `ConjectureD.Quadrature.exists_unit_nodes_of_signed_density_lower_bound` constructs exactly the positive integer mass in matching unit nodes from an integrable signed density, its quadratic lower bound, and the explicit numerical reserve. All derivative, integral, and variation estimates in that implication are proved. See [the polynomial-bound note](work/polynomial-bound.md).
* New analytic components include complex normal convergence and holomorphy of the actual Poincaré energy correction, the actual zeta scattering limit at one half, exact leading-vacuum bounds retaining the spin edge, signed holomorphic moment cancellation, and density of actual finite Laplace tests in the weighted physical row. Their scope is recorded in [Poincaré analysis](work/poincare-analytic.md), [spectral continuation](work/spectral-route.md), [vacuum bounds](work/vacuum.md), [moment cancellation](work/moment-cancellation.md), and [Laplace tests](work/laplace-test.md).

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

## External input

No external computational evidence has been adopted. The axiom allowlist consists only of `propext`, `Classical.choice`, and `Quot.sound`; the verifier rejects additional axioms, `sorryAx`, and unsafe or partial project declarations. The report is authoritative for the tested import closure.

The additional formal library is the MIT-licensed [Brouwer proof](vendor/fixed-point/README.md), pinned at `770940ddf9878cf61952ed53d910b92bca841838` with a recorded Lean 4.34 compatibility patch. Its source and proof are compiled by Lean; it is not an external mathematical axiom. [PROVENANCE.json](vendor/fixed-point/PROVENANCE.json) records every original and delivered file hash. The verifier checks original commit membership, reconstructs the patch result, and audits the imported proof's actual transitive closure. The final C4 theorem constructs the actual continuous quadrature map and applies this proof through the compact variation-domain correction map.

Generic intermediary theorems retain ordinary explicit mathematical hypotheses, visible in their complete exported types. In particular, `MarkerFamilyExists` is the unproved family-existence target, not an adopted input and not a computational certificate. Its truth cannot be inferred from an axiom-free proof of the conditional reduction.

## Remaining limitation

The major missing obligations are the zero-energy base seed's canonical continuation and the full Fourier output, the continued central arithmetic term and spatial positivity, quantitative inverse and ordinary-mass anchor estimates, the concrete reference/cell reserves and all-spin tail bounds, the actual layer recurrence, and convergence to the same modular character partition function. C3–C4 now supply unit nodes from a concrete signed density lower bound and integer mass; the actual construction's cells still need those hypotheses established. The vacuum bound concerns the actual denominator-one term; its remaining-denominator and continued central estimates remain missing. The proved finite Laplace-test density does not establish positivity of an unconstructed continued kernel. See [the spectral route](work/spectral-route.md) and [current state](work/STATE.md). No `kernel_complete` claim is made.
