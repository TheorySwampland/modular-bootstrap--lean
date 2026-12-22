# Actual constrained cusp gap

The endpoint `cuspMeanZero_mass_le_five_halves_energy` proves

\[
\|i_Vv\|^2\leq \tfrac52\|D_Vv\|^2
\]

for every vector of the actual completed zero-average cusp form space. There is no remaining gap, representative, or smoothness hypothesis.

## Geometry

For a projected smooth-core vector, the representative below height one is the literal residual `F(x+iy) − average(F,1)`. The low fundamental region has exact fibers

\[
-\tfrac12<x<\tfrac12,\qquad \sqrt{1-x^2}<y\leq1.
\]

`CuspLowGeometry` identifies these fibers with the open modular fundamental domain. `CuspLowInterval` proves the weighted interval estimate

\[
\int_a^1 |g(y)|^2\,\frac{dy}{y^2}
\leq\tfrac23|g(1)|^2+\tfrac16\int_a^1|g'(y)|^2\,dy,
\qquad \tfrac34\leq a\leq1.
\]

The derivative integral stays on the actual fiber. `CuspLowIntegral` proves genuine restricted integrability before its variable-fiber Fubini identity; the surrounding compact rectangle is used only to establish convergence. `CuspLowBound` then integrates the interval inequality over the horizontal coordinate. The empty center fiber and all measure-zero endpoints are handled by the proved integral identities.

## Actual form estimate

The [projected boundary estimate](cusp-projected-boundary.md) bounds the height-one trace mass by twice the actual projected gradient energy. The [measure bridge](cusp-low-measure.md) identifies actual modular mass with the low weighted residual integral plus the actual high-cusp restriction mass, and bounds ordinary low vertical energy by the projected gradient energy. Thus low mass is at most `3E/2`; the previously proved high-cusp bound at height one is at most `E`.

`CuspMeanZeroGap` passes the resulting `M ≤ 5E/2` inequality through the actual projected smooth-core approximation. Both embedding and gradient norms are continuous in the inherited form norm, so the inequality holds on the completed constrained space without assigning pointwise derivatives to arbitrary form vectors.

## Consequence

The actual shifted constrained resolvent has norm at most `5/7`. At spectral parameter `1/4`, the pencil perturbation norm is at most `25/28 < 1`, so the pencil is a unit. The shifted energy obeys

\[
E-\tfrac14M\geq\tfrac{3}{28}(E+M).
\]

The actual quarter response is positive, including its ordinary modular constant pairing. [The Schur construction](cusp-schur.md) uses these unconditional facts to prove scalar threshold analyticity and nonvanishing. This constrained estimate alone does not assert a full modular spectral gap or a global form-valued continuation at threshold.

## Verification

The geometric and integrated estimates, measure bridge, completed-space argument, constants, and quarter consequences passed independent semantic reviews. All component builds passed without warnings. The integrated root imports every module and the full acceptance audit supplies the complete declaration and transitive-axiom evidence in [the report](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/f3fde0eb700240e1970b86966a3f7aaf80c3e0f2/research/modular-bootstrap-conjecture-d-lean/work/verification/report.json). The actual counterexample family remains unconstructed.
