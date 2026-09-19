# Positive density realization

[PositiveDensity.lean](../ConjectureD/Quadrature/PositiveDensity.lean) proves that every interior point of the actual finite moment body on a nondegenerate interval is represented by a strictly positive continuous probability density. The theorem `exists_positiveDensity_with_all_moments` includes the mass coordinate explicitly: its density has moments `Fin.cons 1 z` through degree `k` whenever `z` belongs to the interior of `momentBody k a b`. Neither a representing measure nor a positive density is a hypothesis.

The proof uses the set of vectors represented by positive continuous unit densities. This set is nonempty by the uniform density and convex by mixing densities. It is open because [DensityCorrection.lean](../ConjectureD/Quadrature/DensityCorrection.lean) supplies an actual polynomial correction realizing every sufficiently small moment perturbation while preserving positivity. The mass coordinate is fixed to one in this argument.

[AtomApproximation.lean](../ConjectureD/Quadrature/AtomApproximation.lean) uses normalized compactly supported smooth bumps to approximate the moments of every interior interval point. The bump is globally continuous, nonnegative, has interval mass one, and approximates the first `k` moment coordinates by an arbitrarily small amount. Mixing each such density with the uniform density puts its moment vector in the closure of the strictly positive range. Continuity extends this closure statement to the interval endpoints. Convexity places the full classical moment body inside that closure, and the convex interior-of-closure theorem then places its interior in the positive range.

The result provides the pointwise existence step needed for a continuous density family and prescribed-count quantile quadrature. It does not itself prove that the final unit-node quadrature or the modular counterexample exists.

Verification command: `lake build ConjectureD.Quadrature.PositiveDensity`. Both modules use the pinned mathlib smooth-bump and convex-topology results and introduce no mathematical axiom or additional trusted evaluation mechanism.
