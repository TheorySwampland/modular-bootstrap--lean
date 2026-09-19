# Spatial derivative of the scalar threshold function

Let \(F(x,y)=\partial_s E(x+iy,\tfrac12)\), where \(E\) is the actual canonical scalar Eisenstein continuation. The ordinary first derivatives in both real coordinates are now proved by differentiating its already established Fourier reconstruction.

Writing

\[
a_j(y)=4\sqrt y\,d(|j|)K_0(2\pi y|j|),\qquad j\ne0,
\]

and setting the removed zero-mode coefficient to zero, the checked formulas are

\[
\partial_xF(x,y)=\sum_{j\in\mathbb Z}2\pi i j\,a_j(y)e^{2\pi i jx},
\]

\[
\partial_yF(x,y)
=\frac{\log y+2+\phi'(\tfrac12)/2}{\sqrt y}
+\sum_{j\in\mathbb Z}a'_j(y)e^{2\pi i jx}.
\]

The actual coefficient derivative is

\[
a'_j(y)=4d(|j|)
\left(\frac{K_0(T)}{2\sqrt y}
+2\pi |j|\sqrt y\,K'_0(T)\right),
\qquad T=2\pi y|j|.
\]

Both nonconstant derivative series converge uniformly on every whole region \(y\ge Y>0\). Their limits are the ordinary derivatives of the actual threshold function; no derivative is defined by a chosen series.

## Cusp estimate

For every \(x\in\mathbb R\) and \(y\ge1\),

\[
|\partial_xF(x,y)|\le192\pi e^{-2\pi y},
\]

\[
\left|\partial_yF(x,y)
-\frac{\log y+2+\phi'(\tfrac12)/2}{\sqrt y}\right|
\le C_v e^{-2\pi y},
\]

where the explicit fixed constant is

\[
C_v=24\left(2+8\pi\sqrt\pi\left(1+\frac1\pi\right)\right).
\]

## Ordinary Bessel derivative

`BesselDerivativeBound.lean` proves genuine integrability of the first-moment density

\[
v\longmapsto\frac{v e^{-tv}}{\sqrt{v^2-1}}
\]

over \((1,\infty)\), for every \(t>0\). Translation \(v=1+w\) retains the exact factor \(e^{-t}\). The extra factor \(1+w\) is absorbed by half of the remaining decay, giving

\[
|K'_0(t)|\le
\sqrt\pi\left(1+\frac2t\right)\frac{e^{-t}}{\sqrt t}.
\]

`BesselDerivative.lean` applies the pinned dominated parameter-differentiation theorem to the actual integral defining \(K_0\). A first-moment bound at \(t/2\) supplies an integrable bound on a full neighborhood of every positive \(t\). It proves

\[
K'_0(t)=-\int_1^\infty\frac{v e^{-tv}}{\sqrt{v^2-1}}\,dv
\]

and continuity of that derivative on \((0,\infty)\). The argument is not a formal derivative of a totalized divergent integral.

## Summability and identification

`EisensteinThresholdDerivativeGeometric.lean` proves the exact quadratic integer geometric sum and an upper bound \(24e^{-A}\) for \(A\ge1\).

`EisensteinThresholdDerivativeBound.lean` proves the horizontal derivative majorant

\[
|2\pi j\,a_j(y)|
\le8\pi |j|^2e^{-2\pi y|j|}.
\]

`EisensteinThresholdDerivativeCoefficient.lean` differentiates the actual coefficient function and the actual logarithmic constant term. `EisensteinThresholdDerivativeVerticalRealBound.lean` and `EisensteinThresholdDerivativeVerticalBound.lean` prove, uniformly for \(y\ge Y>0\),

\[
|a'_j(y)|\le
\left(\frac2Y+8\pi\sqrt\pi\left(1+\frac1{\pi Y}\right)\right)
|j|^2e^{-2\pi Y|j|}.
\]

The horizontal series is differentiated using the pinned `hasDerivAt_tsum`. Height differentiation uses `hasDerivAt_tsum_of_isPreconnected` on the genuine open neighborhood \(t>y/2\). The previously proved Fourier reconstruction supplies summability at the base point and identifies the sum with the actual function. The new summable derivative bounds discharge the remaining hypotheses. Uniform convergence of the derivative series then follows from the same actual majorants.

## Endpoint

The principal declarations are:

* `besselK0_hasDerivAt`, `besselK0FirstMomentIntegrand_integrable`, and `norm_deriv_besselK0_le`: actual ordinary Bessel differentiation and domination.
* `hasDerivAt_eisensteinThreshold_x`: the ordinary horizontal derivative of the actual scalar threshold function.
* `hasDerivAt_eisensteinThreshold_y`: the ordinary height derivative, including its exact constant part.
* `tendstoUniformlyOn_eisensteinThresholdDx` and `tendstoUniformlyOn_eisensteinThresholdDy`: uniform convergence to the actual derivative or derivative remainder throughout every positive-height region.
* `norm_eisensteinThresholdDx_le` and `norm_eisensteinThresholdDyRemainder_le`: the explicit cusp estimates.

`eisensteinThresholdDx` and `eisensteinThresholdDy` are ordinary `deriv` expressions. To express the vertical derivative as a real-variable derivative, `eisensteinThresholdCoordinates` uses the actual function at positive height and a zero extension elsewhere. `eisensteinThresholdCoordinates_of_pos` identifies it with the canonical function, and all vertical derivative theorems concern strictly positive heights. No assertion at the artificial extension boundary is made.

## Scope

This proves the first ordinary \(x\)- and \(y\)-partial derivatives of the scalar \(J=0\) threshold function and uniform exponential bounds on their nonconstant parts. It does not yet package full joint spatial smoothness, establish higher spatial derivatives or the scalar differential equation, prove trace or Green identities, or continue nonzero input-spin seeds. The modular spectral construction and the complete counterexample remain separate obligations.

## Verification

All ten new proof modules compile through `lake build ConjectureD.Analytic.EisensteinThresholdDerivative`, without warnings. Complete principal types, semantic definitions, and ten main transitive axiom closures were inspected; only `propext`, `Classical.choice`, and `Quot.sound` occur. There is no `sorry`, extra mathematical axiom, trusted native evaluation, or assumed derivative expansion.

Intermittent shell file-descriptor errors were bypassed with Node's process API invoking the same absolute Elan Lake executable and the existing unit configuration. No system setting or dependency was changed. This task changed only the ten new proof modules and this note; it did not edit root imports, project state, verification scripts, or commits.
