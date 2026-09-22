# Positivity-only formulations and integer moment rules

Date: 2026-09-21. Follow-up to
[no-inset-selector.md](no-inset-selector.md).
This note adds research only. It does not change the blueprint, paper,
existing research notes, an adopted selector, or numerical parameters.
No numerical calculation is used.

## 1. Answer and recommended formulation

There is a useful **family-specific theorem with no explicit moment
margin in its statement**. For the actual initial and tail cells, at the
existing sufficiently large parameter values, strict moment positivity
and integer unit-node realizability can be asserted together. The
max-min-then-lex selector then works as before. Section 4 gives a precise
proposition suitable for the main text.

This is a simplification of the statement and organization, not an
elimination of the quantitative argument. The proof that one large-K
threshold covers all spins, all histories and infinitely many growing
degrees still uses the existing density estimates. Positivity of each
individual moment functional, with no further family information,
cannot replace that argument.

There is also a genuinely positivity-only one-cell theorem at degree
one. It is elementary and effective. It does not, by itself, replace
the high-degree infinite recursion. Increasing endpoints, changing
integer masses, or taking smaller cells requires additional control
of the completed corrections. This note separates valid modifications
from steps for which the existing estimates do not close a proof.

Throughout, "the full signed cell moments" means integration over the
entire selected cell, including its negative part and its leftmost
portion. Changing an endpoint changes this functional. Changing the
chosen degree retains all moments through the **new** degree, but does
not retain the old higher moment equations.

## 2. Algebraic constraints that changing the presentation cannot remove

Normalize a cell to t in [0,1] as in (N1) of the preceding note.
Write Lambda(1)=M.

### 2.1 The integer total weight is fixed by the zeroth moment

If

\[
Q=\sum_{\ell=1}^s m_\ell\delta_{t_\ell},\qquad
m_\ell\in\mathbb Z_{>0},\quad 0<t_\ell\le1,
\qquad Q(p)=\Lambda(p)\quad(p\in\Pi_k),
\tag{P1}
\]

then sum m_l=M. Splitting each weight into unit copies gives exactly
M unit nodes. Thus allowing arbitrary positive integer multiplicities
does not relax the prescribed-count problem.

For an unchanged functional one cannot enlarge M, add extra positive
atoms, or clear denominators of real weights while retaining degree
zero. A quadrature for q Lambda represents a scaled functional;
dividing its unit weights by q generally gives noninteger weights.
Scaling the whole partition function would also change the vacuum
multiplicity.

### 2.2 A positive-density obstruction at every integer mass

For any integer M>=1 define a probability beta density with parameters

\[
A_M=\frac1{6M-4},\qquad B_M=\frac{2M-1}{6M-4},
\]

and multiply it by M:

\[
d\mu_M(t)=\frac{M}{\mathrm B(A_M,B_M)}
  t^{A_M-1}(1-t)^{B_M-1}\,dt,\qquad 0<t<1.
\tag{P2}
\]

This is positive throughout the open interval, so integration against
it is strictly positive on every nonzero nonnegative polynomial,
of any finite degree. Nevertheless, the beta moment identities give

\[
\Lambda_M(1)=M,\qquad
\Lambda_M(t)=\frac12,\qquad
\Lambda_M(t^2)=\frac38.
\tag{P3}
\]

Indeed A_M/(A_M+B_M)=1/(2M), and
(A_M+1)/(A_M+B_M+1)=3/4.

For any list of nonnegative unit nodes,

\[
\sum_\ell t_\ell^2\le\left(\sum_\ell t_\ell\right)^2.
\]

The required moments would give 3/8<=1/4. Hence no degree-two
unit-node quadrature exists, even on the closed interval.

This supplies a moving family with M tending to infinity, positivity
at every degree, and no solution for any M. It rules out the inference
"each member is positive and its integer mass grows, so eventually
the prescribed count is enough." It is not a counterexample to the
modular cell family; it identifies what must be proved about that family.

The earlier counterexample in no-inset-selector.md has a closed
solution but forces a zero node. Both obstructions matter: existence
on the closed interval and exclusion of its left endpoint are distinct.

### 2.3 Increasing the degree can make the integer problem impossible

If Q has s distinct nodes and matches a strictly positive functional
through degree k, the polynomial

\[
p(t)=\prod_{\ell=1}^s(t-t_\ell)^2
\]

shows that 2s>k. Otherwise Q(p)=0 while Lambda(p)>0. In particular,

\[
M\ge s\ge\lfloor k/2\rfloor+1
\tag{P4}
\]

is necessary. Strict positivity at higher degrees does not overcome
a count obstruction. A rule that increases k until positivity ceases
is especially unsuitable: a positive density stays strictly positive
at every finite degree, including k>=2M where matching is impossible.

There is a geometric reason for the mismatch. The convex hull of the
closed M-unit-node moment set is exactly M times the ordinary moment
body conv{(t,...,t^k):0<=t<=1}. Positivity inequalities characterize
this convex body, not its generally smaller set of M-unit-node sums.
Family information or a count-sensitive condition is still needed.

## 3. What qualitative positivity does imply

### 3.1 Fixed degree and a fixed normalized functional

Let ell(1)=1 and ell(p)>0 for every nonzero nonnegative p in Pi_k.
The interior-moment argument in no-inset-selector.md gives a positive
representing probability measure on (0,1]. Kane's
[general path-connected design theorem, Theorem 4](https://arxiv.org/html/1112.4900v3#S3)
then supplies some finite N_0(ell,k) such that every integer N>=N_0
has an equal-weight design for ell.

Equivalently, N ell has N unit nodes. This is a qualitative consequence
of positivity, with no numerical margin stipulated as input. For the
original Lambda=M ell, however, it gives integer weights only if the
already fixed M is large enough. The normalized formula
Lambda(p)=(M/N) sum p(t_l) otherwise has fractional weights.

The phrase "choose N sufficiently large" cannot be used while silently
leaving Lambda and its total integer weight unchanged.

### 3.2 A uniform compact-family proposition

**Proposition P.1 (qualitative eventual integer quadrature).**
Fix k. Let S be compact and let s -> ell_s be a continuous family of
normalized degree-k functionals, each strictly positive on the
nonzero nonnegative cone of [0,1]. There is an integer N_0 such that
N ell_s has an N-unit-node representation on (0,1] for every s in S
and every integer N>=N_0. The max-min-then-lex rule gives an attained
selector for all these inputs.

**Proof.** The product of S and the compact set of nonnegative
degree-k polynomials of sup norm one is compact. Strict positivity
makes the minimum of ell_s(p) over this product positive. Lemma N.1
then applies to N ell_s for all sufficiently large N, uniformly in s.
The compact selector proof is unchanged.

This theorem has only qualitative positivity and compactness
hypotheses. The proof still obtains a uniform positive margin, and
the threshold is not specified numerically. It illustrates a valid
way of absorbing a quantitative condition into family structure.

It cannot simply be applied to the current recursion:

- Initial degree grows like sqrt(aU), rather than staying fixed.
  Initial normalized densities can concentrate near their upper end
  as a grows; strict positivity need not persist in a limiting profile.
- Tail degrees grow like a+L, and L ranges over an unbounded set for
  each fixed a. There is no single compact, fixed-dimensional parameter
  space provided by pointwise positivity.
- The family (P2) approaches the boundary of its normalized moment
  body and shows why omitting compact interior control is invalid.

For a variable-degree family, the analogous argument must compare
mass growth with the degree-dependent approach to the boundary.
This is precisely the quantitative work done by the existing estimates.

## 4. A main-text proposition for the actual cell family

The following formulation is the recommended way to remove a separate
sup-norm or variation hypothesis from the main construction.

**Proposition P.2 (integer quadrature for construction cells).**
Assume the reference-density, inverse/anchor and full-completion
estimates of the anchor-only construction. Fix B>0 and use

\[
T=5\max(2,B),\quad U=1024\max(2,B),\quad
k_{\rm init}=\lfloor\sqrt{aU}\rfloor,
\quad k_L=\lceil A_{\rm tail}(a+L)\rceil,
\tag{P5}
\]

with the same sufficiently large universal A_tail and the same
endpoint, completion and scheduling rules.

There is K_0(B), independent of delta in [0,B), such that the following
holds for every K>=K_0(B), every initial cell, and every subsequent
cell after any admissible finite history of exact, protected cell
replacements. The full signed cell functional mathcal L is strictly
positive on nonzero nonnegative polynomials of degree at most the
selected k. At its selected endpoint its mass is a positive integer M,
and there exist positive integer multiplicities and nodes in (L,V]
matching mathcal L on **all** such polynomials, including constants.
Their total multiplicity is M.

The normalized closed moment fiber has a strictly positive attained
maximum of its smallest coordinate. Maximizing this coordinate and
then taking the lexicographically least maximizer defines one exact
packet. These choices can be continued indefinitely with the original
error budgets and genus-one conclusions.

For growing b=kappa a, the same statement holds for each fixed
0<kappa<kappa_0^A and sufficiently large K, using the existing R_0,
R_init, initial degree, and cutoff choices. It does not import
fixed-B constants into that regime.

Here an admissible finite history uses the construction's prescribed
support, degrees and exact moments, with its protected local outputs;
the induction controls the common continuum invariant. The assertion
is uniform over histories satisfying those structural rules, not
merely over cells in one preselected run.

This proposition has no independent quantitative **moment hypothesis**.
Its family membership and sufficiently large parameter requirement are
essential. It must not be paraphrased as the false general implication
"strict positivity and integer mass imply integer quadrature."

### Proof and the quantitative content that remains

For clarity, the proof can be kept in an appendix, but it is recorded
here. Define alpha_k as in (N3) only within the proof.

For fixed-B initial cells the full signed density estimate gives,
uniformly in delta, spin, and the permitted endpoint,

\[
\alpha_{\rm init}\ge
 \frac{c\,e^{4\sqrt{aU}-k\log6}}{(k+1)^3}
       -C_Ba e^{4\pi\sqrt{a(T+1)}}.
\tag{P6}
\]

The gap
4-log6-4 pi sqrt((T+1)/U)>1 implies
alpha_init/(k+1) -> infinity.

For growing b, the corresponding negative mass satisfies
log(2+N_-)<=sqrt(aU)+O_kappa(log a), while the positive term in
(P6) has exponent (4-log6)sqrt(aU). This again yields the same
growth for every fixed permitted kappa.

For tail cells, the signed edge estimate and polynomial peak
estimate give

\[
\alpha_{a,L}\ge
 \frac{c\,e^{8\sqrt{aL}}}{(L+1)(k_L+1)^9}.
\tag{P7}
\]

The negative density term has already been dominated uniformly:
sqrt(aL)/2-6 log(a+L) is increasing for a>12 and its value at L=10
tends to infinity. Using k_L+1<=C(a+L), a smooth lower bound for
alpha_(a,L)/(k_L+1) is

\[
\frac{c\,e^{8\sqrt{aL}}}{(L+1)[C(a+L)]^{10}}.
\]

Its logarithmic derivative is at least

\[
\frac{4\sqrt{aL}-11}{L}>0.
\tag{P8}
\]

Its minimum on L>=10 therefore tends to infinity with a. This is the
step that controls infinitely many fronts and their growing degrees
by one lower-a threshold. Pointwise-in-L eventual positivity would
not suffice.

These estimates give both strict positivity and alpha_k>k-1
simultaneously. Lemma N.1 supplies the exact count, and compactness
supplies the selector. All constants are uniform in the allowed
history because the same reference/initial/tail error budgets close
the invariant after any admissible packet. Induction now constructs
the infinite run without assuming its existence in advance.

Thus the proof of Proposition P.2 relocates and packages quantitative
control. It does not dispense with it. The positivity statement in the
proposition is a useful property of the cell functional; it is not
the only fact used in proving integer realizability.

## 5. Safe changes to endpoint, mass and degree rules

The estimates above have more uniformity than one particular
ceiling prescription needs. This gives an effective formulation
without inventing a new uncontrolled search.

**Proposition P.3 (robust endpoint and degree choices).**
Fix a nonnegative integer q and fixed finite constants A_+>=A_-,
where A_- is large enough for the existing tail completion budget.
In Proposition P.2 one may instead choose

\[
\begin{array}{ll}
V\in[U,U+1],&
k_{\rm init}\le k\le k_{\rm init}+q
       \quad\hbox{on initial cells},\\
V-L\in[1/2,1],&
\lceil A_-(a+L)\rceil\le k\le\lceil A_+(a+L)\rceil
       \quad\hbox{on tail cells},
\end{array}
\tag{P9}
\]

with integer k, provided the chosen endpoint has exact positive
integer mass. After increasing the eventual K threshold, every such
choice has a half-open integer quadrature and the same type of
summable exterior control. The mass, endpoint and degree rules must
be fixed deterministically if a particular spectrum is to be defined.

**Proof.** Initial positivity/count control loses at most the fixed
factor 6^q and polynomial factors in (P6); its strict exponential
margin survives. The initial completion only improves with a larger
moment degree. In the tail, the upper constant A_+ changes only fixed
constants in (P7)--(P8), while the lower constant A_- retains the
exterior suppression. Endpoint estimates were uniform throughout
the stated windows before any integer mass was chosen.

This is a genuine robustness statement. It still derives from
quantitative density and completion estimates. An unrestricted
degree search or unrestricted endpoint growth is not covered.

### 5.1 A computable integer endpoint rule within the same window

Let f(V) be the actual cumulative signed mass and let [v_-,v_+]
be its allowed movable endpoint window. The existing estimates,
after an eventual parameter increase, give f(v_-)>0, strict
monotonicity, and f(v_+)-f(v_-)>2.

For computable data, obtain a prescribed rational enclosure
[q_-,q_+] of f(v_-) of width less than 1/4 and set

\[
M=\lfloor q_+\rfloor+1.
\tag{P10}
\]

Then

\[
f(v_-)<M\le f(v_-)+5/4<f(v_+).
\tag{P11}
\]

There is a unique endpoint V strictly inside the old window with
f(V)=M. A strictly bracketed monotone-root algorithm computes it;
no equality test against an unknown real integer boundary is needed.

This is the rule already examined in the
[alternative global integration audit, Section 2](../exact-levels/2026-09-15-discrete-decisions/theory/alternative-global-integration-audit.md),
here justified for the present asymptotic family by Proposition P.3.
That older audit's numerical tuple, retained lattice, and other
construction changes are not imported.

The rule can increase the old ceiling mass by one and changes the
functional through the new endpoint. The packet still matches the
**whole new cell** exactly. This fixes an endpoint computation issue;
it does not create an independent source of arbitrarily large mass
or remove the quadrature count proof.

A rational-upper buffered tail degree can likewise be kept inside
(P9). Both the lower bound for exterior decay and the upper bound
for quadrature existence must be checked. More moments are not
automatically better for both purposes.

### 5.2 Why unbounded endpoint or mass searches are not a proof

Increasing V changes the normalized moment profile, degree if the
rule depends on V, source total variation and required repair scale.
The qualitative N_0 for one normalized functional cannot be held
fixed during this change.

In the actual family, sufficiently remote upper-half density may
prove positivity or even large reserve for a fixed finite history.
That alone does not control its completed correction on the
intervening energy region, or give one parameter threshold for the
entire future recursion. Larger cutoffs also incur inverse/anchor
costs. A valid rule must establish, together:

1. An integral endpoint and a feasible integer moment packet.
2. Required degree growth and a summable bound for the full correction.
3. Fair progress in every row and protection of previous atoms.
4. Thermal/compact-uniform convergence of the modular functions.

The [remote-prefix bridge note](../exact-levels/2026-09-16-k100-directional-completion/theory/bridge-obligation.md)
explains why sending later corrections sufficiently far away, without
these bounds, is not yet a modular convergence argument.


## 6. A genuine positivity-only theorem at degree one

**Proposition P.4 (affine integer packet).**
Suppose Lambda(1)=M is a positive integer and Lambda is strictly
positive on the nonzero nonnegative affine polynomials on [0,1].
Then

\[
0<\bar t=\Lambda(t)/M<1,\qquad Q=M\delta_{\bar t}
\tag{P12}
\]

matches every degree <=1 moment. Conversely, strict affine
positivity is equivalent to 0<Lambda(t)<M.

The proof is immediate from t and 1-t; every nonnegative affine
polynomial is a nonnegative combination of them. In physical
coordinates put

\[
\bar\xi=\mathcal L(\xi)/M,\qquad
Q=M\delta_{(|j|+\bar\xi^2,j)}.
\tag{P13}
\]

Strict positivity guarantees x_-<bar xi<x_+. The input measure may
be signed. Its mean is inside the interval because of these moment
inequalities, not because a signed measure automatically has an
interior barycenter.

This proposition genuinely dispenses with a quantitative reserve
for the local degree-one problem. With computable moments and
known integer M, the node is computable by arithmetic. It changes
the prescribed moment degree when the original degree was larger;
it is not a quadrature for the discarded higher moments.

### 6.1 A complete fixed-B initial-block variant

The finite initial block admits a useful application, if one also
allows a larger **initial completion cutoff**. This additional change
is made explicit; changing only the degree in the old completion
estimate is not the argument below.

**Proposition P.5 (degree-one initialization with enlarged repair).**
At fixed B>0 retain the original initialization, T, U, initial endpoint
windows and integer mass rules. Use degree one and (P13) on every
initial row. Take one common initial completion cutoff

\[
C_{\rm init}=q(U+1),\qquad
q>\max\{1,(4\pi/7)^2\}
\tag{P14}
\]

with q fixed. For all sufficiently large K, uniformly in
delta in [0,B), the full summed initial exterior error relative
to H_a(e)=exp(7 sqrt(ae)) is at most the original 1/8 budget.
The original high-degree short-cell tail can then be continued.
For example q=4 is permitted. Here q is a cutoff multiplier,
unrelated to the initial degree buffer in Proposition P.3.

**Proof.** The upper-half estimate at degree one proves the required
strict affine positivity uniformly over the initial rows and endpoint
window. The signed low part is included. The new packet has the same
integer mass and first xi moment, and

\[
\|\nu\|_{\rm TV}\le2\|\mu^{\rm cell}\|_{\rm TV},
\qquad t(\nu)=0.
\]

The scalar rank moment also vanishes. Thus the usual four-term
formula for the complete exterior applies.

For C>=2 and source support below C, the manuscript's compact-input
kernel bound, finite-measure inverse bound, and anchor-cost bound
give an absolute constant D with

\[
|r_{C,j}[\nu](e)|
 \le e^{DC}\|\nu\|_{\rm TV}\sqrt e,\qquad e>C,\quad |j|\le e.
\tag{P15}
\]

Polynomial factors in C are absorbed in exp(DC). To check the full
formula, write v=I_C[(R nu)_(<=C)d omega]. The compact-input bound
controls R nu, the measure mapping and inverse control v, and the
same compact-input bound controls Rv and t(v)R theta_C. The direct
remote term t(v)psi_C^num is bounded by the anchor-cost estimate;
on its support e>=2C the factor sqrt(e) can absorb a constant.
No term is dropped and no high-moment cancellation is used in (P15).

At fixed B the sum of initial source variations is bounded by

\[
C_B a(U+1)^2e^{4\pi\sqrt{a(U+1)}}.
\]

For large a, sqrt(e) exp(-7 sqrt(ae)) is decreasing above C.
Consequently the logarithm of the full relative initial error is
at most

\[
(4\pi-7\sqrt q)\sqrt{a(U+1)}
 +Dq(U+1)+O_B(\log a).
\tag{P16}
\]

The coefficient of sqrt(a(U+1)) is strictly negative and U is fixed.
This proves the required budget. Common-cutoff repairs leave the
other initial rows' moment data unchanged.

Later cutoffs only have to protect **processed endpoints**, which
are still at most U+1; they do not have to exceed the previous initial
completion cutoff. Thus the existing tail cutoff and degree rules
remain available. The unchanged invariant proof, with the new
initial 1/8 estimate, supplies all later cells.

The analytic inputs for (P15) are
lem:arithmetic / eq:compact-bound, prop:inverse-M / eq:measure-mapping,
and eq:anchor-cost in the
[recursive manuscript](../../../notes/recursive-torus-spectrum/recursive-torus-spectrum.tex).
They are the same conditional analytic inputs as the other notes.

This variant lowers the number of initial moments and gives a simple
single-location integer packet in each initial row. It requires the
changed cutoff (P14), defines a new spectrum, and leaves the high-degree
tail problem in place. It proves more than merely moving the old
initial reserve lemma to an appendix, but is not a positivity-only
proof of the whole infinite construction.

### 6.2 The corresponding growing-cutoff restriction

For U=R_init kappa a=theta a, the source estimate (A21) gives, with
fixed constants after choosing R_0 and R_init,

\[
\log\sum_{\rm initial}\|\nu\|_{\rm TV}
 \le4\pi\sqrt{a(U+1)}+D_0(U+1)+O_\kappa(\log a).
\]

The term from the initialized anchor fits this bound because
b<=U+1; its exp(C_ref b) cost is included in D_0(U+1).
Using (P15) with (P14) gives

\[
\log\mathfrak E_{\rm init}
 \le-a\sqrt\theta\,g+D_q\theta a+O_\theta(\log a+1),
\qquad g=7\sqrt q-4\pi>0,
\tag{P17}
\]

for a fixed D_q. The same initial budget therefore follows, for
example, if

\[
0<\theta<\min\{1,(g/(2D_q))^2\}
\tag{P18}
\]

and the earlier reference/geometry restrictions are also imposed.
Strict affine positivity follows the same initial upper-half argument.

This supplies a nonempty sufficient growing-cutoff range for the
degree-one initial variant. It does not assert that the old
kappa_0^A, or any prior numerical certificate, survives unchanged.
The constants may make this range less useful than the high-degree
construction. The computation becomes locally simpler while the
global parameter proof does not automatically improve.

### 6.3 A stronger spectral consequence of the mean-node initialization

For sufficiently large parameters, every old-row mean node in
Proposition P.5 lies above T+1, not merely above its cell's left endpoint.
Here is a direct check. For |j|<=T test the affine polynomial

\[
P_j(\xi)=\xi-\sqrt{T+1-|j|}.
\]

The initialized density is positive above T+1. On the upper half
of the initial xi interval, P_j>=c sqrt(U), and its positive
contribution to the integral is at least
c sqrt(U) exp(4 sqrt(aU)). The potentially adverse part is confined
to e<=T+1 and is bounded in absolute value by sqrt(T+1) times the
full continuous total variation there. Its exponential rate is at
most 4 pi sqrt(a(T+1)), up to polynomial factors.

For fixed B, the ratio (T+1)/U<=11/2048 gives a strict exponent gap.
For growing b, U>=16T and the reference-scale condition (A22)
also bounds the anchor exponent by 7 sqrt(aT), below the vacuum
total-variation exponent. Hence the same strict gap holds
eventually. Thus mathcal L_j(P_j)>0 and

\[
|j|+\left(\frac{\mathcal L_j(\xi)}{M_j}\right)^2>T+1.
\tag{P18a}
\]

Old-row tail cells start at endpoints at least U; newly opened rows
have |j|>T. Consequently the only nonvacuum primary at shifted
energy <=T is the prescribed scalar.

In the growing variant, T-b=(R_0-1)kappa a is of order a. A fixed
positive-width window centered at the exact gap
Delta_g=a+b therefore contains no other nonvacuum primary, for all
sufficiently large a. Its full state count can contain the finitely
many allowed descendants of the prescribed scalar and vacuum-module
states at level of order a. The latter number is at most exp(O(sqrt a)),
by the elementary partition-number bound. The prescribed unit
ensures the window count is at least one. For either the all-spin
or complete spin-zero count,

\[
0\le\log N_w(\Delta_g)=O(\sqrt a),\qquad
\frac{\log N_w(\Delta_g)}a\longrightarrow0
\quad(w>0\ {\rm fixed}).
\tag{P18b}
\]

This is an actual difference from a positive order-a near-gap
entropy rate of the old high-degree inset-lex packets, not just
a missing transfer argument. It holds for the new, sufficiently
small-kappa degree-one-initial family. No sharp subleading formula
is claimed; vacuum-module contributions can depend on the window's
location relative to integer levels.


### 6.4 Why degree one throughout the tail is not certified

With the original width-[1/2,1] cells and C_L of order a+L, the
completed-error majorant contains exponential costs in a+L. The
factor 2^(-k_L) from high-order cancellation is what pays for them.
Replacing k_L by one removes this suppression. Positivity cannot
supply it: positivity controls realizability, whereas vanishing
higher moments control the modular completion.

Taking tiny cells with integer mass one is not an automatic cure.
Even granting a positive smooth bulk density rho, a unit-mass cell
has width approximately 1/rho; it cannot be subdivided arbitrarily
while keeping positive integer mass and preserving degree zero.
A mean-node rule has a second-order local quadrature error. In a
region of roughly constant density, the aggregate raw error per unit
energy length has scale rho^(-1): order rho cells, each with error
of order rho^(-2).

The available full completion cost is exp(O(C_L)), with C_L>=L,
whereas for fixed a the reference density has only exp(O(sqrt(aL)))
growth. The resulting type of upper bound

\[
\exp\{D L-O(\sqrt{aL})\}
\tag{P19}
\]

does not tend to zero, let alone prove summability. This is an
obstruction to the **available proof**, not a lower bound on the
actual error or a nonexistence theorem.

At spin openings there is a preceding difficulty: the current
continuum is signed, and the invariant permits a negative edge
layer. Arbitrarily short unit-mass cells need not even satisfy
the affine positivity premise. The original integrated edge estimate
was designed to handle this issue on its stated cell geometry.

Very fine cells also invalidate the old bound on the number of
cells with front in [n,n+1). Their errors would require a new
allocation and summability proof. Increasing a fixed degree to
another fixed degree does not cure the basic exp(DL) versus
exp(O(sqrt L)) mismatch in these estimates; an appropriate growing
degree or sharper completed-operator bound is still needed.

These observations should not be overstated. If a fine-cell scheme
did establish the common invariant, exact integer masses, full
coverage and maximal cell width at most one, then bounded-band
local finiteness and the fixed-B mass-only entropy argument could
still work. Each packet consumes at least one unit of signed mass,
bounded above by the common positive envelope; only finitely many
disjoint such cells fit in a bounded band. For entropy lower bounds,
unions of complete small cells can replace a single width-1/2 cell.
The outstanding issue is proving feasibility and full error control,
not a logical necessity for every cell to have width at least 1/2.

## 7. Effective search and the role of degree growth

An attained max-min selector is an exact definition, not automatically
a computable-real optimization algorithm. Strict positivity alone
does not turn it into one. There is, however, a constructive alternative
for the actual large-parameter family without **supplying** a numerical
reserve to the one-cell algorithm.

### 7.1 A terminating search under an existential regularity promise

For supplied computable moments and exact M,k, enumerate rational
approximate node lists strictly inside (0,1), choose k designated
coordinates, and enumerate rational boxes for them. Freeze the other
M-k coordinates at their rational values. Seek a strict
interval/contraction certificate for

\[
F_r(u)=\sum_{i=1}^k u_i^r+
             \sum_{\ell=k+1}^M v_\ell^r-\Lambda(t^r)=0,
\qquad 1\le r\le k.
\tag{P20}
\]

A rational approximate inverse of the designated Jacobian, a strictly
interior box, and strict self-mapping/contraction inequalities are
finite certificates. They can be checked with increasingly accurate
moment enclosures, and their accepted contraction gives computable
exact nodes. Integer multiplicities are retained by counting repeats.

Dovetail the tests over candidates and precision levels, so a candidate
requiring an undecidable equality cannot block the search. If there
exists an all-interior solution with at least k distinct designated
nodes, their Vandermonde Jacobian is invertible. Rational
approximation and the implicit-function theorem then give a rational
candidate with a strict certificate. The search terminates under
this **regular solution promise**.

The promise is additional content, not a consequence of strict
positivity for general fixed-M inputs.

### 7.2 The actual family supplies the promise, but quantitatively

The estimates (P6)--(P8) imply alpha_k>2k-1 eventually, simultaneously
for all required cells. Choose distinct fixed interior points
s_i=i/(k+1), i=1,...,k, and subtract their unit evaluations. The
remaining functional has integer mass M-k and cone margin at least
alpha_k-k>k-1. The elementary tests t and 1-t also show M>=2 alpha_k,
so M-k>0.

Apply the proof of Lemma N.1 to the path-connected space **(0,1)**,
which has the same closed moment body interior, to obtain the
remaining M-k unit nodes in its open interior. Adding the reserved
s_i gives an all-interior regular solution for the original full
moments. No moments have been discarded or modified in the final sum.

This proves termination of the preceding search for the construction
family, without passing alpha or a prescribed inset to the algorithm.
It still uses a stronger quantitative estimate in the termination
proof. It is another instance of an implicit promise, not a
positivity-only general algorithm.

The list search can be vastly more expensive than a compressed
integer-weight method. The existing
[collision-avoiding algorithm](../exact-levels/2026-09-15-discrete-decisions/theory/alternative-collision-avoiding-quadrature.md)
has an explicit reserve contract and a more structured representation.
Removing the reserve from its displayed inputs does not demonstrate
an efficiency improvement.

The regular-solution search also defines a different selector from
max-min-then-lex. It is not an algorithm for computing that exact
max-min spectrum. Together with (P10), a buffered degree and a
computable fair scheduling rule it is a possible effective variant
for computable parameters; adopting such a variant would require
fixing all these rules and its construction identity.

### 7.3 Rules that test only positivity

One may use positivity as a diagnostic for the selected degree,
but it is not a safe stopping rule by itself:

- Raising k while positivity holds need not stop, and eventually
  violates (P4) for a fixed integer mass.
- Lowering k until positivity holds can leave too few vanishing
  moments for the exterior budget.
- Enlarging M by moving the endpoint changes the target functional
  and its normalized profile, so its required count can move too.
- Testing actual unit-node feasibility or regular certificates
  enforces a stronger condition than positivity, even if no
  norm-margin number is displayed.

The robust family formulation (P9) separates the two jobs: the
lower degree envelope pays for exterior decay, while the upper
degree envelope is compatible with quadrature existence. In the
present estimates these envelopes overlap uniformly. That overlap,
rather than positivity in isolation, is what makes the recursion work.


## 8. Consequences for spectra, entropy and practical computation

All transfer statements below retain the conditional status of the
construction's analytic inputs. A new selector or degree rule generally
produces a new spectrum, even if the first cell has the same mass.

| Option | Gap and genus-one properties | Fixed-B BTZ entropy | Positive-kappa near-gap formulas | Computation |
|---|---|---|---|---|
| State Proposition P.2 and keep the no-inset max-min selector | Unchanged | Existing mass-based leading and logarithmic conclusions transfer | Same limitation already recorded for max-min: old inset-packing formulas do not transfer | No new computational improvement; proof organization only |
| Put the old quantitative proof in an appendix and keep the old inset-lex selector | Exactly the same construction | Exactly the same status as before | The old selector-specific claims retain their own premises and status | No change |
| Use (P10), buffered degrees, or a regular-certificate selector within Proposition P.3 | Preserved after the indicated eventual parameter choices; spectrum changes | Mass/support/history-uniform proofs still apply | Must recheck construction identity; a degree change can affect floor/parity terms, and a selector change can remove endpoint packing | Strict endpoint brackets remove equality gates; integer selection can still be enormous |
| Use degree-one initial packets and enlarged initial completion, Proposition P.5 | Preserved with the original high-degree tail; growing case may require a smaller sufficient kappa range | Fixed initial support and mass bounds remain, so the same bulk counting arguments apply | Section 6.3 proves zero order-a entropy rate for a fixed window centered at the gap; the old inset-packet rate does not survive | Initial moment computation and packet representation become substantially simpler; tail computation remains high-degree |
| Use degree one or arbitrarily fine cells throughout the tail | No complete convergence theorem established here | Conditional counting would survive suitable coverage/invariant bounds, but those bounds are not established for this rule | Not established | Local ease does not certify an effective infinite construction |

### 8.1 Exact first primary and full completion

For every proved option, all new nodes remain strictly above their
own left endpoint. The prescribed scalar stays outside the signed
continuous functional. Thus at fixed B the exact first shifted
energy is delta, with scalar multiplicity one, and all other
nonvacuum primaries have shifted energy >B. For growing b the
prescribed scalar at b has multiplicity one and all other
nonvacuum primaries lie above b.

For (P14)--(P18) this refers to the newly restricted sufficient
parameter range, not to an automatic continuation of an old
numerical tuple. The full threshold convention, all four exterior
terms, bounded-band stabilization, thermal convergence and exact
S/T invariance are retained in the proved variants. No higher-genus
or operator-product conclusion is added.

### 8.2 Entropy precision and construction identity

At fixed B, the initial support stays bounded by U+1 and its total
mass is exp(O_B(sqrt a)), including for Proposition P.5. The tail
still has its common invariant, exact packet masses, full coverage
and protection. Hence the
[fixed-B entropy audit's mass-based results](../fixed-b-entropy-audit-2026-09-19/research-summary.md)
retain their assumptions. For cylinder E=lambda c, w>=2 and w=o(c),
the full spin-zero and all-spin counts have leading rate
2 pi sqrt(lambda/3). Their bounded-remainder logarithmic formulas
also retain the -log a and -(1/2)log a coefficients, respectively,
when stated at the actual upper energy edge.

The high-moment transfer mechanisms for smooth observables and
vanishing partial-cell discrepancy continue on the unchanged
high-degree tail. Precise constants and inverse-c claims keep the
additional hypotheses and outstanding audits recorded in the
existing entropy notes; they do not follow from positivity alone.

The
[positive-kappa near-gap analysis](../large-c-entropy-shared-2026-09-19/packages/positive_kappa_entropy_round2/positive_kappa_entropy_round2/near_gap_and_spin_sectors.md)
uses the original high-degree initial moments and packing at a
specified inset under lexicographic minimization. Moving a lemma
to an appendix preserves that prescription. Changing to max-min,
a regular-certificate selector, or degree-one initial packets
does not. The original gap-window exponential rate, spin-sum
factor, logarithmic term, floor-phase constants and endpoint
conventions require separate verification for each changed
construction. For the degree-one initial variant, Section 6.3 gives
the stronger conclusion that the order-a gap-window rate is zero.
The prescribed exact primary level always has entropy zero; that
fact alone would not determine a finite-window rate.

### 8.3 What becomes easier in actual computation?

The clean main-text family proposition does not reduce the cost of
computing the signed moments. It avoids making a runtime quadrature
routine accept an explicit margin value, but the correctness proof
still supplies the margin existentially and uniformly.

The useful concrete changes are more specific:

- A strictly bracketed integer mass rule avoids undecidable equality
  against a real ceiling boundary.
- Degree-one initialization needs only mass and first xi moment and
  can store one energy with integer multiplicity M per initial row.
  Its full repaired moments and inverse/anchor inputs still have
  to be computed or enclosed.
- A certificate search can terminate on the actual family without
  a margin number as input, but has no efficiency guarantee and
  computes a different selector from max-min.
- A few locally certified degree-one atoms do not certify an
  infinite positive modular spectrum. The earlier
  [K=100 degree-one research](../exact-levels/2026-09-16-k100-low-degree-cell/README.md)
  explicitly distinguishes its local packets from the unresolved
  global continuation at that tuple. The asymptotic variant here
  does not settle that separate numerical problem.

Finite-prefix computability also requires computable parameters,
a specified endpoint/degree rule, and a fair effective scheduling
rule. Arbitrary real B or delta need not have computable names.
None of these changes automatically computes exact ordering and
coincidences in an existing spectrum.

## 9. What should go into the main text?

For the present construction, Proposition P.2 is the smallest change.
It allows the construction section to say:

> For all sufficiently large K, uniformly in the prescribed gap
> parameter, each construction cell has a strictly positive truncated
> moment functional and an exact positive-integer quadrature supported
> in its half-open interval. Its total multiplicity equals the cell's
> integer mass, and all moments through the selected degree are
> preserved. We choose the quadrature by the compact max-min rule.

This statement must cite the **family-specific integer quadrature
proposition**, not a purported general consequence of positivity.
Its proof can establish the necessary degree/count control together
with the existing density and completion estimates.

If the intended claim is stronger -- that the entire proof uses
nothing beyond Lambda(p)>0 about the cell family -- no such result
has been obtained. The moving positive-density counterexample shows
that positivity cannot supply the missing uniform count theorem.
The present construction succeeds because its analytic estimates
give much more than positivity.

The distinctions are:

| Description | Accurate classification |
|---|---|
| No sup-norm/variation bound displayed in the main proposition | Achievable via Proposition P.2 |
| No separate reserve value supplied to a certified search | Achievable on the family, using a quantitative termination proof |
| No polynomial-variation argument anywhere | Already achievable via no-inset-selector.md |
| No quantitative count/interiority control anywhere in the high-degree proof | Not established; neither positivity nor increasing integer mass alone supplies it |
| Pure positivity suffices for local degree-one integer matching | True, Proposition P.4 |
| A simpler finite initial block followed by the old high-degree tail | Proved asymptotically in Proposition P.5, with a changed initial repair cutoff |
| Positivity-only degree-one infinite recursion | Not proved by the available completed-error estimates |

The overall proof is shortest if it retains the existing density
estimates and packages them into Proposition P.2. A new endpoint
search or an all-tail low-degree construction would introduce more
proof obligations. Degree-one initialization is a substantive
computational alternative, but it should be adopted only as an
explicitly different construction with its own cutoff and parameter
statement.

## 10. Scope and verification record

This note proves the one-cell obstructions and qualitative lemmas,
formulates the family-specific and robust-rule propositions, and
derives the degree-one initial-block estimate from the same compact
kernel, inverse and anchor bounds used by the project. It does not
re-audit the upstream canonical kernel identification or certify
numerical lower thresholds.

The main dependencies are:

- [No-inset selector, Sections 2--4 and 6--7](no-inset-selector.md):
  direct half-open prescribed-count theorem, uniform density margins,
  full correction and entropy transfer.
- [Anchor-only initialization, Sections 3--6](anchor-only-initialization.md):
  fixed/growing source estimates, reference invariant, endpoint windows,
  full four-term correction, tail budget and convergence.
- [Recursive manuscript](../../../notes/recursive-torus-spectrum/recursive-torus-spectrum.tex):
  compact-input bound, measure inverse and quantitative anchor cost.
- [Discrete-decision integration audit](../exact-levels/2026-09-15-discrete-decisions/theory/alternative-global-integration-audit.md):
  strictly bracketed mass and buffered-degree ideas; its old numerical
  member and retained-lattice construction are not adopted here.
- [Fixed-B entropy audit](../fixed-b-entropy-audit-2026-09-19/research-summary.md)
  and [near-gap source](../large-c-entropy-shared-2026-09-19/packages/positive_kappa_entropy_round2/positive_kappa_entropy_round2/near_gap_and_spin_sectors.md):
  separation of history-uniform counting from selector-specific packing.

Only this new research note is added. No blueprint, manuscript,
existing research note or numerical output is edited.
