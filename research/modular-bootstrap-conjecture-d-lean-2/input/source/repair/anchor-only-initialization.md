# Removing the lattice baseline using threshold anchors

Date: 2026-09-17. Analytic supplement to
[positive-cutoff-gaps.md](positive-cutoff-gaps.md) and the
[recursive manuscript](../../../notes/recursive-torus-spectrum/recursive-torus-spectrum.tex).
Only research notes are changed; no numerical calculation is used.

**Conclusion.** The spectral construction can omit the added function
6 Theta and all retained theta-lattice atoms. The proposed
F_MWK + 6 A_B initialization works at every fixed B > 0. It also works
at B = b = kappa a for a sufficiently small fixed positive kappa, using
the manuscript's quantitative large-cutoff bounds, rather than the
fixed-B constants.

One direct way to retain part (i)'s original gap upper bound is to
replace the removed lattice witness by a prescribed scalar atom.
An atom at e = b is admissible in the closed measure band
and gives the stronger conclusion Delta_1 = a+b. Its mass is kept
separate from all continuous moment problems. Part (ii) retains its
exact gap, a single scalar at the first level, and a common K_0(B) for
all delta in [0,B).

The later [half-open cell supplement](half-open-cells.md) supplies a
modified compact selector making that boundary scalar unique as well.
It also corrects the witness discussion in Section 7: the unmodified
closed lex selector already forces left-endpoint nodes at large reserve,
so the prescribed atom is a sufficient choice, not an indispensable
one for the old selector.

This is a different prescription with the same theorem-level properties.
It does not identify its spectra or numerical admissibility constants
with the previously adopted lattice-based prescription.

## 1. Conventions and a proposition that can be cited

Write e = Ehat = Delta-a, a = (c-1)/12, and c_L = c_R = c.
The scalar threshold e = J = 0 is tracked separately from the ordinary
measure space M_B on 0 < e <= B. Let t(sigma) be the threshold
functional. We use the original corrected completion mathscr C,
ordinary-measure inverse I_B, and anchor seed theta_B, with

\[
\mathcal A_B=\mathscr C[\theta_B],\qquad
t(\theta_B)=1,\qquad
[\theta_B+(R\theta_B)d\omega]_{0<e\le B}=0,
\]
\[
\mathcal D_B[\nu]=
\mathscr C\!\left[\mathcal I_B\nu-t(\mathcal I_B\nu)\theta_B\right].
\tag{A1}
\]

For every B > 0 these objects exist by Sections 2 and 5 of
positive-cutoff-gaps.md; for B >= 2 the manuscript also supplies their
quantitative exponential bounds.

The symbol mu_MWK^+ in the question must mean the restriction to
positive energy, not the positive part in the Jordan decomposition.
To avoid that ambiguity, write

\[
d\mu_{\rm MWK}^{>0}=\rho_a^{\rm vac}\,d\omega.
\tag{A2}
\]

It is a signed continuum. Its restrictions to bounded positive bands
are ordinary finite measures. The MWK function has the original
vacuum, this continuum, and threshold coefficient -6.

**Proposition A (anchor initialization without lattice atoms).**
Assume the canonical continuation, kernel/Gram, inverse, anchor,
vacuum and prescribed-count quadrature inputs used by the recursive
manuscript, together with the small-positive-cutoff extensions proved
in positive-cutoff-gaps.md. No theta-lattice summand is needed in
either of the following constructions.

1. **Fixed cutoff.** For every fixed B > 0 there is a finite a_0(B)
   such that, for every a >= a_0(B) and every delta in [0,B), the
   initialization
   \[
   \widetilde F_B^{\rm clear}
   =F_{\rm MWK}+6\mathcal A_B
      +\mathcal D_B[-(\mu_{\rm MWK}^{>0})_{\le B}],
   \qquad
   F_0=\begin{cases}
   \widetilde F_B^{\rm clear}
       +\mathcal D_B[\delta_{(\delta,0)}],&0<\delta<B,\\
   \widetilde F_B^{\rm clear}+\mathcal A_B,&\delta=0,
   \end{cases}
   \tag{A3}
   \]
   followed by the actual-B recursion of positive-cutoff-gaps.md,
   produces a partition function in the genus-one class U_c with
   \[
   e_1=\delta,\qquad d_{\delta,0}=1,\qquad
   e\ge B\ \hbox{for every other nonvacuum primary}.
   \tag{A4}
   \]
   A single a_0(B) works for the whole half-open interval, including
   its threshold case.

2. **Cutoff proportional to a.** There is one fixed auxiliary parameter
   vector and a positive constant kappa_0^A such that for every fixed
   0 < kappa < kappa_0^A and all sufficiently large a, put b = kappa a
   and use
   \[
   F_0=\widetilde F_b^{\rm clear}
          +\mathcal D_b[\delta_{(b,0)}].
   \tag{A5}
   \]
   The growing-cutoff recursion specified below produces Z in U_c with
   \[
   e_1=b,\qquad \Delta_1=a+b.
   \tag{A6}
   \]
   At least the prescribed scalar unit remains at b. This endpoint
   version does not claim multiplicity one there: quadrature nodes
   may coincide with b, which is allowed in part (i).

Here U_c means all the original genus-one properties: one vacuum of
multiplicity one, positive integer nonvacuum multiplicities, integral
spin and uncensored support e >= |J|, local finiteness counting
multiplicity, thermal convergence for every t > 0, and exact S and T
invariance.

At a_K = 100K/31 and c_K = 12a_K+1, (A6) implies both inequalities
of part (i), including

\[
a_K+b_K\le\Delta_1
 \le a_K+b_K+\sqrt{2b_K}+\tfrac12,\qquad
\frac{\Delta_1}{c_K}\longrightarrow\frac{1+\kappa}{12}.
\tag{A7}
\]

For part (ii), (A4) gives the stronger fixed-B uniform statement.
Take K_0^A(B) = max(1,ceil(31 a_0(B)/100)). Any fixed delta >= 0
is covered by choosing a fixed B > delta. The uniqueness in (A4)
refers to the first level, not to the entire scalar sector.

## 2. Exact threshold bookkeeping and the complete exterior

Both parts have one common formula. Let alpha be the prescribed
positive-energy atomic measure (zero or one scalar unit), supported
in 0 < e <= B, and let r be the desired final threshold, equal to
zero or one. Define

\[
\nu=-(\mu_{\rm MWK}^{>0})_{\le B}+\alpha,\qquad
w=\mathcal I_B\nu,\qquad
s=6+r-t(w),\qquad
\sigma=w+s\theta_B,\qquad
F_0=F_{\rm MWK}+\mathscr C[\sigma].
\tag{A8}
\]

For (A3), alpha = delta_(delta,0), r = 0 when delta > 0, and
alpha = 0, r = 1 when delta = 0. For (A5), alpha = delta_(B,0),
r = 0. By linearity, (A8) is exactly (A3) or (A5).

The positive low-band change and total threshold are

\[
[\sigma+(R\sigma)d\omega]_{\le B}=\nu,\qquad
-6+t(\sigma)=-6+t(w)+6+r-t(w)=r.
\tag{A9}
\]

Thus the remaining positive low-band spectrum is precisely alpha.
The vacuum is unchanged. The inverse preserves singular parts and
theta_B is continuous, so there are no other atoms at initialization.
An atom at e = B is permitted by the ordinary measure inverse,
which uses a closed upper endpoint. No inverse is applied to an
origin atom.

The entire added exterior numerator is

\[
q_{a,B,j}(e)=s\,\psi^{\rm num}_{B,j}(e)+(R\sigma)_j(e),
\qquad e>B,
\tag{A10}
\]

where psi_B^num is the anchor's direct scalar density on [2B,3B].
The initialized continuum is zero through B and rho_a^vac+q above B.
The coefficient of the direct density is 6+r-t(w), not merely -t(w).
In particular, neither the six anchor copies nor their direct remote
outputs can be omitted from a reference estimate.

The six units are supplied only once, at initialization. Every later
correction is the ordinary zero-threshold D_C. Re-adding six anchor
units at every recursive step would be a different, incorrect
threshold prescription.

## 3. Fixed B: bounds, moments, and the initial exterior sum

In this section all constants C_B may depend on B but are independent
of a and of delta in [0,B).

The small-B inverse and anchor remain exactly those of the preceding
note, with the actual remote interval [2B,3B]. Their construction
depends on the kernel, not on the chosen baseline. In particular:
the compression of P_max(2,B) proves coercivity of P_B; the resolvent
identity proves the inverse on ordinary measures; and
zeta_B(Bz^2,0) is entire with value -1 at z = 0. Hence

\[
N_B=\int_{2B}^{3B}\zeta_B(E,0)^2\,\frac{dE}{E}>0.
\]

This argument applies even when [2B,3B] lies below 2. It does not
invert an origin atom, change the clearing cutoff, or assume that
the anchor is a positive spectrum.

The scalar vacuum estimate valid down to zero is

\[
|\rho^{\rm vac}_{a,0}(e)|\le Cae\,e^{4\pi\sqrt{ae}}\quad(a\ge100,e>0).
\tag{A11}
\]

It follows by retaining the product-minus-one bracket for all four
vacuum seeds. Other integer-spin rows begin at energy at least one
and satisfy the original spin-edge bounds. Omitting the lattice
removes its source mass. Thus (A8), |6+r| <= 7, and the fixed-B
inverse/anchor bounds give

\[
\|(\mu_{\rm MWK}^{>0})_{\le B}\|_c
 \le C_Ba\,e^{4\pi\sqrt{aB}},\qquad
\|\sigma\|_c+\int\sqrt E\,d|\sigma|
 \le C_B(7+a\,e^{4\pi\sqrt{aB}}),
\]
\[
|q_{a,B,j}(e)|
 \le C_Ba\sqrt e\,e^{4\pi\sqrt{aB}}\quad(e>B,\ |j|\le e).
\tag{A12}
\]

The unit in alpha has norm one, uniformly in its position, and the
direct term in (A10) is covered by the same bound. For small B the
factor needed to compare a bounded remote numerator with sqrt(e)
is absorbed in C_B. No inverse power of delta or B-delta appears.

Take B^sharp = max(2,B), T = 5B^sharp, U = 1024B^sharp,
L_j = max(B,|j|), k = floor(sqrt(aU)), and C_init = 2U+4.
Let H_a(e) = exp(7 sqrt(ae)). The reference error has the bound

\[
\frac{|\rho_{0,j}(e)-\rho^{(1)}_{a,j}(e)|}{H_a(e)}
 \le Cae\,e^{-(7-2\pi)\sqrt{ae}}
      +C_Ba\sqrt e\,e^{4\pi\sqrt{aB}-7\sqrt{ae}}.
\tag{A13}
\]

Its supremum on e >= T tends to zero uniformly in delta. Indeed,
both terms are eventually decreasing there and
7 sqrt(T)-4 pi sqrt(B) >= (7 sqrt(5)-4 pi)sqrt(B^sharp) > 0.
For all large a the supremum is at most 1/2. The old rows
|j| <= T are positive above T+1.

Full continuous variation, including all direct anchor output, obeys

\[
\sum_j\|\rho_{0,j}d\omega_j\|_{\rm TV}
 ([\max(B,|j|),W])
 \le C_Ba W^2e^{4\pi\sqrt{aW}}\quad(W\ge B^\sharp).
\tag{A14}
\]

This counts the entire scalar interval from B, even below 1 or 2.
The prescribed atom is not included in these continuous moments.

For V in [U,U+1], use xi = sqrt(e-|j|) and the initial interval
I_j = [sqrt(L_j-|j|),sqrt(V-|j|)]. The upper-half geometry and
polynomial estimates in the preceding note give, for p >= 0 of
degree <= k and S_+ its maximum on the upper half,

\[
\mathcal L_{j,V}(p)\ge S_+
 \left[\frac{c\,e^{4\sqrt{aV}}}{(k+1)^3}
       -C_Ba e^{4\pi\sqrt{a(T+1)}}6^k\right],
\qquad
\operatorname{Var}(p)\le C(k+1)6^kS_+.
\tag{A15}
\]

The ratio (T+1)/U <= 11/2048 makes
4-log(6)-4 pi sqrt((T+1)/U) > 1. Therefore strict moment positivity
and a variation reserve tending to infinity hold uniformly in
delta, V, and the finite set of initial rows. The endpoint mass
on [U,U+1] is strictly increasing and changes by more than one.
It can be made a positive integer, after which prescribed-count
quadrature gives exactly that many unit atoms. None lies below B.

For a signed cell residual nu_cell = Q-mu_cell,

\[
\|\nu_{\rm cell}\|_{\rm TV}\le2\|\mu_{\rm cell}\|_{\rm TV},
\tag{A16}
\]

because Q has mass mu_cell(I) > 0. Moments of nu_cell vanish through
k. The extended initial completion lemma from positive-cutoff-gaps.md
allows L_j > 0, without requiring L_j >= 2. With
epsilon_ell = 1/8, gamma = pi/4, tau_0 = 1/64, and
a >= 256(U+1), the sum of complete relative exterior errors satisfies

\[
\log\mathfrak E_{\rm init}
 \le-\tfrac12\sqrt{aU}\log a+O_B(\sqrt a+\log a)
 \longrightarrow-\infty.
\tag{A17}
\]

All additional factors from the six anchor copies enter the finite
C_B constants. Their direct densities were already included in
(A14)--(A16). Hence the same 1/8 initial error budget is available.
Sections 5--6 below prove the remaining tail and convergence claims.

This completes the fixed-B initial analysis independently of any
quantitative control as B varies. None of the C_B constants in this
section will be used as growing-cutoff bounds.

## 4. Growing cutoff b = kappa a: a separate quantitative proof

Assume b >= 2 and b < a/100, as holds eventually for each fixed
0 < kappa < 1/100. In this section C, C_ref and other fixed constants
are independent of a, b and kappa. Dependence on fixed auxiliary
parameters is indicated where needed.

### 4.1 The six anchors satisfy the original type of reference bound

Use the large-cutoff estimates from the manuscript:

\[
\|\mathcal I_b\|_{c\to c}\le e^{Cb},\qquad
\|\theta_b\|_c+\int\sqrt E\,d|\theta_b|
       +\|\psi_b^{\rm num}\|_\infty\le e^{Cb}.
\tag{A18}
\]

The small-B identity-theorem argument alone would not suffice here;
(A18) is essential quantitative input. Integration of the vacuum
bound, including (A11) in the scalar row, gives

\[
\|(\mu_{\rm MWK}^{>0})_{\le b}\|_c
 \le Ca b^{5/2}e^{4\pi\sqrt{ab}}.
\tag{A19}
\]

There is no lattice count to add. The boundary witness in (A5) has
weighted norm one and sqrt(E)-moment sqrt(b), a polynomial cost.
With (A8), (A18), and the compact physical-input bound applied up to
3b, the full exterior (A10) satisfies

\[
|q_{a,b,j}(e)|\le\sqrt e\,\widetilde V_{a,b},\qquad
\widetilde V_{a,b}
 \le Ca b^4 e^{4\pi\sqrt{ab}+C_{\rm ref}b},
\quad e>b,\quad |j|\le e.
\tag{A20}
\]

The constants may be enlarged from the original proof. To see why
the added terms are covered, both ||sigma||_c and its sqrt(E)-moment
are bounded by exp(Cb)(||nu||_c+6). The direct remote term is bounded
using (6+|t(w)|)||psi_b^num||_infinity and e >= 2b >= 4 on its support.
Products of exponential bounds remain exp(C_ref b); fixed powers
of b and the coefficient 6 can be absorbed by enlarging C_ref.
This proves (A20) uniformly, not with an uncontrolled C_b.

For W >= b, continuous variation obeys

\[
\sum_j\|\rho_{0,j}d\omega_j\|_{\rm TV}
 ([\max(b,|j|),W])
 \le CW^2\left[a e^{4\pi\sqrt{aW}}+\widetilde V_{a,b}\right].
\tag{A21}
\]

Both the direct anchor and its induced continuum are included.
The prescribed atom at b is separate and never enters (A21).

Choose a fixed R_0 > 5, large enough that

\[
7\sqrt{R_0}>4\pi+C_{\rm ref}/10+1,\qquad T=R_0b.
\tag{A22}
\]

The inequality b/a < 1/100 gives
C_ref b <= (C_ref/10)sqrt(ab). After dividing (A20) and the vacuum
remainder by H_a(e), the supremum on e >= T occurs at T for all
large a and tends to zero for each fixed kappa. Polynomial factors
contribute only O_kappa(log a) to the logarithm. Thus

\[
|\rho_{0,j}(e)-\rho^{(1)}_{a,j}(e)|\le\tfrac12H_a(e)
\qquad(e\ge T)
\tag{A23}
\]

eventually, uniformly in output spin. The old rows are positive on
e >= T+1. Their combined negative variation is bounded by

\[
\log(2+N_-)\le C_N\sqrt{ab}+O_\kappa(\log a),
\tag{A24}
\]

by (A21) at W = T+1. C_N depends on the now fixed R_0 and
C_ref, not on the later scale R_init or on kappa.

### 4.2 Moment reserve and integer endpoints

Fix R_init >= 16R_0 with C_N/sqrt(R_init) <= 1, and put

\[
U=R_{\rm init}b,\qquad
L_j=\max(b,|j|),\quad |j|\le T,\qquad
k=\lfloor\sqrt{aU}\rfloor,\qquad C_{\rm init}=2U+4.
\tag{A25}
\]

The upper-half geometry is the original one. For V in [U,U+1]
and a nonnegative degree-k polynomial, it gives

\[
\mathcal L_{j,V}(p)\ge S_+
 \left[\frac{c\,e^{4\sqrt{aV}}}{(k+1)^3}-C N_-6^k\right].
\tag{A26}
\]

By (A24), the logarithm of the negative term is at most

\[
\left(\frac{C_N}{\sqrt{R_{\rm init}}}+\log6\right)\sqrt{aU}
 +O_\kappa(\log a)
 \le(1+\log6)\sqrt{aU}+O_\kappa(\log a).
\]

This is strictly below the positive coefficient 4.
The resulting reserve obeys

\[
\beta_a\ge
 \frac{c\,e^{4\sqrt{aU}-k\log6}}{(k+1)^4}\longrightarrow\infty,
\tag{A27}
\]

and also beta_a/(k+2) tends to infinity. Endpoint density on [U,U+1]
is positive and its integrated increment exceeds one. The same
integer endpoint and unit-node rules apply in every old row.
All nodes have e >= b. The witness is held out of the continuous
functional, so it causes no additional quadrature constraint.

### 4.3 Initial exterior errors and the sufficient kappa range

Choose the fixed ellipse parameters with
gamma = 2 pi epsilon_ell, 2 gamma < 7, and
0 < tau_0 <= min(epsilon_ell^2,1/10); for example the same
epsilon_ell = 1/8 and tau_0 = 1/64 work.
Set vartheta = R_init kappa, so U = vartheta a.
Assume

\[
\kappa<\frac1{100},\qquad
\kappa<\frac{\tau_0}{R_{\rm init}},\qquad
\kappa<\frac{\varepsilon_{\rm ell}^2}{4R_{\rm init}}.
\tag{A28}
\]

Then U+1 <= tau_0 a and
varpi_* = epsilon_ell sqrt(a/(U+1)) >= 2 for all large a.
The initial completion estimate controls the entire exterior
formula (A31) below. The source estimate (A21), (A16), and
O(a) old rows give

\[
\begin{split}
\log\mathfrak E_{\rm init}
&\le C_0\sqrt{a(U+1)}+C_1U
 -\lfloor\sqrt{aU}\rfloor
       \log\!\left(\varepsilon_{\rm ell}\sqrt{\frac a{U+1}}\right)
 +O_\kappa(\log a)\\
&\le a\sqrt\vartheta
 \left[C_0+C_1\sqrt\vartheta
       -\log\frac{\varepsilon_{\rm ell}}{\sqrt\vartheta}\right]
 +O_\vartheta(\log a).
\end{split}
\tag{A29}
\]

C_0,C_1 are fixed positive constants independent of vartheta, after
the preceding parameter choices. In the first line they may be
enlarged to obtain the second. The structural contributions are:

- Source mass has logarithm at most
  C sqrt(a(U+1)) + C U + O_kappa(log a) by (A20)--(A21).
- The inverse and anchor at C_init cost O(C_init) = O(U) in the
  logarithm of the complete correction.
- Moment cancellation contributes
  -a sqrt(vartheta) log(epsilon_ell/sqrt(vartheta))
  + O_vartheta(1).
- Polynomial prefactors and the number of old rows cost only
  O_vartheta(log a).

The six initialization anchors and boundary witness fit into the
first contribution by the uniform bound (A20).
In particular, the fixed-B asymptotic
-sqrt(aU) log(a)/2 from (A17) is not being used when U grows with a.

After enlarging C_0,C_1 if needed, the sufficient symbolic choice is

\[
\boxed{\quad
\kappa_0^A=
\min\left\{
 \frac1{100},\frac{\tau_0}{R_{\rm init}},
 \frac{\varepsilon_{\rm ell}^2}{4R_{\rm init}},
 \frac{\varepsilon_{\rm ell}^2}{R_{\rm init}}
                  e^{-2(C_0+C_1+1)}
\right\}>0.
\quad}
\tag{A30}
\]

For every fixed 0 < kappa < kappa_0^A, vartheta < 1 and the bracket
in (A29) is less than -1. The summed initial relative error therefore
tends to zero, and is eventually at most 1/8.

The construction uses the same order of choices as the manuscript:
first the analytic bounds and ellipse parameters, then R_0 and
R_init, then the universal tail-degree constant and error budget,
and finally kappa and sufficiently large a. Formula (A30) may be
more restrictive than an earlier choice. No previously computed
numerical kappa certificate is automatically transferred to this
different initialization.

## 5. Full recursive exterior, tail reserve, and additivity

This section applies to both regimes. For a cell residual nu_cell
with matched xi moments through degree k >= 1, put

\[
v=\mathcal I_C[(R\nu_{\rm cell})_{\le C}d\omega].
\]

The residual nu_cell has zero mass, t(nu_cell) = 0, and zero scalar
rank moment; these claims are not made about v. The complete repair
is nu_cell-v+t(v)theta_C at the seed level, so its full exterior is

\[
\boxed{\quad
r_{C,j}[\nu_{\rm cell}]
 = (R\nu_{\rm cell})_j-(Rv)_j
   +t(v)(R\theta_C)_j+t(v)\psi^{\rm num}_{C,j},
 \qquad e>C.
\quad}
\tag{A31}
\]

The last term is the direct remote anchor on [2C,3C].
There is no factor 6 in (A31); that factor corrected the baseline
threshold once in (A8).

For an initial cell the extended initial completion lemma gives

\[
|r_{C,j}[\nu_{\rm cell}](e)|
 \le C_*\|\nu_{\rm cell}\|_{\rm TV}\sqrt a\,\varpi^{-k}
       e^{C_*C+\gamma\sqrt{aC}}\sqrt e\,e^{\gamma\sqrt{ae}},
\tag{A32}
\]

where varpi >= epsilon_ell sqrt(a/(U+1)).
For the fixed-B case the lemma with 0 < L < 2 is needed;
for growing b, eventually L >= b >= 2 and the printed manuscript
version suffices. Both (A17) and (A29) sum this full bound, not only
its raw-kernel or inverse-induced terms.

After the initial block use least fronts and short cells, with

\[
k_L=\lceil A_{\rm tail}(a+L)\rceil,\qquad
C_L=2+\max(U+2,L),\qquad \tfrac12\le V-L\le1.
\tag{A33}
\]

The front satisfies L >= T >= 10. Ensure U+2 <= a; this holds after
increasing a in the fixed-B case, and follows eventually from
vartheta < tau_0 < 1 in the growing case. Thus
C_L <= C_*(a+L) with a universal constant.

Assuming the unprocessed continuum obeys
|rho_current-rho_a^(1)| <= H_a, the signed-tail polynomial estimate is

\[
\mathcal L(p)\ge\frac1{\sqrt{L+1}}
 \left[\frac{c\,e^{8\sqrt{aL}}}{(k_L+1)^6}
       -C_*e^{7\sqrt{a(L+1)}}\right]\int p(\xi)\,d\xi.
\tag{A34}
\]

It retains the xi^2 factor at spin openings.
For L >= 10, 8sqrt(aL)-7sqrt(a(L+1)) >= sqrt(aL)/2.
The function sqrt(aL)/2-6log(a+L) is increasing in L when a > 12
and tends to infinity at L = 10 as a grows. Therefore positivity
holds uniformly on all L >= 10 in both regimes.

The variation reserve satisfies

\[
\beta_{a,L}\ge
 \frac{c\,e^{8\sqrt{aL}}}{(L+1)(k_L+1)^{10}}.
\tag{A35}
\]

After bounding k_L+1 by C_(A_tail)(a+L), a smooth lower bound on
beta_(a,L)/(k_L+1) has logarithmic derivative at least

\[
\frac{4\sqrt a}{\sqrt L}-\frac1{L+1}-\frac{11}{a+L}
 \ge\frac{4\sqrt{aL}-12}{L}>0.
\]

Its value at L = 10 tends to infinity, proving a uniform reserve
over the entire tail. The final movable half interval has
e-|j| >= 1/2, giving positive density and mass increment greater
than one. Thus integer endpoints and unit nodes continue to exist.
This proof covers fixed T without assuming a+L <= C L there.

On a selected cell the invariant and (A16) give
log(2+||nu_cell||_TV) <= C_*(a+L). The full short-cell completion
bound, including all four terms in (A31), is

\[
|r_{C_L,j}[\nu_{\rm cell}](e)|
 \le C_*\|\nu_{\rm cell}\|_{\rm TV}\sqrt{C_L}\,
       2^{-k_L}e^{C_*C_L}\sqrt e\,e^{C_1\sqrt e}.
\tag{A36}
\]

For all sufficiently large a its maximum relative to H_a is at most
C_* ||nu_cell||_TV C_L exp(C_* C_L) 2^(-k_L).
Choose one sufficiently large universal A_tail so this is bounded by

\[
\epsilon(L)=\frac1{64}(2+L)^{-4}.
\tag{A37}
\]

The positive exponential costs in a+L are dominated by
-A_tail(a+L)log(2); the remaining margin covers the polynomial
factor in (A37). This choice is independent of B and kappa.

There are at most 2(2n+1) tail cells with front in [n,n+1), since
only spins |j| <= n are possible and each row advances by at least
1/2. Consequently

\[
\sum_{\rm tail\ cells}\epsilon(L)
 \le\frac4{64}\sum_{n\ge0}(n+2)^{-3}\le\frac1{32}<\frac18.
\tag{A38}
\]

Adding the reference budget 1/2, the total initial budget 1/8, and
this tail budget closes the induction. The scalar threshold and
the protected prescribed atom are not sources in the induction:
they remain separate from the continuous row densities.

## 6. Protection, local finiteness, and thermal convergence

All initial cells start at L_j = max(B,|j|), using B = b in the
growing case. Their repairs have cutoff C_init > U+1, prescribed
output only in their own cell, and zero threshold. They therefore
leave other initial moment problems and all atoms below their
lower endpoint unchanged.

For a tail front L, earlier selected fronts are no larger than L.
Every earlier tail endpoint is at most L+1 and every initial
endpoint is at most U+1. Thus C_L = 2+max(U+2,L) exceeds all
previously processed endpoints as well as the current endpoint.
Exact local output preserves cleared regions and existing atoms.
Exterior output is continuous and cannot subtract an atom outside
the cutoff either. Only processed endpoints need protection; an
earlier completion cutoff itself may be larger than a later one.

In the fixed-B family every new node has e >= B > delta, so the
prescribed scalar unit remains the unique first-level primary.
Its threshold coefficient, when delta = 0, is unchanged.
In the growing family all nodes have e >= b and the scalar unit
at b cannot disappear. Nodes at b may add multiplicity; no node
has smaller energy.

The least front tends to infinity: if it were bounded, infinitely
many steps would occur among finitely many spin rows, while each
selected row advances at least 1/2. Consequently each bounded band
stabilizes after finitely many steps, with no remaining continuum.
There are finitely many contributing cells in that band and
finitely many unit nodes in each cell. There is now no retained
lattice to count. The prescribed finite atomic measure and all
quadrature nodes form a locally finite spectrum with positive
integer multiplicities.

For each constructed member, fix its finite a and B (or finite
b = kappa a), and any t > 0. Thermal convergence is a statement
at that member; it does not require a uniform thermal norm as
K tends to infinity. Use the comparison measure

\[
d\Lambda_{a,j}(e)=
 \bigl(\rho^{(1)}_{a,j}(e)+H_a(e)\bigr)
 \mathbf1_{e\ge\max(T,|j|)}d\omega_j(e).
\tag{A39}
\]

Its thermal norm is finite. Exponentials in sqrt(e) are absorbed
into exp(te/2), and the remaining nonzero-spin integrals obey

\[
\int_{|j|}^{\infty}\frac{e^{-te/2}}{\sqrt{e^2-j^2}}\,de
 \le\sqrt{\frac{\pi}{t|j|}}\,e^{-t|j|/2}.
\]

The spin sum converges and the scalar integral starts at T > 0.
The same argument applies with H_a alone.

For each tail cell I of width at most one,

\[
\|Q-\mu_I\|_t
 \le(1+e^t)\int_I e^{-te}\,d\Lambda_{a,j}(e).
\tag{A40}
\]

Indeed, Q(I) = mu_I(I) = M > 0, M <= |mu_I|(I), and all nodes
remain inside I. These bounds sum to a finite value because cell
interiors are disjoint within each spin row. The complete exterior
thermal norms sum to a finite value by (A37)--(A38) and the finite
thermal norm of H_a above T.

There are finitely many initial corrections for each a, even though
their number is O(a) in the growing case. Each has finite thermal
norm by (A32). Their summed relative exterior norm is at most 1/8
by the appropriate initial estimate. The reference continuum has
finite thermal norm by (A12) or (A20), the vacuum bounds, and its
positive lower cutoff B. Its prescribed atom or threshold has
finite mass. All direct remote-anchor contributions are included
in those estimates.

It follows that

\[
F_\infty=F_0+\sum_n\mathcal D_{C_n}[\nu_n]
\tag{A41}
\]

converges absolutely in every thermal total-variation norm of the
complete positive-energy outputs. The later threshold changes and
vacuum changes are zero. One must sum these complete outputs;
there is no assertion that infinitely many bare seeds or their
auxiliary reduced constants can be summed separately.

The reduced functions converge uniformly on compact subsets of
the upper half-plane. Exact S and T invariance passes to the limit
since the images of compact sets are compact. The weights of every
nonvacuum atom are

\[
h=(a+e+j)/2\ge a/2>0,\qquad
\bar h=(a+e-j)/2\ge a/2>0.
\tag{A42}
\]

Thus no added atom is a vacuum. In particular, the threshold scalar
has h = hbar = a/2. The original vacuum remains unique. The limit
therefore has every required genus-one property.

At fixed B all lower-a requirements and estimates are uniform in
delta, since its positive atom has norm one and its threshold
prescription has magnitude at most one. The inverse and anchor
are chosen independently of delta. Taking the maximum of the
finitely many eventual lower-a thresholds proves the common
a_0(B) and K_0^A(B) in Proposition A. There is no claim of uniformity
as B tends to zero. In the growing case this maximum instead
depends on the fixed kappa and uses (A30), proving its stated
large-a quantifiers.

## 7. How is the gap upper bound retained without a lattice witness?

The candidate clear initialization by itself, with alpha = 0 and
r = 0 in (A8), also obeys all the estimates above. It therefore
produces a valid spectrum with e_1 >= b in the growing regime.
Nonemptiness does not require a lattice: the initial scalar cell
has positive integer mass and supplies at least one unit atom.
This yields the elementary upper bound e_1 <= U+1.

That selector-independent upper bound is insufficient for the original
theorem. The old proof of

\[
e_1\le b+\sqrt{2b}+\tfrac12
\]

used a retained theta atom explicitly. A different argument is available
for the unmodified closed lexicographic selector: once the scalar reserve
exceeds 3/2, subtract one evaluation at its left endpoint. The residual
has reserve greater than 1/2 and positive integer mass M-1, so a feasible
M-node design includes that endpoint. Lexicographic minimization must
then include it as well. This proves e_1 = b even without a separately
prescribed atom. See Section 8 of [half-open-cells.md](half-open-cells.md)
for the proof and the correction to the original version of this section.

The prescription (A5) resolves it without changing the clearing
cutoff: insert one scalar atom exactly at the closed boundary b.
The norm and moment cost of this atom are already in (A19)--(A20),
and exact local repair puts it there while retaining zero threshold.
The atom is then kept out of all continuous cell inputs. This
establishes e_1 = b independently of which allowed quadrature
design is selected and proves the original upper bound as a
corollary.

No uniqueness at b was required by part (i). With the unmodified closed
lex selector and the prescribed unit in (A5), the endpoint-reservation
argument actually adds at least one more scalar at b for large a.
The [half-open selector](half-open-cells.md) changes this: it retains
(A5) and the same full cell moments, but places every recursive node
strictly above its left endpoint. It therefore makes the first scalar
unique without enlarging the clearing cutoff. The interior prescription
delta < B in part (ii) already has the necessary separation.

## 8. Proof dependencies and necessary changes

| Item | Change in the construction or proof |
|---|---|
| Baseline and initial threshold | Start with F_MWK of threshold -6. Use s = 6+r-t(w) in (A8); no 6 Theta is added. |
| Meaning of mu_MWK^+ | It is the signed positive-energy restriction (A2), not the Jordan positive part. The latter would leave an uncancelled negative low spectrum. |
| Inverse, rank correction and anchor | No operator is changed. Use the existing small-B extensions at fixed B and the quantitative exp(Cb) estimates for growing b. The rank-one correction inside R is still required by the inverse proof. |
| Initial atomic state | It contains only the prescribed scalar unit, or a separately tracked threshold. There are no retained lattice atoms. |
| Initial exterior | Replace the anchor coefficient by 6+r-t(w), and retain the direct remote density (A10) on [2B,3B]. |
| Fixed-B moment reserve and completion | Enlarge C_B in (A12)--(A17). Keep actual L_j = max(B,abs(j)), including lower endpoints below 2, and the same auxiliary T,U. |
| Growing-b source and reference estimates | Reprove the uniform bounds (A18)--(A24). Enlarge universal C_ref, then choose R_0 by (A22) and R_init using the new C_N. |
| Growing-b initial-error bound | Use vartheta = R_init kappa and (A29), with new fixed C_0,C_1. Choose a sufficient positive range (A30). The fixed-B logarithmic decay cannot be substituted here. |
| Tail reserve, exterior and induction | Same moment-cancelled correction with all four terms (A31). A universal tail degree and a summable budget work in both regimes. The factor 6 is not repeated in tail steps. |
| Local finiteness and thermal convergence | Count prescribed atoms and unit nodes only. Sum complete direct and exterior outputs as in (A39)--(A41). |
| Part (i) upper-gap witness | Add D_b[delta_(b,0)] and keep the atom separate. This proves exact gap a+b, stronger than the former two-sided bound. |
| Part (ii) first-level multiplicity and uniformity | Use alpha at delta < B or threshold r = 1 at delta = 0; all later nodes have e >= B. One K_0^A(B) works for the whole interval. |

The original manuscript still uses Theta as an auxiliary comparison
function in the proof of the compact-input arithmetic kernel bound
(lem:arithmetic, via P_(1,1)-2 Theta). That analytical input is retained
here. Removing the added 6 Theta from the partition function and
removing all lattice atoms from the produced spectrum does not
require deleting that proof tool. A demand that Theta never occur
anywhere in an auxiliary proof would require an alternative proof
of that bound and is not established by this note.

Under the stated analytic inputs, there is no new obstruction to
the anchor initialization in either regime. Formula (A5) supplies an
explicit replacement for the lattice witness, independently of later
quadrature choices; the unmodified lex selector also admits the
endpoint-reservation argument recorded above. The necessary constants
and parameter choices above are analytic existence bounds, not
new numerical certificates.
