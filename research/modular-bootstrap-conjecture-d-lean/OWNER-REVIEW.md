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

The preceding batch constructs the canonical **scalar-spin** Poincaré seeds for every complex input energy, including full modularity and regularity at one half. [The theta-continuation note](work/theta-continuation.md) traces the actual Gaussian, primitive lattice, Mellin and zeta normalization proofs. It also proves [horizontal integral positivity preservation](work/positive-kernel-integral.md), [finite-spin density](work/finite-laplace-density.md), [weighted moment and form estimates](work/weighted-moment.md), [form-difference bounds](work/kernel-form-continuity.md), the exact [propagation estimate](work/propagation.md), and the [higher vacuum remainder](work/vacuum-remainder.md). These declarations retain their precise scope: the nonzero-spin continuation, continued central term and actual spatial positive kernel remain absent.

The preceding batch proves the actual [modular area](work/modular-volume.md), [Hilbert constant projection](work/modular-hilbert.md), and [boundary nullity and interior ambient density](work/modular-boundary.md). It constructs the [selfadjoint operator of a closed or closable gradient](work/dirichlet-form.md), with its hypotheses discharged by the new concrete modular implementation below. It also proves actual [Bessel integral bounds](work/bessel.md), [positivity transfer to ordinary compressed integrals](work/positive-compression.md), [integer cell endpoint selection](work/cell-endpoint.md), and [uniform tail reserve growth](work/tail-reserve.md). Generic kernel positivity and cell bounds remain visible hypotheses in the relevant application theorems.

The [ordinary Eisenstein constant coefficient and threshold derivative](work/eisenstein-fourier.md), [finite Selberg identity](work/selberg.md), [cusp norm and differential substitution](work/cusp-coordinate.md), and [scalar Green kernel](work/cusp-green.md) are also proved. The [low-band operator](work/low-band-operator.md) is constructed from the actual integral form by Riesz representation, with explicit bound and symmetry/positivity implications. [Local gradient identities](work/gradient-route.md) now feed the concrete modular form. None of these statements assumes or supplies the missing full spectral/pretrace theorem.

The preceding batch constructs the actual [nonnegative selfadjoint modular Laplacian](work/modular-laplacian.md), including smooth automorphic domain density, closability, its exact `D†D` domain, and both inverse identities for the constructed shift by one. It proves [Euclidean weak derivative identification](work/gradient-distribution.md) and [smooth-core kernel uniqueness](work/modular-gradient-kernel.md); the new [weak-constancy proof](work/weak-gradient-constant.md) now establishes kernel uniqueness after closure. Spectral continuation remains unproved. Independent review passed the concrete operator glue.

It also proves the actual [nonconstant scalar Fourier threshold coefficient](work/eisenstein-nonconstant.md), [convergent Dirichlet-series Selberg identity](work/kloosterman-dirichlet.md), [compact-source cusp Green solution](work/cusp-green-solution.md), and [entire higher-kernel response with explicit disk bounds](work/higher-kernel-response.md). The Fourier normalization and integral/differentiation steps passed independent review. Each note states its scope. The new threshold reconstruction and zero-frequency continuation below discharge part of those analytic obligations; continuation with two nonzero frequencies, full response coercivity and the actual counterexample remain unresolved.

The current batch proves [the actual local Laplace equation and one-dimensional zero eigenspace](work/modular-laplacian-pde.md), [uniform threshold Fourier reconstruction and cusp decay](work/eisenstein-threshold-fourier.md), [zero-frequency zeta continuation](work/kloosterman-zero-continuation.md), [the scalar threshold Green solution and cutoff commutator](work/cusp-green-threshold.md), and [higher-kernel ordinary L1 smoothing](work/higher-kernel-smoothing.md). Independent reviews checked the weak-constancy argument, PDE normalization, Fourier reconstruction and cusp threshold scope.

It also proves [the actual smooth-core horizontal cusp tail bound](work/cusp-horizontal-poincare.md) and [genuine local Euclidean Rellich compactness](work/local-sobolev-compact.md), using a constructed [compact integral operator](work/compact-kernel-integral.md) and actual normalized-mollifier error estimates. The latter applies to global smooth families with fixed compact support and bounded energies. Passing these results to the completed modular form domain through cutoff and seam arguments remains an explicit obligation; no modular compactness or spectral gap is claimed.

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

The current clean audit exports 3470 declarations from all 190 project proof modules, the root and five vendored modules. Every implemented check passes, with only the three standard logical axioms, no excluded proof source and no source drift. The actual construction endpoint gate is `not_run`, so the full audit correctly exits `2` and the delivery remains incomplete.

## External input

No external computational evidence has been adopted. The axiom allowlist consists only of `propext`, `Classical.choice`, and `Quot.sound`; the verifier rejects additional axioms, `sorryAx`, and unsafe or partial project declarations. The report is authoritative for the tested import closure.

The additional formal library is the MIT-licensed [Brouwer proof](vendor/fixed-point/README.md), pinned at `770940ddf9878cf61952ed53d910b92bca841838` with a recorded Lean 4.34 compatibility patch. Its source and proof are compiled by Lean; it is not an external mathematical axiom. [PROVENANCE.json](vendor/fixed-point/PROVENANCE.json) records every original and delivered file hash. The verifier checks original commit membership, reconstructs the patch result, and audits the imported proof's actual transitive closure. The final C4 theorem constructs the actual continuous quadrature map and applies this proof through the compact variation-domain correction map.

Generic intermediary theorems retain ordinary explicit mathematical hypotheses, visible in their complete exported types. In particular, `MarkerFamilyExists` is the unproved family-existence target, not an adopted input and not a computational certificate. Its truth cannot be inferred from an axiom-free proof of the conditional reduction.

## Remaining limitation

The major missing obligations are the actual modular gradient and spectral/gluing construction, nonzero-spin base continuation, spatial smoothness and nonconstant Fourier output, the continued central arithmetic term and actual spatial positivity, low-band coercivity/inverse and ordinary-mass anchor estimates, construction-specific reference/cell bounds, the layer recurrence, and convergence to the same modular character partition function. The proved scalar constant channel, finite arithmetic identity, form realization and compressed operator retain the scope documented above. They do not supply the unresolved continued kernel or the actual family. Integer endpoint selection and uniform tail growth still need the construction's actual densities, coordinates and numerical bounds. See [the gradient route](work/gradient-route.md), [spectral route](work/spectral-route.md), and [current state](work/STATE.md). No `kernel_complete` claim is made.
