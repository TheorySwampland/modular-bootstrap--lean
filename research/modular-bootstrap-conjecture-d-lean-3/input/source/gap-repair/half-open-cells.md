# Half-open cells and nodes strictly above the left endpoint

Date: 2026-09-17. Supplement to
[anchor-only-initialization.md](anchor-only-initialization.md).
This note changes the mathematical node selector in a proposed variant.
It does not change paper/, the paper blueprint, the original manuscript,
or an adopted numerical selector. No numerical calculation is used.

Update, 2026-09-20: [no-inset-selector.md](no-inset-selector.md) supplies
an alternative proof of the max-min variant in Section 3 directly on
(0,1]. It replaces the variation reserve and inward-support lemma by
a density-verifiable sup-norm cone margin and a general design theorem.
It also records which entropy results survive the selector change.
The original inset-based proof below is retained as a separate option.

**Result.** Both anchor-only regimes admit cells I_n = (L_n,V_n]
with every new node strictly above L_n, retaining the original exact
integer-mass rule, the chosen endpoint, the moment degree, and every
moment equation at the cell being processed. A small modification of
the compact lexicographic selector suffices. The proof uses the existing
variation reserve; no extra inverse, anchor, or exterior estimate is
needed.

In the growing-cutoff family, retain the separately prescribed scalar
unit at e = b_K. The modified recursion adds no atom at b_K in any
spin. Consequently part (i) can be strengthened to

\[
\widehat E_1=b_K,\qquad
d_{b_K,0}=1,\qquad
\widehat E>b_K\quad\hbox{for every other nonvacuum primary}.
\tag{H1}
\]

At each fixed B > 0, one K_0^H(B) works for every delta in [0,B),
with one scalar at delta and all other primaries strictly above B.
All genus-one properties are retained.

Merely replacing [L,V] by (L,V] in notation is not enough: the original
compact lexicographic minimum can select L. Minimizing directly over
a noncompact half-open feasible set need not attain a minimum.
Section 3 supplies a compact, fully specified replacement.

## 1. The continuous cell and the node domain are different objects

For a selected spin j, let

\[
I=(L,V],\qquad
x_-=\sqrt{L-|j|},\quad x_+=\sqrt{V-|j|},\quad d=x_+-x_->0.
\]

The cell functional is still

\[
\mathcal L(p)=\int_{(L,V]}
 p(\sqrt{e-|j|})\rho_j(e)\,d\omega_j(e).
\tag{H2}
\]

The continuous measure rho_j d omega_j has no atom at L or V,
including at a nonzero-spin opening. Its edge singularity is integrable.
Thus (H2) has exactly the same value with [L,V] instead of (L,V].
All existing atoms, including the prescribed scalar, are kept separate.

Keep the original endpoint prescription:

\[
m(V)=\int_{(L,V]}\rho_j\,d\omega_j,\qquad
M=\lceil m(V^-)\rceil,\qquad m(V)=M,
\tag{H3}
\]

with V in the same movable endpoint window. In particular, M is the
same chosen integer for this functional, and no additional mass,
new endpoint, or buffered moment degree is introduced.

Normalize only the moment coordinate:

\[
t=\frac{\xi-x_-}{d},\qquad
\Lambda(p)=\mathcal L\!\left(p\!\left(\frac{\xi-x_-}{d}\right)\right),
\quad 0\le t\le1.
\tag{H4}
\]

Polynomial degree and total variation are invariant under this affine
change. Exact moments in t through degree k are equivalent to the
original moments in xi through degree k. The input hypotheses are

\[
\Lambda(1)=M\in\mathbb Z_{>0},\qquad
\Lambda(p)\ge\beta\,\operatorname{Var}_{[0,1]}p
 \quad(p\ge0,\ \deg p\le k),\qquad \beta>\tfrac12.
\tag{H5}
\]

The original positive-representation plus prescribed-count theorem is
the only quadrature input used below. In the actual recursion k >= 1.

The node domain will be a smaller closed interval inside (0,1].
The functional (H2) is never truncated to that smaller interval:
the moments of the entire signed continuous cell, including its
leftmost portion, are still matched.

## 2. A quantitative inward-support lemma

**Lemma H.1 (same mass and moments away from the left endpoint).**
Under (H5), exactly M unit nodes matching Lambda on all polynomials
of degree <= k can be placed in [h,1] for some h > 0.
More precisely, put D_k = 4(k+1)^3. For every 0 < h < 1 with

\[
\beta-MD_kh>\tfrac12,
\tag{H6}
\]

the conclusion holds on [h,1]. This is a statement about the unchanged
functional Lambda, not the moments of a truncated measure.

**Proof.** Every polynomial p of degree <= k satisfies

\[
\|p'\|_{\infty,[0,1]}
 \le D_k\,\operatorname{Var}_{[0,1]}p.
\tag{H7}
\]

For completeness, subtract min(p), giving a polynomial q with
0 <= q <= osc(p) <= Var(p). Expand q((x+1)/2) in Chebyshev
polynomials on [-1,1]. Each nonconstant coefficient has magnitude
at most 2 osc(p), and ||T_r'||_infinity = r^2. Rescaling back gives
||p'|| <= 4 osc(p) sum_(r=1)^k r^2 <= 4(k+1)^3 Var(p).
For a constant polynomial both sides of (H7) vanish.

Let p be nonnegative on [h,1], with no assumption on [0,h).
Put m = min_[0,1] p. If m < 0, a minimum occurs in [0,h);
comparison with p(h) >= 0 and (H7) shows

\[
m\ge-hD_k\,\operatorname{Var}_{[0,1]}p.
\tag{H8}
\]

This inequality also holds when m >= 0. The polynomial p-m is
nonnegative on the full original interval, so (H5) gives

\[
\begin{split}
\Lambda(p)
 &=\Lambda(p-m)+Mm\\
 &\ge(\beta-MD_kh)\operatorname{Var}_{[0,1]}p\\
 &\ge(\beta-MD_kh)\operatorname{Var}_{[h,1]}p.
\end{split}
\tag{H9}
\]

For every nonconstant such p the middle lower bound is strictly
positive. A nonzero nonnegative constant has Lambda(p) = Mp > 0.
Therefore Lambda is strictly positive on the nonnegative degree-k
cone of [h,1] and has variation reserve greater than 1/2 there.

By the original signed-cell lemma, Lambda/M has a positive
representing probability measure on [h,1], and the prescribed-count
theorem gives exactly M unit nodes there matching the full degree-k
functional. There is no change to M or to any moment. This proves
the lemma.

For general beta > 1/2 one may take

\[
h=\min\!\left\{\frac12,\frac{\beta-\tfrac12}{2MD_k}\right\}>0.
\tag{H10}
\]

The chosen reserve in (H9) is then at least (beta+1/2)/2 > 1/2.
In particular, the basic original reserve already proves existence;
a strengthened reserve of order k is unnecessary for this purpose.

## 3. A simple explicit compact selector

For the asymptotic regimes at hand, require the already available
reserve to satisfy beta >= 1. Section 4 verifies that this requires
at most increasing the large-K threshold, with no changed moment
degree or smaller kappa range. Define the exact rational number

\[
h_n=\frac1{64M_n(k_n+1)^3}.
\tag{H11}
\]

Then M_n D_(k_n) h_n = 1/16, so (H9) has reserve at least
15/16 > 1/2. Form the compact feasible set

\[
\mathcal X_n^{\,H}=
\left\{(t_1,\ldots,t_{M_n}):
\begin{array}{l}
h_n\le t_1\le\cdots\le t_{M_n}\le1,\\
\displaystyle\sum_{\ell=1}^{M_n}t_\ell^r=\Lambda_n(t^r),
\quad 1\le r\le k_n
\end{array}\right\}.
\tag{H12}
\]

Lemma H.1 proves it is nonempty. Choose its lexicographically least
vector by successive coordinate minimization, exactly as for the
old compact selector. Each successive minimizer set is nonempty
and compact, so the rule specifies one unique vector. Set

\[
E_{n,\ell}=|j_n|+
 \left[x_{n,-}+d_n t_{n,\ell}\right]^2,\qquad
Q_n=\sum_{\ell=1}^{M_n}\delta_{(E_{n,\ell},j_n)}.
\tag{H13}
\]

Since d_n > 0 and h_n > 0,

\[
L_n<E_{n,\ell}\le V_n,\qquad
Q_n(I_n)=M_n.
\tag{H14}
\]

This remains strict at a spin opening x_(n,-) = 0:
the positive xi displacement gives a positive energy displacement.
Right-endpoint nodes and repeated nodes are permitted. Neither
distinctness of all nodes nor simplicity of all spectral levels
is required.

The only selector change is the positive lower bound in its compact
feasible set. All moments are still those of (L_n,V_n], not of the
smaller node interval in (H12). Taking a numerical approximation
to an old node and moving it inward would generally break exact
moments and is not this prescription.

This is an explicit mathematical selection rule in the same sense
as the original lexicographic rule. It does not claim a terminating
numerical procedure for exact real optimization or the original
ceiling. An effective one-cell alternative is discussed in Section 5.

**Variant needing only beta > 1/2.** One can instead use the original
closed feasible set X_n, maximize its first normalized coordinate,
and then take the lexicographically least vector within that
maximizer set. Lemma H.1 shows max_(X_n) t_1 > 0, and compactness
makes the maximum and subsequent minima attained. This variant
avoids even the beta >= 1 normalization, but (H11)--(H12) make the
allowed interval especially explicit.

## 4. The reserve is uniform in the required parameters

The reserves used in anchor-only-initialization.md are stronger than
(H5). The new selector can therefore be used at every step, not just
at a fixed finite collection of cells.

### 4.1 Fixed B > 0

Keep the actual-B initialization, B^sharp = max(2,B),
T = 5B^sharp, U = 1024B^sharp, and
k = floor(sqrt(aU)). The complete reference bound and initial
upper-half argument give a delta-independent lower reserve

\[
\beta_{\rm init}\ge
 \frac{c_B\,e^{4\sqrt{aU}-k\log6}}{(k+1)^4},
\qquad
\frac{\beta_{\rm init}}{k+2}\longrightarrow\infty
\quad(a\longrightarrow\infty).
\tag{H15}
\]

This is the reserve behind (A15), and equivalently (P25) in
positive-cutoff-gaps.md. It applies to every old row and every
permitted endpoint V in [U,U+1], uniformly for delta in [0,B).
It therefore makes beta >= 1 available with one sufficiently large
a_0^H(B), including the separate delta = 0 threshold prescription.

All later cells are covered by the uniform tail argument below.
The fraction h_n need not have a positive lower bound uniform in
delta or n. Its dependence on M_n has no cost in any exterior or
convergence estimate, because those estimates use the original
full interval, exact moments and total mass.

Thus one common K_0^H(B) works for every delta in [0,B); no reciprocal
delta, B-delta, or node-endpoint separation enters the proof.

### 4.2 Growing b = kappa a

Keep all quantitative choices in Section 4 of
anchor-only-initialization.md, including its sufficient
0 < kappa < kappa_0^A, T = R_0b, U = R_init b, and
k = floor(sqrt(aU)). The initial reserve (A27) gives

\[
\beta_{\rm init}\ge
 \frac{c\,e^{4\sqrt{aU}-k\log6}}{(k+1)^4},\qquad
\frac{\beta_{\rm init}}{k+2}\longrightarrow\infty
\tag{H16}
\]

for each fixed kappa in that range, uniformly in its O(a) old rows.
Hence beta >= 1 requires only an eventual lower bound on a.
The quantitative exp(Cb) inverse/anchor costs, the reference scales,
and the initial-error bracket (A29) are unchanged. In particular,
no fixed-B constant is substituted for a growing-b estimate and
kappa_0^A need not be reduced for this selector change.

### 4.3 All tail fronts in either regime

For k_L = ceil(A_tail(a+L)), the existing reserve is

\[
\beta_{a,L}\ge
 \frac{c\,e^{8\sqrt{aL}}}{(L+1)(k_L+1)^{10}},\qquad L\ge T\ge10.
\tag{H17}
\]

A smooth lower bound for beta_(a,L)/(k_L+1) is
c exp(8sqrt(aL))/((L+1)[C_(A_tail)(a+L)]^11). Its logarithmic
derivative is at least

\[
\frac{4\sqrt a}{\sqrt L}-\frac1{L+1}-\frac{11}{a+L}
 \ge\frac{4\sqrt{aL}-12}{L}>0
\]

for all large a. Its value at L = 10 tends to infinity with a.
Thus beta >= 1, and even beta > k_L+3/2, hold uniformly for every
tail front after one lower-a threshold. This uses the actual invariant
for the new recursion; it does not presume the old node choices.

The original error induction is selector-independent within the
admissible designs. Sections 4 and 6 therefore close together:
the invariant supplies these reserves, the new selector supplies
a feasible exact design, and the same exterior budget preserves
the invariant.

## 5. Can the existing interior-node algorithm be used directly?

Yes, at the one-cell level under its stated input contract. The
[collision-avoiding quadrature theorem](../exact-levels/2026-09-15-discrete-decisions/theory/alternative-collision-avoiding-quadrature.md)
requires exact integer M, exact degree k, effective normalized moment
oracles and physical coordinate map, and beta > k+3/2. It produces
integer-weight support strictly inside (L,V), with total mass M and
all moments matched exactly. Integer weights can be viewed as
repeated unit nodes.

Equations (H15)--(H17) supply the stronger reserve uniformly in the
two regimes. The physical map is

\[
g(t)=|j|+[x_-+(x_+-x_-)t]^2,
\]

which is strictly increasing on (0,1), including at a spin opening.
An empty forbidden list suffices for the present task. The theorem
then gives an alternative interior selector with the same supplied
M, V and moments. Extra avoidance of cross-row energy coincidences
is unnecessary for the first-level conclusion.

The corresponding
[implementation contract](../exact-levels/2026-09-15-discrete-decisions/alternative/selector.md)
treats M as supplied, not as the result of a solved computable-real
ceiling. Its separate global integration proposal changes masses,
degrees and scheduling to eliminate those computational gates.
Those global changes are not needed or imported here: the present
question retains the original exact-mass and schedule prescription.

For arbitrary real B and delta, the asymptotic existence theorem
does not assert computable names for every parameter. The compact
selector (H12) is therefore the minimal choice for the full quantified
statement. The existing effective algorithm is an available stronger
one-cell option when its effective-input promises are supplied.


## 6. Exterior estimates and the infinite recursion are unchanged

The residual is now written

\[
\nu_n=Q_n-\mathbf1_{j=j_n}\mathbf1_{(L_n,V_n]}(e)
                  \rho_{n,j_n}(e)\,d\omega_{j_n}(e).
\tag{H18}
\]

It has zero moments in xi through k_n, including its ordinary mass
and scalar first xi moment. Its total variation still satisfies

\[
\|\nu_n\|_{\rm TV}
 \le M_n+\|\mu_n^{\rm cell}\|_{\rm TV}
 \le2\|\mu_n^{\rm cell}\|_{\rm TV}.
\tag{H19}
\]

The signed continuous part may extend arbitrarily close to L_n;
one still estimates nu_n on the original closed hull [L_n,V_n].
The smaller node interval is not substituted for the residual's
full support or for its Bernstein ellipse.

For v_n = I_(C_n)[(R nu_n)_(<=C_n) d omega], the complete exterior
remains

\[
r_{C_n,j}[\nu_n]
 =(R\nu_n)_j-(Rv_n)_j
   +t(v_n)(R\theta_{C_n})_j
   +t(v_n)\psi^{\rm num}_{C_n,j},
 \qquad e>C_n.
\tag{H20}
\]

All four terms, including the direct remote anchor, obey the same
completion estimates. They require only full support in [L_n,V_n],
exact moments and the TV bound (H19). There is no factor h_n^(-1)
or inverse distance to an endpoint.

Consequently the two initial-error estimates remain distinct and valid:

\[
\log\mathfrak E_{\rm init}
 \le-\tfrac12\sqrt{aU}\log a+O_B(\sqrt a+\log a)
 \quad\hbox{at fixed }B,
\tag{H21}
\]
\[
\log\mathfrak E_{\rm init}
 \le a\sqrt\vartheta
 \left[C_0+C_1\sqrt\vartheta
        -\log\frac{\varepsilon_{\rm ell}}{\sqrt\vartheta}\right]
 +O_\vartheta(\log a),
 \quad \vartheta=R_{\rm init}\kappa,\quad U=\vartheta a
 \quad\hbox{in the growing regime}.
\tag{H22}
\]

The same sufficient kappa range makes the bracket in (H22) negative.
The same tail degree and completion cutoff give the summable bound

\[
\sup_{e>C_L,\ |j|\le e}\frac{|r_{C_L,j}[\nu](e)|}{H_a(e)}
 \le\epsilon(L)=\frac1{64}(2+L)^{-4},\qquad
\sum_{\rm tail\ cells}\epsilon(L)\le\frac1{32}.
\tag{H23}
\]

Reference, initial and tail error budgets close the same invariant.
No initial moment degree, tail degree, cutoff, or endpoint window
needs modification.

All cell cutoffs still exceed the current and previously processed
endpoints. Exact low-band output protects the old atoms and the
cleared continuum; the exterior is continuous. A node at V_n remains
protected when the same row advances to its next cell (V_n,V_(n+1)].
The next selector cannot add another node at that shared endpoint.
Different spin rows may still share an energy; no global
collision-avoidance claim is needed.

The least-front schedule and its tie rule are unchanged. Fronts
advance by at least 1/2 in the tail, so only O(n+1) cells can start
in [n,n+1), the least front tends to infinity, and every bounded
energy band stabilizes after finitely many steps. The new interior
separations h_n may tend to zero without creating an accumulation
point at a finite energy: only finitely many relevant cells and
finitely many nodes in each cell ever contribute to such a band.

For thermal convergence use the same positive comparison measure

\[
d\Lambda_{a,j}^{\rm tail}
 =(\rho^{(1)}_{a,j}+H_a)
   \mathbf1_{e\ge\max(T,|j|)}d\omega_j.
\]

It has finite thermal norm at every t > 0. Since all nodes stay in
(L,V] and have total mass M = mu_cell((L,V]),

\[
\|Q-\mu_{\rm cell}\|_t
 \le(1+e^t)\int_{(L,V]}e^{-te}\,
                         d\Lambda_{a,j}^{\rm tail}(e).
\tag{H24}
\]

The continuous cell regions are disjoint within each row, so the
direct bounds sum. The full exterior norms sum by (H23); the finite
initial corrections and initialized reference have finite thermal
norm as before. Thus the complete modular series converges absolutely
in every positive-temperature norm and uniformly on compact subsets
of the upper half-plane. Exact S and T invariance passes to the
limit. The vacuum, integer spin, positive integer multiplicities
and uncensored support are unchanged.

**What is preserved across selector changes.** At a given current
functional, (H3) chooses the same M and V as the original rule;
(H12) changes only the node design matching those moments.
Later exterior continua can differ between the new and old
selectors, so later cell moments and their selected integers need
not coincide numerically between the two completed runs. The
original mass rule is retained at every step of the new run.
This is not an assertion that two different selectors produce
identical future spectra or identical sequences of all M_n.

## 7. Exact multiplicity at the first level

**Proposition H.2 (half-open anchor-only families).** In Proposition A
of anchor-only-initialization.md, retain the same initial prescribed
atom or threshold, the same mass/endpoint/degree/schedule rules, and
the same completion operators. Use cells (L_n,V_n] and the selector
(H11)--(H13), with the eventual lower-a condition beta_n >= 1.

For fixed B > 0 there is one K_0^H(B) for all delta in [0,B), such that

\[
\widehat E_1=\delta,\qquad d_{\delta,0}=1,\qquad
\widehat E>B\quad\hbox{for every other nonvacuum primary}.
\tag{H25}
\]

For each fixed 0 < kappa < kappa_0^A and all sufficiently large K,
keep the separate unit at b_K = kappa a_K. Then

\[
\widehat E_1=b_K,\qquad d_{b_K,0}=1,\qquad
\widehat E>b_K\quad\hbox{for every other nonvacuum primary}.
\tag{H26}
\]

Both families have every genus-one property of Proposition A.

**Proof of the new first-level assertion.** There are no retained
lattice atoms in the anchor-only initialization. Every initial
quadrature node in every spin row satisfies

\[
e>L_j=\max(B,|j|)\ge B
\]

and every tail node lies above its still larger left front.
For growing b replace B by b in this statement. The only primary
at or below the clearing boundary is therefore the explicitly
prescribed scalar unit (or the separate threshold unit at delta = 0).
Its local output is protected forever. Bounded-band stabilization
rules out any extra boundary atom arising only as an infinite limit.
This proves both exact multiplicities and the strict inequalities.

The boundary conclusion for part (i) is stronger than its former
two-sided bound:

\[
\Delta_1=a_K+b_K,\qquad
\frac{\Delta_1}{c_K}\longrightarrow\frac{1+\kappa}{12}.
\]

At fixed parameters the rest of the discrete spectrum is separated
from the first level. No quantitative lower bound on this next
spacing, uniform in K or in delta, is asserted or needed.

## 8. Correction concerning the original lexicographic selector

The earlier anchor-only note treated a prescribed atom as the way to
restore the original lattice-based upper-gap witness. That prescription
is valid, but it is not necessary if one retains the unmodified closed
lexicographic selector. The existing large reserve also proves that
this selector puts nodes at the left endpoint.

To make the distinction precise, normalize a cell to [0,1] and
suppose beta > 3/2. Since Lambda(t) >= beta and
Lambda(1-t) >= beta, M >= 2 beta > 3. Reserve one unit at zero and set

\[
\Lambda_0=\Lambda-\operatorname{ev}_0.
\]

For p >= 0, write p = m+q with m = min(p) >= 0 and
0 <= q <= Var(p). Then

\[
\Lambda_0(p)\ge(M-1)m+(\beta-1)\operatorname{Var}(p).
\tag{H27}
\]

The residual has positive integer mass M-1, strict positivity and
reserve beta-1 > 1/2. The original quadrature lemma gives exactly
M-1 remaining nodes; adding the reserved zero gives a feasible
M-node vector in the original closed moment fiber. Its lexicographic
minimum must therefore have first coordinate zero.

The actual initial scalar reserve tends to infinity in both regimes.
Accordingly:

- With no prescribed boundary atom, the unmodified closed lex selector
  itself gives a node at b in the growing family, recovering the old
  gap upper bound by a different argument.
- With the separately prescribed unit at b, that same selector adds
  at least one more scalar there once beta > 3/2. It does not give
  multiplicity one.
- The half-open selector of Section 3 excludes those endpoint nodes.
  Keeping the separate prescribed atom now gives exactly one scalar
  at b, as in (H26).

This corrects the claim that a prescribed witness is indispensable
for the unmodified lexicographic construction. It remains the
explicit witness used by the half-open variant in this note. One
must not infer an interior spectrum merely by reinterpreting the old
endpoint-selected vector as belonging to a half-open cell.

## 9. Minimal changes for later integration

| Component | Required change |
|---|---|
| Continuous cell notation | Use I_n = (L_n,V_n]; the absolutely continuous integrals are identical to those on [L_n,V_n]. |
| Mass, endpoint, degree and schedule | Keep the existing exact rules. At the given cell retain M_n, V_n and all moments. |
| Node selector | Normalize xi affinely to t; use h_n from (H11) and the compact feasible set (H12), then the original successive lexicographic minimization. |
| Quadrature justification | Add Lemma H.1. Use beta_n >= 1 for the explicit rational inset, or the max-first-coordinate variant with just beta_n > 1/2. |
| Fixed-B quantifiers | Increase a_0(B), if needed, to have beta_n >= 1 uniformly in delta and all cells. The same actual clearing cutoff B and common K_0^H(B) remain available. |
| Growing-cutoff parameters | Keep kappa_0^A, R_0, R_init, moment degrees, completion cutoffs and error budgets. Only the eventual lower-K requirement may increase. |
| Residual and density update | Replace the cell indicator by that of (L_n,V_n]; keep the entire original continuous cell and all four exterior terms. |
| First-level claim | With the existing prescribed scalar at b_K, upgrade part (i) to multiplicity exactly one; in both regimes all remaining nodes are strictly above the clearing boundary. |
| Scope of the change | This defines a different selector and hence generally a different spectrum. No paper changes or numerical adoption are made in this note. |

There is no new obstruction to either asymptotic regime. The substantive
step is choosing a nonempty compact node domain bounded away from the
left endpoint while matching the unchanged full cell functional.
