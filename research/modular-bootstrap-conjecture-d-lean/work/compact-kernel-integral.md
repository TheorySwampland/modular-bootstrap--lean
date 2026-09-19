# Compact kernel integral

`Analytic/CompactKernelIntegralAscoli.lean` constructs the actual map

`innerFieldOperator v : H →L[ℂ] C(T, ℂ)`, with value `inner ℂ (v t) f`,

for a continuous Hilbert field `v : C(T,H)` on a compact target. Its norm is at most `‖v‖`. On the input unit ball, Cauchy–Schwarz bounds the output difference by `‖v t-v s‖`; continuity of the field therefore supplies the common modulus of continuity. The output values also lie in a fixed compact disk. The pinned Arzelà–Ascoli theorem then proves that the unit-ball image has compact closure and that the constructed map is a compact operator. Equicontinuity and compactness are conclusions, not hypotheses.

## Ordinary integral

`Analytic/CompactKernelIntegral.lean` applies this result to actual kernel sections. For a finite Borel source measure `μ` and a continuous family `k : C(T, X →ᵇ ℂ)` in the uniform norm, `boundedKernelL2Field` is the actual `L²(μ)` class of the conjugated kernel section. Its pairing with an input `f : Lp ℂ 2 μ` is proved to equal the ordinary integral `∫ x, k t x * f x ∂μ`. Every such integrand is proved integrable by `L²` Cauchy–Schwarz.

`boundedKernelIntegralOperator μ k` is compact into `C(T,ℂ)` and satisfies `‖operator‖ ≤ sqrt(μ.real univ) * ‖k‖`. Postcomposition with the pinned continuous embedding `ContinuousMap.toLp` gives `boundedKernelIntegralL2Operator`, a compact map to `L²` of any finite Borel target measure, with the actual integral as its almost-everywhere representative.

The ambient source need not be a compact type. This allows `X=ℂ` with `μ=volume.restrict K`. When the source itself is compact, `compactKernelFamily` derives uniform-norm continuity from a single jointly continuous kernel `k : C(T×X,ℂ)`. Thus `compactKernelIntegralOperator` proves compactness from ordinary joint kernel continuity on compact source and target, without a separate uniform-continuity or compact-image assumption.

## Actual mollifier

`Analytic/CompactKernelIntegralMollifier.lean` constructs the specific family `normedMollifierKernelFamily ρ T`, whose value is exactly the complex embedding of `ρ.normed volume (z-w)`. Compact support of the actual normalized bump gives uniform continuity; translation and reflection then give continuity in the bounded-function supremum norm. See [the kernel-family note](compact-kernel-integral-mollifier.md).

`Analytic/CompactKernelIntegralMollifierOperator.lean` specializes the generic operator to this actual kernel. For a compact source set `K`, `normedMollifierIntegralOperator ρ K hK T` maps `Lp ℂ 2 (volume.restrict K)` compactly to `C(T,ℂ)`. Finiteness of the restricted source measure is derived from compactness. The output is the literal ordinary integral over `K` of the normalized bump times the input.

`normedMollifierIntegralL2Operator` is the compact map to any finite target measure on the compact target subtype. For the actual unnormalized restricted Lebesgue measure, `normedMollifierIntegralL2Operator_toLp` identifies its action on a supported input function with `LocalSobolev.restrictedLp T (LocalSobolev.mollify ρ f)`. This is the same mollification and target class used in the proved quantitative derivative-energy approximation estimate, so the compactness and approximation arguments have a checked connection.

## Boundary

These modules prove genuine compactness of the fixed smoothing operators. The separate `LocalSobolevCompactRellich` endpoint combines them with uniform mollifier approximation and the finite-net argument to prove total boundedness for `C¹` Euclidean families with fixed compact source and bounded value and derivative energy. Transfer to the full closed modular-gradient domain remains a further application; no completed modular compactness claim is made here.

## Validation

`lake build ConjectureD.Analytic.CompactKernelIntegralMollifierOperator` builds the entire kernel-compactness chain. Targeted endpoint axiom audits use only `propext`, `Classical.choice`, and `Quot.sound`; the root verifier provides the integrated source and declaration audit.
