# Mollifier kernel family

`Analytic/CompactKernelIntegralMollifier.lean` constructs the actual normalized bump kernel as a continuous map into the space of bounded continuous functions with its supremum norm.

For a bounded continuous profile `φ : ℂ →ᵇ ℂ`, `reflectedTranslateKernel φ x` is the function `y ↦ φ (x - y)`. The theorem `uniformContinuous_reflectedTranslateKernel` derives uniform continuity of this family from uniform continuity of the profile. The proof uses the equality of the distances between translated arguments and the uniform supremum bound, with no compact-source assumption.

For an actual `ρ : ContDiffBump (0 : ℂ)`, `normedMollifierBCF ρ` is the complex-valued function `z ↦ ↑(ρ.normed volume z)`. Its compact support and uniform continuity are proved from the pinned normalized-bump library; neither is an input assumption.

`normedMollifierKernelFamily ρ T : C(T, ℂ →ᵇ ℂ)` is defined for every target subset `T : Set ℂ`. Its application theorem identifies the kernel exactly as `↑(ρ.normed volume ((x : ℂ) - y))`. Compactness of `T` is needed only by the subsequent compact integral-operator construction, not by the kernel family itself.

The module builds independently of the compact integral-operator module. Its construction and uniform-continuity endpoint use only the standard logical axioms.
