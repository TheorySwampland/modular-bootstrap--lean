# The kappa = 0 endpoint

Research date: 2026-09-16.

**Conclusion.** The genus-one construction can be extended to zero extra
gap. There are two useful exact endpoint families: a lattice addition gives
gap exactly a and one scalar threshold primary; a modified version of the
original recursion retains zero threshold coefficient and gives gap exactly
a + 1/2. Both conclusions use the analytic inputs already assumed by this
project. Neither is a fixed-K continuity theorem for the old selector.

The second result is derived in [the direct-recursion proof](direct-recursion.md).
The first has the elementary proof below. A third, already covered by the
two-parameter research family, keeps b = 2 and has asymptotic gap slope 1/12.

A subsequent [prescribed-gap extension](subtwo-gaps.md) realizes every
exact shifted gap beta in [0,2), uniformly for sufficiently large a.
It clears the band through 2 using the original inverse at 2, prescribes
one scalar atom at beta, and integerizes the remaining continuum above 2.
This removes the retained-lattice restriction beta < 1/2 in the earlier
[small-gap construction](arbitrarily-small-gap.md). The extension is
asymptotic and has no new numerical K certificate.

The [general fixed-cutoff proof](fixed-cutoff-gaps.md), dated 2026-09-17,
extends this to every fixed real B >= 2: one K_0(B) works for all
delta in [0,B), with exact shifted gap delta, one scalar primary there,
and every other nonvacuum primary at energy at least B. It checks the
initial reserve, all exterior terms, tail estimates, low-band protection,
and convergence. Taking B = max(2,delta+1) realizes every fixed finite
delta exactly for all sufficiently large K.

The [positive-cutoff supplement](positive-cutoff-gaps.md) checks the
stronger construction-level extension to every fixed B > 0, using B
itself for clearing and its anchor, while taking T = 5 max(2,B) and
U = 1024 max(2,B). It proves the small-B inverse and anchor extensions,
the initial completion bound for lower endpoints below 2, and a common
K_0(B) for all delta in [0,B), with the same exact gap and genus-one
properties. It contains no numerical calculation or manuscript edits.

The [anchor-only initialization](anchor-only-initialization.md) removes
the added 6 Theta and all retained lattice atoms from both theorem
regimes. Proposition A proves the fixed-B uniform exact-gap family
and separately checks growing b = kappa a using quantitative anchor
bounds. In the latter case, a prescribed scalar at b replaces the
removed lattice witness and gives exact gap Delta_1 = a+b, retaining
the original two-sided bound as a corollary.

The [half-open cell supplement](half-open-cells.md) gives a compact
selector whose nodes are all strictly above the cell's left endpoint,
with the same selected integer mass and full moments. Both anchor-only
regimes retain their estimates; the separately prescribed unit at b_K
then becomes the unique first-level scalar in part (i). The supplement
also corrects the earlier witness discussion: sufficiently large reserve
forces left-endpoint nodes for the unmodified closed lex selector.

The [no-inset selector supplement](no-inset-selector.md), dated 2026-09-20,
uses a sup-norm cone margin and a general path-connected design theorem
to obtain exactly the same prescribed number of unit nodes directly in
(0,1], without an inward-support or polynomial-variation argument.
Maximizing the smallest node and then breaking ties lexicographically
gives an attained selector. The note checks the density conditions in
both asymptotic regimes and separates preserved gap/genus-one and bulk
entropy results from selector-specific near-gap formulas.

This is a new research record. It does not change the manuscripts, the
adopted spectrum, its parameters, or the production interface. No full
modular moment vector, new numerical lower cutoff on K, or unprescribed
level has been computed.

## 1. Meaning of the endpoint

Use the new paper's energy notation:

\[
a=\frac{c-1}{12},\qquad
\widehat E=\Delta-a,\qquad
E_{\rm cyl}=\Delta-\frac c{12}=\widehat E-\frac1{12}.
\]

The older proof notes call the shifted energy E. In the formulas below,
e is the same shifted energy \(\widehat E\), not the cylinder energy.
The uncensored condition is \(e\ge |J|\), with equality allowed.

The positive-kappa construction puts \(b=\kappa a\) and proves

\[
a+b\le\Delta_1\le a+b+\sqrt{2b}+\frac12.
\]

There are different endpoint questions:

| Question | Answer |
|---|---|
| A locally finite positive integer modular spectrum satisfying the endpoint bounds \(a\le\Delta_1\le a+1/2\) | Yes, by either construction below. |
| The same properties and the exact threshold gap \(\Delta_1=a\) | Yes, if a scalar threshold primary is allowed. |
| The same properties, zero scalar threshold coefficient, and endpoint bounds | Yes, by the modified recursion, with \(\Delta_1=a+1/2\). |
| Only the large-c ratio \(\Delta_1/c\to1/12\) | Already obtainable with b = 2 in the existing two-parameter family. |
| Substitution of zero in the unchanged recursion/program | Outside its domain; several scales degenerate. |
| A continuous limit of the old deterministic spectrum at fixed K | Not established. |
| A new practical construction at small K | Not established by these results. |

The exact threshold gap and zero threshold coefficient cannot hold
simultaneously in this class: local finiteness makes any nonempty finite
gap attained. An attained e = 0 requires J = 0 and positive integer
threshold multiplicity. Accumulating positive energies at zero would
violate local finiteness.

## 2. An immediate exact-threshold construction

Fix any admissible positive \(\kappa_*\) and a corresponding constructed
\(Z_{K,\kappa_*}\). Let \(\Theta\) be the lattice function already used
in the project:

\[
\Theta(\tau)=\sqrt y\sum_{p,r\in\mathbb Z}
 e^{-\pi y(p^2+r^2)+2\pi i xpr}.
\]

Define

\[
Z_\Theta(\tau)=\frac{\Theta(\tau)}{\sqrt y\,|\eta(\tau)|^2}
=\frac1{|\eta(\tau)|^2}
\sum_{p,r\in\mathbb Z}
q^{(p+r)^2/4}\bar q^{(p-r)^2/4},
\qquad
Z^{\rm th}_{K,0}=Z_{K,\kappa_*}+Z_\Theta.
\tag{1}
\]

This is addition of modular functions. At the original central charge
c_K, its additional characters have weights

\[
h_{p,r}=\frac a2+\frac{(p+r)^2}{4},\qquad
\bar h_{p,r}=\frac a2+\frac{(p-r)^2}{4}.
\tag{2}
\]

Consequently

\[
e_{p,r}=\frac{p^2+r^2}{2}\ge|pr|,\qquad J_{p,r}=pr\in\mathbb Z.
\]

This verifies the class requirements directly:

1. Each summand is modular. Poisson summation proves S invariance of
   \(\Theta\); \(pr\in\mathbb Z\) proves T invariance.
2. Equations (2) give positive integer Virasoro-character multiplicities
   at the original c. Coincident weights have their multiplicities added.
3. Since \(a>0\), the new minimum weights are \(h=\bar h=a/2>0\).
   They do not add a vacuum. The original vacuum still has multiplicity one.
4. Only finitely many lattice points lie below a finite e, and
   \(\sum_{p,r}e^{-t(p^2+r^2)/2}<\infty\) for every \(t>0\).
5. The lattice origin contributes exactly one scalar primary at e = 0;
   every original nonvacuum primary has e at least b > 0.

Therefore

\[
\boxed{\quad
Z^{\rm th}_{K,0}\in\mathcal T_{c_K}^{\rm pure},
\qquad \Delta_1=a_K,\qquad d_{e=0,J=0}=1.
\quad}
\tag{3}
\]

In particular

\[
\frac{\Delta_1}{c_K}=\frac1{12}-\frac1{12c_K}\longrightarrow\frac1{12}.
\]

The compact-boson summand in (1) is the familiar modular addition in
[Keller--Maloney, Section 4.2, equation (75)](https://arxiv.org/html/1407.6008#S4.SS2).
The new observation here is to add it to this project's already discrete
integer spectrum and reinterpret all its characters at c_K using (2).
This is a genus-one spectrum statement; OPE data and higher-genus
consistency remain outside the project's class.

This endpoint family retains the auxiliary choice \(\kappa_*\). It is
not asserted to equal a limit of \(Z_{K,\kappa}\) as \(\kappa\downarrow0\).
The sufficient large-K range is inherited from the chosen base family.

## 3. Extending the original recursion while keeping zero threshold

The [companion proof](direct-recursion.md) starts directly from
\(F_{\rm MWK}+6\Theta\), without the initial gap repair. It keeps every
positive-energy lattice atom, and separates the physical gap b = 0 from
the scales needed for the proof:

\[
T=10,\quad U=2048,\quad B_{\rm init}=4100,\quad
k_{\rm init}=\lfloor\sqrt{2048a}\rfloor.
\tag{4}
\]

Each initial continuous cell starts at \(e=|j|\), for \(|j|\le10\).
The scalar replacement nodes are constrained to \(1\le e\le V_0\);
the scalar moment functional still includes the full continuum
\(0<e\le V_0\). This is an exact truncated-support quadrature, rather
than discarding its low-energy moments. Other rows use their original
physical support. The upper endpoint lies in \([2048,2049]\).

The proof establishes the following changes to the original argument:

- The scalar continuum is integrable down to zero.
- The positive upper part of each initial cell dominates the full signed
  low-energy contribution even with the new scalar support.
- The initial completion estimate extends to scalar input approaching
  zero without an atom at zero.
- Its total error tends to zero at fixed U as a grows.
- The later-cell positivity and error estimates remain uniform for
  all fronts \(L\ge10\).

All local repairs still have cutoff at least 2 and zero scalar threshold.
The original protected-cell schedule and thermal convergence proof then
apply. Every recursive atom has e at least 1, while the retained
sixfold lattice has exactly 24 scalar primaries at e = 1/2.
Thus, for sufficiently large K,

\[
\boxed{\quad
Z^{\rm rec}_{K,0}\in\mathcal T_{c_K}^{\rm pure},\qquad
\Delta_1=a_K+\frac12,\qquad
d_{e=1/2,J=0}=24,\qquad d_{e=0,J=0}=0.
\quad}
\tag{5}
\]

This meets the original theorem's endpoint interval
\([a_K,a_K+1/2]\) and gives
\(\Delta_1/c_K=1/12+5/(12c_K)\to1/12\).
The node constraints and proof scales define a new deterministic family.
The original positive-kappa selector and production API are unchanged.
The proof is asymptotic and does not supply a certified numerical K cutoff
or a newly implemented all-m computation.

## 4. A zero-slope limit already inside the existing parameter domain

The [two-parameter proof](../exact-levels/2026-09-15-other-kappa/theory.md)
establishes, under its recorded analytic inputs, the uniform sufficient
domain

\[
0<\kappa\le \frac1{100\,2^{48}},\qquad
K\ge\left\lceil\frac{31}{50\kappa}\right\rceil.
\]

For every integer \(K\ge62\,2^{48}\), take

\[
\kappa_K=\frac{31}{50K},\qquad b_K=2.
\]

These pairs belong to that domain. The adopted family rules reserve a
scalar unit at e = b and put no states below it. Hence this family has
\(\Delta_1=a_K+2\) exactly, and

\[
\frac{\Delta_1}{c_K}=\frac1{12}+\frac{23}{12c_K}
\longrightarrow\frac1{12}.
\]

This uses the later uniform two-parameter result. It would not follow
just by substituting a K-dependent kappa in the older theorem whose
quantifier fixes kappa before taking K large. Each member still has
positive kappa and shifted gap 2, so this does not establish a fixed-K
zero-gap limit.

## 5. What fails in direct substitution

The original recursion requires \(b\ge2\) and ties both
\(T=R_0b\) and \(U=R_{\rm init}b\) to b. Setting b = 0 would
give \(T=U=k_{\rm init}=0\); its moment cancellation needs degree
at least one, the positive endpoint window is no longer justified, and
the threshold anchor interval \([2b,3b]\) collapses.

There is also a separate scalar-origin issue. The project's local measure
space excludes \(\delta_{(0,0)}\), and its canonical zero seed satisfies
\(\mathcal P_{0,0}(\tau)=E(\tau,1/2)=0\): the direct origin atom is
canceled by its induced threshold. Thus the ordinary low-band inverse
cannot simply be enlarged to include the origin.

Construction (1) supplies a modular origin atom together with its
lattice completion. Construction (4) avoids origin atoms entirely.
These resolve different versions of the endpoint question.

If a prescribed threshold coefficient is desired inside an intermediate
repair, the existing anchor also gives an exact linear formula. For
\(B\ge2\), positive-energy target measure \(\nu\), and real target
threshold t, put

\[
w=\mathcal I_B[\nu],\qquad
\sigma=w+(t-\operatorname{thres}(w))\theta_B.
\]

Then \(\mathscr C[\sigma]\) has low-band output \(\nu\) and threshold t.
This identity alone does not establish positivity of its exterior or a
discrete final spectrum; (1) and the companion recursion proof supply
those conclusions by their respective methods.

Finally, e = 0 is the shifted primary threshold. It has cylinder energy
\(-1/12\), whereas classical massless BTZ has cylinder energy 0 and
shifted energy \(1/12\). These are different finite-c targets.

## Evidence and source map

- [Recursive manuscript](../../../notes/recursive-torus-spectrum/recursive-torus-spectrum.tex):
  class definition; lattice formula; finite-measure inverse; local repair;
  vacuum estimates; initial cells; later-cell positivity; modular limit.
- [Paper setup](../../../paper/sections/02-setup.tex):
  shifted versus cylinder energy and the scope of the genus-one class.
- [Truncated-support argument](../exact-levels/2026-09-15-protected-low-window/theory/truncated-reserve.md):
  the polynomial extrapolation mechanism used in the new scalar cell.
- [Two-parameter proof](../exact-levels/2026-09-15-other-kappa/theory.md):
  the fixed-b asymptotic family.
- [Direct endpoint proof](direct-recursion.md): the new asymptotic
  modification, including all new estimates and the scalar-origin issue.
- [Finite checks](check_endpoint.py) and [saved results](checks.json):
  rational geometry and character identities, lattice counts, numerical
  modular sanity checks, and selected existing parameter certificates.
  These checks do not formally prove the imported analytic inputs or
  evaluate the new recursion.
