# Smooth cusp profile approximation

The actual scalar approximation required by the profile-lift route is now
proved in [CuspProfileApproximation.lean](../ConjectureD/Analytic/CuspProfileApproximation.lean).
The construction uses the pinned mathlib smooth transition and ordinary
dominated convergence. It adds no dependency, axiom, or assumed approximation.

## Endpoint

For `b : ℝ → ℂ`, the theorem `exists_cuspProfileApproximation` assumes exactly:

- `ContDiffOn ℝ ∞ b (Ioi 0)`;
- `b 1 = 0`;
- ordinary integrability of `‖b y‖² / y²` on `Ioi 1`;
- ordinary integrability of `‖deriv b y‖²` on `Ioi 1`.

It constructs `bₙ : ℕ → ℝ → ℂ` such that each term is globally smooth,
has compact topological support contained in `Ioi 1`, and satisfies

\[
\int_1^\infty |b_n(y)-b(y)|^2y^{-2}\,dy\longrightarrow0,
\qquad
\int_1^\infty |b_n'(y)-b'(y)|^2\,dy\longrightarrow0.
\]

Every error integrand is proved ordinarily integrable. The derivative is
Lean's actual real derivative of the complex-valued function, rather than an
assigned derivative field. The sole measure is Lebesgue measure restricted
to `Ioi 1`; the inverse-square weight occurs inside the value integrand.

## Construction

Writing `θ = Real.smoothTransition` and `kₙ = n + 2`, define

\[
\chi_n(y)=\theta(k_n(y-1)-1)\theta(2-y/k_n),
\qquad b_n(y)=\chi_n(y)b(y).
\]

[CuspProfileApproximationCutoff.lean](../ConjectureD/Analytic/CuspProfileApproximationCutoff.lean)
proves `0 ≤ χₙ ≤ 1` and

\[
\operatorname{tsupport}\chi_n\subset
[1+1/k_n,2k_n]\subset(1,\infty).
\]

At each fixed `y > 1`, the cutoff eventually equals one on a neighborhood of
`y`. Consequently both `bₙ y = b y` and `deriv bₙ y = deriv b y` eventually
hold exactly. Both approximating values and derivatives are zero for `y ≤ 1`.
These identities are exposed for the subsequent identification of actual
Hilbert representatives.

The smooth transition has a bounded derivative, yielding one constant `C ≥ 0`
independent of `n` and `y` with

\[
|\chi_n'(y)|\le
\begin{cases}
C/(y-1),&1<y\le2,\\
C/y,&y>2.
\end{cases}
\]

The two transitions have no simultaneous nonzero derivative term: the lower
transition is finished by height two, while the upper transition starts at
height at least two. Flat endpoint derivatives are included in the proof.

## Integral estimate

[CuspProfileApproximationBoundary.lean](../ConjectureD/Analytic/CuspProfileApproximationBoundary.lean)
uses continuity of `deriv b` on `[1,2]`, compact boundedness, and the pinned
derivative mean-value estimate to prove
`‖b y‖ ≤ L * (y - 1)` there for some `L ≥ 0`. This use of local smoothness
is justified by the requested `ContDiffOn` hypothesis on all positive heights.
The result does not claim approximation of an arbitrary nonsmooth Sobolev profile.

[CuspProfileApproximationEstimate.lean](../ConjectureD/Analytic/CuspProfileApproximationEstimate.lean)
proves domination of the value error by the assumed weighted value energy.
The squared derivative error is dominated by the fixed integrable function

\[
2|b'(y)|^2+2(CL)^2\mathbf1_{[1,2]}(y)
  +2C^2|b(y)|^2/y^2.
\]

[CuspProfileApproximationIntegral.lean](../ConjectureD/Analytic/CuspProfileApproximationIntegral.lean)
proves measurability, ordinary integrability, and both limits by the pinned
`tendsto_integral_of_dominated_convergence`. The final leaf instantiates all
cutoff hypotheses with the constructed family. No cutoff property remains
as an assumption of the final convergence or existence endpoint.

## API

All declarations are in `ConjectureD.Analytic`.

- `cuspProfileApproximation b n` is the explicit sequence.
- `_contDiff`, `_hasCompactSupport`, and `_tsupport_subset` give its geometry.
- `_eventually_value_deriv` and `_zero_of_le_one` identify the literal fields.
- `_converges hb hb1 hv hd` gives the pair of integral limits.
- `_convergence hb hb1 hv hd` additionally gives every error's integrability.
- `exists_cuspProfileApproximation` packages the actual constructed sequence.

Actual modular form-domain membership, the scalar lift, and the completed
form decomposition remain separate integration proofs. This module supplies
the scalar approximation required by those proofs; it does not assert them.

## Verification

`lake build ConjectureD.Analytic.CuspProfileApproximation` exited zero without
warnings, compiling the five-module closure. An imported audit checked all
34 public declarations with full explicit types and transitive axiom lists;
only `propext`, `Classical.choice`, and `Quot.sound` occur. Its retained local
artifacts are `/tmp/CuspProfileApproximationAudit.lean` and
`/tmp/CuspProfileApproximationAudit.log`; no printed omission markers remain.

Independent source review of the estimates, dominated convergence, concrete
cutoff, and final endpoint found no semantic gap. Root imports, delivery-wide
clean verification, execution-state changes, and commits are left to root
integration.
