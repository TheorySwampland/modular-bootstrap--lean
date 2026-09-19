# Constrained meromorphic solution route

**Status:** the generic pencil argument below is now formalized in [compact-selfadjoint-pencil.md](compact-selfadjoint-pencil.md), including all-parameter meromorphy and the finite-rank operator-norm residue limit. This note originally recorded the read-only proof plan. The actual cusp specialization is implemented separately in `CuspMeanZeroMeromorphic.lean`; the gluing obligations below remain. No external spectral-isolation dependency was needed.

## Actual input

Write `H = ModularHilbert`, `V = cuspMeanZeroForm`, `i = meanZeroCuspEmbedding`, `S = cuspMeanZeroWeakSolution = i.adjoint`, and `R = cuspMeanZeroWeakResolvent = i.comp S`. These are actual maps. Existing proofs give compactness, positivity and selfadjointness of `R`, `‖R‖ < 1`, the actual constrained gradient-plus-mass equation, and the unique pure-energy solution `S (I−R)⁻¹`.

Define the operator pencil and candidate source family

\[
Q(z)=I-(z+1)R,\qquad U(z)=S\,\mathrm{Ring.inverse}(Q(z)):H\to V.
\]

`Ring.inverse` is totalized; assert the weak solution equation only when `IsUnit (Q z)`. With `G = cuspMeanZeroGradient`, the holomorphic parameter convention is the **test-first** equation

\[
\langle Gv,GU(z)f\rangle-z\langle iv,iU(z)f\rangle
=\langle iv,f\rangle\qquad(v\in V).
\]

The current solution-first convention instead requires `conj z` in the mass term. This follows by conjugating the existing weak equation and using `Q(z)g=f`. Uniqueness follows by subtracting two solutions: the homogeneous weak equation gives `u=S((z+1)iu)`, hence `Q(z)iu=0`; invertibility and injectivity of `i` give `u=0`. At zero, uniqueness identifies `U(0)` with `cuspMeanZeroEnergySolution`. At `z=−1`, `Q(z)=I` and `U(−1)=S`.

## Local meromorphic proof

Fix `z₀ ≠ −1`, set `μ=(z₀+1)⁻¹`, and let `P` be the actual orthogonal projection onto `eigenspace R μ`. Then `μ ≠ 0`, and pinned mathlib gives finite dimension of this eigenspace. Symmetry preserves its orthogonal complement. Put

\[
J=I-P,\qquad K=RJ,\qquad B(z)=I-(z+1)K.
\]

Prove `RP=PR=μP`, `PK=KP=0`, and `P+J=I`. The operator `K` is compact. If `B(z₀)x=0`, applying `P` gives `Px=0`; therefore `Rx=μx`. This puts `x` in the range of `P`, so `x=0`. The compact Fredholm alternative applied to `(z₀+1)K` at eigenvalue one consequently proves `IsUnit (B z₀)`.

Analytic inversion at that unit gives analyticity of `B(z)⁻¹` near `z₀`. On a punctured neighborhood, verify the two inverse identities for

\[
Q(z)^{-1}=-\mu^{-1}(z-z_0)^{-1}P+B(z)^{-1}J.
\]

This local formula proves operator-valued meromorphy and a finite-rank simple polar part. It also supplies the required local isolation; a separate global isolation theorem or eigenvalue enumeration is unnecessary. At `z₀=−1`, ordinary analytic inversion at the identity suffices.

Use `MeromorphicAt.congr` or `MeromorphicAt.iff_eventuallyEq_zpow_smul_analyticAt` to transfer the punctured formula to the totalized inverse. Direct exponent-one desingularization at the totalized center is invalid at a genuine pole. The residue of `U` is `−μ⁻¹ S P`; the ambient response `i U` has residue `−P`.

The ambient null space is `ker R = i.rangeᗮ = ker S`. The pencil is identity there and `U(z)` annihilates it. No density assumption is needed. Positivity and strict contraction put all possible poles `z₀=μ⁻¹−1` on the positive real axis and ensure regularity at zero.

## Minimal Lean target

First target `CompactSelfAdjointPencil.lean`: prove the projection reduction identities, invertibility of the deflated pencil at its center, the punctured inverse formula, and `Meromorphic (fun z => Ring.inverse (1-(z+1) • R))`. Its only mathematical hypotheses should be a complete complex Hilbert space and an actual compact selfadjoint `R`. No invertibility, isolation, meromorphic continuation or spectral record should be assumed.

Then `CuspMeanZeroMeromorphic.lean` can specialize to the actual `R,S`, construct `U`, prove its regular-parameter weak equation and uniqueness, and identify its values at zero and minus one. This is genuine all-parameter constrained meromorphy. Merely using `analyticAt_inverse` at `Q(0)` would establish only local analyticity.

Inspected pinned ingredients are `Submodule.starProjection`, `starProjection_orthogonal`, `LinearMap.IsSymmetric.invariant_orthogonalComplement_eigenspace`, `ContinuousLinearMap.finite_dimensional_eigenspace`, `IsCompactOperator.comp_clm` and `.smul`, `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`, `analyticAt_inverse`, the above `MeromorphicAt` punctured-congruence lemmas, and bounded composition through `ContinuousLinearMap.compL` and `.analyticAt`.

## Gluing obligation

The weak family does not require identifying the closure of `i.range` with an independently defined horizontal-average kernel. An unbounded constrained operator can later be constructed on that actual closed range; interpreting it on a separately specified cusp Hilbert space requires proving the corresponding form density and domain identification.

Modular gluing still needs the actual scalar/nonconstant decomposition, compatible boundary trace or weak lifting functionals, Green identities and the cutoff-source identities linking this family to the scalar cusp Green solution. Those are not consequences of compactness alone. Composing with `z=1/4−κ²` gives the relevant spectral parameter, but the positive strict gap proved so far does not exclude a constrained eigenvalue at `z=1/4`; threshold regularity must remain a separate obligation.
