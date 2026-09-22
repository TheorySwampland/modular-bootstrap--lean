# Arbitrarily small positive gaps and an actual zero-energy atom

Follow-up: 2026-09-16. This extends the
[direct zero-band recursion](direct-recursion.md) in response to the
question whether its scalar nodes can satisfy e >= epsilon for arbitrarily
small positive epsilon, or e >= 0.

**Answer.** Both are possible, under the same analytic inputs used in the
direct-recursion note. For positive epsilon the original zero-threshold
repair suffices. To insert an atom at zero, use the existing threshold
anchor to prescribe its coefficient separately. Exact moment cancellation
still controls the full exterior correction.

In fact, one can reserve exactly one scalar unit atom at e = epsilon,
put every other recursive atom at e >= 1, and retain the original
positive-energy 6 Theta lattice. For one sufficiently large-a threshold
independent of epsilon, this gives

\[
0\le\epsilon<\frac12:\qquad
\boxed{\ \Delta_1=a+\epsilon,\qquad d_{e=\epsilon,J=0}=1.\ }
\tag{A1}
\]

Here e = Delta - a is the shifted primary energy, a = (c - 1)/12,
and the central charges are c_L = c_R = c. For epsilon = 0 the scalar
threshold coefficient is one. For epsilon > 0 it remains zero.
The unique vacuum, uncensored support, local finiteness, positive integer
multiplicities, thermal convergence, and modular invariance are retained.

This is a new asymptotic analytic deduction from the project's inputs.
It does not certify a numerical value of the common lower cutoff on a,
implement a new spectral query, or establish continuity of a deterministic
selector as epsilon tends to zero. The earlier finite checks in
[checks.json](checks.json) predate this follow-up and do not certify its
new analytic steps.

## 1. The original scalar moment functional is unchanged

Keep the initialization F_MWK + 6 Theta and the independent proof scales
T = 10, U = 2048, B = 4100. The first scalar cell is (0,V], with
V in [U,U+1], degree k = floor(sqrt(a U)), and integer mass M.
Its scalar moment functional is

\[
\mathcal L(p)=\int_0^V p(\sqrt e)\rho^{\rm vac}_{a,0}(e)\frac{de}{e},
\qquad \deg p\le k,\qquad \mathcal L(1)=M.
\tag{A2}
\]

The endpoint V and M are selected by the same rule as before, from the
full original measure. They do not depend on epsilon. The scalar
integrability argument in the direct-recursion note gives
rho(e) = O_a(e) at zero, so (A2) is finite.

For 0 <= epsilon <= 1, reserve one unit node at xi = sqrt(epsilon)
and consider the residual functional

\[
\mathcal L_\epsilon(p)=\mathcal L(p)-p(\sqrt\epsilon).
\tag{A3}
\]

We will represent this residual by M - 1 unit nodes in the fixed interval
J = [1,sqrt(V)] of the square-root coordinate xi. This is a prescribed-node
construction; it is not the unrestricted lexicographic selection on
[sqrt(epsilon),sqrt(V)].

## 2. The reserve is uniform down to epsilon = 0

Let I = [0,sqrt(V)] and H = [sqrt(V)/2,sqrt(V)].
For p nonnegative on J, write S_+ = max_H p.
The same polynomial inequalities as (D10) give

\[
\sup_I|p|\le C6^kS_+,\qquad
\operatorname{Var}_J(p)\le C(k+1)6^kS_+.
\tag{A4}
\]

These bounds control the reserved evaluation even when sqrt(epsilon)
lies outside J, including epsilon = 0. If B_a is the full low-band
variation in (D6), the argument for (D11) now reads

\[
\mathcal L_\epsilon(p)\ge
S_+\left[
\frac{c\,e^{4\sqrt{aV}}}{(k+1)^3}
-C(\mathcal B_a+1)6^k
\right].
\tag{A5}
\]

The only change is the additive 1 accounting for one prescribed unit
atom. The constants are independent of epsilon in [0,1].
The same strict exponential margin

\[
4-\log6-4\pi\sqrt{\frac{11}{2048}}>1
\]

shows that the bracket is positive for all sufficiently large a,
uniformly over V and epsilon. Moreover,

\[
\mathcal L_\epsilon(p)\ge
\beta_a'\operatorname{Var}_J(p),\qquad
\beta_a'\ge
\frac{c\,e^{4\sqrt{2048a}-k\log6}}{(k+1)^4}
>\frac12
\tag{A6}
\]

eventually, with constants independent of epsilon.
Strict positivity for the constant polynomial gives M - 1 > 0.
Thus the project's signed prescribed-count theorem supplies exactly
M - 1 unit nodes in J matching all residual moments through degree k.
Use the lexicographically least such residual vector if a deterministic
existence prescription is wanted.

In energy coordinates the complete scalar replacement is

\[
Q_\epsilon=\delta_{(\epsilon,0)}
+\sum_{\ell=1}^{M-1}\delta_{(e_{\epsilon,\ell},0)},
\qquad 1\le e_{\epsilon,\ell}\le V.
\tag{A7}
\]

It matches every original moment, including total mass:

\[
\int e^{r/2}\,d(Q_\epsilon-\mu)=0,\qquad 0\le r\le k.
\tag{A8}
\]

For r = 0 the origin contributes one, as an evaluation of the constant
polynomial. No part of the continuous measure below epsilon is dropped.

Merely requiring all scalar nodes to lie in [epsilon,V] is also feasible:
(A7) is one such representation for 0 <= epsilon <= 1. Reserving a node
additionally ensures that the desired lower energy is actually attained.

## 3. Positive epsilon uses the unchanged repair

For epsilon > 0, the residual
nu_epsilon = Q_epsilon - mu is a finite signed measure on 0 < e <= B,
without an atom at zero. It therefore lies in the original local measure
space M_B and may be repaired by D_B[nu_epsilon].

The full residual support lies in the same compact square-root interval
I, independently of epsilon. Its moments through degree k vanish and

\[
\|\nu_\epsilon\|_{\rm TV}
=M+\|\mu\|_{\rm TV}\le2\|\mu\|_{\rm TV}.
\tag{A9}
\]

Thus the complete initial exterior estimate is uniform as epsilon
decreases to zero. The inverse and threshold anchor are still at
B = 4100, not at B = epsilon. No inverse estimate or anchor support
degenerates with epsilon, and no 1/epsilon bound is needed.

## 4. An origin atom uses a prescribed-threshold repair

For epsilon = 0, write

\[
\nu_0=\delta_{(0,0)}+\nu_+,\qquad
\nu_+=Q_{\rm high}-\mu.
\tag{A10}
\]

Here nu_+ has no origin atom and belongs to M_B. Its mass is -1, since
Q_high has M - 1 nodes and mu has mass M.

Let t(sigma) be the induced scalar threshold functional called
thres(sigma) in the recursive manuscript. For scalar physical seed
measures with no origin atom, t(sigma) = - sigma(1).
Consequently t(nu_+) = 1.

The original threshold anchor theta_B is absolutely continuous and
satisfies

\[
[\theta_B+(R\theta_B)d\omega]_{0<e\le B}=0,\qquad
t(\theta_B)=1.
\tag{A11}
\]

Set

\[
w=\mathcal I_B[\nu_+],\qquad
\boxed{\quad
\Gamma_B[\nu_0]=
\mathscr C\!\left[w+(1-t(w))\theta_B\right].
\quad}
\tag{A12}
\]

The positive-energy low-band output is exactly nu_+, by the inverse
equation and the first identity in (A11). Its scalar threshold is
t(w) + 1 - t(w) = 1. Hence its complete desired local output is nu_0.
All other output is a continuous exterior above B.

Equivalently, Gamma_B[nu_0] = D_B[nu_+] + C[theta_B].
The combination must be estimated together; separate rough estimates
would obscure the moment cancellation described next.

This formula never applies the inverse to an origin atom. It also does
not try to complete the zero seed by itself: the canonical zero-seed
completion is zero, with its direct and induced origin atoms canceling.

## 5. Allowing the origin does not spoil the exterior error estimate

The full kernel obeys R_{j0}(e,0) = 0. Its cosine bracket vanishes at
zero input, its central term vanishes when the input spin is zero, and
the scalar rank term is proportional to sqrt(E).
Therefore

\[
R\nu_+=R\nu_0.
\tag{A13}
\]

The right side has all the moment cancellations (A8), including the
constant moment. The analytic Chebyshev approximation applies on the
same full interval I including zero, and bounds R nu_+ by the same small
moment remainder. The first moment cancels the scalar rank term.

Define

\[
v=\mathcal I_B[(R\nu_+)_{\le B}d\omega].
\]

The measure-inverse identity gives w = nu_+ - v. Since t(nu_+) = 1,
the seed in (A12) becomes exactly

\[
w+(1-t(w))\theta_B
=\nu_+-v+t(v)\theta_B.
\tag{A14}
\]

There is no additional unsuppressed unit-anchor coefficient in (A14).
The coefficient t(v), v itself, and R nu_+ are all controlled by the
small moment remainder.

Writing psi_B^num for the direct numerator of the remote part of
theta_B, the entire exterior numerator is

\[
r^{(0)}_{B,j}(e)
=(R\nu_+)_j(e)-(Rv)_j(e)
+t(v)(R\theta_B)_j(e)
+t(v)\psi^{\rm num}_{B,j}(e),\qquad e>B.
\tag{A15}
\]

All four terms are covered by the same inverse, anchor, and analytic
kernel bounds used in the original moment-cancelled repair estimate.
In particular, the direct remote-anchor term is included.
The estimate (D14) holds with nu_0 in the source total variation bound
(A9). Thus the initial error tends to zero uniformly, including the
epsilon = 0 prescription.

For a quadrature with m_0 origin nodes instead, the same argument uses
nu_0 = m_0 delta_0 + nu_+, nu_+(1) = -m_0, and replaces 1 by m_0
in (A12). The cancellation in (A14) is unchanged.
This also permits the unrestricted lexicographic node rule on [0,V],
if its actual origin multiplicity is tracked separately.

## 6. Global continuation and the gap

After the scalar replacement, continue the same 20 other initial rows
and the same tail recursion. The scalar correction has no unintended
positive-energy output below B = 4100, so it does not change the other
initial moment problems. The bounds for all exterior corrections are
uniform in epsilon, so the proof of tail positivity, the summable error
budget, protection of existing atoms, and thermal convergence transfers
from the direct-recursion note.

For epsilon = 0, the state must track the threshold primary explicitly:

\[
F_n=F_{\rm vac}+\sqrt y+
\mathscr T[\mathcal A_n^{>0}+\rho_n\,d\omega],
\]

after the scalar step. Every later repair has zero threshold output and
preserves this unit atom. The finite additional sqrt(y) term presents
no local-finiteness or thermal-convergence problem. At the original
central charge it is a primary with h = hbar = a/2 > 0, so it is not
another vacuum.

For all epsilon in [0,1/2), the reserved atom is strictly below the
remaining spectrum: other recursive atoms have e >= 1, and the retained
lattice starts at e = 1/2. This proves (A1), including its exact
multiplicity one. The next distinct level is e = 1/2 with complete
scalar multiplicity 24. At epsilon = 1/2 the reserved atom merges
with that lattice level, giving multiplicity 25.

All constants and eventual lower-a conditions can be chosen uniformly
for epsilon in [0,1/2). In particular, taking smaller positive epsilon
does not force a new larger central charge in this existence argument.
One does not need a limiting argument from epsilon > 0 to obtain the
epsilon = 0 member.

If zero scalar threshold coefficient is imposed as an additional
requirement, the epsilon = 0 member with an attained gap cannot satisfy
it. An attained e = 0 is precisely a scalar threshold primary. Merely
allowing the range e >= 0 remains consistent with zero threshold, by
choosing a spectrum whose actual minimum is positive.
