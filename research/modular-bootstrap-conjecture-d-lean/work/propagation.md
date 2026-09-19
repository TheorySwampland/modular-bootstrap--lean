# Propagation

## Result

The quantitative fixed-disk lemma in F6 of [foundation.md](../input/foundation.md) is now proved with its exact default radius, observation interval, exponent, and constant:

\[
|F(x)|\le100\sqrt{A\delta}\quad(0\le x\le1),\qquad
\delta=\left(\int_{\sqrt2}^{\sqrt3}|F(t)|^2\,dt\right)^{1/2}.
\]

The declaration is `ConjectureD.Analytic.norm_le_sqrt_l2_of_fixed_disk` in [Propagation.lean](../ConjectureD/Analytic/Propagation.lean). Its inputs are `A ≥ 0`, `DiffContOnCl ℂ F (Metric.ball 0 16384)`, the actual bound `‖F z‖ ≤ A` on the closed disk, and `x ∈ [0,1]`. `DiffContOnCl` means complex differentiability on the open disk and continuity on its closure, so the source's holomorphy near the closed disk is sufficient. The function is complex valued; no reality condition is imposed on its real restriction. The result is pointwise over the full target interval, including zero.

`fixedDisk_observation_intervalIntegrable` separately proves finiteness of the ordinary squared-norm integral appearing in the conclusion. The totalized integral is not used as a substitute for convergence. The principal theorem has no presumed extrapolation, polynomial approximation, observation norm, propagation, or coercivity hypothesis.

## Proof

* [PolynomialExtrapolation.lean](../ConjectureD/Analytic/PolynomialExtrapolation.lean) uses pinned mathlib Chebyshev extremality at derivative order zero. Affine reflection maps the observation interval to `[-1,1]` and maps every target point to `[1,10]`. The actual Chebyshev recurrence proves `|T_n(t)| ≤ 21^n` for `|t| ≤ 10`. Thus a real polynomial bounded by `M` on `[√2,√3]` is bounded by `21^n M` on `[0,1]`.
* [PolynomialL2.lean](../ConjectureD/Analytic/PolynomialL2.lean) applies the proved Markov bound and peak-integral estimate to the square of a polynomial. On the observation interval this gives `|p(t)| ≤ 16(n+1)‖p‖₂`, with the interval width certified as greater than `1/4`. The factor `(n+1)21^n` is bounded by `64^n`.
* The real and imaginary coefficient polynomials of the actual degree-`n` Taylor polynomial each satisfy those bounds. Their squared integral norms are at most the squared integral norm of the complex Taylor polynomial. Adding the two component bounds gives `‖P_n(x)‖ ≤ 32·64^n‖P_n‖₂`.
* The previously proved Cauchy remainder theorem in [MomentCancellation.lean](../ConjectureD/Analytic/MomentCancellation.lean) bounds the actual Taylor error on `[0,2]` by `A/(64·(64^n)^2)`. Continuity and the elementary integral Cauchy–Schwarz argument give the exact perturbation bound `‖P_n‖₂ ≤ δ + error`, since the observation interval has length at most one. Every interchange and integral expansion carries the required interval-integrability proof.
* Consequently `‖F(x)‖ ≤ 32·64^n δ + A/64^n` for every natural `n`. `propagation_geometric_balance` chooses the scale with `exists_nat_pow_near`. Its proof handles `δ = 0`, `A = 0`, and `δ ≥ A` explicitly, and derives the source constant `100` without logarithmic approximations or numerical certificates.

## Source

The default is F6 in the frozen construction and [foundation.md](../input/foundation.md). Source X's alternative propagation proof, label `lem:propagation`, was read from the manifest's local reference checkout at commit `09655955244e982cae6344d1ccfdc423b6e14277`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`. Its radius `1000`, constant `14`, and exponent `1/3` were not adopted. The formal proof retains the default disk `16384`, constant `100`, and square-root exponent throughout.

Before implementation, the actual pinned Chebyshev extremality, recurrence, and polynomial derivative declarations were inspected. No existing complete matching propagation theorem was found. The proof reuses `Polynomial.Chebyshev.eval_iterate_derivative_le_of_forall_abs_le_one`, `T_add_two`, the project's actual Markov and Cauchy estimates, interval integral monotonicity, and `exists_nat_pow_near`.

## Verification

From the unit root, `lake build ConjectureD.Analytic.Propagation` passes (3596 jobs), including both new polynomial support modules. Each of the three files also passes `lake env lean`. A generated `#print axioms` audit covers all 28 declarations across these files and reports only `propext`, `Classical.choice`, and `Quot.sound`. The principal theorem's complete type was inspected from the built environment. No axiom, `sorry`, trusted evaluation, or external computational input was introduced.

## Remaining obligation

This completes the quantitative propagation lemma itself. F6 still requires constructing the actual holomorphic response, proving the uniform full-kernel bounds and observation estimates, and applying propagation to derive low-band coercivity and its inverse. The continued zero-order term and the preceding positivity obligations remain substantive inputs to that application.
