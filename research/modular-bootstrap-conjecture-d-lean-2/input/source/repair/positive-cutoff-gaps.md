# Actual clearing at every fixed positive cutoff

Date: 2026-09-17. Supplement to [fixed-cutoff-gaps.md](fixed-cutoff-gaps.md).
This is an analytic research note; no numerical calculation or manuscript
change accompanies it.

A later [anchor-only variant](anchor-only-initialization.md) removes
the added 6 Theta from this initialization, preserving the fixed-B
uniform statement and proving a separate growing-cutoff result.

**Result.** The construction extends to every fixed real B > 0, with
actual clearing through B and one K_0(B) for all delta in [0,B).
It uses the same analytic inputs as the recursive manuscript. The
additional small-cutoff statements needed from those inputs are proved
below. In particular, the initial scalar cell starts at B when B < 2,
and the initial anchor's remote interval is the actual [2B,3B].

Put

\[
B^\sharp=\max(2,B),\qquad T=5B^\sharp,\qquad U=1024B^\sharp.
\tag{P1}
\]

B^sharp is used for auxiliary scales and bounds only. The clearing
measure, its inverse, and its anchor all use B itself. The construction
retains every baseline lattice atom above B and includes the entire
continuum between B and 2 in the initial moments when B < 2. It does
not clear the larger band through B^sharp.

## 1. Statement and dependencies

Use e = Ehat = Delta - a, a = (c - 1)/12, c_L = c_R = c,
a_K = 100K/31 and c_K = 12a_K + 1. The vacuum is excluded from
the following claims about primary energies. There is a finite a_*(B)
such that, for every a >= a_*(B) and every delta in [0,B), the actual-B
initialization and recursion below give

\[
\widehat E_1=\delta,\qquad
d_{\widehat E=\delta,J=0}=1,\qquad
\widehat E\ge B\quad\hbox{for every other nonvacuum primary}.
\tag{P2}
\]

The full genus-one properties are: a unique vacuum of multiplicity
one; positive integer nonvacuum multiplicities; integral spins and
uncensored support e >= |J|; local finiteness counting multiplicities;
thermal convergence at every positive inverse temperature; and exact
S and T invariance. The threshold coefficient is one at delta = 0
and zero at delta > 0. No higher-genus or OPE completion is asserted.

The source is the
[recursive manuscript](../../../notes/recursive-torus-spectrum/recursive-torus-spectrum.tex).
We retain its canonical Poincare continuation, kernel and Gram identity,
large-cutoff inverse and anchor bounds, vacuum estimates, and
prescribed-count quadrature input. Relevant labels are listed in
Section 10. This note does not independently reprove those inputs.
It supplies the extensions of their domains and fixed-scale estimates
needed here.

Write t(sigma) for the manuscript's threshold functional, and C for a
recursive completion cutoff, distinct from the actual clearing B.
An estimate constant C_B is finite at fixed B, independent of a and
delta, and may increase between inequalities. Constants without a B
subscript are independent of B unless an auxiliary fixed choice is
indicated. No uniformity as B tends to zero is claimed.

## 2. The inverse and anchor at actual B > 0

### 2.1 Hilbert inverse by compression

Let

\[
\mathcal H_B=\bigoplus_{|j|<B}L^2((|j|,B),d\omega_j),\qquad
d\omega_0=\frac{de}{e},\quad
d\omega_j=\frac{de}{\sqrt{e^2-j^2}}\quad(j\ne0),
\]
\[
P_B=I+R_B,\qquad R=Q+12g\otimes g,\qquad
g_j(e)=\mathbf1_{j=0}\sqrt e.
\]

For zero extension E_B from H_B into H_(B^sharp), the kernel definition
gives

\[
P_B=E_B^*P_{B^\sharp}E_B,\qquad
\langle f,P_Bf\rangle
\ge e^{-C_*B^\sharp}\|f\|_{\mathcal H_B}^2.
\tag{P3}
\]

The large-cutoff bound is prop:inverse-H; its final paragraph already
observes small-B invertibility. Boundedness follows by the same
compression. A bounded self-adjoint coercive operator is invertible,
so ||P_B^{-1}|| <= exp(C_* B^sharp). The operator being solved is still
P_B. In general E_B^* P_(B^sharp)^{-1} E_B is not P_B^{-1}, and is
not used here.

### 2.2 Ordinary finite measures and boundary atoms

Let M_B consist of ordinary finite signed physical measures on
0 < e <= B, including atoms at e = |J| or e = B, but excluding the
scalar origin. Define mathscr R_B nu = [(R nu) d omega]_(0<e<=B).
Zero extension to B^sharp and restriction of the large-cutoff mapping
bounds give

\[
\begin{split}
\|(R\nu)_{\mathcal H_B}\|_{\mathcal H_B}
 &\le M_{B^\sharp}\|\nu\|_{\rm TV},\\
\|\mathscr R_B\nu\|_{\rm TV}
 &\le M_{B^\sharp}\|\nu\|_{\rm TV},\\
\|(R_Bf)d\omega\|_{\rm TV}
 &\le M_{B^\sharp}\|f\|_{\mathcal H_B},
\end{split}
\tag{P4}
\]

with a finite M_(B^sharp). The original bare powers of B in eq:HS and
eq:measure-mapping should not simply be reused below 2: the scalar
integral of e d omega is B, not uniformly O(B^2), and
||sqrt(e)||_(H_B) = sqrt(B) in a scalar-only band.

Put u = P_B^{-1}[(R nu)_(H_B)]. The identity u = R nu - R_B u
and (P4) prove that u d omega is an ordinary finite measure. Thus

\[
\mathcal I_B\nu=(I+\mathscr R_B)^{-1}\nu=\nu-u\,d\omega,
\qquad \|\mathcal I_B\nu\|_c\le C_B\|\nu\|_c,\qquad
\|\nu\|_c=\sum_J|c_J|\|\nu_J\|_{\rm TV},
\tag{P5}
\]

where c_0 = -1 and c_J = 2d(|J|) for J != 0. The norm is equivalent
to TV: 1 <= |c_J| <= 4 sqrt(B^sharp) on these rows. A homogeneous
solution nu = -mathscr R_B nu has an H_B numerator, so (P3) proves
uniqueness. Formula (P5) preserves the entire singular part.

The identity u = R nu - R_B u is essential: arbitrary scalar
L^2(de/e) numerators need not define finite ordinary measures.
At an integer B, an atom in row |J| = B belongs to M_B even though
that row has no open Hilbert interval. Formula (P5) keeps it, and its
kernel column is included in (P4). This covers, for example, spin-edge
atoms at B = 1.

### 2.3 A unit threshold anchor on the actual [2B,3B]

Use the original definitions

\[
\zeta_B(E,J)=c_J-
t\!\left(\mathcal I_B[(R_{\cdot,J}(\cdot,E))_{\le B}d\omega]\right),
\qquad N_B=\int_{2B}^{3B}\zeta_B(E,0)^2\frac{dE}{E}.
\tag{P6}
\]

For fixed B > 0, G_B(z) = zeta_B(Bz^2,0), with rank branch
sqrt(Bz^2) = sqrt(B) z, is entire and G_B(0) = -1. To justify this
in ordinary-measure norm, the scalar-input arithmetic central term
vanishes. On each fixed complex z disk the intact cosine
product-minus-one series is bounded by C_(B,disk) e on the low output
band; the scalar rank term is bounded by C_(B,disk) sqrt(e).
Both bounds are integrable against d omega at the origin and spin
edges. There are finitely many low rows. Local normal convergence
thus gives an M_B-valued holomorphic column. The bounded operators
I_B and t preserve holomorphy. The column vanishes at z = 0, so
G_B(0) = c_0 = -1.

The real kernel and inverse make zeta_B real on positive inputs.
Hence

\[
0<N_B<\infty\qquad\hbox{for every fixed }B>0.
\tag{P7}
\]

Finiteness follows from continuity. If N_B were zero, G_B would
vanish on [sqrt(2),sqrt(3)], contrary to G_B(0) = -1 by the identity
theorem. This replaces the large-B quantitative propagation bound
by a sufficient fixed-B statement. The analytic value at z = 0 is
used only in this proof; no origin atom has been inverted.

Set

\[
d\psi_B=\mathbf1_{J=0}\mathbf1_{[2B,3B]}(E)
 \frac{\zeta_B(E,0)}{N_B}\frac{dE}{E},\qquad
v_B=\mathcal I_B[(R\psi_B)_{\le B}d\omega],\qquad
\theta_B=\psi_B-v_B.
\tag{P8}
\]

Fubini and (P5) give t(theta_B) = integral zeta_B d psi_B = 1;
the inverse equation gives the low-band identity. Consequently

\[
t(\theta_B)=1,\qquad
[\theta_B+(R\theta_B)d\omega]_{0<e\le B}=0.
\tag{P9}
\]

The seed theta_B is absolutely continuous, supported in
(0,B] union [2B,3B], and Cauchy--Schwarz gives
||psi_B||_TV <= sqrt(log(3/2)/N_B). Together with (P5), continuity
and bounded input energies, this proves

\[
\|\theta_B\|_c+\int\sqrt E\,d|\theta_B|
 +\sup_e|\psi^{\rm num}_{B,0}(e)|\le C_B<\infty,\qquad
\psi^{\rm num}_{B,j}(e)=
\mathbf1_{j=0}\mathbf1_{[2B,3B]}(e)\frac{\zeta_B(e,0)}{N_B}.
\tag{P10}
\]

No large-B exponential form for C_B is needed below 2.
The modular A_B = mathscr C[theta_B] has threshold one and no
positive-energy output through B. It is an auxiliary signed modular
function; its positivity by itself is not required. Its remote
interval [2B,3B] is valid even when that interval lies below 2.

## 3. Actual-B initialization and full reference bounds

Let F_a^base = F_MWK + 6 Theta, with threshold zero, and let
mu_a^base be its complete positive-energy measure. Define

\[
\begin{split}
\nu_{\rm clear}&=-(\mu_a^{\rm base})_{0<e\le B},\\
\nu_\delta&=\nu_{\rm clear}
 +\mathbf1_{\delta>0}\delta_{(\delta,0)},\qquad
r_\delta=\mathbf1_{\delta=0},\\
w_\delta&=\mathcal I_B\nu_\delta,\qquad
\sigma_\delta=w_\delta+(r_\delta-t(w_\delta))\theta_B,\\
F_0&=F_a^{\rm base}+\mathscr C[\sigma_\delta].
\end{split}
\tag{P11}
\]

The added positive low-band output is exactly nu_delta, with threshold
r_delta. This is precisely the user's prescription

\[
F_0=\begin{cases}
F_B^{\rm clear}+\mathcal D_B[\delta_{(\delta,0)}],&0<\delta<B,\\
F_B^{\rm clear}+\mathcal A_B,&\delta=0.
\end{cases}
\tag{P12}
\]

All baseline spectrum on 0 < e <= B cancels, including atoms at B.
The scalar unit is the only spectrum on 0 <= e < B, and the positive
continuum vanishes through B. All theta atoms above B survive,
including any below 2. These atoms and the prescribed unit are kept
separate from the continuous moment functionals. At delta = 0 the
full modular A_B is added, not a lone sqrt(y) term.

### 3.1 Scalar vacuum bound below energy one

For a >= 100, the vacuum numerator obeys

\[
|\rho^{\rm vac}_{a,0}(e)|
 \le Cae\,e^{4\pi\sqrt{ae}}\qquad(e>0).
\tag{P13}
\]

Use the four inputs in eq:vacuum-seeds. For scalar output the central
arithmetic term vanishes. Each hyperbolic product-minus-one bracket
at denominator m is bounded by
C a e m^(-2) exp(4 pi sqrt(ae)/m). Summing with |S|/m <= 1 proves
(P13), including 0 < e < 1. The subtraction in the bracket is retained.
In particular the scalar ordinary measure is integrable at zero.
Nonzero-spin rows have e >= |j| >= 1, so their entire domains are
covered by the original vacuum estimates, with integrable edges.

After adding the finite lattice restriction, this implies

\[
\|\nu_{\rm clear}\|_c\le C_Ba\,e^{4\pi\sqrt{aB}},\qquad
\|\sigma_\delta\|_c+\int\sqrt E\,d|\sigma_\delta|
 \le C_B(1+a\,e^{4\pi\sqrt{aB}}).
\tag{P14}
\]

The second bound follows from (P5), (P10), unit norm of the scalar
atom, and |r_delta| <= 1. It is uniform in delta, including the
separate zero case. All seeds in (P14) have energies at most 3B.

### 3.2 The direct remote term is included

The complete added numerator above the actual cutoff is

\[
q_{a,B,\delta,j}(e)=
(r_\delta-t(w_\delta))\psi^{\rm num}_{B,j}(e)
 +(R\sigma_\delta)_j(e),\qquad e>B.
\tag{P15}
\]

The first term is the direct remote anchor on [2B,3B].
Apply the compact physical-input kernel bound with a bound
max(2,3B) on input energies. Together with (P10) and (P14) this gives

\[
|q_{a,B,\delta,j}(e)|
 \le C_B a\sqrt e\,e^{4\pi\sqrt{aB}},
\qquad e>B,\quad |j|\le e.
\tag{P16}
\]

For the direct term use e >= 2B on its support and absorb
1/sqrt(2B) into C_B. This is an allowed B dependence.
No factor 1/delta or 1/(B-delta) is introduced.

Let H_a(e) = exp(7 sqrt(ae)). For e >= T the full reference error
relative to H_a is at most

\[
Cae\,e^{-(7-2\pi)\sqrt{ae}}
 +C_Ba\sqrt e\,e^{4\pi\sqrt{aB}-7\sqrt{ae}}.
\tag{P17}
\]

For all large a both terms decrease on this half-line. Their values
at T tend to zero because 7 - 2 pi > 0 and

\[
7\sqrt T-4\pi\sqrt B
 \ge(7\sqrt5-4\pi)\sqrt{B^\sharp}>0.
\]

Thus one a_ref(B), uniform in delta and output spin, ensures

\[
|\rho_{0,j}(e)-\rho^{(1)}_{a,j}(e)|\le\tfrac12H_a(e)
\quad(e\ge T,\ |j|\le e).
\tag{P18}
\]

In old rows |j| <= T, the continuum is positive for e >= T+1
at large a: the leading spin-edge factor is bounded away from zero
and its exponential coefficient is 8 instead of 7.
For W >= B^sharp, (P13), the other vacuum bounds and (P16) also give

\[
\sum_j\|\rho_{0,j}d\omega_j\|_{\rm TV}
       ([\max(B,|j|),W])
 \le C_Ba W^2 e^{4\pi\sqrt{aW}}.
\tag{P19}
\]

To verify this, use (P13) below 1 in the scalar row. Elsewhere use
|rho^vac| <= C a e exp(4 pi sqrt(ae)) and
sum_j integral e d omega_j <= C W^2. For the added term use
sum_j integral sqrt(e) d omega_j <= C W^(3/2). The latter bounds
are used at W >= 2. Thus (P19) counts any mass between B and 1,
as well as every direct remote-anchor contribution. In particular,
the full low variation through T+1 is at most
C_B a exp(4 pi sqrt(a(T+1))), and each entire initial cell has
variation at most C_B a exp(4 pi sqrt(a(U+1))).

## 4. Initial moment reserve with lower endpoint below 2

Use the actual lower endpoints:

\[
m=|j|\le T,\qquad L_j=\max(B,m),\qquad V\in[U,U+1],
\quad I_j=[\sqrt{L_j-m},\sqrt{V-m}],\qquad
k=\lfloor\sqrt{aU}\rfloor.
\tag{P20}
\]

The continuous moment functional is

\[
\mathcal L_{j,V}(p)=\int_{L_j}^V
 p(\sqrt{e-m})\rho_{0,j}(e)\,d\omega_j(e).
\tag{P21}
\]

It includes the full signed continuum, but neither the prescribed atom
nor the surviving theta atoms. Since m <= T <= V/16 and
L_j-m <= B <= B^sharp <= V/16, the interval and its upper half H_j
satisfy

\[
|I_j|\ge\frac{\sqrt{15}-1}{4}\sqrt V>\frac12\sqrt V,\qquad
e\ge V/4>T+1,\qquad e-m\ge15V/64\quad(\xi\in H_j).
\tag{P22}
\]

The ordinary xi density is 2 rho_(0,j)(m+xi^2)/sqrt(xi^2+2m),
also in the scalar row. On H_j the leading bound and (P18) imply
d mu_j^xi/d xi >= c V^(-1/2) exp(4 sqrt(aV)). This uses no
lower bound L_j >= 2.

For p >= 0 on I_j of degree at most k, put S_+ = max_(H_j) p.
The upper-half polynomial inequalities and (P19) give

\[
\begin{split}
\mathcal L_{j,V}(p)&\ge S_+\left[
 \frac{c e^{4\sqrt{aV}}}{(k+1)^3}
 -C_Ba e^{4\pi\sqrt{a(T+1)}}6^k\right],\\
\operatorname{Var}_{I_j}(p)&\le C(k+1)6^k S_+.
\end{split}
\tag{P23}
\]

All possible negative mass is included, even below 2. It suffices
to bound negative mass through T+1 since the old rows are positive
above that point. The exponent margin is

\[
\frac{T+1}{U}=\frac{5+1/B^\sharp}{1024}\le\frac{11}{2048},
\qquad 4-\log6-4\pi\sqrt{\frac{T+1}{U}}>1.
\tag{P24}
\]

The strict inequality follows symbolically from log(6) < 2,
pi < 22/7 and 16 (22/7)^2 11 < 2048. Thus the negative term in
(P23) is eventually at most half the positive term, uniformly in
delta, V and the finite set of old rows. We obtain strict positivity
on every nonzero nonnegative degree-k polynomial and the reserve

\[
\mathcal L_{j,V}(p)\ge\beta_{a,B}\operatorname{Var}_{I_j}(p),\qquad
\beta_{a,B}\ge
\frac{c_B e^{4\sqrt{aU}-k\log6}}{(k+1)^4},\qquad
\frac{\beta_{a,B}}{k+2}\longrightarrow\infty.
\tag{P25}
\]

The cell mass is continuous and strictly increasing on the endpoint
window [U,U+1]. Its ordinary energy density there is at least
c U exp(8 sqrt(aU)) for all large a; thus its increment exceeds one.
Its value at U is positive by (P23) with p = 1. Choose
M_j = ceil(L_(j,U)(1)) and the unique V_j in [U,U+1] giving mass M_j.
If the mass at U is already integral, V_j = U is permitted.
The prescribed-count quadrature lemma supplies exactly M_j unit
nodes on I_j with all moments through k. Their energies satisfy
e >= L_j >= B.

For a deterministic existence prescription, take the lexicographically
least feasible sorted vector in the nonempty compact feasible set.
This does not assert an effective real-equality decision algorithm.
All estimates cover every feasible node design.

Earlier initial repairs use C_init = 2U+4 > U+1 and have prescribed
low output only in their own row. They leave every other initial
functional (P21) unchanged. The reserve therefore holds when each
old row is actually reached.

## 5. Extending the initial completion lemma to 0 < L < 2

This is a necessary change of domain in the proof, rather than a
formal invocation of the lemma as printed. The following strengthened
version follows from the same analytic argument.

**Initial completion lemma with a positive lower endpoint.** Fix
epsilon_ell > 0, gamma = 2 pi epsilon_ell and
0 < tau_0 <= min(epsilon_ell^2,1/10). Let a >= 100 and let nu be a
finite signed measure in a single physical spin row J on [L,V], with

\[
0<L<V\le\tau_0a,\qquad |J|\le L,\qquad
\int(E-|J|)^{r/2}\,d\nu(E)=0\quad(0\le r\le k),\quad k\ge1.
\]

Put

\[
d_\xi=\sqrt{V-|J|}-\sqrt{L-|J|},\qquad
\varpi=1+\frac{\varepsilon_{\rm ell}\sqrt a}{d_\xi}\ge2.
\]

For a completion cutoff C >= 2 with 2V+2 <= C <= 2V+4, the same
bound as eq:initial-completion holds:

\[
|r_{C,s}[\nu](e)|
\le C_*\|\nu\|_{\rm TV}\sqrt a\,\varpi^{-k}
 e^{C_*C+\gamma\sqrt{aC}}\sqrt e\,e^{\gamma\sqrt{ae}},
\qquad e>C,\quad |s|\le e.
\tag{P26}
\]

The estimate constants depend only on the fixed ellipse choices and
the original analytic bounds, and introduce no inverse power of L.

**Proof.** Under E = z^2+|J|, the two factors E +/- J become z^2
and z^2+2|J|. The kernel cosines are their even entire power series,
including at z = 0. For scalar input the rank term is linear in z
with the branch that agrees with sqrt(E) on the moment interval.
There is no singularity at a nonzero-spin opening either.

On the Bernstein ellipse of the xi interval, of parameter varpi,

\[
z=\frac{\xi_-+\xi_+}{2}
 +\frac{d_\xi}{4}(w+w^{-1}),\quad |w|=\varpi,\qquad
|\operatorname{Im}z|\le\frac{\varepsilon_{\rm ell}\sqrt a}{2},
\quad |z|^2+2|J|\le C_*a.
\tag{P27}
\]

These inequalities use 0 <= xi_- <= xi_+ <= sqrt(V) and
V <= tau_0 a, not L >= 2. Also
|Im sqrt(z^2+A)| <= |Im z| and
|sqrt(z^2+A)|^2 <= |z|^2+A for real A >= 0.
The intact higher-order cosine bracket at denominator m is therefore
bounded by

\[
C_*\min(1,ae/m^2)e^{\gamma\sqrt{ae}/m}.
\]

Its sum is bounded by C_* sqrt(ae) exp(gamma sqrt(ae)).
The input-energy-independent arithmetic term cancels by the zeroth
moment, and the scalar rank term cancels by the first xi moment.
Chebyshev approximation and exact moments yield, for all physical
positive output energies,

\[
|(R\nu)_s(e)|
 \le C_*\epsilon_\nu\sqrt e\,e^{\gamma\sqrt{ae}},\qquad
\epsilon_\nu=\|\nu\|_{\rm TV}\sqrt a\,\varpi^{-k}.
\tag{P28}
\]

Approximating the kernel as a function of xi, rather than dividing
a density by xi, is why no loss 1/sqrt(L) occurs.

For clarity, the remaining modular step must include all exterior
terms. Define

\[
v=\mathcal I_C[(R\nu)_{\le C}d\omega].
\]

Mass matching in one row gives t(nu) = 0; for the scalar row the first
xi moment also gives m_g(nu) = 0. The exact small-repair formula is

\[
w=\mathcal I_C\nu=\nu-v,\qquad
\sigma_C[\nu]=\nu-v+t(v)\theta_C,
\]
\[
\boxed{\;
r_{C,s}[\nu]=(R\nu)_s-(Rv)_s
 +t(v)(R\theta_C)_s+t(v)\psi^{\rm num}_{C,s}
 \quad(e>C).
\;}
\tag{P29}
\]

In particular, the last term is a direct remote density on [2C,3C].
Integrate (P28) over 0 < e <= C. The scalar integral is finite because
sqrt(e) de/e is integrable at zero. The original ordinary-measure
inverse and anchor bounds, now at C >= 2, give

\[
\|v\|_c+|t(v)|
 \le C_*\epsilon_\nu e^{C_*C+\gamma\sqrt{aC}}.
\]

Apply the compact-input bound to Rv and R theta_C and the direct
numerator bound to psi_C^num. After absorbing powers of C into
exp(C_* C), all four terms in (P29) obey (P26). This proves the
extended lemma. The small actual-B inverse was needed for (P11);
the inverse in this completion estimate is at the larger recursive
cutoff C and uses the original large-cutoff bounds.

### 5.1 Applying the lemma to the actual initial cells

For each initial cell put nu_j = Q_j - mu_j|_[L_j,V_j], where the
input is the continuous measure only. Since M_j = mu_j([L_j,V_j]) > 0,

\[
\|\nu_j\|_{\rm TV}
 \le M_j+\|\mu_j|_{[L_j,V_j]}\|_{\rm TV}
 \le2\|\mu_j|_{[L_j,V_j]}\|_{\rm TV}.
\tag{P30}
\]

Using 2M_j in place of the last expression would be unjustified for
a signed input. The estimate is uniform in the endpoint and design.

Take epsilon_ell = 1/8, gamma = pi/4, tau_0 = 1/64 and
C_init = 2U+4. Once a >= 256(U+1),

\[
V_j\le\tau_0a,\quad
2V_j+2\le C_{\rm init}\le2V_j+4,\quad
\varpi\ge\varpi_*=\frac18\sqrt{\frac a{U+1}}\ge2.
\]

The actual L_j is positive, though it can be below 2, so (P26)
applies. Dividing by H_a(e) and maximizing for e > C_init gives

\[
\sup_{e>C_{\rm init},\ |s|\le e}
 \frac{|r_{C_{\rm init},s}[\nu_j](e)|}{H_a(e)}
 \le C_*\|\nu_j\|_{\rm TV}\sqrt{aC_{\rm init}}\,
       e^{C_*C_{\rm init}}\varpi_*^{-k}.
\tag{P31}
\]

For large a, sqrt(e) exp(-(7-gamma)sqrt(ae)) decreases there.
The extra factor after maximization is
exp(-(7-2 gamma)sqrt(a C_init)) <= 1 and can be discarded.
This estimate includes the direct remote term in (P29).

Let E_init be the sum of the right sides of (P31) over the
2 floor(T)+1 old rows. By (P19) and (P30),

\[
\begin{split}
\log E_{\rm init}
&\le4\pi\sqrt{a(U+1)}
 -\lfloor\sqrt{aU}\rfloor
     \log\!\left(\frac18\sqrt{\frac a{U+1}}\right)+O_B(\log a)\\
&=-\frac12\sqrt{aU}\log a+O_B(\sqrt a+\log a)\longrightarrow-\infty.
\end{split}
\tag{P32}
\]

If the sum vanishes its logarithm is interpreted as minus infinity.
Thus E_init <= 1/8 for all sufficiently large a, uniformly in delta.
Large but finite small-B anchor costs enter the constants, not the
negative leading term in (P32).

## 6. Uniform tail bounds with all four exterior terms

After the finite initial block use the least-front schedule. Old
rows start at their V_j >= U; new rows |j| > T start at |j|.
Every tail front L is therefore at least T >= 10. Use widths
1/2 <= V-L <= 1 and

\[
k_L=\lceil A_{\rm tail}(a+L)\rceil,\qquad
C_L=2+\max(U+2,L).
\tag{P33}
\]

The tail-degree constant A_tail will be chosen once from the universal
exterior bounds, before imposing the remaining lower-a conditions.

Assume the unprocessed continuum satisfies
|rho_current - rho_a^(1)| <= H_a at e >= T. In a tail cell let
xi = sqrt(e-|j|) and d be its interval length. Then
1/(4 sqrt(L+1)) <= d <= 1. Retaining the factor xi^2 at a spin
opening, the original polynomial estimates give

\[
\mathcal L(p)\ge\frac1{\sqrt{L+1}}
 \left[\frac{c e^{8\sqrt{aL}}}{(k_L+1)^6}
       -C_*e^{7\sqrt{a(L+1)}}\right]\int p(\xi)\,d\xi
 \quad(p\ge0).
\tag{P34}
\]

This is eq:tail-functional and follows from the same pointwise density
and edge-polynomial argument even at L = |j|. Pointwise positivity
at the opening is not needed.

The original tail lemma was stated for T proportional to a, so its
last uniformity step needs replacing. For L >= 10,

\[
8\sqrt{aL}-7\sqrt{a(L+1)}\ge\tfrac12\sqrt{aL},\qquad
\frac{d}{dL}\left[\tfrac12\sqrt{aL}-6\log(a+L)\right]
 =\frac{\sqrt a}{4\sqrt L}-\frac6{a+L}>0\quad(a>12).
\tag{P35}
\]

At the fixed lower endpoint L = T the bracketed expression tends to
infinity as a grows. Since k_L+1 <= C_(A_tail)(a+L), this proves
strict positivity in (P34) uniformly over all L >= T. It also gives

\[
\beta_{a,L}\ge
 \frac{c e^{8\sqrt{aL}}}{(L+1)(k_L+1)^{10}}.
\tag{P36}
\]

To check the whole infinite range, bound beta_(a,L)/(k_L+1) below by

\[
\frac{c e^{8\sqrt{aL}}}
 {(L+1)[C_{A_{\rm tail}}(a+L)]^{11}}.
\]

Its logarithmic derivative in L is at least

\[
\frac{4\sqrt a}{\sqrt L}-\frac1{L+1}-\frac{11}{a+L}
 \ge\frac{4\sqrt{aL}-12}{L}>0
\tag{P37}
\]

for all large a. Its value at L = T tends to infinity. This proves
a uniform reserve without using the invalid fixed-T comparison
a+L <= C L with C independent of a.

On the final movable half interval e-|j| >= 1/2. The leading term
dominates H_a pointwise and its mass increment exceeds one,
uniformly in L >= T for large a. As in Section 4, a positive integer
endpoint mass and exactly that many unit nodes therefore exist.
Jumps in a direct anchor density do not disrupt continuity of the
integrated mass.

The current invariant and (P30) imply the universal source estimate
log(2+||nu||_TV) <= C_*(a+L). If a >= U+2, then C_L <= C_*(a+L).
The original short-cell completion lemma applies unchanged, since
L >= 10, C_L >= 2 and C_L > V. Using the full formula (P29), it gives

\[
|r_{C_L,s}[\nu](e)|
 \le C_*\|\nu\|_{\rm TV}\sqrt{C_L}\,2^{-k_L}e^{C_*C_L}
             \sqrt e\,e^{C_1\sqrt e},\qquad e>C_L.
\tag{P38}
\]

In particular this bound covers the direct remote numerator on
[2C_L,3C_L]. After division by H_a and maximization, for sufficiently
large a it is bounded by
C_* ||nu||_TV C_L exp(C_* C_L) 2^(-k_L).
One sufficiently large universal A_tail makes this at most

\[
\epsilon(L)=\frac1{64}(2+L)^{-4}.
\tag{P39}
\]

For example, the logarithm of the preceding bound is at most
C_2(a+L) - A_tail(a+L) log(2) + O(log(a+L)).
An adequate fixed A_tail leaves an exponential margin dominating
4 log(2+L)+log(64) uniformly. None of these tail constants depends
on delta or B once a >= U+2; the eventual lower-a threshold may.

There are at most 2(2n+1) cells with front in [n,n+1): only spins
|j| <= n can occur and each row advances by at least 1/2. Hence

\[
\sum_{\rm tail\ cells}\epsilon(L)
 \le\frac4{64}\sum_{n\ge0}(n+2)^{-3}
 \le\frac1{32}<\frac18.
\tag{P40}
\]

The last inequality also follows from the integral bound on this
decreasing positive series. Equations (P18), (P32), and (P40)
close the induction with error at most
(1/2+1/8+1/8)H_a < H_a at every unprocessed point with e >= T.
The low pieces of initial cells were handled by their complete
signed moment functionals, not by an assumed positivity invariant
below T.

## 7. Protection of the exact low spectrum

Each initial residual has support in [L_j,V_j] with L_j >= B.
Its repair has exactly that low-band output through C_init and zero
threshold. It therefore leaves the prescribed unit on [0,B) alone,
whether it is a positive-energy atom or the scalar threshold.

Later selected fronts are nondecreasing. For a current tail front L,
every earlier tail endpoint is at most L+1, and all initial endpoints
are at most U+1. The cutoff C_L = 2+max(U+2,L) strictly exceeds
all those endpoints and the current endpoint. Its exact local output
preserves every previously cleared interval. Its exterior is continuous,
so it cannot subtract an atom even above its cutoff.

All inserted nodes have e >= B, the surviving lattice has e > B,
and no later threshold change occurs. Existing atoms are never
included in the continuous cell input. Thus the unit at delta < B
has multiplicity exactly one forever. At energy B, coincident
quadrature nodes are permitted and add positive integer multiplicities.
The conclusion is emptiness of the rest of [0,B), not permanent
emptiness at B.

An early tail cutoff can be less than C_init. This causes no problem:
one protects processed cell endpoints, not a previous completion's
entire cutoff. The latter may contain unprocessed continuum meant
to be replaced later.

This protection applies to the actual B throughout. In particular,
theta atoms in (B,2), when present, are preserved, and initial scalar
nodes may lie between B and 2. Neither feature is suppressed by the
auxiliary scale B^sharp.

## 8. Local finiteness and convergence of complete outputs

The least tail front tends to infinity. Otherwise infinitely many
steps would take place among finitely many rows below a fixed energy,
even though each selected row advances by at least 1/2. Every bounded
band is therefore fully processed after finitely many steps and remains
fixed thereafter. Each cell supplies finitely many nodes, counting
multiplicity; the surviving theta lattice is locally finite as well.
The limiting spectrum is thus discrete and locally finite with
positive integer multiplicities.

For convergence fix a, B and t > 0 and use the thermal norm
||mu||_t = sum_j integral exp(-te) d|mu_j|(e), tracking the threshold
separately. Define

\[
d\Lambda_{a,j}(e)=
(\rho^{(1)}_{a,j}(e)+H_a(e))
 \mathbf1_{e\ge\max(T,|j|)}\,d\omega_j(e).
\tag{P41}
\]

This positive measure has finite thermal norm at every t > 0.
Exponential growth in sqrt(e) is absorbed into exp(te/2).
For nonzero spin the remaining integral satisfies

\[
\int_{|j|}^\infty\frac{e^{-te/2}}{\sqrt{e^2-j^2}}\,de
 =\int_0^\infty e^{-(t|j|/2)\cosh u}\,du
 \le\sqrt{\frac{\pi}{t|j|}}\,e^{-t|j|/2}.
\tag{P42}
\]

The spin sum converges, and the scalar integral begins at T > 0.
The same applies to the comparison measure with H_a alone.

For a tail cell I of width at most one, Q(I) = mu_I(I) = M > 0
and all nodes remain in I. Since |mu_I| <= Lambda on the selected
unprocessed cell,

\[
\|Q-\mu_I\|_t
 \le(1+e^t)\int_I e^{-te}\,d\Lambda_{a,j}(e).
\tag{P43}
\]

Indeed, the Q contribution is at most exp(-tL)M, at most
exp(t) integral_I exp(-te) d|mu_I|. Continuous cell inputs have
disjoint interiors within each row, so (P43) is summable over
all tail cells. Their full exterior parts, including the direct
remote anchor, have thermal norms at most epsilon(L) times the
finite thermal norm of H_a restricted above T. These are summable
by (P40).

There are finitely many initial corrections. Each has finite thermal
norm, either from (P26) or the bounded-input kernel and anchor bounds,
including the direct remote term on [2C_init,3C_init].
The initialized reference also has finite thermal norm:
its continuum above B is controlled by (P13), the original vacuum
bounds and (P16), and its retained lattice has Gaussian weights.
For fixed positive B there is no problematic scalar integral below B,
since that continuum is exactly zero. The unit contributes
exp(-t delta) <= 1; at delta = 0 it is the separate threshold term.
The possible small-B anchor density on [2B,3B] has already been
counted in (P15)--(P16).

Consequently the series

\[
F_\infty=F_0+\sum_n\mathcal D_{C_n}[\nu_n]
\tag{P44}
\]

converges absolutely in every thermal norm of the complete
positive-energy outputs. All later threshold changes vanish, as do
all vacuum changes. This sums complete modular functions: it neither
applies a Poincare operator to an uncontrolled infinite sum of bare
seeds nor sums auxiliary reduced constants separately from their
compensating spectra.

The resulting reduced functions converge uniformly on compact subsets
of the upper half-plane, since y has a positive lower bound there.
The images of a compact set under S and T are compact, so the
finite-stage modular identities pass to the limit. Polynomial factors
arising from derivatives are absorbed by a slightly smaller positive
temperature if smoothness is required. Dividing by
sqrt(y)|eta(tau)|^2 gives the partition function.

Every nonvacuum atom has integral spin and e >= |j|, with

\[
h=\frac{a+e+j}{2}\ge\frac a2>0,\qquad
\bar h=\frac{a+e-j}{2}\ge\frac a2>0.
\tag{P45}
\]

At delta = 0, the unit has h = hbar = a/2; it is not another vacuum.
The four original vacuum terms are unchanged and form a single vacuum
character. Sections 7 and 8 prove the gap, exact multiplicity and all
genus-one properties in (P2).

## 9. A common K_0(B) for all delta

The choices occur in the following order. Fix B > 0 and form its
actual inverse and anchor. Choose T,U as in (P1), the fixed ellipse
parameters in Section 5, and the universal A_tail from Section 6.
Then impose the finitely many eventual lower bounds on a:

1. a >= 100, the reference estimate (P18), and old-row positivity.
2. The initial reserve (P25) and the endpoint mass increment.
3. a >= 256(U+1), and the full initial exterior budget (P32).
4. a >= U+2, tail positivity and endpoint increments, the reserve
   verified at fixed L = T and propagated by (P35)--(P37), and the
   uniform exterior budget (P39).

Every item holds for all sufficiently large a at this fixed B.
The only delta dependence at initialization is a scalar unit atom
of TV norm one or a prescribed threshold of magnitude one.
The inverse and anchor are fixed independently of delta.
All cell, endpoint, residual and exterior bounds are uniform over
every admissible design. Thus no lower bound on delta or B-delta
is required, and the maximum of these eventual thresholds defines
a finite a_*(B) independent of delta.

Taking K_0(B) = max(1,ceil(31 a_*(B)/100)) gives the quantifiers

\[
\boxed{
\begin{gathered}
\forall B>0\ \exists K_0(B)<\infty:\\
\forall K\in\mathbb Z_{\ge K_0(B)}\ \forall\delta\in[0,B)\
\exists Z_{K,B,\delta}\in\mathcal U_{c_K}\\
\text{from the actual-B initialization and recursion, satisfying (P2).}
\end{gathered}}
\tag{P46}
\]

Here U_c denotes the genus-one class listed in Section 1.
This also allows delta to vary with K within [0,B). It does not assert
continuity of the selected spectrum in delta or a computable numerical
value of K_0(B). Constants and K_0(B) may depend on B without control
as B tends to zero. The anchor argument uses a nonempty [2B,3B]
and proves the result for B > 0; it does not define an anchor at B = 0.

## 10. Precisely which lemma statements need extension

The following are research-note modifications, not edits made to the
manuscript.

| Manuscript statement or earlier note | Required change and justification |
|---|---|
| eq:HS; eq:measure-mapping | For 0 < B < 2 use the B^sharp envelope (P4), or finite B-dependent constants. Do not retain the large-B powers as uniform small-B bounds. |
| prop:inverse-H; eq:inverse-H | Make the existing final-paragraph observation quantitative via compression (P3): inverse norm at most exp(C_* B^sharp). The inverted operator is still P_B. |
| prop:inverse-M; eq:resolvent-M; eq:I-map | Extend the ordinary-measure inverse to all B > 0 using (P4)--(P5). Preserve all singular parts and include atoms at e = abs(J) = B. The operator series remains valid by boundedness and coercivity. |
| eq:zeta-row; eq:anchor-I; eq:anchor-cost | Define the same actual-B anchor for B > 0. Replace the large-B quantitative normalization bound, when unnecessary, by 0 < N_B < infinity from (P6)--(P7); use finite C_B costs (P10). Keep its direct interval [2B,3B]. |
| eq:local-completion; eq:exact-local; eq:full-exterior | The exact algebra is unchanged and now valid for B > 0. For a prescribed threshold r use w+(r-t(w))theta_B. Include the direct remote numerator as in (P15). |
| eq:reference-cost; use of lem:vacuum below energy one | Supply the scalar bound (P13), then use (P14)--(P19) with finite C_B. The nonzero-spin vacuum estimate needs no extension below 1, since that region has no nonzero integer spin. |
| Initial cells and reserve in fixed-cutoff-gaps.md, Sections 3--4 | Use T = 5B^sharp, U = 1024B^sharp, but keep L_j = max(B,abs(j)). Integrate the entire signed continuum, including e < 2 and direct anchor densities. Equations (P22)--(P25) retain the strict exponent margin. |
| Initial part of lem:completion; eq:initial-completion | Replace the hypothesis 2 <= L by 0 < L, with abs(J) <= L and recursive cutoff C >= 2. The entire-kernel ellipse argument in (P26)--(P29) proves the same estimate with no inverse power of L. |
| Short-cell part of lem:completion; eq:tail-completion | No change: every tail cell here has L >= T >= 10 and C_L >= 2. Retain all four exterior terms in (P29), including the direct remote anchor. |
| lem:tail-moments, originally stated for T proportional to a | Use the fixed-T positivity and reserve argument (P35)--(P37). A check only for L = O(a), or using a+L <= C L at fixed T, is insufficient. |
| Earlier low-band protection and complete-output convergence | Keep actual B in the protected region and all node lower endpoints. Sections 7--8 verify every retained atom, the separate threshold, finite initial terms, and summable full tail outputs. |

The argument finds no additional obstruction for fixed B > 0 under
the inherited analytic inputs. The extensions that cannot be skipped
are the ordinary-measure small-B inverse, the actual [2B,3B] anchor,
and the initial completion lemma's lower-end domain. Enlarging T,U
alone would not justify these three steps.
