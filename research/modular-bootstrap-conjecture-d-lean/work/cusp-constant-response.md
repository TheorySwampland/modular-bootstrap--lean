# Actual constant-source cusp response

This batch supplies the noncompact scalar response used in `work/cusp-schur-route.md`, with spectral convention `z = 1/4 - κ²` and physical height `y = exp t`. It uses actual functions, ordinary derivatives, and ordinary convergent integrals.

## Definition

`CuspConstantResponseBasic.lean` defines

\[
v_\kappa(t)=-\frac{\operatorname{dslope}_{1/2}(z\mapsto e^{-zt})(\kappa)}{\kappa+1/2}.
\]

For κ ≠ ±1/2 this equals `(exp(-κt)-exp(-t/2))/(1/4-κ²)`. At κ = 1/2 it is exactly `t exp(-t/2)`. The definition is totalized at κ = -1/2, but no differential response or continuation claim is made there. All such claims explicitly exclude that parameter.

`CuspConstantResponsePhysical.lean` defines the actual square-root lift `uκ = cuspLift vκ`; for y > 0 its quotient is `(y^(1/2-κ)-1)/(1/4-κ²)` and its removable value is `log y`.

## Equation

For every κ ≠ -1/2, Basic proves ordinary first and second derivatives at every real t, zero boundary value, and

\[
-v_\kappa^{\prime\prime}+\kappa^2v_\kappa=e^{-t/2},\qquad
v_\kappa^{\prime}+\tfrac12v_\kappa=\frac{e^{-\kappa t}}{\kappa+1/2}.
\]

Physical proves `uκ(1)=0`, `uκ′(y)=y^(-1/2-κ)/(κ+1/2)`, `uκ″(y)=-y^(-3/2-κ)`, and the correctly signed equation `-y²uκ″-(1/4-κ²)uκ=1` for y > 0. The removable physical parameter is included in each derivative and equation theorem.

## Ordinary pairing

`CuspConstantResponsePairing.lean` proves integrability independently of the evaluation and establishes

\[
\int_0^\infty e^{-t/2}v_\kappa(t)\,dt=\frac1{(\kappa+1/2)^2},\qquad \operatorname{Re}\kappa>-1/2.
\]

The generic case uses convergent exponential integrals; the removable case uses the ordinary Gamma integral for `t exp(-t)`. The new `CuspConstantResponseMass.lean` transfers this actual convergent integral through `y = exp t`, proving both ordinary physical density integrability and

\[
\int_1^\infty u_\kappa(y)\,\frac{dy}{y^2}=\int u_\kappa\,d(\mathrm{cuspMeasure}(1))=\frac1{(\kappa+1/2)^2}.
\]

Both evaluations carry the same Re κ > -1/2 convergence premise and include the removable case. The rational expression outside this half-plane is not represented as a convergent integral. Mass also identifies the physical squared-mass density integral with its actual `cuspMeasure 1` integral, with finite squared mass separately proved on Re κ > 0.

## Scalar mass and energy

For Re κ > 0, Pairing proves actual `MemLp` with exponent two for `vκ`, `deriv vκ`, and `deriv (deriv vκ)` on Lebesgue measure restricted to `(0,∞)`. Physical proves `MemLp uκ 2 (cuspMeasure 1)`, where the existing measure is `dy/y²` on `[1,∞)`, and identifies its squared mass with the log-coordinate squared mass.

Physical proves ordinary integrability of the derivative-square density and the exact energy

\[
\int_1^\infty |u_\kappa^{\prime}(y)|^2\,dy=\frac1{2\operatorname{Re}\kappa\,|\kappa+1/2|^2}.
\]

`CuspConstantResponseEnergy.lean` imports the actual exponential energy substitution from `CuspLogCoordinateEnergy` and the noncompact FTC theorem from `CuspLogCoordinateEnergyCore`. Smoothness, both squared-norm integrability hypotheses, boundary zero, and decay at infinity are all discharged for this concrete response. Thus the ordinary scalar form density is integrable and

\[
\int_0^\infty\left(|v_\kappa^{\prime}|^2+\tfrac14|v_\kappa|^2\right)dt=\frac1{2\operatorname{Re}\kappa\,|\kappa+1/2|^2}.
\]

At κ = 1/2, both log and weighted physical squared mass equal 2, and the physical derivative energy equals 1. No scalar form-valued continuation is claimed for Re κ ≤ 0.

## Continuation

`CuspConstantResponseAnalytic.lean` proves pointwise holomorphy in κ away from -1/2, actual full-neighborhood limits of the continued response at 1/2, and punctured limits of both literal quotients. In physical coordinates the limit is `log y`. It also proves ordinary real C∞ smoothness of the log profile and actual outgoing decay as t tends to infinity when Re κ > 0. This is pointwise analyticity; it is not an operator- or form-norm holomorphy claim.

## Actual scalar form vector

`CuspConstantResponseForm.lean` now instantiates the actual `cuspProfileForm` construction for every Re κ > 0. Positive-height smoothness, boundary zero, weighted mass integrability, and ordinary derivative-square integrability are proved for the literal physical profile. The canonical smooth compact cusp approximants converge in the actual completed gradient-graph norm. Closedness then proves membership in `cuspScalarForm`, yielding the concrete vector `cuspConstantScalarForm hκ` rather than an assumed form-domain record.

The form embedding is almost everywhere the physical response above height one and zero below; its actual horizontal gradient component is zero and its actual vertical component is `y uκ′(y)` above one. The actual cusp trace vanishes. Its intrinsic form norm is the finite log-coordinate squared mass plus the evaluated physical energy. At κ = 1/2 the genuine scalar form vector has squared norm 3 and is nonzero.

`CuspConstantResponseFormPairing.lean` computes the actual modular Hilbert pairing

\[
\langle\mathrm{modularConstant},\mathrm{formEmbedding}(\mathrm{cuspConstantForm}(\kappa))\rangle=\frac1{(\kappa+1/2)^2},\qquad\operatorname{Re}\kappa>0.
\]

This uses the proved representative, its actual modular L²-to-L¹ integrability, and the literal width-one high-cusp product measure. The value is one at κ = 1/2. A corresponding theorem is stated directly for the constructed `cuspScalarForm` subtype. No form membership is claimed for Re κ ≤ 0.

## Verification

The eight new leaves build warning-free through `lake build ConjectureD.Analytic.CuspConstantResponseFormPairing`. A separate Lean type and axiom audit checked all 69 public theorem declarations and all four definitions; each depends only on `propext`, `Classical.choice`, and `Quot.sound`. A source scan found no `sorry`, `admit`, added axiom, `native_decide`, or `native_eval`. Independent read-only reviews checked the log equation and pairing, the physical parameter convention, measure, derivatives, convergence and removable case, and the actual form construction, approximation-based membership, norm and trace.

Only new `CuspConstantResponse*.lean` files and this note were changed by this worker. Root imports, scripts, state, existing sources, and commits remain parent-owned.

## Remaining scope

This proves the actual scalar noncompact response calculation, physical ordinary pairing, and positive-half-plane scalar form-space membership with exact norm and modular constant pairing. It does not prove the full variational response equation, response uniqueness, modular gluing, or a continued constrained resolvent. Testing against arbitrary full form-domain vectors would require the boundary derivative term at height one; the zero-trace scalar subspace is the relevant domain for the intended cusp response equation. The source theorem and `kernel_complete` remain open.
