# Thermal control under a hypothetical large gap

Date: 2026-09-11. Status: the exact identity, vacuum estimate, elliptic absolute-mass asymptotic, and tail estimate were independently checked by a separate reviewer. Review corrections to cutoff and uniformity quantifiers are incorporated below. These are necessary consequences of a hypothetical counterexample, not a proof of Conjecture C.

## Setup

Use the [authoritative spectrum definition](../input/source/notes/conjectures/conjectures.tex). Set

\[
a=\frac{c-1}{12},\quad b=\frac1{4\pi},\quad
v_y=(1-e^{-2\pi y})^2,\quad
M(y)=\sum_\alpha d_\alpha e^{-2\pi y\Delta_\alpha}.
\]

The reduced thermal partition function is

\[
F(y)=\sqrt y\,|\eta(iy)|^2 Z(iy,-iy)
    =\sqrt y\,e^{2\pi ay}\bigl(v_y+M(y)\bigr),
\qquad F(y)=F(1/y).
\]

All estimates in this note need only positivity, thermal convergence, and imaginary-axis crossing. They also hold for the corresponding positive-measure relaxation when its support lies above the stipulated gap.

## Exact first moment

Define \(r=e^{-2\pi}\) and

\[
A_c=(a+b)(1-r)^2+2r(1-r).
\]

Then

\[
\boxed{\sum_\alpha d_\alpha e^{-2\pi\Delta_\alpha}
       (\Delta_\alpha-a-b)=A_c.}
\tag{1}
\]

**Proof.** Crossing gives \(F'(1)=0\). Differentiating its explicit expression and dividing by \(2\pi e^{2\pi a}\) gives

\[
0=(a+b)(v_1+M(1))+2r(1-r)
  -\sum_\alpha d_\alpha\Delta_\alpha e^{-2\pi\Delta_\alpha}.
\]

This is (1). Derivatives pass through the sum: any polynomial in \(\Delta\) times \(e^{-2\pi y\Delta}\) is bounded by a constant times \(e^{-2\pi t\Delta}\) for \(0<t<y\), whose sum converges by hypothesis.

If the gap is at least \(g>a+b\), positivity in (1) gives

\[
M(1)\le Q_c(g):=\frac{A_c}{g-a-b}.
\tag{2}
\]

For every \(y\ge1\),

\[
M(y)\le Q_c(g)e^{-2\pi(y-1)g},
\qquad
\frac{Z_{\mathrm{primary}}(iy)}{Z_{\mathrm{vac}}(iy)}
=\frac{M(y)}{v_y}
\le \frac{Q_c(g)}{v_y}e^{-2\pi(y-1)g}.
\tag{3}
\]

No bound on individual degeneracies is assumed.

## Consequence for a putative counterexample sequence

Fix \(\varepsilon>0\). Suppose \(c\to\infty\) along any sequence with admissible spectra and gap

\[
g\ge(1/12+\varepsilon)c.
\tag{4}
\]

For sufficiently large \(c\), \(g-a-b>0\), and

\[
Q_c(g)\le \frac{(1-r)^2}{12\varepsilon}+o_\varepsilon(1).
\]

Thus, at each fixed \(y>1\), the nonvacuum primary fraction is exponentially small, with the explicit bound (3). Since

\[
|\chi_0^{(c)}(iy)|^2
=e^{\pi cy/6}\prod_{n=2}^{\infty}(1-e^{-2\pi ny})^{-2},
\]

the descendant correction to its logarithm is bounded uniformly for \(y\ge1\). Combining (2), (3), and exact modular inversion yields

\[
\boxed{\log Z(iy,-iy)
=\frac{\pi c}{6}\max(y,1/y)+O_\varepsilon(1),\qquad y>0.}
\tag{5}
\]

For sufficiently large \(c\), the remainder in (5) can be bounded uniformly in \(y>0\), including the self-dual point. The exponential primary suppression is asserted only for fixed \(y>1\); at \(y=1\), (2) gives an order-one ratio.

This independently establishes the needed nonrotating vacuum control under the contradictory gap hypothesis. It is consistent with the sparse-spectrum thermodynamic mechanism of [Hartman–Keller–Stoica, arXiv:1405.5137](https://arxiv.org/abs/1405.5137), but the proof above does not invoke their theorem or add a sparsity assumption.

For a real angular potential \(x\), absolute convergence and \(|e^{2\pi iJx}|=1\) also imply

\[
\frac{|Z_{\mathrm{primary}}(x+iy)|}{|Z_{\mathrm{vac}}(x+iy)|}
\le\frac{M(y)}{|1-e^{2\pi ix-2\pi y}|^2}
\le\frac{M(y)}{v_y}.
\tag{6}
\]

Thus the same low-temperature bound holds uniformly in real \(x\). This is a bound on the physical upper half-plane; it does not assert rotating thermodynamics at independently chosen left and right temperatures.

## Exponential absolute mass at the elliptic height

For \(0<y<1\), crossing gives an exact identity:

\[
M(y)=\frac1y e^{2\pi a(1/y-y)}
       \bigl(v_{1/y}+M(1/y)\bigr)-v_y.
\tag{7}
\]

Using (3) at \(1/y>1\), under (4),

\[
M(y)=\frac{v_{1/y}}y
 e^{2\pi a(1/y-y)}
 \left[1+O_{\varepsilon,y}
 \left(e^{-2\pi(1/y-1)g}\right)\right]-v_y.
\tag{8}
\]

At \(\rho=1/2+iy_0\), \(y_0=\sqrt3/2\), the absolute sum of all primary terms divided by the vacuum contribution equals

\[
\frac{M(y_0)}{(1+e^{-2\pi y_0})^2}
\sim
\frac{v_{1/y_0}}{y_0(1+e^{-2\pi y_0})^2}
\exp\!\left[\frac{\pi(c-1)}{12\sqrt3}\right].
\tag{9}
\]

The plus sign in the elliptic vacuum denominator is essential. The thermal vacuum at \(iy_0\) instead has denominator \(v_{y_0}\).

Equation (9) quantifies a difficulty for leading-order elliptic moment arguments. The actual angular sum carries \((-1)^J\), while its absolute mass has exponential rate \(\pi/(12\sqrt3)\). A per-term relative error \(O(1/c)\), multiplied by this uncontrolled signed sum, is not automatically an \(O(1/c)\) error in the whole equation. A cancellation estimate may still exist; (9) does not disprove it.

## Exact tail estimate

For \(0<t<y<1\), (7) and positivity give

\[
M(t)\le B_c(t):=
\frac1t e^{2\pi a(1/t-t)}
\left[v_{1/t}+Q_c(g)e^{-2\pi(1/t-1)g}\right].
\tag{10}
\]

For integer \(n\ge0\), any cutoff \(D>0\), and

\[
T_{n,c}(D;y)=
\sum_{\Delta_\alpha\ge D}d_\alpha e^{-2\pi y\Delta_\alpha}
\left(\frac{\Delta_\alpha}{c}\right)^n,
\]

one obtains

\[
T_{n,c}(D;y)\le
B_c(t)\sup_{u\ge D}
\left(\frac uc\right)^n e^{-2\pi(y-t)u}.
\tag{11}
\]

If \(D\ge n/[2\pi(y-t)]\), the supremum is attained at \(D\). Otherwise it is attained at \(n/[2\pi(y-t)]\). For \(n=0\), it is always attained at \(D\). This is an explicit bound for a discrete spectrum, without pointwise use of a continuous Cardy density.

Take \(D=Lc\), fixed \(L>0\), and \(n=n(c)=o(c)\). Under (4), (11) implies

\[
\limsup_{c\to\infty}\frac1c\log T_{n,c}(Lc;y)
\le
\frac\pi6(1/t-t)-2\pi(y-t)L.
\tag{12}
\]

The convention is \(\log0=-\infty\). Whenever
\(L>(1+y^{-2})/12\), the optimal allowed \(t\) is
\(t=(12L-1)^{-1/2}<y\), giving

\[
\boxed{\limsup\frac1c\log T_{n,c}(Lc;y)
\le\Phi_y(L):=\frac\pi3\sqrt{12L-1}-2\pi yL.}
\tag{13}
\]

The right side is the familiar thermal large-deviation exponent, obtained here directly from (1) and crossing.

At \(y_0=\sqrt3/2\), it vanishes at \(L=1/3\) and is strictly negative for \(L>1/3\). Therefore any cutoff \((1/3+\delta)c\), with fixed \(\delta>0\), has an exponentially small absolute tail. Precisely, for every prescribed \(N(c)=o(c)\), this holds uniformly over \(0\le n\le N(c)\) and over spectra satisfying (4); the onset may depend on \(N\). The same conclusion holds for moments \(((\Delta-a)/a)^n\): above this cutoff, they are bounded by \((c/a)^n(\Delta/c)^n\), and \(\log[(c/a)^n]=o(c)\). Similarly, normalized monomials involving spin of total degree \(n\) obey an analogous bound because \(|J|<\Delta\).

This does not prove suppression at a cutoff \(c/3+O(1)\). At \(L=1/3\), (13) gives only a zero exponential rate; the actual tail may be smaller, but its polynomial scale is not decided here. For \(n\) proportional to \(c\), the polynomial moment contributes to the exponential rate and (11) must be evaluated with that contribution retained. If \(n/c\to\infty\), a fixed multiple of \(c\) no longer lies beyond the maximizer in (11).

## Relation to the elliptic truncation route

[Gliozzi, arXiv:2007.00684v3, Section 2](https://arxiv.org/html/2007.00684v3) uses a cutoff near \(c/3\) for each fixed derivative order and subsequently a finite algebraic argument involving a number of inequalities tied to the number of retained levels. The estimate above provides a rigorous padded cutoff for \(n=o(c)\), under the conjecture's contradictory hypothesis. It does not bound the number of retained distinct levels by \(o(c)\), or justify the required range of equations and their spin-dependent remainders.

Integer multiplicities give only a much weaker count bound from (2):

\[
\#\{\text{distinct primary pairs with }\Delta\le D\}
\le\sum_{\Delta_\alpha\le D}d_\alpha
\le e^{2\pi D}Q_c(g).
\tag{14}
\]

For \(D=Lc\), this permits exponential growth in \(c\). It is an upper bound, not evidence that such growth is achieved in an admissible high-gap family.

## Remaining question

A usable elliptic exclusion requires a uniform estimate for the full signed, spin-dependent equations through the order actually needed by its contradiction. Neither thermal control, integrality, nor a fixed-order tail estimate currently supplies that estimate. An alternative route could avoid growing-order elimination altogether.
