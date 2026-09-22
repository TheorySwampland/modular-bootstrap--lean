# A half-open selector without an inset or polynomial-variation reserve

Date: 2026-09-20. Supplement to
[half-open-cells.md](half-open-cells.md), especially its Section 3.
This is a research-level alternative selector and proof, with no numerical
calculation, implementation adoption, or change to the paper.

**Conclusion.** Yes: the current density estimates imply a sufficient
condition that gives exactly the already chosen integer M unit nodes in
(0,1], matching the **original signed cell's entire degree <= k functional**.
One can then maximize the smallest node in the original compact closed
moment fiber, and break ties lexicographically. Every optimization is
attained and the resulting smallest node is strictly positive.

There are two different improvements to distinguish. Using this selector
with Lemma H.1 of the preceding note only removes the inset from the
construction's displayed definition; that proof still uses an inset and a
polynomial-variation reserve. The argument below instead uses a sup-norm
cone margin and Kane's general path-connected design theorem. It does not
use a polynomial-variation lower bound or an inward-support estimate,
even in its proof. It does retain a quantitative condition sufficient for
the **prescribed number** of equal-weight nodes. Mere positivity cannot
replace that condition; Section 5 gives an absolutely continuous
counterexample.

All statements are conditional on the same inverse, anchor, density and
completion estimates already used in the preceding research notes.

## 1. Keep the signed functional, mass, endpoint and degree

For a cell I=(L,V] in spin j put

\[
x_-=\sqrt{L-|j|},\quad x_+=\sqrt{V-|j|},\quad d=x_+-x_->0,\qquad
t=\frac{\xi-x_-}{d}.
\]

The normalized signed functional is

\[
\Lambda(p)=\int_{(L,V]}
 p\!\left(\frac{\sqrt{e-|j|}-x_-}{d}\right)
 \rho_j(e)\,d\omega_j(e),\qquad p\in\Pi_k.
\tag{N1}
\]

Here Pi_k is the real polynomial space of degree at most k, with k>=1
as in the recursion. The continuous input is atomless at the cell
endpoints; its possible spin-edge singularity is integrable. Thus these
are also the moments of the original closed cell. Pre-existing atoms,
including the prescribed low scalar, are excluded from this functional.

Keep the endpoint rule and its already selected exact mass

\[
\Lambda(1)=M\in\mathbb Z_{>0}.
\tag{N2}
\]

Neither the interval nor the signed measure is trimmed. No extra mass,
extra moment, or buffered degree is used. Affine normalization preserves
the space of moment equations through degree k.

Define the sup-norm cone margin

\[
\alpha_k(\Lambda)=
 \min_{\substack{p\in\Pi_k,\ p\ge0\ {\rm on}\ [0,1]\\
                         \|p\|_{\infty,[0,1]}=1}}\Lambda(p).
\tag{N3}
\]

The minimizing set is compact in a finite-dimensional polynomial space.
In practice it is enough to certify a lower bound for alpha; neither
the selector nor the recursion needs to evaluate this minimization.

The replacement sufficient condition is

\[
\boxed{\quad \alpha_k(\Lambda)>k-1. \quad}
\tag{N4}
\]

For k=1 this means strict cone positivity. For larger k it is a
quantitative condition, and is not claimed to be necessary or to improve
the original variation criterion for every individual cell. The actual
initial and tail cells have alpha/(k+1) tending uniformly to infinity,
so this change costs at most an eventual large-K threshold.

## 2. Direct existence on the half-open interval

**Lemma N.1.** Conditions (N2)--(N4) imply that there are exactly M nodes,
counting repetition,

\[
t_1,\ldots,t_M\in(0,1],\qquad
\sum_{\ell=1}^M p(t_\ell)=\Lambda(p)\quad(p\in\Pi_k).
\tag{N5}
\]

**Proof: positive representation without a support cutoff.**
Let Gamma(t)=(t,t^2,...,t^k) and let
y=(Lambda(t),...,Lambda(t^k))/M. Strict positivity on every nonzero
nonnegative polynomial implies

\[
y\in\operatorname{int}\operatorname{conv}\Gamma([0,1]).
\tag{N6}
\]

Indeed, separation would contradict positivity if y were outside this
compact convex body; a supporting hyperplane would give a nonzero
nonnegative polynomial with zero functional if y were on its boundary.
The body has full dimension k, by the Vandermonde property.

The convex set D=conv Gamma((0,1]) is dense in this body. A full-dimensional
convex set contains the interior of its closure. One elementary
justification is to surround an interior point by a small simplex in
the closure, approximate its vertices by points of D, and retain the
point in the interior of the perturbed simplex. Consequently y belongs
to D itself, not just to its closure. It has a finite positive convex
representation by points of (0,1]. This supplies a Borel probability
measure sigma on X=(0,1] with

\[
\int_X p\,d\sigma=\Lambda(p)/M\qquad(p\in\Pi_k).
\tag{N7}
\]

This is only an auxiliary representing measure for the same moments.
It is not obtained by taking the positive part of the signed cell.

**Proof: prescribed count.** The external input is Kane's
[Theorem 4, *Small Designs for Path Connected Spaces and Path Connected
Homogeneous Spaces*](https://arxiv.org/html/1112.4900v3#S3).
For a path-connected space, a probability measure and a finite-dimensional
space of bounded continuous functions, write d_0 for the dimension of the
mean-zero function space and

\[
\mathcal K=\sup_{\substack{f\ne0\\ \int f\,d\sigma=0}}
                 \frac{\sup_X f}{|\inf_X f|}.
\]

The theorem gives an equal-weight design of every integer size
N>(d_0-1)(mathcal K+1). Its hypotheses do not require compact X or a
full-support measure; repeated nodes are allowed.

In our application d_0=k. If f is a nonzero mean-zero polynomial, strict
cone positivity ensures sup_X f=b>0 and inf_X f=-a_f<0. The suprema and
infima agree with those on the closed interval, whether attained in X
or not. Apply (N3) to f+a_f:

\[
M a_f=\Lambda(f+a_f)\ge\alpha_k(\Lambda)(a_f+b),\qquad
\mathcal K+1\le\frac{M}{\alpha_k(\Lambda)}.
\tag{N8}
\]

For k>=2, (N4) therefore gives

\[
(k-1)(\mathcal K+1)\le
 \frac{(k-1)M}{\alpha_k(\Lambda)}<M.
\]

Take N=M in the theorem; multiplying its probability moment equations
by M proves (N5). For k=1 no general theorem is needed: take every node
equal to Lambda(t)/M, which lies strictly between zero and one by
positivity of t and 1-t. This completes the proof.

This proof uses the general topological theorem, rather than the
interval theorem involving variation. It never estimates polynomial
total variation, nor does it choose an inward distance.

## 3. An explicit selector whose extrema are attained

Given the original real moments, form the **closed** ordered fiber

\[
\mathcal X=
 \left\{\boldsymbol t\in[0,1]^M:
 t_1\le\cdots\le t_M,\quad
 \sum_{\ell=1}^M t_\ell^r=\Lambda(t^r),\quad 1\le r\le k\right\}.
\tag{N9}
\]

It is compact. Lemma N.1 makes it nonempty and supplies an element
with strictly positive first coordinate. Define

\[
r_*=\max_{\boldsymbol t\in\mathcal X}t_1>0,\qquad
\mathcal X_*=\{\boldsymbol t\in\mathcal X:t_1=r_*\}.
\tag{N10}
\]

Choose the lexicographically least vector in mathcal X_*. More explicitly,
successively minimize t_2, t_3, ..., t_M over the remaining minimizer
set. Each set is nonempty and compact, and all coordinates together
specify a unique vector. For M=1 no tie-breaking step is needed.

Then output the unit atoms

\[
e_\ell=|j|+(x_-+dt_\ell)^2,\qquad
Q=\sum_{\ell=1}^M\delta_{(e_\ell,j)}.
\tag{N11}
\]

They satisfy L<e_l<=V, including at a spin opening x_-=0. Repeated nodes
and right-endpoint nodes are allowed. Degree zero is matched by the
count M, and all higher required moments by (N9).

The selector has no user-chosen inset and requires no uniform lower
bound on r_*. Its positivity is a theorem, not an assumption in its
definition. The optimization is over compact sets, rather than a
possibly unattained lexicographic infimum over (0,1]^M.

This is an exact mathematical selector in the same sense as the original
compact lexicographic rule. It is not a claim of a terminating algorithm
for exact optimization with arbitrary real moment data, and does not
solve the separate computable-real ceiling issue in the endpoint rule.

## 4. Verification directly from existing density estimates

The following verification does not infer (N4) from an old variation
reserve. It uses the underlying density estimates themselves.

### 4.1 Elementary polynomial estimates used instead

For a nonnegative degree-k polynomial on an interval J of length d,
write S=max_J p. The usual derivative bound, or the Chebyshev coefficient
proof already available in the project, gives

\[
\int_J p\,d\xi\ge\frac{c\,d}{(k+1)^3}S.
\tag{N12}
\]

For example, a derivative bound C(k+1)^3 S/d guarantees a one-sided
neighborhood of a maximum on which p>=S/2. The displayed, deliberately
non-sharp power suffices.

If J_+ is the upper half of J and S_+=max_(J_+)p, Chebyshev extrapolation
from J_+ to J gives

\[
S\le C6^k S_+,\qquad
\int_{J_+}p\,d\xi\ge\frac{c\,d}{(k+1)^3}S_+.
\tag{N13}
\]

The extrapolation maps the far endpoint to -3, and
3+sqrt(8)<6. These are sup-norm and integral estimates, not
polynomial-variation estimates.

In particular, if the signed density is at least q_+>0 on J_+, and
its total negative mass is at most N_-, then

\[
\boxed{\quad
\alpha_k(\Lambda)\ge
 \frac{c\,q_+d}{6^k(k+1)^3}-N_-.
\quad}
\tag{N14}
\]

This follows by bounding the positive upper-half contribution below
and the negative contribution by -N_- S. Positive mass elsewhere may
be discarded. Here N_- is the negative **measure mass**, not a
polynomial-variation reserve; the total-variation estimates for signed
measures and residuals remain in use throughout the construction.

### 4.2 Initial cells at fixed B>0

Keep exactly

\[
B^\sharp=\max(2,B),\quad T=5B^\sharp,\quad U=1024B^\sharp,\quad
L_j=\max(B,|j|),\quad k=\lfloor\sqrt{aU}\rfloor.
\]

For V in [U,U+1], the upper-half xi density and interval length used
in (A15) of [anchor-only-initialization.md](anchor-only-initialization.md)
give q_+ d>=c exp(4 sqrt(aV)). All possible negative mass is below
T+1, and the full continuous bound (A14), including direct anchor
output, gives

\[
N_-\le C_B a e^{4\pi\sqrt{a(T+1)}}.
\]

Thus

\[
\alpha_{\rm init}\ge
 \frac{c\,e^{4\sqrt{aU}-k\log6}}{(k+1)^3}
       -C_Ba e^{4\pi\sqrt{a(T+1)}}.
\tag{N15}
\]

The constants are uniform in delta in [0,B), in old spin rows, and in
the allowed endpoint V. Since

\[
4-\log6-4\pi\sqrt{(T+1)/U}>1,
\]

the second term is eventually less than half the first and

\[
\frac{\alpha_{\rm init}}{k+1}\longrightarrow\infty.
\tag{N16}
\]

Only a lower threshold on a changes. The original movable endpoint
window, integer mass selection and degree remain intact. No reciprocal
delta or B-delta enters this argument.

### 4.3 Initial cells with growing b=kappa a

Use precisely the choices (A22)--(A30) of the anchor-only note:
T=R_0b, U=R_init b, k=floor(sqrt(aU)), and the same sufficient
0<kappa<kappa_0^A. Their quantitative growing-cutoff estimates, rather
than any fixed-B constants, imply

\[
\log(2+N_-)\le\sqrt{aU}+O_\kappa(\log a).
\]

The same upper-half estimate gives

\[
\alpha_{\rm init}\ge
 \frac{c\,e^{4\sqrt{aU}-k\log6}}{(k+1)^3}-N_-.
\tag{N17}
\]

The positive exponential rate 4-log6 is greater than 1. Hence (N16)
holds also in this regime, uniformly across its old rows for each
fixed permitted kappa. No reduction in kappa_0^A or change in R_init
is needed for this selector. This is still an eventual statement,
not a new explicit numerical K certificate.

### 4.4 All tail cells, including spin openings

Keep k_L=ceil(A_tail(a+L)), L>=T>=10, and 1/2<=V-L<=1.
The original xi interval length obeys

\[
\frac1{4\sqrt{L+1}}\le d\le1.
\]

The invariant and the spin-edge density estimate imply the signed
polynomial bound (A34)

\[
\mathcal L(p)\ge\frac1{\sqrt{L+1}}
 \left[\frac{c\,e^{8\sqrt{aL}}}{(k_L+1)^6}
            -C e^{7\sqrt{a(L+1)}}\right]\int_Jp\,d\xi.
\tag{N18}
\]

This bound is independent of polynomial variation. Its edge factor
can be verified using (N12): at most half of int_J p lies in the
leftmost interval of length c d/(k+1)^3. On the rest, xi is at least
c d/(k+1)^3 because x_->=0. Therefore

\[
\int_J \xi^2p\,d\xi\ge
 \frac{c\,d^2}{(k+1)^6}\int_Jp\,d\xi.
\]

Combining this with the lower density
c sqrt(L) xi^2 exp(8 sqrt(aL))
minus C L^(-1/2) exp(7 sqrt(a(L+1))) yields (N18).
Thus no strictly positive pointwise density at a spin opening is
being assumed.

The negative term in the bracket is eventually at most half the
positive term, uniformly for L>=10. Indeed its exponential advantage
is at least exp(sqrt(aL)/2), which dominates (k_L+1)^6 uniformly.
To see the uniformity explicitly, the function
sqrt(aL)/2-6 log(a+L) has derivative
sqrt(a)/(4 sqrt(L))-6/(a+L)>0 when a>12; its value at L=10
tends to infinity with a.
Applying (N12) to the positive bracket in (N18) now yields

\[
\alpha_{a,L}\ge
 \frac{c\,e^{8\sqrt{aL}}}{(L+1)(k_L+1)^9}.
\tag{N19}
\]

A smooth lower bound for alpha_(a,L)/(k_L+1) is

\[
\frac{c\,e^{8\sqrt{aL}}}
     {(L+1)[C_{A_{\rm tail}}(a+L)]^{10}}.
\]

Its logarithmic derivative in L is at least

\[
\frac{4\sqrt a}{\sqrt L}-\frac1{L+1}-\frac{10}{a+L}
 \ge\frac{4\sqrt{aL}-11}{L}>0
\]

for all sufficiently large a. Its value at L=10 tends to infinity.
This proves (N4) simultaneously for every tail front, rather than
only for a finite set of cells.

Together with (N16), one sufficiently large K_0(B) works for every
delta in [0,B) at each fixed B>0. Uniformity as B tends to zero is
neither asserted nor needed. In the growing regime the same eventual
quantifier holds for every fixed kappa in its existing sufficient range.

## 5. Why positivity and a new selector alone are insufficient

Consider the positive, integrable density on (0,1)

\[
d\mu(t)=\frac4\pi\sqrt{\frac{1-t}{t}}\,dt.
\]

Its first three moments, obtained from the beta integral, are

\[
\Lambda(1)=2,\qquad \Lambda(t)=\frac12,\qquad
\Lambda(t^2)=\frac14.
\tag{N20}
\]

It is strictly positive on every nonzero nonnegative polynomial:
the density is positive throughout (0,1). In particular its truncated
degree-two moment vector is in the interior of the positive moment body.

Nevertheless two unit nodes matching (N20) must satisfy

\[
t_1+t_2=\frac12,\qquad t_1^2+t_2^2=\frac14,
\qquad 2t_1t_2=(t_1+t_2)^2-(t_1^2+t_2^2)=0.
\]

The only ordered closed-interval solution is (0,1/2). There is no
solution in (0,1]^2, and maximizing the smallest node gives zero.
Positive weighted representation on the open interval does not
imply a unit-weight representation with the prescribed count.

Here (N4) fails: for k=2 the polynomial p=t^2 already gives
alpha<=1/4<1. This example does not assert that (N4) is necessary.
It proves that **some additional prescribed-count control cannot be
discarded on the basis of strict positivity alone**.

Likewise, even when both selectors are admissible they can give
different spectra. For Lambda(p)=2 int_0^1 p(t)dt and k=1, the old
inset lexicographic selector gives (h,1-h), whereas the new max-min
selector gives (1/2,1/2). Mass, endpoint and all required moments
are identical; exact levels and multiplicities are not.

## 6. Recursion, exterior bounds and first-level protection

For the new node measure Q_n the residual is still

\[
\nu_n=Q_n-\mu_n^{\rm cell},\qquad
\|\nu_n\|_{\rm TV}\le M_n+\|\mu_n^{\rm cell}\|_{\rm TV}
                 \le2\|\mu_n^{\rm cell}\|_{\rm TV}.
\tag{N21}
\]

It has all xi moments through k_n equal to zero. Its signed continuous
part occupies the full original cell. Every completion estimate uses
the original closed hull [L_n,V_n], not the smaller range occupied by
the selected nodes.

Writing v_n=I_(C_n)[(R nu_n)_(<=C_n)d omega], retain the complete exterior

\[
r_{C_n,j}[\nu_n]
 =(R\nu_n)_j-(Rv_n)_j+
       t(v_n)(R\theta_{C_n})_j+
       t(v_n)\psi^{\rm num}_{C_n,j}.
\tag{N22}
\]

In particular, the direct remote-anchor term remains present. The
initial and short-cell completion bounds depend on support, exact
moments and (N21), with no inverse power of the smallest-node distance.
They therefore have exactly the same budgets as (H21)--(H23).
The same induction supplies the density estimates in Section 4,
and these estimates supply an admissible selector at the next step.

The endpoint windows, ceiling prescription, degrees, least-front
schedule and completion cutoffs are unchanged **as rules**. For a given
current functional, M and V are unchanged as values as well. Initial
cells in different old rows do not modify one another's moment data
through the common initial cutoff. Later exteriors generally differ,
so later moment functionals, selected endpoints and masses can differ
between two full runs. Equality of the entire future sequence of M_n
or V_n is neither claimed nor generally expected.

Local output still preserves previously placed atoms and cleared bands.
The least front escapes every bounded energy band, which consequently
stabilizes after finitely many steps. Thermal absolute convergence and
compact-uniform modular convergence use the same summable estimates.
Thus the new spectrum retains the unique vacuum, uncensored support,
integer spin, nonnegative integer multiplicities, local finiteness,
thermal convergence at every positive temperature, and exact genus-one
S and T invariance.

With the existing prescribed scalar kept separate, the first-level
conclusions are unchanged from Proposition H.2:

\[
\begin{array}{ll}
B>0\ {\rm fixed}:&
\widehat E_1=\delta,\quad d_{\delta,0}=1,\quad
\widehat E>B\ \hbox{for every other nonvacuum primary},\\[2mm]
b_K=\kappa a_K:&
\widehat E_1=b_K,\quad d_{b_K,0}=1,\quad
\widehat E>b_K\ \hbox{for every other nonvacuum primary}.
\end{array}
\tag{N23}
\]

The delta=0 unit is the separately initialized scalar threshold.
No origin atom is passed through the positive-energy inverse.
These conclusions do not require a uniform lower bound on the
spacing above the prescribed scalar.


## 7. Which spectrum and entropy conclusions transfer?

The new selector defines a generally different spectrum. Preserving the
hypotheses of an entropy argument is the reason a conclusion transfers;
equality of moment data in a single cell is not equality of all final
level counts.

### 7.1 Fixed-B entropy based on masses and short-cell support

The conditional counting hypotheses C1--C4 in the
[fixed-B entropy audit, Section 2](../fixed-b-entropy-audit-2026-09-19/research-summary.md)
are all retained: bounded initial support and exp(O_B(sqrt a)) initial
mass, complete short-cell coverage of each tail row, the common density
invariant for every admissible history, exact packet mass/support, and
protection with bounded-band stabilization.

Consequently, in the same conditional sense as those notes, the
leading BTZ result is unchanged. For cylinder energy E=lambda c_K,
w_K>=2 and w_K=o(c_K),

\[
\frac{\log N^{J=0}_{w_K,K}(\lambda c_K)}{c_K},
\quad
\frac{\log N^{\rm all}_{w_K,K}(\lambda c_K)}{c_K}
\ \longrightarrow\ 2\pi\sqrt{\frac{\lambda}{3}}.
\tag{N24}
\]

These are full state counts, including descendants and multiplicities.
Uniformity on compact positive lambda intervals and delta in [0,B)
is retained. One is not assuming that the tail cells in two histories
have identical endpoints; the estimates are uniform over those histories.

The same mass-only argument also retains its logarithmic precision.
Set Y=E+w+1/12 and F_a(Y)=4 pi sqrt(aY). For w>=2 and Y/a in a fixed
positive compact set, the audited bounds are

\[
\log N_w^{J=0}=F_a(Y)-\log a+O(1),\qquad
\log N_w^{\rm all}=F_a(Y)-\tfrac12\log a+O(1).
\tag{N25}
\]

Their O(1) terms are bounded remainders, not specified limiting
constants. When the window grows, its upper edge Y must be retained;
replacing Y by the window center can lose terms larger than log a.

### 7.2 Refinements using high moments

There is also a selector-independent comparison mechanism, beyond
whole-cell mass. For a positive bulk cell measure mu of mass M and
any function f on the cell,

\[
\left|\int f\,d(Q-\mu)\right|
 \le2M\inf_{p\in\Pi_k}\|f-p\|_\infty.
\tag{N26}
\]

For a signed cell replace 2M by M+||mu||_TV; the cancellation is
unchanged. Thus smooth polynomial-approximation transfer uses the
same support, mass and moments for every selector.

The fixed-B audit's D0a partial-cell CDF argument similarly uses
high moments and bounded normalized positive bulk density. Its
O(k^(-1/4)) vanishing discrepancy, including boundary atoms of
closed windows, transfers to this selector. Therefore changing
selector does not itself obstruct the conditional fixed-window
prefactor or smooth-refinement routes.

This observation does not newly verify the entire precise-prefactor,
spin-sum, descendant, or inverse-c analyses. Preserve their recorded
status in the [fixed-B audit, Section 5](../fixed-b-entropy-audit-2026-09-19/research-summary.md)
and the [inverse-c note](../large-c-entropy-shared-2026-09-19/packages/kappa_zero_inverse_c_analysis/inverse_c/inverse_c_universality.md).
In particular, a sharp-window comparison of order 1/a, when justified,
does not determine a selector-independent coefficient at that order.
An actual coefficient or convergence claim for the old lex selector
cannot be assigned to the new selector.

In the growing-cutoff family, short-cell bulk arguments only transfer
in their previously established region above the long initial block,
for example e/a>R_init kappa with a fixed positive margin. Substituting
B=kappa a into the fixed-B theorem is not justified.

### 7.3 Endpoint and near-gap entropy tied to the old selector

Two existing kinds of results must be distinguished from (N24)--(N26).

First, the
[older closed-lex entropy argument](../entropy-btz-2026-09-15/README.md)
forces many nodes exactly at the left endpoint. It is not an argument
about this new half-open selector.

Second, the current inset-lex prescription itself has more recent
conditional near-gap results. Section 3 of the
[positive-kappa near-gap analysis](../large-c-entropy-shared-2026-09-19/packages/positive_kappa_entropy_round2/positive_kappa_entropy_round2/near_gap_and_spin_sectors.md)
fixes h_J=1/[64M_J(k+1)^3], then uses lexicographic minimization to pack
nodes at that particular inset. It identifies their large multiplicity
through the removable endpoint weight (Christoffel capacity).

Maximizing the smallest node is a different optimization problem.
It gives no such packing statement at that fixed inset. Accordingly,
the old inset packet's exponential rate, the associated spin-sum
factor, the zero-log fixed gap-window formula, and its strict
upper-boundary convention **do not automatically transfer**.
They remain conclusions of the old prescription, subject to their
original conditions; the new spectrum's near-gap window requires a
new analysis.

The separately prescribed primary at the exact gap still has
multiplicity one, hence its exact primary-level entropy is zero.
This does not determine the entropy in an O(1) window above the gap,
nor the exact multiplicities of other levels.

## 8. What is removed, and what is only relocated?

| Proposed change | What is actually achieved |
|---|---|
| Keep the old inset-lex rule, place its definition/proof in an appendix | Presentation changes only. The selected spectrum, inset and reserve argument remain the same. |
| Use max-min then lex, justify it by the old inward-support Lemma H.1 | No inset occurs in the selector's definition, but the proof still introduces one and uses a polynomial-variation lower bound. The selected spectrum can change. |
| Use max-min then lex with Lemma N.1 and the density verification here | Neither the selector nor this existence proof uses an inward distance or a polynomial-variation reserve. The genuinely different sufficient condition is alpha_k>k-1. |
| Assume only positivity, or assert that max-min is automatically positive | Invalid with M fixed; (N20) is an explicit counterexample. |

The last two distinctions matter. This note genuinely removes the
**specific** variation condition and the inward-support argument
from this proof route. It does not remove quantitative control on
the moment functional. The cone margin, the degree/count comparison,
and the polynomial peak/extrapolation estimates are substantive
replacement ingredients. Calling the result “no reserve needed”
would be incorrect.

Likewise, moving a lemma to an appendix does not establish that its
hypotheses are unnecessary. Here the change is mathematical: a
different design theorem is applied directly to the half-open space.
No added free parameter is hidden in the recursion, but a different
canonical spectrum is selected.

## 9. Minimal lemma changes for any later integration

No paper files are changed by this note. The corresponding amendments
would be:

| Existing component | Replacement or retained statement |
|---|---|
| Signed-cell unit quadrature lemma formulated with polynomial variation | Add Lemma N.1 with (N2)--(N4), positive representation on (0,1], and the dimension-k application of Kane Theorem 4. |
| Inward-support Lemma H.1 and rational inset H11 | Unneeded in this proof route; retain only as an alternative proof/selector if desired. |
| Compact selector H12 | Replace by the original closed moment fiber (N9), max-min (N10), and lexicographic tie breaking. |
| Initial reserve availability | Certify (N15) or (N17) directly from the existing upper-half density and negative-mass bounds. No degree or endpoint change. |
| Tail reserve availability | Use the edge factor in (N18), then prove (N19) and its uniform alpha/(k+1) growth. |
| Ceiling, endpoint, schedule, degrees and completion cutoffs | Keep the exact existing rules. Increase only eventual lower-K thresholds if needed. |
| Full exterior and convergence lemmas | No analytic change; retain all four exterior terms and the full original residual support. |
| Gap and multiplicity proposition H.2 | Same result, with this selector and its sufficient condition in the hypotheses. |
| Fixed-B mass-based entropy statements | Retain the results and their existing conditional status, verifying the same history-uniform assumptions. |
| Selector-specific endpoint/near-gap claims | Record the construction identity explicitly; do not transfer the inset-packing proof to max-min. |
| Effective-computation scope | Keep the distinction between an attained mathematical selector and a terminating exact numerical algorithm. |

The affirmative conclusion concerns the present asymptotic families,
where the density estimates prove (N4) for every required cell.
It does not assert that every strictly positive signed-cell functional
admits a prescribed-count half-open quadrature, or that the new
selector reproduces the old microscopic spectrum.
