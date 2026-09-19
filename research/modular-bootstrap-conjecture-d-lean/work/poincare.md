# Convergent point seed

Later work constructs the full scalar-spin continuation in [theta-continuation.md](theta-continuation.md). The nonzero-spin base continuation, spatial smoothness and Fourier–Laplace output remain missing. The component scope below describes this module’s own declarations.

The module [Poincare.lean](../ConjectureD/Analytic/Poincare.lean) implements the actual point-seed Poincaré series, proves absolute convergence for every real energy and real `s > 1`, and proves full modular-group invariance. The zero-energy subtraction is separately absolutely convergent for real `s > 0`. This is part of F1; it does not prove the canonical continuation at `s = 1/2`.

## Source correspondence

The source is X at commit `09655955244e982cae6344d1ccfdc423b6e14277`, path `notes/conjecture-d-counterexample/conjecture-d-counterexample.tex`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`. The local Git object was read at the recorded commit and its blob identity was checked. The relevant locations are `eq:poincare`, `eq:normal-E`, the primitive lower-row discussion preceding `eq:poincare-cosets`, and `app:poincare-continuation`.

The formal index is `Quotient (QuotientGroup.rightRel cuspInfinity)`, where `cuspInfinity = {g : SL(2, ℤ) | g 1 0 = 0}`. Mathlib's relation is `h * g⁻¹ ∈ cuspInfinity`, so its classes are `cuspInfinity * g`: the left quotient `Γ∞ \ Γ` used in the source. Determinant one makes this subgroup exactly the matrices with diagonal entries both `1` or both `-1`; its action is an integer translation. Consequently it is the inverse image of the translation subgroup in `PSL(2, ℤ)`. Both matrix signs already belong to one quotient class and there is no factor-of-two normalization.

`cuspRel_iff_bottomRow` proves that quotient equality means equality of the lower rows up to simultaneous sign. `cuspBottomRow_coprime` proves primitiveness, and `primitiveRow_has_representative` proves that every primitive integer row occurs. These theorems justify the correspondence to the manuscript's primitive lower-row parametrization. A choice of matrix representative is used only for the domination argument; `pointSeed_coset_eq` proves that each actual summand is independent of that choice.

The exact summand is `y ^ s * exp(-2πEy + 2πiJx)` with `J : ℤ`. `pointSeed_translation` uses the integer spin to descend this function to the cusp quotient. `poincareSeries_direct_term` separates the identity coset and proves that its contribution is precisely the original point seed.

## Convergence argument

The pinned mathlib declarations inspected and used are `EisensteinSeries.summable_one_div_norm_rpow`, `EisensteinSeries.summand_bound`, `EisensteinSeries.r_mul_max_le`, and `EisensteinSeries.r_pos` from `Mathlib.NumberTheory.ModularForms.EisensteinSeries.Summable`. These are ordinary lattice estimates, not a continuation theorem. The library also supplies the actual modular action, its height formula, translation action, and primitive-row surjectivity.

For a nonzero integer row `v`, the uniform height bound is

\[
\frac{y}{|v_0z+v_1|^2}\le\frac{y}{r(z)^2},\qquad r(z)>0.
\]

The selected-row map from the cusp quotient is injective, so the summable full-lattice majorant restricts to the actual quotient. The factor `exp(-2πE yγ)` is bounded by `exp(2π|E| y/r(z)^2)`. Hence the proof covers negative vacuum input energies as well as physical positive energies, without an energy-positivity hypothesis.

The principal certificates are:

* `summable_norm_poincareTerm`: absolute convergence for every `E : ℝ`, `J : ℤ`, `s : ℝ` with `1 < s`, and every point of the upper half-plane.
* `hasSum_poincareTerm`: the `tsum` definition has the certified sum, rather than relying on a default value for divergence.
* `poincareSeries_smul`: invariance under every matrix in `SL(2, ℤ)`, proved by a quotient permutation. As a formal `tsum` identity this theorem permits arbitrary real `s`; analytic convergence of the original series is certified in `s > 1` only.
* `norm_pointSeed_sub_zero_energy_le`: the zero-energy subtraction gains one power of height, with an explicit exponential bound in the absolute energy.
* `summable_norm_poincareTerm_sub_zero` and `hasSum_poincareEnergyDifference`: absolute convergence of the energy correction in `s > 0`.
* `poincareEnergyDifference_eq_sub`: equality to the difference of the two original convergent series for `s > 1`.
* `poincareEnergyDifference_smul`: modular invariance of the actual correction series.

## Verification and remaining scope

The commands `lake env lean ConjectureD/Analytic/Poincare.lean` and `lake build ConjectureD.Analytic.Poincare` exited `0`. A separate Lean inspection imported the built module, printed the semantic definitions and complete convergence/modularity types, and inspected the axiom closures of the quotient correspondence, convergence, direct-term, and subtraction results. These closures use only `propext`, `Classical.choice`, and `Quot.sound`. An independent agent also inspected the source conventions and successfully compiled the module.

No parameterized assumption record, new mathematical axiom, `sorry`, or native evaluation is used. The exponent remains real in this module. Complex-parameter holomorphy, compact spatial uniformity, the sharper linear growth estimate for positive real energy, smoothness, the continuation of the zero-energy series, regularity at `1/2`, and the Fourier–Laplace output remain to be proved. In particular the correction's genuine convergence at `s = 1/2` does not supply the missing zero-energy continued seed.
