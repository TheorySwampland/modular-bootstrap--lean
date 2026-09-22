# Prescribed exact shifted gaps below two

Date: 2026-09-16. This follows the question whether the actual gap b_K
can be less than 2, rather than merely satisfying a lower bound below 2.
All construction claims inherit the analytic inputs of the project's
[recursive manuscript](../../../notes/recursive-torus-spectrum/recursive-torus-spectrum.tex).
This note gives an asymptotic extension, not a new numerical parameter
certificate, an implemented spectral selector, or an independent audit of
those inputs. The earlier checks.json does not certify this follow-up.

The [fixed-cutoff extension](fixed-cutoff-gaps.md), dated 2026-09-17,
proves the corresponding statement for every fixed real B >= 2,
with one K_0(B) uniform over all prescribed gaps in [0,B).

Write e = Delta - a, with a = (c - 1)/12. Separate the desired gap
beta from the auxiliary band cutoff B_* = 2.

## 1. Statement and scope

There is a common sufficiently large a_* such that, for every a >= a_*
and every real beta in [0,2), the modified recursion below constructs a
partition function in the project's positive integer uncensored
genus-one class with unique vacuum and

\[
\boxed{\quad
\Delta_1=a+\beta,\qquad d_{e=\beta,J=0}=1,
\qquad \text{every other nonvacuum primary has }e\ge2.
\quad}
\tag{B1}
\]

The scalar threshold coefficient is zero for beta > 0 and one for
beta = 0. All spins are integral; local finiteness, thermal convergence,
and exact modular invariance are inherited from the completed recursion.

In particular, at a_K = 100K/31 there is a common K_0 such that any
chosen sequence b_K in [0,2), for K >= K_0, is realized as the exact
shifted gap. The estimates are uniform in b_K, including arbitrarily
rapid approaches to zero. This is an existence prescription for real
parameters; it makes no computability claim for an arbitrary real input.
No numerical value of a_* or K_0 is certified here, and no continuity
of the selected discrete spectra in beta is asserted.

## 2. Prescribe the low spectrum using an inverse at two

Let F_a^base = F_MWK + 6 Theta, with zero scalar threshold, and let
mu_a^base be its entire positive-energy measure, including the lattice
atoms. Define the common clearing target

\[
\nu_{\rm clear}=-(\mu_a^{\rm base})_{0<e\le2},\qquad
F_a^{\rm clear}=F_a^{\rm base}+\mathscr D_2[\nu_{\rm clear}].
\tag{B2}
\]

This removes every positive-energy contribution at or below 2,
including the lattice levels at e = 1/2, 1, and 2. It leaves zero
scalar threshold. All nonvacuum support remains uncensored.

For 0 < beta < 2, set

\[
\boxed{\quad
F^{\rm init}_{a,\beta}
=F_a^{\rm clear}+\mathscr D_2[\delta_{(\beta,0)}]
=F_a^{\rm base}
 +\mathscr D_2[\nu_{\rm clear}+\delta_{(\beta,0)}].
\quad}
\tag{B3}
\]

The exact local-completion identities say that its complete measure in
0 < e <= 2 is precisely one scalar unit atom at beta; the threshold
remains zero. No assertion of positivity of the exterior is needed at
this intermediate stage. It is a signed continuous density above 2,
together with the unchanged lattice atoms above 2.

The inverse is I_2 and the threshold anchor is theta_2. Their estimates
require a cutoff of at least 2, which is satisfied. They do not require
each input energy to be at least 2. The target delta_(beta,0) is an
ordinary unit measure in M_2 for every beta > 0.

At beta = 0, use the separate threshold prescription

\[
\boxed{\quad
F^{\rm init}_{a,0}=F_a^{\rm clear}+\mathscr C[\theta_2].
\quad}
\tag{B4}
\]

The anchor completion has zero positive-energy output through 2 and
scalar threshold one. Thus (B4) has just one primary at e = 0 below 2.
It never applies I_2 to an origin atom. This primary has h = hbar = a/2
and is not a second vacuum.

Equivalently, if w = I_2[nu_clear], the combined seed in (B4) is
w + (1 - thres(w)) theta_2. This includes the anchor's direct remote
density on [4,6].

## 3. Uniform control of the altered reference density

The fixed-band vacuum estimate gives, for a >= 100,

\[
\|\nu_{\rm clear}\|_c
\le C a\exp(4\pi\sqrt{2a}).
\tag{B5}
\]

For beta > 0, the added input has weighted total variation one.
The measure-inverse bound at B = 2 and the fixed anchor bound give a
uniform bound on its repair seed, whose support is contained in e <= 6.
At beta = 0, the added seed theta_2 also has fixed finite norm.
The compact-input kernel bound and the direct remote-anchor bound
therefore imply, for all beta in [0,2),

\[
|\rho_{a,\beta,j}(e)-\rho^{\rm vac}_{a,j}(e)|
\le C\sqrt e\,a\exp(4\pi\sqrt{2a}),
\qquad e>2,\quad |j|\le e.
\tag{B6}
\]

Here and below constants may depend on fixed auxiliary scales but not
on beta or a. There is no factor 1/beta.

Choose

\[
T=10,\qquad U=2048,\qquad B_{\rm init}=4100,
\qquad k=\lfloor\sqrt{aU}\rfloor.
\tag{B7}
\]

With H_a(e) = exp(7 sqrt(a e)), the vacuum remainder and (B6) show

\[
\sup_{e\ge T,\ |j|\le e}
\frac{|\rho_{a,\beta,j}(e)-\rho^{(1)}_{a,j}(e)|}{H_a(e)}
\longrightarrow0
\quad(a\longrightarrow\infty),
\tag{B8}
\]

uniformly in beta. The two exponential margins are 7 - 2 pi > 0
and 7 sqrt(10) - 4 pi sqrt(2) > 0. For large a the polynomial
prefactors times the decreasing exponentials attain their maxima
at e = T. In particular (B8) is eventually at most 1/2.

For the 21 old rows |j| <= 10, the continuum is then positive at
e >= 11. Integration of the vacuum bound and (B6) yields

\[
\sum_{|j|\le10}
\|\rho_{a,\beta,j}d\omega_j\|_{\rm TV}
 ([\max(2,|j|),11])
\le C_T a\exp(4\pi\sqrt{11a}),
\tag{B9}
\]

and full initial-cell variation at most
C_U a exp(4 pi sqrt(a(U+1))). Both are uniform in beta.

## 4. Integerize only the continuum above two

Keep the prescribed beta atom and the surviving lattice atoms separate
from all continuous moment problems. Start the old row j at
L_j = max(2,|j|), with endpoint V_j in [2048,2049]. Use precisely the
original integer-mass endpoint rule and match degrees 0 through k in
xi = sqrt(e - |j|). All replacement nodes lie in [L_j,V_j], so every
one has e >= 2.

Here is the needed reserve check rather than an assumption of stability
of the previous finite parameter certificate. Let I_j be the full xi
interval and H_j its upper half. Its length is at least sqrt(V_j)/2,
and H_j lies at e >= V_j/4. For a polynomial p nonnegative on I_j,
write S_+ = max_(H_j) p. The upper-half polynomial bounds and the
leading vacuum lower bound give

\[
\mathcal L_{a,\beta,j}(p)
\ge S_+\left[
\frac{c\exp(4\sqrt{aV_j})}{(k+1)^3}
-C a\exp(4\pi\sqrt{11a})6^k
\right],
\tag{B10}
\]

and Var_(I_j)(p) <= C(k+1)6^k S_+. The strict margin is

\[
4-\log6-4\pi\sqrt{11/2048}>1.
\tag{B11}
\]

Thus the functional is positive on nonzero nonnegative polynomials,
and its variation reserve tends to infinity faster than k, uniformly
in beta and V_j. The endpoint density on [U,U+1] is positive with
mass increment greater than one for large a. The project's signed
prescribed-count quadrature theorem therefore supplies an integer
number of unit nodes with all required moments.

The original initial completion lemma applies directly: L_j >= 2,
and the inserted low atom never enters a residual. With the common
cutoff 4100, the logarithm of the total initial relative error is bounded
above by

\[
4\pi\sqrt{a(U+1)}
-\lfloor\sqrt{aU}\rfloor
 \log\!\left(\varepsilon_{\rm ell}\sqrt{a/(U+1)}\right)
+O_U(\log a)
=-\tfrac12\sqrt{aU}\log a+O_U(\sqrt a+\log a).
\tag{B12}
\]

This tends to minus infinity uniformly in beta. The omitted constants
are independent of beta; the inverse and remote-anchor costs occur at
the fixed cutoff. All original geometric conditions, including
V_j <= tau_0 a, hold eventually.

## 5. Tail, protection, and the exact gap

The finite-front tail estimates in
[the direct-recursion proof, Section 5](direct-recursion.md)
now apply with the same T = 10 and U = 2048. Initial errors can be
made at most 1/8 uniformly; the tail degree and budget close the same
summable error invariant. Every tail front is at least 10.

Every later local repair has zero threshold output and its prescribed
low-band change is supported at or above 2. All such repair cutoffs
include the whole band through 2. They preserve the inserted atom
exactly and introduce no states below it. At beta = 0 the unit
threshold is tracked separately and is preserved by these same repairs.

The original protected-cell, local-finiteness, and absolute thermal
convergence argument gives the modular integer limit. The one inserted
atom has finite thermal norm, bounded uniformly for beta in [0,2).
All other atoms have e >= 2, while the beta atom has multiplicity one.
This proves (B1).

## 6. Relation to the earlier gap parameters

For any fixed 0 < delta_0 < 2, one may now set b_K = delta_0 exactly
and kappa_K = delta_0/a_K, for all sufficiently large K. The same
construction allows delta_0 = 0 via (B4). It thus addresses exact
shifted gaps, beyond the earlier lower-bound construction with b_K = 2.

The old two-parameter program still has the input restriction b >= 2;
this note does not change that program or its finite certificate.
Its proof uses a different initialization with auxiliary cutoff 2.
Also, the earlier restriction epsilon < 1/2 came from keeping the
positive-energy theta lattice. That restriction disappears here because
(B2) clears the entire lattice contribution through energy 2.
