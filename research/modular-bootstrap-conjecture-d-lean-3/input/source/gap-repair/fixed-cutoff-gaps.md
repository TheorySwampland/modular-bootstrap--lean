# Exact prescribed gaps below an arbitrary fixed cutoff

Date: 2026-09-17. This generalizes [subtwo-gaps.md](subtwo-gaps.md)
from cutoff 2 to every fixed real cutoff B >= 2.

The later [positive-cutoff supplement](positive-cutoff-gaps.md) extends
the actual clearing cutoff to every fixed B > 0. It supplies the
small-B inverse and anchor arguments and the initial completion lemma
with lower endpoint below 2, without clearing a larger band instead.

**Result.** The proposed construction works, conditional on the same
analytic inputs as the project's recursive manuscript. For every fixed
B >= 2, one sufficiently large K_0(B) works for all delta in [0,B).
The first shifted energy is exactly delta, with one scalar primary;
every other nonvacuum primary has shifted energy at least B. The proof
below includes the direct remote-anchor terms, the uniform tail estimates,
and convergence of complete modular outputs.

This is an asymptotic analytic extension. It does not give a numerical
value of K_0(B), compute new moment vectors or spectra, certify an
effective selector for arbitrary real parameters, or independently verify
the inherited analytic inputs. The older checks.json predates this proof.
The manuscripts and the adopted numerical construction are unchanged.

## 1. Statement, conventions, and imported inputs

Use e = Ehat = Delta - a, a = (c - 1)/12, and c_L = c_R = c.
For the central-charge sequence, a_K = 100K/31 and c_K = 12a_K + 1.
The vacuum is excluded whenever a statement below refers to the first
primary or to the support of the primary measure.

There is a finite a_*(B), depending on fixed B but not on delta, such that
for every real a >= a_*(B) and every delta in [0,B), the prescription below
defines a genus-one partition function satisfying

\[
\boxed{
\widehat E_1=\delta,\qquad
d_{\widehat E=\delta,J=0}=1,\qquad
\widehat E\ge B\quad\text{for every other nonvacuum primary}.
}
\tag{F1}
\]

It has a unique vacuum, positive integer multiplicities, integral spins,
uncensored support e >= |J|, local finiteness counting multiplicities,
thermal convergence for every positive inverse temperature, and exact
S and T modular invariance. At delta = 0 the scalar threshold coefficient
is one; at delta > 0 it is zero.

The inputs are the following statements in the
[recursive manuscript](../../../notes/recursive-torus-spectrum/recursive-torus-spectrum.tex):

| Input | Source labels |
|---|---|
| Physical kernel bound and complete modular output | `eq:compact-bound`, `eq:C-output`, `eq:complete-function` |
| Inverse on ordinary finite measures, including atoms | `prop:inverse-M`, `eq:inverse-M` |
| Continuous threshold anchor and its direct remote part | `eq:anchor-properties`, `eq:anchor-cost`, `eq:psi-numerator` |
| Exact local repair | `eq:local-completion`, `eq:exact-local`, `eq:full-exterior` |
| Vacuum numerator and spin-edge bounds | `lem:vacuum`, `eq:leading-bounds`, `eq:vacuum-remainder` |
| Polynomial inequalities and prescribed-count quadrature | `eq:upper-half`, `eq:edge-polynomial`, `lem:integer` |
| Initial and short-cell completion bounds | `lem:completion` |

The old fixed-kappa large-a theorem is not substituted into with
kappa = B/a. Its needed estimates are rechecked at fixed B below.
Write t(sigma) for the threshold functional called thres in the source.
To avoid confusion with the fixed cutoff B, recursive completion cutoffs
will be denoted C_n. Constants denoted C_B may depend on B, but never
on a or delta; their value can increase between inequalities.

## 2. Exact initialization, including delta = 0

Let F_a^base = F_MWK + 6 Theta. Its scalar threshold is zero. Let
mu_a^base include its full signed positive-energy continuum and all
positive-energy lattice atoms. The band restriction uses a closed upper
endpoint and excludes the scalar origin. Define

\[
\nu_{\rm clear}=-(\mu_a^{\rm base})_{0<e\le B},\qquad
F_B^{\rm clear}=F_a^{\rm base}+\mathcal D_B[\nu_{\rm clear}],
\qquad \mathcal A_B=\mathscr C[\theta_B].
\tag{F2}
\]

Here theta_B is the signed continuous seed from the manuscript.
Its modular completion A_B has threshold one, no positive-energy output
through B, and a signed continuous exterior. A_B is not assumed to be
positive by itself. Its direct remote density on [2B,3B] is retained.

For a common formula for both cases, put

\[
\nu_\delta=\nu_{\rm clear}
 +\mathbf1_{\delta>0}\delta_{(\delta,0)},\qquad
r_\delta=\mathbf1_{\delta=0},\qquad
w_\delta=\mathcal I_B[\nu_\delta],
\]
\[
\sigma_\delta=w_\delta+(r_\delta-t(w_\delta))\theta_B,
\qquad F_0=F_a^{\rm base}+\mathscr C[\sigma_\delta].
\tag{F3}
\]

For delta > 0, this is precisely F_B^clear + D_B[delta_(delta,0)].
For delta = 0, it is F_B^clear + A_B. No inverse is applied to an
origin atom.

The two anchor identities and the inverse equation give exactly

\[
[\sigma_\delta+(R\sigma_\delta)d\omega]_{0<e\le B}
=\nu_\delta,\qquad t(\sigma_\delta)=r_\delta.
\tag{F4}
\]

Consequently F_0 contains precisely the prescribed scalar unit atom in
0 <= e < B, no other primary there, and no positive-energy continuum
through B. The lattice atoms at e <= B cancel, including any exactly at B;
all lattice atoms at e > B survive. The vacuum is unchanged.

This holds for real as well as integer B. At an integer cutoff the band
may contain atoms with e = |J| = B. They belong to the ordinary measure
space M_B even though that spin has no open Hilbert interval; the imported
measure inverse preserves their singular part. Thus no boundary atom is
lost by replacing a measure restriction with a numerator restriction.

## 3. A full reference bound uniform in delta

The baseline band has finite ordinary total variation: the scalar
numerator is O_a(e) at zero, the nonzero-spin edge singularities are
integrable, and there are finitely many lattice points through B.
The original gap-source estimate at cutoff B gives, for large a,

\[
\|\nu_{\rm clear}\|_c
\le C a B^{5/2}\exp(4\pi\sqrt{aB}).
\tag{F5}
\]

Here the weighted norm uses the absolute values of the threshold
coefficients. A scalar unit atom has weighted norm one, regardless
of its positive location. Since |r_delta| <= 1, the measure-inverse and
anchor estimates imply

\[
\|\sigma_\delta\|_c
 +\int\sqrt E\,d|\sigma_\delta|
\le C_B\bigl(1+a\exp(4\pi\sqrt{aB})\bigr).
\tag{F6}
\]

All seeds here have support at energies at most 3B. The full exterior
numerator added to the vacuum continuum is

\[
q_{a,B,\delta,j}(e)
=(r_\delta-t(w_\delta))\psi^{\rm num}_{B,j}(e)
 +(R\sigma_\delta)_j(e),\qquad e>B.
\tag{F7}
\]

The first term is the direct remote anchor. Using its pointwise bound
as well as the compact-input kernel bound gives

\[
|q_{a,B,\delta,j}(e)|
\le C_B\sqrt e\,a\exp(4\pi\sqrt{aB}),
\qquad e>B,\quad |j|\le e,
\tag{F8}
\]

uniformly for delta in [0,B). The harmless constant in (F6) has been
absorbed for a >= 100. This includes delta = 0, not just a limit of
positive delta. There is no factor 1/delta or 1/(B-delta).

Use fixed, B-dependent scales

\[
T=5B,\quad U=1024B,\quad C_{\rm init}=2U+4,\quad
k=\lfloor\sqrt{aU}\rfloor,
\quad N_{\rm init}=2\lfloor T\rfloor+1.
\tag{F9}
\]

Set H_a(e) = exp(7 sqrt(ae)). On e >= T, the reference error divided
by H_a is bounded by

\[
Cae\,e^{-(7-2\pi)\sqrt{ae}}
 +C_B a\sqrt e\,
 e^{4\pi\sqrt{aB}-7\sqrt{ae}}.
\tag{F10}
\]

For sufficiently large a each term decreases as a function of e on
e >= T, so its supremum is at T. Both suprema tend to zero, because
7 - 2 pi > 0 and 7 sqrt(5) - 4 pi > 0. Therefore one a_ref(B), uniform
in delta and output spin, ensures

\[
|\rho_{0,j}(e)-\rho^{(1)}_{a,j}(e)|\le\tfrac12 H_a(e)
\quad(e\ge T,\ |j|\le e).
\tag{F11}
\]

Choosing T = 5B is justified by this fixed-B limit. The inverse/anchor
factor exp(CB) is part of C_B; it need not be absorbed into the leading
sqrt(aB) exponent by choosing a larger R_0, as in the fixed-kappa proof.

In old rows |j| <= T, the continuum is positive on e >= T+1 for large a:
there e-|j| >= 1 and the leading lower bound dominates H_a. Integration
of the vacuum bound and (F8) also gives, for W >= B,

\[
\sum_j\|\rho_{0,j}d\omega_j\|_{\rm TV}
 ([\max(B,|j|),W])
\le C_B a W^2\exp(4\pi\sqrt{aW}).
\tag{F12}
\]

In particular the full low variation of all old rows through T+1 is
at most C_B a exp(4 pi sqrt(a(T+1))), after absorbing the fixed factor
(T+1)^2. Each full initial cell has variation at most
C_B a exp(4 pi sqrt(a(U+1))). These statements concern the continuous
measure; the prescribed atom and surviving lattice are kept separate.

## 4. Initial moment reserve and integer endpoints

Process the old rows in order 0,-1,+1,... . In row j put m = |j|,
L_j = max(B,m), V in [U,U+1], and

\[
I_j=[\sqrt{L_j-m},\sqrt{V-m}],\qquad
\mathcal L_{j,V}(p)=\int_{L_j}^{V}
 p(\sqrt{e-m})\rho_{0,j}(e)\,d\omega_j(e).
\tag{F13}
\]

Both endpoints of the allowed node interval are included. Every such
node has e >= B. Let H_j be the upper half of I_j. Since
m <= T <= V/16 and L_j-m <= B <= V/16,

\[
|I_j|\ge\frac{\sqrt{15}-1}{4}\sqrt V>\frac12\sqrt V,
\quad e\ge V/4,\quad e-m\ge15V/64\quad(\xi\in H_j).
\tag{F14}
\]

Also V/4 >= U/4 > T+1. The ordinary xi-density is
2 rho_(0,j)(m+xi^2)/sqrt(xi^2+2m), including the scalar row.
The leading lower bound and (F11) therefore give

\[
\frac{d\mu_j^\xi}{d\xi}\ge cV^{-1/2}\exp(4\sqrt{aV})
\quad\text{on }H_j
\tag{F15}
\]

for all large a, uniformly in delta, V and the finite set of old rows.

For p >= 0 on I_j, deg p <= k, write S_+ = max_(H_j) p. The
upper-half polynomial inequalities and the full low variation in (F12)
give

\[
\mathcal L_{j,V}(p)\ge S_+
\left[
\frac{c\exp(4\sqrt{aV})}{(k+1)^3}
-C_B a\exp(4\pi\sqrt{a(T+1)})6^k
\right],
\qquad
\operatorname{Var}_{I_j}(p)\le C(k+1)6^kS_+.
\tag{F16}
\]

The required exponent margin persists for every B >= 2:

\[
\frac{T+1}{U}=\frac{5+1/B}{1024}\le\frac{11}{2048},
\qquad
4-\log6-4\pi\sqrt{\frac{T+1}{U}}>1.
\tag{F17}
\]

For the strict last inequality, log(6) < 2 and
16 (22/7)^2 11 < 2048, together with pi < 22/7, suffice.
Thus the negative term in (F16) is eventually at most half the
positive one, uniformly in delta and V. The functional is strictly
positive on nonzero nonnegative degree-k polynomials and has reserve

\[
\mathcal L_{j,V}(p)\ge\beta_{a,B}\operatorname{Var}_{I_j}(p),
\qquad
\beta_{a,B}\ge
\frac{c_B\exp(4\sqrt{aU}-k\log6)}{(k+1)^4},
\qquad \frac{\beta_{a,B}}{k+2}\longrightarrow\infty.
\tag{F18}
\]

The endpoint mass is continuous and strictly increasing on [U,U+1].
Indeed its derivative there is bounded below by
c U exp(8 sqrt(aU)) for large a. Its increment exceeds one uniformly,
and its mass at U is positive by (F16) with p = 1. Hence

\[
M_j=\lceil\mathcal L_{j,U}(1)\rceil\in\mathbb Z_{>0}
\]

has a unique endpoint V_j in [U,U+1] with L_(j,V_j)(1) = M_j.
If the lower-end mass is already integral, V_j = U is allowed.
The prescribed-count theorem supplies exactly M_j unit nodes on I_j,
matching all moments through k. The lexicographically least feasible
sorted vector specifies a deterministic existence prescription, without
asserting an effective real-equality decision algorithm.

Earlier initial repairs use the same cutoff C_init > U+1 and have
prescribed output only in their own row. They do not alter any other
initial cell, so (F13) is its actual functional when that row is reached.

## 5. Complete initial exterior bounds

For any cell residual nu = Q - mu_cell, mass matching implies

\[
\|\nu\|_{\rm TV}\le M+\|\mu_{\rm cell}\|_{\rm TV}
\le2\|\mu_{\rm cell}\|_{\rm TV}.
\tag{F19}
\]

The prescribed low atom never enters this residual. Its moments in xi
vanish through k, so t(nu) = 0 and the scalar rank moment also vanishes.
For any recursive cutoff C, put
v = I_C[(R nu)_(<=C) d omega]. The entire exterior numerator is

\[
r_{C,j}[\nu]
=(R\nu)_j-(Rv)_j
 +t(v)(R\theta_C)_j+t(v)\psi^{\rm num}_{C,j},
\qquad e>C.
\tag{F20}
\]

All four terms are retained; the last is supported on [2C,3C].

Fix epsilon_ell = 1/8, gamma = 2 pi epsilon_ell and tau_0 = 1/64.
Then 2 gamma < 7. Once a >= 256(U+1), V <= tau_0 a and
varpi_* = epsilon_ell sqrt(a/(U+1)) >= 2. Also
2V_j+2 <= C_init <= 2V_j+4 and L_j >= B >= 2. Thus the original
initial completion lemma applies without changing its low-end domain:

\[
|r_{C_{\rm init},s}[\nu_j](e)|
\le C\|\nu_j\|_{\rm TV}\sqrt a\,\varpi^{-k}
 e^{C C_{\rm init}+\gamma\sqrt{aC_{\rm init}}}
 \sqrt e\,e^{\gamma\sqrt{ae}},\qquad e>C_{\rm init}.
\tag{F21}
\]

The actual ellipse parameter is at least varpi_*. Maximizing after
division by H_a uses the decreasing function
sqrt(e) exp(-(7-gamma)sqrt(ae)) and leaves the additional factor
exp(-(7-2 gamma)sqrt(a C_init)) <= 1. Consequently

\[
\sup_{e>C_{\rm init},\ |s|\le e}
\frac{|r_{C_{\rm init},s}[\nu_j](e)|}{H_a(e)}
\le C\|\nu_j\|_{\rm TV}\sqrt{aC_{\rm init}}
 e^{C C_{\rm init}}\varpi_*^{-k}.
\tag{F22}
\]

Let E_init be the sum of these nonnegative bounds over all old rows.
Equations (F12) and (F19) imply

\[
\log E_{\rm init}
\le 4\pi\sqrt{a(U+1)}
-\lfloor\sqrt{aU}\rfloor
 \log\!\left(\frac18\sqrt{\frac a{U+1}}\right)
+O_B(\log a)
=-\tfrac12\sqrt{aU}\log a+O_B(\sqrt a+\log a).
\tag{F23}
\]

The right side tends to minus infinity at fixed B, uniformly in delta.
In particular E_init <= 1/8 after increasing the same lower-a cutoff.
This controls complete exterior outputs, not only the raw kernel term
or the inverse-induced term.

## 6. Uniform tail positivity, endpoints, and exterior budget

After the finite initial stage, use the original minimum-front schedule.
New rows |j| > T start at |j|; old fronts are their V_j >= U. Every
tail front L is at least T >= 10. Use cells with widths in [1/2,1] and

\[
k_L=\lceil A(a+L)\rceil,\qquad C_L=2+\max(U+2,L),
\tag{F24}
\]

where A is one sufficiently large fixed tail-degree constant.

Assume the current unprocessed density obeys
|rho_j - rho_a,j^(1)| <= H_a at energies at least T. The proof of
the original signed-tail lemma, including spin openings L = |j|,
gives on the xi interval

\[
\mathcal L(p)\ge\frac1{\sqrt{L+1}}
\left[
\frac{c e^{8\sqrt{aL}}}{(k_L+1)^6}
-C e^{7\sqrt{a(L+1)}}
\right]\int p(\xi)\,d\xi\quad(p\ge0).
\tag{F25}
\]

The square-root interval length lies between 1/(4 sqrt(L+1)) and 1.
The xi^2 factor at a spin opening is retained in obtaining (F25);
pointwise positivity at the opening is not required.

For L >= 10 the exponential difference is at least sqrt(aL)/2.
The function sqrt(aL)/2 - 6 log(a+L) is increasing in L when a > 12.
At the fixed lower endpoint L = T it tends to infinity as a grows.
Since k_L+1 <= C_A(a+L), this proves strict positivity in (F25)
uniformly over every tail front and delta. The same polynomial estimates
give the reserve

\[
\beta_{a,L}\ge
\frac{c e^{8\sqrt{aL}}}{(L+1)(k_L+1)^{10}}.
\tag{F26}
\]

For completeness, replace k_L+1 by C_A(a+L) in the lower bound for
beta_(a,L)/(k_L+1). The resulting smooth lower bound is
c exp(8 sqrt(aL))/((L+1)[C_A(a+L)]^11), whose logarithmic derivative
in L is bounded below as follows:

\[
\frac{4\sqrt a}{\sqrt L}-\frac1{L+1}-\frac{11}{a+L}
\ge\frac{4\sqrt{aL}-12}{L}>0.
\tag{F27}
\]

Its value at L = T tends to infinity with a. Thus the reserve is uniform
in the whole infinite range L >= T, not merely L proportional to a.
On the movable final half interval, e-|j| >= 1/2; the leading term
dominates H_a pointwise and gives mass increment greater than one.
The same integer endpoint rule and unit-node theorem therefore apply.

The current invariant and (F19) also give
log(2+||nu||_TV) <= C(a+L), with a universal constant. For a >= U+2,
C_L <= 2+max(a,L) <= C(a+L). The full short-cell completion estimate is

\[
|r_{C_L,s}[\nu](e)|
\le C\|\nu\|_{\rm TV}\sqrt{C_L}\,2^{-k_L}e^{C C_L}
 \sqrt e\,e^{C_1\sqrt e},\qquad e>C_L.
\tag{F28}
\]

For sufficiently large a, maximization relative to H_a yields
C ||nu||_TV C_L exp(C C_L) 2^(-k_L). Choosing A sufficiently large
makes this at most

\[
\epsilon(L)=\frac1{64}(2+L)^{-4}
\tag{F29}
\]

for every tail cell. A can be fixed independently of delta and B:
after a >= U+2 all constants in this tail argument are universal.
The larger lower-a threshold needed for positivity may depend on B.

There are at most 2(2n+1) tail cells with front in [n,n+1): only spins
|j| <= n can occur, and each row advances by at least 1/2 per cell.
Thus, even summing from n = 0,

\[
\sum_{\rm tail\ cells}\epsilon(L)
\le\frac4{64}\sum_{n\ge0}(n+2)^{-3}
\le\frac1{32}<\frac18.
\tag{F30}
\]

Together with (F11) and E_init <= 1/8, this closes the invariant
|rho_current-rho^(1)| <= (1/2+1/8+1/8) H_a on unprocessed points
at e >= T. The low pieces of the finite initial block were handled
by (F16). No global positivity assumption on a signed intermediate
continuum is used.

## 7. Protection of the low spectrum and previously cleared cells

Every initial correction has cutoff C_init and prescribed support
in its own cell [L_j,V_j], entirely at e >= B. It therefore changes
nothing at 0 <= e < B. The origin is protected by zero threshold
output of D_(C_init); positive low atoms are protected by exact local
output. Existing atoms are never included in a cell's continuous input.

During the tail, selected fronts are nondecreasing. If an earlier cell
had front L' <= L, its endpoint is at most L'+1 <= L+1. Initial
endpoints are at most U+1. The choice C_L = 2+max(U+2,L) strictly
exceeds all these endpoints and the current endpoint. Thus exact local
output preserves every earlier cleared interval. Its exterior is
continuous and cannot subtract any existing atom above its cutoff.

All C_L also exceed B. All new nodes have e >= B, and no subsequent
threshold term is introduced. Hence the prescribed unit atom keeps
multiplicity exactly one, including at delta = 0. Coincident nodes or
lattice atoms at energies at least B only add positive integers.

This proves protection of [0,B), not necessarily permanent emptiness
at B: a quadrature node may lie exactly at B, as permitted in (F1).
One need not protect an earlier completion cutoff itself; only its
processed cell endpoints require protection.

## 8. Local finiteness and convergence of complete modular corrections

The least tail front tends to infinity. Otherwise infinitely many
steps would occur among finitely many rows below one finite energy,
although each selected row advances at least 1/2. Consequently every
bounded band becomes fully processed after finitely many steps.
Its continuous measure is zero thereafter, and all of its atoms are
fixed. Each contributing cell contains finitely many unit nodes, and
the surviving lattice is locally finite. This proves local finiteness
counting multiplicities and a purely atomic positive integer limit.

For fixed a, B, and t > 0 use the positive comparison measure

\[
d\Lambda_{a,j}(e)=
(\rho^{(1)}_{a,j}(e)+H_a(e))
\mathbf1_{e\ge\max(T,|j|)}d\omega_j(e).
\tag{F31}
\]

Its thermal norm is finite. Growth exp(C sqrt(ae)) is absorbed into
exp(te/2); nonzero-spin edges integrate using e = |j| cosh(u),
leaving a convergent exponentially decreasing spin sum. The scalar
integral starts at T > 0. For example, the nonzero-spin integral after
this absorption is bounded by
sqrt(pi/(t|j|)) exp(-t|j|/2).

For every tail cell I of width at most one, the direct residual satisfies

\[
\|\mathcal Q-\mu_I\|_t
\le(1+e^t)\int_I e^{-te}\,d\Lambda_{a,j}(e).
\tag{F32}
\]

This follows from Q(I) = mu_I(I) = M <= |mu_I|(I) and from keeping all
nodes in I. Cells have disjoint interiors within each spin row, so these
bounds sum to a finite number. The complete exterior parts have thermal
norm at most epsilon(L) times the finite norm of
H_a 1_(e>=max(T,|j|)) d omega, and are summable by (F30).
There are finitely many initial corrections, each with finite thermal
norm by the compact-seed bounds, including its direct remote anchor.

The initialized reference also has finite thermal norm: its continuum
above B is bounded by the vacuum estimate and (F8), its surviving lattice
has Gaussian weights, and its one low atom contributes exp(-t delta) <= 1.
For delta = 0 this atom is tracked separately from the positive-energy
measure and contributes sqrt(y) to the reduced function.

It follows that the series of complete positive-energy outputs in

\[
F_\infty=F_0+\sum_{n\ge0}\mathcal D_{C_n}[\nu_n]
\tag{F33}
\]

converges absolutely in every thermal total-variation norm. All later
threshold changes vanish and all vacuum changes vanish. This is a sum
of complete modular outputs; no infinite bare-seed completion or
separate sum of auxiliary reduced constants is taken.

The reduced functions converge uniformly on compact subsets of the
upper half-plane. Modular S and T preserve compactness of images, so
the finite-stage modular identities pass to the limit. Dividing by
sqrt(y)|eta(tau)|^2 gives the required modular partition function.
All new atoms remain in their integer-spin physical rows. Their weights
h = (a+e+j)/2 and hbar = (a+e-j)/2 are at least a/2 > 0, including
the threshold atom. The unique vacuum therefore remains unchanged.
Together with Section 7 this proves every property in (F1).

## 9. One K_0(B) for the whole interval [0,B)

The lower-a conditions just used are a finite list:

1. The vacuum and source estimates, for example after a >= max(100,101B).
2. The uniform reference estimate (F11) and old-row positivity.
3. Initial geometry a >= 256(U+1), the reserve (F18), and endpoint mass.
4. The total initial exterior budget (F23).
5. Tail positivity, endpoints, and reserve at the fixed lower front T,
   propagated to all L >= T by (F25)--(F27).
6. The tail completion budget, with A fixed as above and a >= U+2.

Each holds for all sufficiently large a at the given fixed B. Every
bound was uniform in delta: its atom costs at most one, the zero case
uses the fixed anchor, and all quadrature/exterior bounds cover every
allowed node design and endpoint. Taking the maximum of these eventual
thresholds defines a finite a_*(B). Hence

\[
\boxed{\begin{gathered}
\forall B\ge2\ \exists K_0(B)\ \forall K\in\mathbb Z,\ K\ge K_0(B):\\
\forall\delta\in[0,B)\ \exists Z_{K,B,\delta}\in\mathcal U_{c_K}
\text{ satisfying (F1)}.
\end{gathered}}
\tag{F34}
\]

Here U_c is the genus-one class specified in Section 1, and one can take
K_0(B) = max(1, ceil(31 a_*(B)/100)).

The order of quantifiers permits any delta_K in [0,B), with B fixed.
It does not require a positive lower bound on delta_K or on B-delta_K.
Uniformity of K_0 does not assert continuity of the selected spectra
in delta. No uniform claim as B grows with K is made by this argument.

As a corollary, every fixed real delta >= 0 has an exact finite-gap
family for all sufficiently large K: choose B = max(2,delta+1).
Then Ehat_1 = delta exactly, with multiplicity one, and all other
nonvacuum primaries have Ehat >= B. This strengthens the earlier
fixed-gap lower-bound statement and the finite-gap limiting statement.

## 10. Checks against the possible obstructions

| Issue | Resolution in this proof |
|---|---|
| Scalar origin is outside M_B | (F3) uses a prescribed threshold and never inverts an origin atom. |
| Delta approaches zero or B | Atom norm is one; no reciprocal distance enters (F6)--(F8). |
| Noninteger B or an atom exactly at B | Closed ordinary-measure restriction and the measure inverse are used in (F2)--(F4). |
| Auxiliary inverse cost grows with B | It is finite at each fixed B and absorbed in C_B; a_*(B) may grow. |
| Signed initial cells | Full low variation, high positive mass, and the strict margin (F17) give the reserve. |
| Missing remote-anchor contribution | Present explicitly in (F7) and in the four-term formula (F20). |
| Tail lemma originally stated at T proportional to a | (F25)--(F27) reprove the required uniformity at fixed T = 5B. |
| Initial cutoff larger than an early tail cutoff | Only processed endpoints need protection, as checked in Section 7. |
| Modularity of an infinite formal sum | (F31)--(F33) prove thermal absolute convergence of complete outputs. |
| An additional vacuum at delta = 0 | The added primary has h = hbar = a/2 > 0. |

No new obstruction occurs at fixed finite B under the stated analytic
inputs. Numerical K_0 values and a certified effective implementation
of this modified family remain separate tasks.
