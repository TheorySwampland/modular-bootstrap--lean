# Polynomial bound

## Result

The concrete polynomial inequalities in C3 of [construction.md](../input/construction.md) are now proved with the source's exact constants. The signed-density application is connected to the completed prescribed-count theorem in [UnitNodes.lean](../ConjectureD/Quadrature/UnitNodes.lean).

`exists_unit_nodes_of_signed_density_lower_bound` in [PolynomialBound.lean](../ConjectureD/Quadrature/PolynomialBound.lean) has only the following mathematical inputs: `0 ≤ a < b`, `A ≥ 0`, an ordinary interval-integrable real density `f`, the pointwise lower bound `A*x^2-B ≤ f x` on `[a,b]`, positive integer mass `∫f = N`, and the numerical inequality

\[
\frac12<\left(\frac{A(b-a)^2}{8192(k+1)^6}-B\right)\frac{b-a}{64(k+1)^6}.
\]

Its conclusion supplies `node : Fin N → ℝ`, every node in `[a,b]`, with `∑ j, p.eval (node j) = ∫ x in a..b, p.eval x * f x` for every real polynomial of natural degree at most `k`. Repeated nodes are allowed. No nonnegativity of the signed density, polynomial estimate, representing measure, continuous density family, or quadrature existence is assumed. The theorem actually permits arbitrary real `B`; the source's additional condition `B ≥ 0` is compatible with this stronger statement.

## Declaration

* [MarkovBound.lean](../ConjectureD/Quadrature/MarkovBound.lean) proves `polynomial_derivative_abs_le_interval`: from `natDegree p ≤ k` and `|p| ≤ M` on `[a,b]`, it derives `|p'(x)| ≤ 4*k^2*M/(b-a)` at every interval point. Its corollary `polynomial_derivative_abs_le_degree_succ_cube` weakens this to the exact C3 expression `4*(k+1)^3*M/(b-a)`.
* `polynomial_eval_le_integral` proves `p(x) ≤ 16*(k+1)^3/(b-a) * ∫p` for nonnegative polynomials. At an attained maximum, the derivative bound retains at least half the height for a one-sided interval of length `(b-a)/(8*(k+1)^3)`. Integrating there proves the bound.
* [PolynomialMass.lean](../ConjectureD/Quadrature/PolynomialMass.lean) supplies the analytic cutoff argument for a continuous nonnegative function with a supremum bound. Its final polynomial instantiation, `polynomial_sq_mul_integral_lower`, assumes no supremum estimate: it applies the preceding proved theorem and derives `(b-a)^2/(8192*(k+1)^6) * ∫p ≤ ∫x^2*p`.
* `polynomial_variation_le_integral` derives `Var_[a,b](p) ≤ 64*(k+1)^6/(b-a) * ∫p`. Variation is the existing partition-based `eVariationOn` with its proved finiteness. The proof uses the actual derivative bound and the previously checked derivative-integral comparison.
* `signedDensityFunctional` is the actual real linear map `p ↦ ∫p*f`. Its only analytic input is interval integrability of `f`; bounded polynomial evaluation on the compact interval proves every product integral exists. `signedDensityFunctional_lower`, `signedDensityFunctional_strictPositive`, and `signedDensityFunctional_variation_reserve` prove the source's signed-functional bounds. A positive bracket yields strict positivity for every nonzero nonnegative polynomial and the explicit variation reserve.
* `exists_unit_nodes_of_signed_density_lower_bound` passes that proved reserve and integer mass directly to `exists_unit_nodes_of_variation_reserve`. Its entire C3-to-C4 chain is therefore kernel checked.

## Library search

The pinned mathlib Chebyshev sources were inspected before implementing new polynomial estimates. `Polynomial.Chebyshev.eval_iterate_derivative_le_of_forall_abs_le_one` in `Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev.Extremal` bounds derivatives of an arbitrary bounded polynomial at and beyond the endpoint `1`; `derivative_T_eval_one` evaluates the comparison polynomial derivative as `k^2`.

The endpoint theorem suffices for a simple full-interval bound. Affine composition sends either interval endpoint to `1` and preserves the polynomial degree bound. At any requested point of `[a,b]`, one of its adjoining subintervals has at least half the total length; applying the endpoint result on that subinterval gives the constant `4*k^2`. This is a proof adaptation from C3's Chebyshev-coefficient argument, with a stronger intermediate estimate and exactly the source's final constants. No additional approximation theorem or numerical calculation is introduced.

The integral proof reuses `Convex.norm_image_sub_le_of_norm_deriv_le`, interval integral monotonicity, exact constant integrals, and finite polynomial root uniqueness. The cutoff argument removes the leftmost interval of length `(b-a)/(64*(k+1)^3)`, whose mass is at most one quarter of the total, and bounds the remaining weighted mass from below.

## Verification

From the unit root, `lake build ConjectureD.Quadrature.MarkovBound ConjectureD.Quadrature.PolynomialMass ConjectureD.Quadrature.PolynomialBound` passes (3536 jobs). Each file also passes `lake env lean` individually. A generated `#print axioms` audit covers all 15 declarations across the three files and reports only `propext`, `Classical.choice`, and `Quot.sound`. The signed-density unit-node theorem's complete type is inspected from the built environment. No `sorry`, new axiom, trusted evaluation mechanism, or external computational input is used.

## Remaining obligation

C3 and its application to C4 are complete as stated. Applying them to the modular construction still requires proving the actual cell densities' quadratic lower bounds, integer mass, and numerical reserve uniformly over the prescribed initial and tail cells. These analytic and scheduling inputs are not consequences of the polynomial theorem alone.
