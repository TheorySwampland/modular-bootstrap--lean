# Cusp coordinate

## Result

[CuspCoordinate.lean](../ConjectureD/Analytic/CuspCoordinate.lean) defines the actual substitution `cuspLift u y := Real.sqrt y • u (Real.log y)` and the vertical hyperbolic measure `cuspMeasure Y := (volume.restrict (Ici Y)).withDensity (fun y => ENNReal.ofReal ((y²)⁻¹))`. For every `Y > 0`, it proves

\[
\int_Y^\infty \frac{\|\sqrt y\,u(\log y)\|^2}{y^2}\,dy
=\int_{\log Y}^\infty \|u(t)\|^2\,dt.
\]

The primary identity is an equality of extended nonnegative integrals, valid even before finiteness is known. A separate equivalence transports genuine integrability, including measurability of the squared-norm functions. `memLp_two_cuspLift_iff` additionally proves equivalence of actual `MemLp 2` for measurable channels in a second-countable real normed space, covering both real and complex scalar functions. It includes vector-valued measurability and does not identify that condition with measurability of the norm alone.

For integrable squared norm, `integral_cuspMeasure_cuspLift_norm_sq` gives the corresponding finite ordinary integral equality. The explicit inverse on ordinary functions is `cuspPullback f t := (Real.sqrt (Real.exp t))⁻¹ • f (Real.exp t)`. Both inverse identities are proved, with the lift-to-pullback direction restricted to positive heights.

[CuspCoordinateDeriv.lean](../ConjectureD/Analytic/CuspCoordinateDeriv.lean) proves the concrete differential expression

\[
-y^2\frac{d^2}{dy^2}\bigl[\sqrt y\,u(\log y)\bigr]
=\sqrt y\left[-u''(\log y)+\frac14u(\log y)\right]
\quad(y>0).
\]

Its endpoint `cuspLift_laplacian` assumes `ContDiff ℝ 2 u` in a real normed space and `y > 0`. It introduces no operator domain, resolvent, spectral decomposition, or boundary-condition assumption. Complex-valued channels are covered through their real normed-space structure.

## Proof

The pinned substitution APIs were inspected before implementation. `MeasureTheory.lintegral_image_eq_lintegral_abs_deriv_mul` applies to the actual exponential map on `[log Y,∞)`. Its derivative is `exp t`, its image is `[Y,∞)`, and its Jacobian cancels the inverse-height factor. The square-root amplitude contributes exactly one factor of `y`, leaving `dy/y` from the hyperbolic weight. `integrableOn_image_iff_integrableOn_abs_deriv_smul` proves the matching integrability equivalence rather than inferring convergence from equality of totalized integrals.

The measure form uses the actual `withDensity` integral identities, with a measurable everywhere-finite density. The ordinary norm identity carries integrability explicitly. The `MemLp 2` result uses mathlib's `memLp_two_iff_integrable_sq_norm` after proving measurability of the lift.

The differential calculation uses the actual derivatives of `sqrt` and `log`, the chain rule, and the scalar product rule twice. The first-order terms cancel, leaving the potential `1/4` with the stated sign. All algebraic cancellation occurs at positive heights, where the square root and the height are nonzero.

## Scope

This supplies the scalar-coordinate step in item 3 of [spectral-route.md](spectral-route.md). The measure is the vertical scalar channel; identifying that channel inside the modular Hilbert space, descending the map to an explicit unitary equivalence of completed `L²` spaces, imposing the Dirichlet boundary, constructing its Green kernel, and proving the gluing formula remain separate obligations. The pointwise differential identity alone is not a self-adjoint operator realization.

## Verification

`lake build ConjectureD.Analytic.CuspCoordinateDeriv` succeeds against pinned mathlib, including the imported coordinate module. A separate Lean audit checked all 20 declarations across the two modules; every reported axiom set is contained in `{propext, Classical.choice, Quot.sound}`. The final extended-integral identity, `MemLp 2` equivalence, and second-order differential identity were also checked with all implicit type parameters displayed. Neither file contains `sorry`, an added axiom, or native evaluation.
