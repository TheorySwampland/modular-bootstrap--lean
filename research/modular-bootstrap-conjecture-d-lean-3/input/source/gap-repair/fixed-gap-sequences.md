# Sequences with a prescribed fixed lower bound on the gap

Date: 2026-09-16. Follow-up to the endpoint discussion.
The requested condition was written as Delta_1 >= delta for a sequence
Z_{K,delta}, with delta >= 0. This note states both the literal
dimension-gap condition and the stronger shifted-energy condition.

Throughout, a_K = 100 K / 31, c_K = 12 a_K + 1, and
e = Delta - a_K. Delta and e are distinct.
All construction claims inherit the project's analytic inputs.
No new full spectrum or moment vector is evaluated here.

## 1. A statement with explicit quantifiers

The existing two-parameter construction implies the stronger statement

\[
\boxed{
\forall\delta\in[0,\infty)\quad
\exists K_0(\delta)\quad
\forall K\in\mathbb Z,\ K\ge K_0(\delta)\quad
\exists Z_{K,\delta}\in\mathcal T_{c_K}^{\rm pure}:
\quad \Delta_1(Z_{K,\delta})-a_K\ge\delta .
}
\tag{S1}
\]

The auxiliary parameters and the member-selection rules can be fixed
using the already specified two-parameter research family. Thus the
existence choices in (S1) have a concrete prescription.

Delta is fixed while K grows along any one sequence. Its lower K cutoff
may depend on delta. This is not a claim that every arbitrarily large
delta can be achieved at one fixed central charge or at every small K.
If an index starting at one is wanted, take K = K_0(delta) + n - 1
and label the sequence by n.

## 2. An explicit construction from the uniform two-parameter theorem

Use the
[existing two-parameter family](../exact-levels/2026-09-15-other-kappa/README.md),
whose [uniform sufficient domain](../exact-levels/2026-09-15-other-kappa/theory.md)
is

\[
0<\kappa\le\kappa_{\rm cert}:=\frac1{100\,2^{48}},
\qquad
K\ge\left\lceil\frac{31}{50\kappa}\right\rceil .
\tag{S2}
\]

That implemented parameter domain uses rational kappa and integer K.
To cover every real delta >= 0 without assuming an input oracle for
an arbitrary real number, choose the mathematical integer

\[
b_\delta=\max\{2,\lceil\delta\rceil\},\qquad
K_0(\delta)=31\,2^{48}b_\delta.
\tag{S3}
\]

For each integer K >= K_0(delta), define the exact rational

\[
\kappa_K(\delta)=\frac{b_\delta}{a_K}
=\frac{31b_\delta}{100K}.
\tag{S4}
\]

Then kappa_K <= kappa_cert. The other condition in (S2) becomes

\[
\left\lceil\frac{31}{50\kappa_K}\right\rceil
=\left\lceil\frac{2K}{b_\delta}\right\rceil\le K,
\]

because b_delta >= 2 and K is an integer. Thus every member of this
sequence lies in the uniform sufficient domain, not just finitely many
tested values.

Let Z_{K,delta} be the existing family member at (K,kappa_K(delta)).
That family's rules reserve a scalar unit at e = b_delta, keep its
other initial nodes strictly above max(2 b_delta,|j|), retain only
theta atoms above b_delta, and begin its tail above that gap.
Consequently its first shifted energy is exactly b_delta, and

\[
\Delta_1(Z_{K,\delta})=a_K+b_\delta
\ge a_K+\delta.
\tag{S5}
\]

This proves (S1). If delta is rational and at least 2, b = delta
may be used instead, giving exact shifted gap delta; the sufficient
cutoff is then ceil(31 * 2^48 * delta).
The rounded choice in (S3) is only needed to give one simple rational
prescription for an arbitrary real lower-bound target.

For fixed delta, b_delta is constant and kappa_K tends to zero:

\[
\kappa_K(\delta)\longrightarrow0,\qquad
\frac{\Delta_1(Z_{K,\delta})}{c_K}
=\frac1{12}+\frac{b_\delta-1/12}{c_K}
\longrightarrow\frac1{12}.
\tag{S6}
\]

This argument uses the later uniform two-parameter theorem. Substitution
of a K-dependent kappa in the older fixed-kappa theorem alone would not
justify it.

## 3. Why there is no one-half ceiling here

The earlier small-epsilon construction retained all positive-energy
6 Theta atoms, including 24 scalar states at e = 1/2. Its exact first-gap
claim therefore used epsilon < 1/2.

The sequence above uses the original low-band clearing step at the fixed
positive scale b_delta. It removes the entire baseline spectrum in
0 < e <= b_delta, including all those lattice atoms, before the
integer-node recursion. Thus e = 1/2 is absent and gives no upper limit
on the requested lower-bound parameter delta.

For delta = 0 the weak lower-bound condition is already satisfied by
b_delta = 2. If an actual atom at e = 0 is additionally required, use
the separate [prescribed-threshold endpoint construction](arbitrarily-small-gap.md).
A lower bound and an attained exact gap are different requests.

## 4. The literal condition on the total dimension

If the requested Delta_1 is the unshifted dimension, the condition
Delta_1 >= delta is weaker still. Every spectrum in the project's
uncensored class obeys Delta_1 >= a_K. Hence for fixed delta it holds
automatically once

\[
K\ge\left\lceil\frac{31\delta}{100}\right\rceil
\]

and K is also in the chosen construction's existence domain.
The sequence in Section 2 satisfies the stronger (S5), so it supplies
the literal condition as well.

This note does not assert a result for an unrestricted K-dependent target
delta_K. Such a statement requires a specified growth condition and
different quantifiers. For a changing target, the explicit certificate
above at least covers b_K >= max(2,delta_K) with
b_K <= K/(31 * 2^48), choosing rational b_K and integer K.
