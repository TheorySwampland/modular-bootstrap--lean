# Scalar Green integral solution

[CuspGreenSolution.lean](../ConjectureD/Analytic/CuspGreenSolution.lean) constructs the actual scalar half-line solution for a continuous compactly supported complex source. It advances the scalar Dirichlet step in [the spectral route](spectral-route.md), using the existing [finite-integral cusp Green kernel](cusp-green.md).

The source convention remains X, commit `09655955244e982cae6344d1ccfdc423b6e14277`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`, `app:spectral-resolution` near `eq:cusp-gluing`: `κ=s-1/2`, so the scalar differential expression is `-∂ₜ²+κ²`. The source was inspected in the preceding kernel development; the unit entry was read again on resumption.

## Actual integral

[CuspGreenSolutionBasic.lean](../ConjectureD/Analytic/CuspGreenSolutionBasic.lean) defines

```lean
cuspGreenSolution (t₀ : ℝ) (κ : ℂ) (f : ℝ → ℂ) (t : ℝ) : ℂ :=
  ∫ u : ℝ in Set.Ioi t₀, cuspGreen t₀ t u κ * f u
```

For `Continuous f` and `HasCompactSupport f`, the actual kernel product is integrable on the entire real line, and hence on the half-line, at every position and every complex `κ`. Kernel continuity includes the diagonal. The proof uses continuous compact-support integrability, rather than the default value of a totalized integral.

The half-line integral equals its integral over `t₀..T` whenever the source vanishes above `T≥t₀`. A support cutoff above any specified position is constructed from compactness; its existence is not an extra endpoint assumption.

## Differential proof

[CuspGreenSolutionFormula.lean](../ConjectureD/Analytic/CuspGreenSolutionFormula.lean) differentiates the actual finite variation-of-parameters integrals

```text
[exp(-κt) ∫[t₀,t] exp(κu)f(u)du
 + exp(κt) ∫[t,T] exp(-κu)f(u)du
 - exp(-κ(t-2t₀)) ∫[t₀,T] exp(-κu)f(u)du] / (2κ).
```

The first differentiation cancels the two endpoint terms. The second differentiation produces exactly `κ²u-f`. All ordinary interval integrals exist by continuity, and the derivative certificates use the pinned fundamental theorem of calculus.

[CuspGreenSolutionRepresentation.lean](../ConjectureD/Analytic/CuspGreenSolutionRepresentation.lean) then proves that this formula equals the actual Green-kernel integral. It cuts off above the actual source support, splits the integral at the observation point, uses the two branches of the actual kernel quotient, and recombines the reflected integral. The final differential equation is transferred through equality in a neighborhood of every interior point. An unrelated finite formula is not substituted for the kernel integral.

For `κ≠0`, `hasDerivAt_deriv_cuspGreenSolution` proves

```lean
{f : ℝ → ℂ} (hf : Continuous f) (hfc : HasCompactSupport f)
(t₀ : ℝ) {κ : ℂ} (hκ : κ ≠ 0) {t : ℝ} (ht : t₀ < t) :
HasDerivAt (deriv (cuspGreenSolution t₀ κ f))
  (κ ^ 2 * cuspGreenSolution t₀ κ f t - f t) t
```

The first derivative also exists at every interior point. Consequently `cuspGreenSolution_forcedODE` states the actual equation

```text
-deriv (deriv (cuspGreenSolution t₀ κ f)) t
  + κ²*cuspGreenSolution t₀ κ f t = f t.
```

## Boundary and decay

The boundary value is zero by the actual kernel's Dirichlet identity. `cuspGreenSolution_continuousWithinAt_boundary` and `cuspGreenSolution_tendsto_boundary` prove that it is also the actual trace from the physical half-line; the boundary condition is not merely an isolated assigned value.

[CuspGreenSolutionDecay.lean](../ConjectureD/Analytic/CuspGreenSolutionDecay.lean) proves that, above an actual support cutoff, the solution is precisely `exp(-κt)` times a fixed ordinary source integral. The complex exponential norm is `exp(-Re(κ)t)`, so `cuspGreenSolution_tendsto_zero` proves outgoing decay when `0<κ.re`.

## Endpoint

`cuspGreenSolution_solves` assumes only:

* A function `f : ℝ → ℂ`, with `Continuous f` and `HasCompactSupport f`.
* An arbitrary real boundary `t₀`.
* A complex parameter with `0<κ.re`.

It concludes ordinary kernel-product integrability at every position, zero boundary value and right-hand boundary limit, interior first differentiability and the actual second-derivative certificate, the forced differential equation, and decay to zero at positive infinity. No assumed differential equation, inverse identity, solution record, or chosen cutoff remains among these premises.

The standalone forced equation requires only `κ≠0`, while the decay theorem uses its positive real part. Integrability and boundary value are proved also at `κ=0`; the forced equation at that threshold has not been added in this module.

## Scope

This is a scalar classical solution for global continuous compactly supported sources, covering smooth compact sources as a special case. It does not yet prove an unbounded-operator domain statement, bounded inverse on a weighted Hilbert space, uniqueness, norm estimates, a meromorphic operator family, the closed-core solution, boundary gluing, or modular spectral resolution. Exponentially decaying noncompact sources are also outside the present source class.

## Verification

From the research-unit root:

```sh
lake --packages .lake/package-overrides.json build ConjectureD.Analytic.CuspGreenSolution
```

The new source closure is `CuspGreenSolutionBasic`, `CuspGreenSolutionFormula`, `CuspGreenSolutionRepresentation`, `CuspGreenSolutionDecay`, and `CuspGreenSolution`. Local builds use the pinned Lean and shared source override. The complete delivery audit must import this closure before its source and dependency reports cover these results.

The final target build exited `0` without warnings. A local declaration audit of ordinary convergence, the actual integral/formula identity, second derivative, boundary trace, outgoing decay, and the collected endpoint exited `0`. Each inspected axiom closure contains only `propext`, `Classical.choice`, and `Quot.sound`. The complete endpoint type and actual half-line integral definition were printed from the built environment.
