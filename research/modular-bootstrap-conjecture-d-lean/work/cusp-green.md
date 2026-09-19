# Scalar cusp Green kernel

The scalar Dirichlet Green kernel is isolated from the modular gluing problem. The source is X at commit `09655955244e982cae6344d1ccfdc423b6e14277`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`, in `app:spectral-resolution`, immediately before `eq:cusp-gluing` (source lines 4103–4120). The local pinned Git source was inspected.

## Parameter

The source writes `κ=s-1/2` and `λ=1/4-κ²=s(1-s)`. After its proposed scalar-channel unitary change of variable, subtracting `λ` from `-∂ₜ²+1/4` gives `-∂ₜ²+κ²`. The present kernel development uses this same sign convention. It does not prove the unitary change of variable, a modular Laplacian realization, or a gluing theorem.

## Definition

[CuspGreenBasic.lean](../ConjectureD/Analytic/CuspGreenBasic.lean) defines

```lean
cuspGreen (t₀ t u : ℝ) (κ : ℂ) : ℂ :=
  (∫ v : ℝ in |t-u|..(t+u-2*t₀), Complex.exp (-κ * v)) / 2
```

`cuspGreen_intervalIntegrable` proves ordinary interval integrability at every complex parameter. The scalar positions are real, the spectral parameter is complex, and no unresolved convergence hypothesis is part of the definition's interpretation.

For `κ≠0`, `cuspGreen_eq_quotient` proves exact agreement with

```text
[exp(-κ|t-u|)-exp(-κ(t+u-2t₀))]/(2κ).
```

At `κ=0`, `cuspGreen_zero` gives the real embedding of `min(t,u)-t₀`. The formula is defined by the finite integral at the removable point, rather than by the totalized quotient value. `cuspGreen_symm` proves symmetry in `t,u`. The two boundary theorems give zero when either position equals `t₀` and the other is at least `t₀`.

## Analytic continuation

[CuspGreenAnalytic.lean](../ConjectureD/Analytic/CuspGreenAnalytic.lean) identifies the actual finite integral with one half of the divided difference at zero of

```text
κ ↦ exp(-κ|t-u|)-exp(-κ(t+u-2t₀)).
```

This numerator vanishes at zero, and its derivative there is `t+u-2t₀-|t-u|`. The standard complex divided-difference removable-singularity theorem supplies entire dependence on `κ`; it is applied to the actual integral through the proved identity.

`cuspGreen_differentiable` and `cuspGreen_analyticAt` assert this dependence without extra hypotheses on the three real positions. `cuspGreen_tendsto_zero` gives the pointwise limit as the spectral parameter tends to zero for fixed positions. It does not assert an operator-norm limit or a spatially uniform continuation theorem.

## Differential scope

[CuspGreenODE.lean](../ConjectureD/Analytic/CuspGreenODE.lean) proves the scalar, ordinary differential identities for all complex `κ`, including zero. `cuspGreen_hasDerivAt_deriv` is an actual second-derivative certificate away from `t=u`, and `cuspGreen_scalar_equation` gives

```text
-deriv (deriv (fun v => cuspGreen t₀ v u κ)) t + κ²*cuspGreen t₀ t u κ = 0,
```

under the explicit hypothesis `t≠u`. The two source-derivative theorems use `HasDerivWithinAt` on `Iic u` and `Ici u`. Their certified derivative values are the continuous branches

```text
left:  [ exp(-κ(u-t)) + exp(-κ(t+u-2t₀))]/2,
right: [-exp(-κ(t-u)) + exp(-κ(t+u-2t₀))]/2.
```

`cuspGreen_derivative_jump` proves right minus left equals `-1` at `t=u`. At `κ=0`, the same formulas give slopes `1` and `0`. An ordinary derivative at the diagonal is not asserted.

Interpreting this calculation as a Dirichlet resolvent on the physical half-line needs an interior source `u>t₀` and an actual operator-domain and integral-solution theorem. No distributional identity, modular resolvent, compactness, gluing, or positive spectral resolution is inferred from these scalar formulas alone. The proof also does not yet include the outgoing decay estimate or a spatially uniform operator continuation.

## Verification

From the research-unit root:

```sh
lake --packages .lake/package-overrides.json build ConjectureD.Analytic.CuspGreen
```

The additional source closure is `CuspGreenBasic`, `CuspGreenAnalytic`, `CuspGreenODE`, and the `CuspGreen` import interface. The delivery-wide audit must import this closure before claiming coverage.

The target build exited `0` without warnings. A combined declaration audit of the quotient identity, threshold value, entire dependence, threshold limit, scalar equation, both one-sided source derivatives, and derivative jump exited `0`; all inspected axiom closures contain only `propext`, `Classical.choice`, and `Quot.sound`. Complete endpoint types and the actual finite-integral definition were printed from the built environment. No new mathematical axiom or trusted evaluation mechanism was introduced.
