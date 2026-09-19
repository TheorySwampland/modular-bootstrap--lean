# Compact form spectral bridge

## Checked result

[CompactFormSpectral.lean](../ConjectureD/Analytic/CompactFormSpectral.lean) uses the existing constructed weak resolvent `Dirichlet.formResolvent i = i.comp i.adjoint`, where `i : V →L[ℂ] H` is an actual embedding between complete Hilbert spaces. It proves:

- Compactness of `i` implies compactness of this actual resolvent.
- Its eigenspaces have dense linear span; every nonzero eigenspace is finite-dimensional; the nonzero spectrum consists exactly of eigenvalues.
- `formResolventSpectralEquiv` is an actual linear isometric equivalence from `H` to `lp (fun μ => eigenspace (formResolvent i).toLinearMap μ) 2`. It includes the zero eigenspace.
- `formResolventSpectralEquiv_apply` proves diagonal action by μ in each coordinate; the two `HasSum` theorems give reconstruction of vectors and pointwise operator expansion, convergent in the Hilbert norm for each input vector. Operator-norm convergence of an operator series is not asserted.
- For a contractive embedding every eigenvalue is real and belongs to [0,1]; every nonzero eigenvalue is strictly positive.
- The zero eigenspace is exactly `i.rangeᗮ`. Its vanishing uses a separate explicit `DenseRange i` premise. Only the final inverse-shift eigenvector/domain lemmas use density; they identify eigenvalue μ with μ⁻¹−1 for the existing constructed unbounded form operator.

[CompactFormSpectralCusp.lean](../ConjectureD/Analytic/CompactFormSpectralCusp.lean) now directly specializes these results to the actual `cuspMeanZeroWeakResolvent`, using the proved compactness of `meanZeroCuspEmbedding`. Its nine public declarations give the actual Hilbert-sum coordinates, reconstruction, diagonal action, pointwise response expansion, exact zero eigenspace, finite nonzero multiplicity, nonzero spectral characterization, and real eigenvalue bounds in [0,1]. The response contraction is the proved direct consequence of the actual weak energy equation in `CuspMeanZeroResolventBound`.

The compact spectral decomposition requires no density assumption. It retains the orthogonal complement of the actual constrained form range as the zero eigenspace, and does not claim density of that form domain in a separately specified cusp Hilbert subspace or identify an ambient densely defined constrained Laplacian.

## Pinned library evidence

The controlling local library is mathlib commit `5ed2965256430c3649e86755f9576b54eca72435` under Lean 4.34.0. The actual source and theorem assumptions were inspected before construction. The [official spectrum documentation](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/InnerProductSpace/Spectrum.html) was also checked; the local pinned source governs compilation.

| Actual declaration | Reusable content and assumptions |
| --- | --- |
| `IsCompactOperator.comp_clm` | A compact map composed with a continuous linear map is compact. Applied to i and i.adjoint. |
| `ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot` | A compact symmetric continuous linear operator on a complete real/complex Hilbert space has total eigenspaces. No finite-dimensional ambient-space assumption. |
| `ContinuousLinearMap.finite_dimensional_eigenspace` | Compactness and μ ≠ 0 give finite dimension of the μ-eigenspace. |
| `IsCompactOperator.hasEigenvalue_iff_mem_spectrum` | For a compact operator on a Banach space, nonzero μ is spectral exactly when it is an eigenvalue. |
| `IsCompactOperator.hasEigenvalue_or_mem_resolventSet` | The actual compact Fredholm alternative. |
| `LinearMap.IsSymmetric.orthogonalFamily_eigenspaces` | Orthogonality of distinct eigenspaces. |
| `IsHilbertSum.mkInternal`, `IsHilbertSum.linearIsometryEquiv` | Orthogonal complete subspaces with dense total span give the genuine Hilbert-sum equivalence. |
| `IsHilbertSum.hasSum_linearIsometryEquiv_symm` | Norm-convergent reconstruction from the actual Hilbert-sum coordinates. |
| `ContinuousLinearMap.ker_self_comp_adjoint`, `orthogonal_range` | Exact zero-eigenspace identification without density. |

The imports needed beyond the existing `DirichletForm` are `Mathlib.Analysis.InnerProductSpace.Spectrum` and `Mathlib.Analysis.InnerProductSpace.l2Space`. The former imports the compact Fredholm alternative. The finite-dimensional `LinearMap.IsSymmetric.eigenvectorBasis` API was not misapplied to an infinite-dimensional space. No external dependency or lock changed.

## Meromorphic endpoint

Pinned mathlib supplies `analyticAt_inverse` for inversion at a unit in a complete normed algebra. That yields local analyticity where `1 - (z+1) • R` is already invertible; it does not supply continuation through a spectral pole. A search of the pinned analytic, meromorphic, spectrum and compact-operator source found no ready operator-valued analytic Fredholm theorem.

The previously checked [Spectra resolvent module](https://github.com/adambornemann-glitch/Spectra/blob/8dbaaf6728d1342ae16acf79fd7eef7c59b37e63/Spectra/Resolvent/Meromorphic.lean) still proves only `resolventOf_analyticOnNhd` on the existing resolvent set. Its actual inverse predicate includes both inverse identities and range containment. Its name does not turn that theorem into meromorphic continuation.

The same pinned repository's [SimplePole module](https://github.com/adambornemann-glitch/Spectra/blob/8dbaaf6728d1342ae16acf79fd7eef7c59b37e63/Spectra/SpectralTheory/SimplePole.lean) does contain `meromorphicAt_resolventOf_of_isolated`. Its actual inputs include a one-parameter unitary group, its constructed spectral projection, a vanishing punctured-gap projection, and punctured-disk membership in the generator's resolvent set. Its project source closure has 78 modules, counted from the inspected import graph. This larger closure was source-inspected, not compiled or adopted in this cycle. The repository license is Apache-2.0 at that commit.

A smaller future candidate is [compact-spectral SpectralFiniteness](https://github.com/abenenson/compact-spectral/blob/72cd62dbdd4c397d26fc0c5777d60fea2211e938/CompactSpectral/Analysis/InnerProductSpace/CompactSelfAdjoint/SpectralFiniteness.lean), Apache-2.0, pinned at `72cd62dbdd4c397d26fc0c5777d60fea2211e938`. It proves finiteness of eigenvalues with norm ≥ ε > 0 and isolation of each nonzero eigenvalue. Its four project-module closure is SpectralFiniteness → CompactOperatorOrthonormal → RayleighCompact → WeakHilbertCompact. Upstream targets Lean/mathlib 4.29.1. All four files (1,250 source lines) were read in full and their bounded closure then compiled successfully against this unit's Lean 4.34.0 and pinned mathlib in `/tmp/compact-spectral-compat-four-20260919/`. The exact mechanical API/elaboration adjustments are recorded in `compatibility.patch`: updated named parameters, explicit function/coercion normalization, replacing unnecessary simplification with exact terms, and elaborator transparency options. No theorem statement was changed. The actual import/type/axiom audit in `audit.lean` and `audit.log` checked eight endpoints, all using only the standard logical three axioms. Its sequence convergence theorem requires an injective sequence of eigenvalues (distinct values); a multiplicity enumeration needs the separately checked orthonormal-image convergence theorem. This is a checked future candidate, not a tracked adoption; no dependency or lock was changed.

For a later bounded continuation proof, establish finiteness away from zero, split off the finite-dimensional eigenspace near a pole, and construct the local operator formula `R * Ring.inverse (1 - (z+1) • R)`. The spectral coordinates above identify the polar finite-rank part and the analytic complementary part. On full ambient H this is a solution family with zero action on `i.rangeᗮ`; interpreting it as the resolvent of the constrained form operator requires constructing the correct closed ambient subspace and proving its form density. Neither this compact-core meromorphy nor modular cusp gluing is asserted by the present module.

## Validation

`lake build ConjectureD.Analytic.CompactFormSpectral` exited 0, with the final module built in 2.4 seconds. A separate actual import audit checks all exported types and prints each axiom set; its scratch input/output are `/tmp/CompactFormSpectralAudit.lean` and `/tmp/CompactFormSpectralAudit.log`. The generic result uses only `propext`, `Classical.choice`, and `Quot.sound`. A second actual-import test, `/tmp/CompactFormLibraryAudit.lean` and its `.log`, checked the full types of the 13 library declarations above, including algebra-valued `analyticAt_inverse` and vector-valued `MeromorphicAt`; it exited 0. The concrete target `lake build ConjectureD.Analytic.CompactFormSpectralCusp` exited 0 (3314 jobs, final module 16 seconds). `/tmp/CompactFormSpectralCombinedAudit.lean` and `.log` record the actual-import type and axiom audit of all 26 public declarations across both modules: exit 0, only `propext`, `Classical.choice`, and `Quot.sound`. No heartbeat overrides or new assumptions were needed. The final batch clean audit remains the integration check.
