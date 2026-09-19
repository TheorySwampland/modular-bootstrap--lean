# Low-band operator

`Analytic/LowBandOperator.lean` constructs the kernel operator on the actual finite Hilbert sum of the open physical bands. A row is `Lp ℂ 2 ((referenceMeasure j).restrict (Ioo |j| B))`; the finite sum is `PiLp 2`, so its norm squared is the sum of the ordinary row integrals of `|f|²`. The scalar reference measure remains `dE/E`; no finite scalar mass is presumed.

The construction takes a kernel `K i l (e,E)` with explicit almost-everywhere strong measurability and the physical weak bound `|K| ≤ C (|j_i||j_l| + sqrt(e) sqrt(E))`, with `C ≥ 0`. `LowBandForm.lean` already proves integrability of its ordinary product-measure pairing and a quantitative bound. The new source proves invariance under changes of `L²` representatives, sesquilinearity, and boundedness on the finite Hilbert sum. `LowBandOperatorRiesz.lean` then constructs the representing continuous linear map using the pinned library's Hilbert-space duality and adjoint. The operator is constructed from the integrals; an operator or representation identity is not an input.

The principal declaration is `lowBandKernelOperator`. Its representation theorem `inner_lowBandKernelOperator` identifies `inner f (R g)` with the double finite sum of the actual low-band kernel integrals. `norm_lowBandKernelOperator_le` proves the explicit bound

`‖R‖ ≤ ∑ i, ∑ l, C * weakKernelMomentConstant (j i) (j l) * (1 + |B|)^4`.

`LowBandOperatorSymmetry.lean` proves Hermitian symmetry by the actual product-measure swap and complex conjugation of the ordinary integral. `isSelfAdjoint_lowBandKernelOperator` therefore requires only the explicit almost-everywhere kernel identity `conj (K l i (E,e)) = K i l (e,E)` in addition to the measurability and weak-bound hypotheses.

`isPositive_id_add_lowBandKernelOperator` combines the constructed operator with the proved finite-Laplace density and positivity transfer. It concludes that `id + R` is a positive continuous linear operator when the actual finite-Laplace test quadratic forms are nonnegative. The theorem uses the same explicit kernel hypotheses and Hermitian identity. No strict coercivity, inverse, or analytic response is asserted here.

## Boundary

The continued physical kernel has not been constructed by these files. In particular, the measurability, weak bound, Hermitian identity, and finite-Laplace positivity remain explicit hypotheses until they are instantiated from the continuation and spatial positivity proof. This result closes the functional-analytic passage from those concrete kernel properties to the actual bounded positive compression; it does not establish the Conjecture D family or complete F4.

## Validation

`lake build ConjectureD.Analytic.LowBandOperator` builds the three new modules and their imported proof closure. The root verification command remains responsible for the final source-manifest and transitive-axiom audit of the integrated batch.
