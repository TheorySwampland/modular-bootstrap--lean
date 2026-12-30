# Continuous reference and gap repair

Date: 12 September 2026. Scope: the [complete torus class and Conjecture C](../statement.md). This note constructs a positive modular baseline with a censored spinning pair and an exact compact repair of a prescribed low band at generic cutoffs. A positive vacuumless modular reserve permits a strictly positive exterior anchor at every such cutoff. At the fixed cutoff \(b=1/100\), one finite positive anchor suffices to preserve the entire continuum: this gives an actual positive continuous reference with support gap \(a+1/100\), where \(a=(c-1)/12\).

For cutoffs proportional to \(a\), exact gap cancellation, nonnegative remaining atoms and eventual continuum positivity are established, but the continuum sign in a finite intermediate energy region remains unresolved. No positive reference with a fixed positive asymptotic ratio margin, discrete integer spectrum or counterexample to C is claimed. The construction does not impose OPE or higher-genus conditions. Its chosen baseline is parity invariant; that is a construction choice, not a restriction on the target class.

## Convention

Put

\[
a=\frac{c-1}{12},\qquad
e=\Delta-a,\qquad j=h-\bar h,\qquad
F=\sqrt y\,|\eta|^2Z.
\]

Use the canonical regularized Keller–Maloney completion \(\mathcal P_{E,J}\) in the [seed note](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/spinning-seed-route.md#seed-and-regularization), with its ordinary primary inverse measure. This does not assert absolute convergence of the original individual Poincaré sums at the continued parameter. Its direct seed is \(\sqrt y e^{-2\pi Ey+2\pi iJx}\). Its induced primary measure is supported on \(e\ge |j|\). The baseline is

\[
B_a=F_{\rm MWK}+6\Theta
\]

from the [Hecke note](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/hecke-wave-route.md#baseline), including its exact Virasoro vacuum. Its scalar threshold atom is zero.

Write

\[
w_j(e)=\sqrt{e^2-j^2}\quad(j\ne0),\qquad w_0(e)=e,
\qquad q_j(e)=w_j(e)\rho_j(e)
\tag{1}
\]

for a continuous density. Scalar threshold atoms are always kept separately. For an uncensored seed \(E\ge |J|\), its induced continuum kernel is \(k_{jJ}(e,E)=Q_{jJ}(e,E)/w_j(e)\), where

\[
\begin{aligned}
Q_{jJ}(e,E)={}&
2\mathbf1_{j\ne0,\ J\ne0}Z_{j,J}(1/2)\\
&+2\sum_{s\ge1}\frac{S(j,J;s)}s
\left[
\cos\!\left(\frac{2\pi}{s}\sqrt{(E+J)(e+j)}\right)
\cos\!\left(\frac{2\pi}{s}\sqrt{(E-J)(e-j)}\right)-1
\right].
\end{aligned}
\tag{2}
\]

The higher-order formula and the continued zeroth term are justified in the [compact seed calculation](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/spinning-seed-route.md#compact-uncensored-repair). Each cosine is interpreted by its even entire power series. Equation (2) is entire in each energy variable and locally normally convergent, since the bracket is \(O(s^{-2})\) and \(|S(j,J;s)|\le s\). For real uncensored variables,

\[
\left|Q^{(\ge1)}_{jJ}(e,E)\right|\le C\sqrt{Ee}.
\tag{3}
\]

Indeed the bracket is bounded by \(\min(2,C Ee/s^2)\), and summing this bound proves (3). The induced scalar atom has coefficient

\[
c_0=-1,\qquad c_J=2d(|J|)\quad(J\ne0),
\tag{4}
\]

where \(d(n)\) is the divisor count. The direct seed is not included in (2) or (4).

## Joint arithmetic estimate

The [fixed-input estimate](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/spinning-seed-route.md#fixed-input-spin-estimate) gives

\[
|Z_{N,1}(1/2)|\le C|N|,\qquad N\in\mathbb Z\setminus\{0\},
\tag{5}
\]

with one constant for both signs of \(N\). It follows from the smooth auxiliary completion of \((E,J)=(1,1)\), its scalar \(\sqrt y\) cusp term, modular reduction and evaluation at height \(1/|N|\). It does not assume an \(L^2\) resolvent estimate.

Selberg's identity gives, for all integer \(m,n\) and positive \(s\),

\[
S(m,n;s)=
\sum_{\ell\mid(m,n,s)}
\ell\,S\!\left(1,\frac{mn}{\ell^2};\frac{s}{\ell}\right).
\tag{6}
\]

The identity and an elementary proof appear in [Ping Xi, arXiv:2306.16929v1, 29 June 2023, (1.1) and §2](https://arxiv.org/html/2306.16929v1); see also [Harcos–Károlyi, Theorem (2)](https://users.renyi.hu/~gharcos/selberg_identity.pdf). Both sources were inspected on 12 September 2026. They use the same additive-character normalization and explicitly permit both signs.

For \(mn\ne0\), summing (6) in the absolutely convergent half-plane gives

\[
Z_{m,n}(z)=
\sum_{\ell\mid(m,n)}
\ell^{1-2z}Z_{1,mn/\ell^2}(z).
\]

This finite identity continues meromorphically. All terms are regular at \(z=1/2\), so (5) proves

\[
\boxed{|Z_{m,n}(1/2)|\le C\zeta(2)|mn|.}
\tag{7}
\]

If exactly one index is zero, the continued value is zero. This argument supplies a joint bound sufficient here. It does not import the conjectural estimate in the final paragraph of Keller–Maloney Appendix B.

Equations (2), (3) and (7) imply, for any finite-variation compact uncensored seed measure \(\nu\),

\[
|q_{\nu,j}(e)|
\le C\left(
|j|\sum_J |J|\,\|\nu_J\|_{\rm TV}
+\sqrt e\sum_J\int\sqrt E\,d|\nu_J|(E)
\right).
\tag{8}
\]

The scalar induced atom remains separate. In particular, the continuum correction is bounded by \(C_\nu(e+\sqrt e)\) uniformly over \(|j|\le e\). All these induced signed measures have absolute thermal convergence. Polynomial factors are absorbed by the thermal exponential; the output-edge integral is a \(K_0\) integral for \(j\ne0\), while the scalar kernel is regular at zero.

## Positive censored pair

Choose the unbounded sequence

\[
a=\frac{100K}{31},\qquad K\in\mathbb Z_{>0},
\]

and put

\[
E_0=\frac a{100},\qquad
m=K-E_0=\frac{3a}{10},\qquad
n=K+E_0=\frac{8a}{25}.
\tag{9}
\]

Define

\[
C_a=B_a+\mathcal P_{E_0,K}+\mathcal P_{E_0,-K}.
\tag{10}
\]

Both direct seeds have multiplicity one. Their physical weights are \((33a/50,7a/20)\) and its reflection. Thus their total dimension is \(101a/100\), their twist is \(7a/10\), and both chiral weights are strictly positive.

**Proposition 1.** For every sufficiently large \(K\), (10) has a nonnegative full primary measure and a strictly positive continuum at every \(e>|j|\). All its nonvacuum atoms are nonnegative.

The following proof gives uniform continuum margins. The value of “sufficiently large” need not be effective because (5) is used with an unspecified absolute constant.

### Scalar margin

Set

\[
t=2\pi\sqrt{ae},\qquad r=\sqrt{1-2/a},\qquad
\eta=\frac3{10},\quad \kappa_0=\frac1{100}.
\]

For the scalar continuum define \(\mathcal S=e\rho_0/4\). Here \(\phi\) and \(\mu\) are the Euler totient and Möbius functions, \(c_s(K)=S(0,K;s)\) is a Ramanujan sum, and \(\sigma_p(K)=\sum_{\ell\mid K}\ell^p\). The exact vacuum expression is

\[
\mathcal S_{\rm vac}(t)
=\sum_{s\ge1}\frac1s
\left[
\frac{\phi(s)}2\bigl(\sinh^2(t/s)+\sinh^2(rt/s)\bigr)
-\mu(s)\bigl(\cosh(t/s)\cosh(rt/s)-1\bigr)
\right].
\tag{11}
\]

It bounds below

\[
V(rt),\qquad
V(t)=\sum_{s\ge1}\frac{\phi(s)-\mu(s)}s\sinh^2(t/s).
\tag{12}
\]

To check this separately at each denominator, put \(A=\cosh(t/s)\), \(B=\cosh(rt/s)\). The difference is

\[
\frac{A-B}{2s}\left[\phi(s)(A-B)+2(\phi(s)-\mu(s))B\right]\ge0.
\]

The difference also has nonnegative Taylor coefficients. The pair contributes exactly

\[
\mathcal S_{\rm pair}(t)=
\sum_{s\ge1}\frac{c_s(K)}s
\left[
\cosh(\sqrt\eta\,t/s)\cos(\sqrt{\eta+2\kappa_0}\,t/s)-1
\right].
\tag{13}
\]

Let \(z=\sqrt\eta+i\sqrt{\eta+2\kappa_0}\), so \(|z|^2=31/50\). Multiplying the coefficient of \(t^{2N}/(2N)!\) by \(\zeta(2N+1)\), the corresponding coefficients in \(V(rt)\) and (13) are

\[
A_N=2^{2N-1}r^{2N}\bigl(\zeta(2N)-1\bigr),
\qquad
B_N=\operatorname{Re}(z^{2N})\sigma_{-2N}(K).
\tag{14}
\]

These formulas use the Ramanujan Dirichlet identity and are exact at every \(K\).

For \(a\ge100\), \(r^2\ge49/50\). For \(N\ge2\),

\[
A_N\ge\frac12r^{2N},\qquad
\frac{|B_N|}{A_N}
\le2\left(\frac{31}{49}\right)^N\zeta(2N)
\le\frac{11}{5}\left(\frac{31}{49}\right)^2<\frac9{10}.
\tag{15}
\]

Here \(\zeta(2N)\le\zeta(4)<11/10\). For \(N=1\), \(B_1=-2\kappa_0\sigma_{-2}(K)\), and

\[
\frac{|B_1|}{A_1}
\le\frac{\kappa_0\zeta(2)}{r^2(\zeta(2)-1)}
<\frac1{10}.
\]

For example, \(\zeta(2)<5/3\) and \(\zeta(2)-1>1/2\) suffice for the last strict inequality. Normal convergence of the coefficient series now proves

\[
\mathcal S_{\rm vac}(t)+\mathcal S_{\rm pair}(t)
\ge\frac1{10}V(rt)
\ge\frac1{10}\sinh^2(rt/2).
\tag{16}
\]

The final term is the \(s=2\) summand of (12). In particular,

\[
\rho_{C_a,0}(e)
\ge\frac{2}{5e}\sinh^2\!\left(\pi\sqrt{(a-2)e}\right)
\ge\frac25\pi^2(a-2)>0.
\tag{17}
\]

This is a uniform scalar margin, including its limiting value at \(e=0\). The coefficientwise proof also shows that \(\rho_{C_a,0}(e)\) has nonnegative Taylor coefficients, so this scalar density is nondecreasing on \([0,\infty)\).

### Nonzero-spin margin

Parity permits \(j\ge1\). Put

\[
u=e+j\ge2,\qquad v=e-j\ge0,\qquad v_0=\frac1{100},
\]

and

\[
D_a(x)=\cosh(2\pi\sqrt{ax})
-\cosh(2\pi\sqrt{(a-2)x}).
\]

The exact vacuum denominator-one numerator is \(2D_a(u)D_a(v)\). The continued zeroth numerator of the vacuum and pair is \(O(a|j|)\), uniformly, by (7).

Every subtracted cosh or mixed cosine product obeys an elementary second-derivative estimate. Together with \(|S|/s\le1\), this bounds the full vacuum denominator-\(s\ge2\) tail by

\[
Cae\,\exp\!\left(\pi\sqrt a(\sqrt u+\sqrt v)\right).
\tag{18}
\]

It bounds the pair's complete higher-order contribution by

\[
Cae\,\exp\!\left(2\pi\sqrt{\eta a}(\sqrt u+\sqrt v)\right),
\tag{19}
\]

and its denominator-\(s\ge2\) tail by the same expression with \(2\pi\) replaced by \(\pi\). The constants are independent of \(a,e,j,K\) in (9). Indeed each bracket is bounded by \(Cae\,s^{-2}\) times its indicated exponential with an additional factor \(1/s\) in the exponent, and the remaining sum of \(s^{-2}\) converges.

First suppose \(v\ge v_0/a\). Integrating the hyperbolic sine between \(2\pi\sqrt{(a-2)x}\) and \(2\pi\sqrt{ax}\) gives, uniformly for \(x\ge v_0/a\) and \(a\ge100\),

\[
D_a(x)\ge c_*\sqrt{x/a}\,
\exp(2\pi\sqrt{(a-2)x}).
\]

The lower endpoint of that hyperbolic sine stays bounded away from zero. Consequently,

\[
2D_a(u)D_a(v)
\ge c_* a^{-3/2}
\exp\!\left(2\pi\sqrt{a-2}(\sqrt u+\sqrt v)\right).
\tag{20}
\]

Both \(\sqrt{a-2}-\sqrt{\eta a}\) and \(\sqrt{a-2}-\sqrt a/2\) are bounded below by a positive multiple of \(\sqrt a\) for large \(a\). Thus (20) dominates (18), (19) and the continued constant uniformly over \(e\ge j\ge1\). The factors \(ae\) and \(a|j|\) cause no loss of uniformity: \(\sqrt u+\sqrt v\ge\sqrt{2e}\), and an exponential in \(\sqrt{ae}\) dominates these polynomials uniformly for \(e\ge1\).

Now suppose \(0\le v\le v_0/a\). The pair's denominator-one numerator is

\[
2\cosh(2\pi\sqrt{mu})\cos(2\pi\sqrt{nv})
+2\cos(2\pi\sqrt{nu})\cosh(2\pi\sqrt{mv})-4.
\tag{21}
\]

Here \(\cos(2\pi\sqrt{nv})\ge3/4\), while \(\cosh(2\pi\sqrt{mv})\) is bounded by an absolute constant. Therefore (21) is at least

\[
\frac34\exp(2\pi\sqrt{\eta au})-C.
\tag{22}
\]

The vacuum denominator-one term is nonnegative. The remaining vacuum tail has rate \(\pi\sqrt{au}\) up to a bounded additive exponent; the pair tail has rate \(\pi\sqrt{\eta au}\). Since \(2\sqrt\eta>1\), (22) dominates both tails and \(O(a|j|)\), uniformly in this region, for sufficiently large \(a\).

We have proved, after reducing the positive absolute constant \(c_*\),

\[
q_{C_a,j}(e)\ge
\begin{cases}
c_*\,\exp(2\pi\sqrt{\eta au}),&0\le v\le v_0/a,\\[2mm]
c_*\,a^{-3/2}
\exp\!\left(2\pi\sqrt{a-2}(\sqrt u+\sqrt v)\right),
&v\ge v_0/a.
\end{cases}
\tag{23}
\]

Reflection gives the other spin orientation. These are full-denominator estimates and include the regularized constant.

The original theta atoms are nonnegative. The pair adds scalar threshold coefficient \(4d(K)>0\), and its direct atoms have multiplicity one. No other induced atoms occur. This completes Proposition 1.

For later use, (16) and (23) imply a single weaker bound: for sufficiently large allowed \(a\), every \(e\ge1\) and integer \(|j|\le e\) obeys the following inequality, using the continuous extension of the nonzero-spin numerator at \(e=|j|\):

\[
q_{C_a,j}(e)\ge
c_*\,a^{-3/2}\exp\!\left(2\pi\sqrt{\frac{59}{100}ae}\right).
\tag{24}
\]

For near-edge spins, \(u=2e-v\ge1.99e\). Bulk spins have \(\sqrt u+\sqrt v\ge\sqrt{2e}\). Scalars use the exponential lower bound for the hyperbolic sine in (16). The scalar convention in (1) is essential in this statement.

## Compact low-band operator

Fix \(b>0\), and let \(L_j=(|j|,b)\) for \(|j|<b\). Nonzero-spin boundary atoms at \(e=|j|\) are treated separately from the continuum. The scalar atom at zero is also separate.

The kernel has reciprocity

\[
Q_{jJ}(e,E)=Q_{Jj}(E,e).
\tag{25}
\]

It follows from Kloosterman symmetry and the symmetric products in (2). At the scalar endpoint, locally uniformly on compact energy sets,

\[
Q_{00}(e,E)=O(eE),\qquad
Q_{0J}(e,E)=O(e)\ (J\ne0),\qquad
Q_{j0}(e,E)=O(E)\ (j\ne0).
\tag{26}
\]

Define

\[
\mathcal H_b=
\bigoplus_{|j|<b}L^2\!\left(L_j,\frac{de}{w_j(e)}\right),
\]

and, in coordinates \(f_j=w_j\rho_j\),

\[
(K_bf)_j(e)=
\sum_{|J|<b}\int_{L_J}
Q_{jJ}(e,E)f_J(E)\frac{dE}{w_J(E)}.
\tag{27}
\]

All nonzero-spin continued constants in (2) are included in this operator. It is self-adjoint and Hilbert–Schmidt. The nonzero-spin weights have integrable square-root endpoint singularities. In the scalar corner, (26) cancels the otherwise nonintegrable factors \(de/e\) and \(dE/E\). Mixed corners are handled by the corresponding single zero.

There is also a useful total-variation formulation. Let \(X_b\) be the finite direct sum of finite signed measures on \([|j|,b]\), with scalar atom at zero excluded. Let \(K_b\) map such measures to the induced continuum restricted below \(b\). This operator is compact in total variation: its weighted nonzero-spin output densities form a bounded equicontinuous family on the closed intervals, and its scalar output densities do likewise by (26). Arzelà–Ascoli and integration against the endpoint weights prove compactness.

The equation at eigenvalue \(-1\) has the same solutions in \(X_b\) and \(\mathcal H_b\). A measure satisfying \(u=-K_bu\) is automatically absolutely continuous with analytic weighted density, and belongs to \(\mathcal H_b\). Conversely, a Hilbert-space eigenvector satisfies \(f_0(e)=O(e)\), while each other \(f_j\) is bounded up to its endpoint, by Cauchy–Schwarz applied to (26) and the kernel. Hence \(f_j/w_j\) defines a finite measure.

In particular,

\[
A_b=I+K_b
\tag{28}
\]

is invertible on \(X_b\) exactly when \(-1\) is absent from the Hilbert-space spectrum. Its Fredholm index is zero.

### Exceptional cutoff

**Proposition 2.** The set \(\mathcal E\) of cutoffs \(b>0\) where (28) is not invertible is locally finite.

List negative eigenvalues increasingly, counting multiplicity. Under extension by zero from \(b_1\) to \(b_2>b_1\), min–max gives

\[
\lambda_k(b_2)\le\lambda_k(b_1)<0.
\]

The inequality is strict. Otherwise let \(S\) be the span of the first \(k\) old eigenvectors, extended by zero. Its intersection with the orthogonal complement of the first \(k-1\) new eigenvectors contains a nonzero \(f\). The old and new Rayleigh bounds coincide, forcing \(f\) to be a new eigenvector at the common negative eigenvalue.

But \(f\) vanishes on the new interval \((b_1,b_2)\) in every old spin sector. Every component of \(K_{b_2}f\) is entire in its energy variable. This follows from locally uniform complex-energy bounds and Cauchy–Schwarz, with the scalar-input zero in (26). The eigenvalue equation and the identity theorem force every old component of \(f\) to vanish, a contradiction.

Each negative branch crosses \(-1\) at most once. Below a fixed upper cutoff \(B\), any crossing with index \(k\) forces \(\lambda_k(B)\le-1\), and compactness leaves only finitely many such indices. Norm continuity follows from Hilbert–Schmidt convergence of the compressed kernels \(P_bK_BP_b\). At an integer spin threshold, the new nonzero-spin reference mass is \(O(\sqrt{b-|j|})\), so this continuity includes the thresholds. This proves the proposition.

The subsequent [kernel theorem](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/low-band-kernel.md#unique-exceptional-cutoff) strengthens this conclusion: \(\mathcal E=\{b_*\}\), where \(\sqrt{\zeta(3)/(4\pi^2\zeta(2))}<b_*<1/4\). It proves a full spectral Gram identity after adding the scalar rank-one term \(12|\sqrt e\rangle\langle\sqrt e|\), with support in spin zero. The resulting compressed operator is strictly positive. Thus every \(b\ge1/4\) is invertible, in both the Hilbert and total-variation formulations.

Neither compactness nor strict eigenvalue monotonicity supplies a lower bound on

\[
\operatorname{dist}(-1,\operatorname{spec}K_b)
\tag{29}
\]

as \(b\) grows.

The [conditioning bound](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/low-band-kernel.md#conditioning-bound) gives an upper bound on this spectral distance, \(C b^{7/2}e^{-2\pi\sqrt{2b}}\), using an exact null seed for the full Poincaré map. Consequently the Hilbert inverse has no polynomial bound at large cutoff. This does not estimate its action on the particular source or decide the exterior continuum sign.

## Exact signed cancellation

Consider a modular background whose nonvacuum measure below \(b\) consists of finitely many uncensored atoms, a scalar atom, and a continuum of finite variation on the low band. It must have no censored direct atom below \(b\): an uncensored repair could not cancel one. The background (10) satisfies this condition whenever \(b<E_0\). Inversion on \(X_b\) also permits the integrable scalar density \(e^{-1/2}\) used below; analyticity of the source at zero is not required.

First subtract the Poincaré completion of every known low atom other than the scalar point zero, using its exact coefficient. For (10), these are the finitely many theta atoms below \(b\). This removes their direct atoms, including any at \(e=|j|\ne0\). Their induced continuum and their scalar coefficients (4) must be added to the remaining source.

Write the resulting low source as

\[
D\delta_{(0,0)}+\rho_L.
\]

The signed continuum \(\rho_L\) belongs to \(X_b\). Fix \(b\notin\mathcal E\). Define the bounded total-variation functional

\[
\mathfrak a_b(u)=
-u_0((0,b))
+2\sum_{0<|J|<b}d(|J|)\,u_J([|J|,b)).
\tag{30}
\]

The same mass functional is not bounded on all of \(\mathcal H_b\). No such assertion is needed: inversion is available on \(X_b\). For the analytic source in (10), one can also use the Hilbert formulation: \(K_bf\) has scalar coordinate \(O(e)\|f\|_{\mathcal H_b}\), so \(\mathfrak a_bK_b\) is bounded there, and the actual equation \(f=g-K_bf\), with \(g_0(e)=O(e)\), gives finite masses. The total-variation formulation covers the additional scalar source below directly.

The seed \(\mathcal P_{0,0}\) is zero: its direct and induced scalar atoms cancel and its continuum vanishes. A direct seed at zero is therefore not an independent threshold adjustment. A repair supported only in the low band would have to satisfy

\[
u_L=-A_b^{-1}\rho_L,\qquad
\ell_b(D,\rho_L):=
D-\mathfrak a_b(A_b^{-1}\rho_L)=0.
\tag{31}
\]

One scalar anchor above the band removes this compatibility condition in the signed class. For \(M>b\), let \(k_M\) be the induced low continuum of the scalar seed \((M,0)\), and define

\[
h_b(M)=-1-\mathfrak a_b(A_b^{-1}k_M).
\tag{32}
\]

The map \(M\mapsto k_M\) is entire with values in \(X_b\). The normal kernel series and (26) prove this locally uniformly on compact complex \(M\) sets. Hence \(h_b\) is entire. Since \(k_0=0\),

\[
h_b(0)=-1.
\]

It cannot vanish on the whole interval \((b,\infty)\). Choose \(M>b\) with \(h_b(M)\ne0\), and set

\[
\alpha=-\frac{\ell_b(D,\rho_L)}{h_b(M)},\qquad
u_L=-A_b^{-1}(\rho_L+\alpha k_M).
\tag{33}
\]

Then \(u_L+\alpha\delta_{(M,0)}\), together with the finite preprocessing seeds, is a compact finite-variation uncensored repair. It cancels the low continuum exactly, and its scalar threshold coefficient is

\[
D-\alpha+\mathfrak a_b(u_L)=0.
\]

This proves actual signed cancellation of every low nonvacuum continuum and atom. The continuous direct seed in \(u_L\) is essential; the [finite-seed moment obstruction](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/spinning-seed-route.md#finite-correction-obstruction) does not apply to it.

All completed signed primary measures have absolute thermal convergence, by compact seed support, (8), and the exponential-in-\(\sqrt e\) bounds for the vacuum and the finite censored pair. The construction is a full modular function in the specified continuation, preserves the exact unit vacuum, and introduces no primary with a zero chiral weight.

### Fixed asymptotic margin

The exceptional set depends on the energy kernel, not on \(a\). The unique-cutoff theorem now allows the explicit choice, for every sufficiently large \(a_K=100K/31\),

\[
b_K=\frac{a_K}{400}\ge\frac14,
\qquad b_K\notin\mathcal E.
\tag{34}
\]

This is a prescribed rational sequence of cutoffs, with no further exceptional energies to avoid. It obeys \(b_K<E_0\), so (33) constructs signed modular references whose nonvacuum support obeys

\[
\Delta\ge a_K+b_K\ge\left(1+\frac1{400}\right)a_K.
\tag{35}
\]

For sufficiently large \(c_K=12a_K+1\), this is at least \((1/12+1/9600)c_K\). The positive-anchor construction below strengthens these signed references to have nonnegative remaining atoms. Their continuum can still be signed. No useful uniform upper bound on the inverse or seed variation is supplied.

## Positive scalar anchor

**Proposition 3.** Fix \(b\notin\mathcal E\). Every positive modular baseline satisfying the low-band hypothesis can be enlarged by a positive vacuumless modular reserve so that the exact repair (33) has \(\alpha>0\). All remaining atoms are then nonnegative. No assertion about the sign of the repaired continuum follows from this proposition alone.

### Large scalar input

Let \(g_b\in X_b\) have scalar density \(e^{-1/2}\) on \((0,b)\), with every nonzero-spin component zero. Define

\[
L_b=-\mathfrak a_b(A_b^{-1}g_b).
\]

For real \(M\to+\infty\),

\[
\frac{k_M}{\sqrt M}\longrightarrow-12g_b
\quad\hbox{in }X_b,
\qquad
\frac{h_b(M)}{\sqrt M}\longrightarrow-12L_b.
\tag{36}
\]

Here is a direct proof, including the normalization. The scalar kernel is

\[
Q_{00}(e,M)
=-2\sum_{s\ge1}\frac{\phi(s)}s
\sin^2\!\left(\frac{2\pi\sqrt{Me}}s\right).
\tag{37}
\]

Möbius inversion gives

\[
\sum_{s\le x}\frac{\phi(s)}s
=\frac{x}{\zeta(2)}+O(\log(2+x)).
\]

Put \(t=2\pi\sqrt{Me}\). On a fixed compact subinterval of \((0,\infty)\), the weighted Riemann sums in \(s/t\) therefore converge to the integral with constant weight \(1/\zeta(2)\). The omitted range \(s<\epsilon t\) contributes at most \(\epsilon t\), and the range \(s>Rt\) contributes at most \(Ct/R\), since \(\phi(s)/s\le1\) and \(\sin^2(t/s)\le t^2/s^2\). Letting \(\epsilon\downarrow0\) and \(R\to\infty\) proves

\[
\frac1t\sum_{s\ge1}\frac{\phi(s)}s\sin^2(t/s)
\longrightarrow
\frac1{\zeta(2)}\int_0^\infty\sin^2(1/u)\,du
=\frac3\pi.
\]

The last integral is \(\int_0^\infty\sin^2 v\,dv/v^2=\pi/2\). Integration by parts and an exponential damping of \(\sin(2v)/v\) give this value. Equation (37) now yields \(Q_{00}(e,M)/\sqrt M\to-12\sqrt e\) at every fixed \(e>0\). Bound (3) dominates the corresponding scalar densities by \(Ce^{-1/2}\), which is integrable on \((0,b)\). Dominated convergence proves the scalar total-variation limit.

For each fixed nonzero output spin, the continued constant is zero and

\[
|S(j,0;s)|=|c_s(j)|\le\sigma_1(|j|).
\]

The bracket in (2) is bounded by \(\min(2,C_bM/s^2)\) on \(|j|\le e\le b\). Summing with the remaining \(1/s\) gives \(Q_{j0}(e,M)=O_b(\log(2+M))\), uniformly there. Only finitely many such spins occur, and \(\int_{|j|}^b de/w_j(e)\) is finite. Their total-variation contribution divided by \(\sqrt M\) tends to zero. Applying the bounded inverse and scalar mass functional proves the second limit in (36). No estimate uniform in growing \(b\) is asserted.

For \(0<E<b\), the point mass \(\delta_E\) is a scalar element of \(X_b\), and \(k_E=K_b\delta_E\). The identity \(A_b^{-1}K_b=I-A_b^{-1}\), together with \(\mathfrak a_b(\delta_E)=-1\), gives

\[
h_b(E)=\mathfrak a_b(A_b^{-1}\delta_E),
\qquad
L_b=-\int_0^b h_b(E)\frac{dE}{\sqrt E}.
\tag{38}
\]

The second identity does not require a Bochner integral of \(E\mapsto\delta_E\) in total variation, which would be invalid. Use instead \(A_b^{-1}=I-A_b^{-1}K_b\): the map \(E\mapsto k_E\) is norm-continuous, its integral against \(E^{-1/2}dE\) equals \(K_bg_b\), and boundedness permits application of \(A_b^{-1}\) and \(\mathfrak a_b\). The identity term integrates by the definition of scalar mass. Although the weighted scalar density of \(g_b\) is \(\sqrt e\), it belongs to \(X_b\) and \(\mathcal H_b\); compactness only requires analyticity of the kernel image.

### Constant reserve

The constant reduced modular function \(F=1\) has the positive ordinary primary measure

\[
d\mu_{\rm const,0}(e)=\sqrt2\,e^{-1/2}de,
\qquad e>0,
\tag{39}
\]

because \(\sqrt y\int_0^\infty\sqrt2 e^{-1/2}e^{-2\pi ye}de=1\). It has no atom, vacuum or nonzero spin, and its physical weights are strictly positive. Its scalar compatibility is \(\sqrt2L_b\).

If \(L_b\ne0\), choose sufficiently large \(M>b\) so that \(h_b(M)\) has sign \(-L_b\), by (36). If the original compatibility is \(\ell\), adding \(tF_{\rm const}\), \(t\ge0\), changes it to \(\ell+t\sqrt2L_b\). For sufficiently large \(t\) this has sign \(L_b\). Formula (33) then gives \(\alpha>0\).

### Theta reserve

Suppose \(L_b=0\). Use the positive circle theta reserve

\[
F_R(\tau)=\sqrt y\sum_{p,q\in\mathbb Z}
\exp\!\left[-\pi y\left(\frac{p^2}{R^2}+q^2R^2\right)+2\pi i pqx\right],
\qquad R>0.
\tag{40}
\]

Its primary labels are \(E_{p,q}=(p^2/R^2+q^2R^2)/2\) and \(J_{p,q}=pq\), so \(E_{p,q}\ge|J_{p,q}|\). The Gaussian sum is locally normally convergent with a positive locally finite atomic primary measure and absolute thermal convergence. Poisson summation proves \(S\) invariance, and integer \(pq\) proves \(T\) invariance. Its atom at \(E=0\) is a nonvacuum primary at \(h=\bar h=a/2>0\); the exact vacuum is unchanged.

Take \(R>\sqrt{2b}\) and avoid \(R\sqrt{2b}\in\mathbb Z\). Every term with \(q\ne0\) then lies above the low band. Apart from the scalar threshold atom, its entire low spectrum consists of scalar atoms at \(p^2/(2R^2)\), with multiplicity two for \(1\le p<R\sqrt{2b}\). Equation (38) gives its compatibility

\[
\ell_R=1-2\sum_{1\le p<R\sqrt{2b}}
h_b\!\left(\frac{p^2}{2R^2}\right).
\tag{41}
\]

This calculation can be done directly with the finite atomic source in \(X_b\), or after the prescribed low-atom preprocessing. In the latter form, each subtracted scalar atom raises the threshold source by its multiplicity and subtracts its induced continuum; (38) gives the same formula.

Put \(B=\sqrt{2b}\), \(f(x)=h_b(x^2/2)\), and \(\vartheta=\{RB\}\in(0,1)\). Then \(f\) is even and entire, \(f(0)=-1\), and

\[
\int_0^B f(x)dx=-L_b/\sqrt2=0.
\]

Let \(r\ge0\) be the least integer with \(f^{(r)}(B)\ne0\). Such an integer exists by the identity theorem. Euler–Maclaurin summation at the noninteger endpoint gives

\[
\ell_R=
\frac{2(-1)^{r+2}}{(r+1)!}
B_{r+1}(\vartheta)f^{(r)}(B)R^{-r}
O_b(R^{-r-1}),
\tag{42}
\]

where \(B_k\) is the Bernoulli polynomial. To verify the endpoint formula, the upper contribution of derivative order \(k-1\) to \(\sum_{1\le p<RB}f(p/R)\) is \((-1)^kB_k(\vartheta)R^{1-k}f^{(k-1)}(B)/k!\). This follows by Taylor expanding the usual Euler–Maclaurin upper endpoint \(\lfloor RB\rfloor/R=B-\vartheta/R\). The lower endpoint contributes \(-f(0)/2\); all further lower odd derivatives vanish because \(f\) is even. The integral is zero, the constant cancels the one in (41), and the first nonzero upper term has \(k=r+1\). Using the formula two orders beyond that term bounds the remainder as displayed, uniformly for \(\vartheta\) in a fixed compact subset of \((0,1)\).

Every nonconstant Bernoulli polynomial has zero integral on \([0,1]\), and hence takes both signs in \((0,1)\). Choose two phases \(\vartheta_+,\vartheta_-\) giving opposite signs, and radii \(R_n^\pm=(n+\vartheta_\pm)/B\). Equation (42) proves that \(\ell_{R_n^+}\) and \(\ell_{R_n^-}\) have opposite strict signs for all sufficiently large \(n\).

Choose any \(M>b\) with \(h_b(M)\ne0\), and a radius whose compatibility has the opposite sign. Adding a sufficiently large positive multiple \(tF_R\) makes the total compatibility have that opposite sign as well. Formula (33) again gives \(\alpha>0\), proving Proposition 3.

Both reserves have positive primary measures and no censored atom. Their finitely many low atoms are removed exactly, their high atoms remain positive, and the compact correction introduces only the positive anchor above the band. Their positive continuum, when present, does not weaken the established eventual tail margin. The coefficients \(t\) and \(\alpha\) need only be positive real numbers. No bound uniform in \(a\), \(b\), the inverse norm or the reserve scale has been established.

The [constant-response theorem](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/low-band-kernel.md#constant-response-zero) now proves that the zeros of \(\mathfrak a_b(P_b^{-1}g_b)\), and hence of \(L_b\) away from the exceptional cutoff, are locally finite. Thus a cutoff in any proportional interval can be chosen to use the constant branch and the threshold-compatible limiting formula. This does not prove nonvanishing at the preassigned cutoff (34), or a quantitative lower bound on the response. The theta branch remains available at its zeros.

### Finite constant-reserve direction

There is a useful limitation on the constant addition at finite anchor energy. Fix \(b>1/(4\pi)\) outside the exceptional set and a finite \(M>b\) with \(h_b(M)\ne0\). Apply the exact linear cancellation map (33) to the constant modular function \(F=1\) alone. Write its repaired function as

\[
H_{b,M}=1+\mathcal P_u+\alpha\mathcal P_{M,0},
\]

with ordinary signed primary measure \(\nu\). It is vacuumless and supported on \(e\ge b\). The low source is absolutely continuous, and the kernel maps measures to densities, so the solved low seed \(u\) is absolutely continuous. Its only surviving atom is \(\alpha\delta_{(M,0)}\); the scalar threshold atom has been canceled.

This repaired constant direction is nonzero at every finite \(M\). Its exterior scalar continuum numerator is \(\sqrt2\sqrt e+A(e)\), where the compact repair makes \(A\) entire and \(A(e)=O(e)\) at zero. If it vanished identically for \(e>b\), real analytic continuation would imply \(A(e)=-\sqrt2\sqrt e\) for every \(e>0\), contradicting that endpoint behavior.

The [thermal derivative identity](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/thermal-control.md) applies equally to an ordinary signed vacuumless measure. Absolute thermal variation at height \(1/2\) justifies differentiation at height one, where modular invariance gives

\[
\sum_j\int W(e)\,d\nu_j(e)=0,
\qquad W(e)=(2\pi e-1/2)e^{-2\pi e}.
\]

The weight is strictly positive on \(e\ge b\). Hence a nonzero vacuumless measure with this support must have both positive and negative parts. In particular, whenever \(\alpha\ge0\), the repaired constant direction has negative continuum somewhere, with

\[
\sum_j\int W(e)\,d\nu_{{\rm cont},j}(e)=-\alpha W(M)\le0.
\]

For \(\alpha>0\), its weighted negative continuum mass is at least \(\alpha W(M)\). For \(\alpha=0\), its nonzero continuum and the positive weight force both signs. Continuity of each interior numerator then gives an open finite energy interval in some spin sector on which its density is negative.

For a fixed other repaired background \(\mu_0\), a constant reserve with coefficient \(t\) gives \(\mu_0+t\nu\) by linearity. On any finite interval \(I\) with \(\nu(I)<0\), positivity requires \(t\le\mu_0(I)/[-\nu(I)]\). Thus increasing a finite-anchor constant reserve without bound cannot be a monotone method for establishing continuum positivity at these cutoffs. A bounded useful choice of reserve, coupled to the original source, is not excluded.

When \(L_b\ne0\), the constant direction has compatibility \(\sqrt2L_b\), and (36) gives \(\alpha\sim\sqrt2/(12\sqrt M)>0\). Its finite-anchor negative continuum is consistent with the zero thermal-variation limit as \(M\to\infty\). When \(L_b=0\), its anchor coefficient is zero for every permitted \(M\), and the same nonzero-continuum argument forces both signs. This limitation concerns the exact constant-reserve direction; it excludes neither another source or anchor choice nor positive gapped spectra in general.

## Positive fixed-cutoff construction

**Proposition 4.** For every sufficiently large \(K\), fix

\[
b=\frac1{100},\qquad M=2b=\frac1{50},\qquad a=\frac{100K}{31}.
\tag{43}
\]

There is a compact scalar seed correction and one strictly positive scalar anchor at \(M\) whose completion, added to \(C_a\), has a nonnegative full primary measure and exactly empty nonvacuum band \(e<b\). Its scalar continuum is strictly positive for every \(e>b\), and its nonzero-spin continuum is strictly positive for every \(e>|j|\). The infimum of the nonvacuum support is exactly \(a+1/100\). No reserve from Proposition 3 is needed here.

### Scalar repair

The scalar kernel in (37) can also be written

\[
k_{00}(e,E)=\frac1e\sum_{s\ge1}\frac{\phi(s)}s
\left[\cos\!\left(\frac{4\pi\sqrt{Ee}}s\right)-1\right]\le0.
\]

For all real \(e,E\ge0\), with the continuous limit at \(e=0\), \(1-\cos x\le x^2/2\) gives

\[
|k_{00}(e,E)|\le C_0E,
\qquad C_0=8\pi^2\frac{\zeta(2)}{\zeta(3)}<160=:C.
\tag{44}
\]

For example, \(\pi^2<10\), \(\zeta(2)<5/3\) and \(\zeta(3)>1\) suffice for the final bound. Since \(b<1\), the low band contains only spin zero. The operator \(T=-K_b\) preserves positivity on finite scalar measures and satisfies \(\|T\|\le Cb^2=:\theta=0.016\). Therefore

\[
R=(I-T)^{-1}=\sum_{n\ge0}T^n\ge0,
\qquad \|R\|\le\frac1{1-\theta}<\frac43.
\tag{45}
\]

This explicitly proves invertibility at the chosen cutoff.

Write \(r_a(e)=\rho_{C_a,0}(e)\) and \(r_b=r_a(b)\). The coefficientwise argument preceding (17) proves that \(r_a\) is nondecreasing. Thus

\[
\|\rho_L\|_{\rm TV}=\int_0^b r_a(e)de\le b r_b,
\qquad r_a(e)\ge r_b\quad(e\ge b).
\]

The only low atom is the scalar threshold atom \(D_a=4d(K)\). The baseline theta spectrum has its first nonzero shifted energy at \(1/2>b\), and the censored pair has direct energy \(E_0=a/100>b\) for large \(a\). Since \(d(K)\le2\sqrt K\), (17) gives

\[
D_a\le8\sqrt{31a/100}
\le b\frac25\pi^2(a-2)\le b r_b
\tag{46}
\]

for all sufficiently large \(a\).

Let \(m\) denote scalar total mass. Positivity of \(R\) and negativity of \(k_M\) give \(h_b(M)=-1+m(Rk_M)\le-1\). Set

\[
\alpha=\frac{D_a+m(R\rho_L)}{1-m(Rk_M)}>0,
\qquad u=-R(\rho_L+\alpha k_M).
\tag{47}
\]

Then \((I+K_b)u+\rho_L+\alpha k_M=0\) and \(D_a-\alpha-m(u)=0\), so \(C_a+\mathcal P_u+\alpha\mathcal P_{M,0}\) has neither low continuum nor scalar threshold atom. The low measure \(u\) is absolutely continuous: its source is, and \(K_b\) maps measures to continuous densities. It introduces no direct atom at \(b\).

Equations (45) and (46) imply \(0<\alpha<3b r_b\). Since \(\|k_M\|\le CMb=2\theta\),

\[
0<\alpha<3b r_b,
\qquad
\|u\|\le\frac{b r_b+2\theta\alpha}{1-\theta}
<\frac{1+6\theta}{1-\theta}b r_b<2b r_b.
\tag{48}
\]

All uncancelled direct atoms are positive: those of the original baseline and the new anchor. The direct measure below \(b\) cancels exactly with the induced continuum.

### Uniform exterior margin

For every scalar energy \(e\ge b\), the global kernel bound (44) and (48) give

\[
\left|\int_0^b k_{00}(e,E)du(E)+\alpha k_{00}(e,M)\right|
\le C\bigl(b\|u\|+M\alpha\bigr)
<8Cb^2r_b=0.128r_b.
\tag{49}
\]

Since \(r_a(e)\ge r_b\), the repaired scalar density is at least \(0.872r_a(e)>r_a(e)/2>0\), uniformly on the entire exterior scalar interval.

For the nonzero-spin estimate, first establish the full-denominator upper bound

\[
r_b\le C_ba\exp(4\pi\sqrt{ab}).
\tag{50}
\]

Put \(t=2\pi\sqrt{ab}\) and \(0<r=\sqrt{1-2/a}\le1\) in (11). The bounds \(\phi(s)/s\le1\), \(|\mu(s)|/s\le1\), \(\sinh^2x\le x^2e^{2x}\) and \(\cosh x\cosh(rx)-1\le Cx^2e^{2x}\) show that the absolute vacuum sum is at most \(Ct^2e^{2t}\sum s^{-2}\). For the pair, \(|c_s(K)|/s\le1\) and

\[
|\cosh(\sqrt\eta x)\cos(\sqrt{\eta+2\kappa_0}x)-1|
\le Cx^2e^{\sqrt\eta x}.
\]

Indeed split the bracket into \((\cosh(\sqrt\eta x)-1)\cos(\sqrt{\eta+2\kappa_0}x)\) and \(\cos(\sqrt{\eta+2\kappa_0}x)-1\), and use their quadratic bounds. The full pair sum is at most \(Ct^2e^{\sqrt\eta t}\sum s^{-2}\). Multiplication by \(4/b\), using \(t^2=4\pi^2ab\), proves (50), with a constant independent of \(K\). The theta measure has no continuum.

Both correction inputs have spin zero, so their continued zeroth numerator vanishes exactly. Equation (8) and (48) consequently give

\[
|q_{{\rm repair},j}(e)|
\le C\sqrt e\bigl(\sqrt b\|u\|+\sqrt M\alpha\bigr)
\le C_b r_b\sqrt e,
\qquad e\ge|j|\ge1.
\tag{51}
\]

By (24) and (50), its ratio to the positive baseline numerator is at most

\[
C_ba^{5/2}\sqrt e\,
\exp\!\left[2\pi\sqrt a\left(2\sqrt b-\sqrt{0.59e}\right)\right].
\tag{52}
\]

For large \(a\), the function \(x\exp(-2\pi\sqrt{0.59a}\,x)\) decreases on \(x\ge1\). Since \(2\sqrt b=0.2<\sqrt{0.59}\), the supremum of (52) over \(e\ge1\) tends to zero. It is below \(1/2\) for all sufficiently large \(a\), simultaneously for every integer spin and exterior energy, including the continuous numerator limit at each nonzero-spin edge. This proves Proposition 4 without a spin cutoff.

The complete positive measure retains the exact unit vacuum, strictly positive nonvacuum chiral weights, integral spins, full \(S,T\) invariance and absolute thermal convergence at every positive height. Because its scalar continuum is positive immediately to the right of \(b\), its nonvacuum support has infimum exactly

\[
a+\frac1{100}=\frac c{12}-\frac{11}{150}.
\]

This infimum need not be attained as an eigenvalue. The continuum and possibly nonintegral anchor coefficient keep this reference outside \(\mathcal T_c\). Its gap lies below \(c/12\), and its additive improvement over the shifted threshold supplies no positive asymptotic ratio margin.

## Remaining positivity problem

For each constructed signed reference, let \(\nu\) denote its complete compact uncensored repair, including the finite low-atom subtraction. Beyond the largest energy in this direct correction, (8) and (24) prove positive continuum whenever

\[
c_*\,a^{-3/2}
\exp\!\left(2\pi\sqrt{\frac{59}{100}ae}\right)
>C_\nu(e+\sqrt e).
\tag{53}
\]

For each fixed \(a\) and its fixed repair this holds at every sufficiently large \(e\), uniformly over all output spins. Thus any remaining negative continuum is confined to a finite energy region. No uniform upper bound on the endpoint of that region divided by \(a\) follows.

Proposition 3 removes the remaining direct-atom sign issue, and Proposition 4 supplies a fully positive coupling at the fixed cutoff \(b=1/100\). For the proportional cutoffs in (34), two continuum conditions remain.

* For \(|j|<b\), low cancellation gives \(u_{L,j}(e)=-\rho_{{\rm induced},j}(e)\) below \(b\), after all background and repair terms are included. The induced weighted density is analytic through \(b\). Positivity immediately above \(b\) therefore requires \(u_{L,j}(b^-)\le0\). Fredholm inversion does not establish this inequality.
* Between the gap and the eventual tail in (53), the continuum sign needs a further estimate. The inverse norm and the exterior action of the solved seed both enter; a large absolute upper bound on their size is not evidence of actual negative density.

Spinwise zero-moment endpoint compensation changes \(A_b\) by a finite-rank operator. It can remove some induced zeroth terms, but it neither inherits Proposition 2 without proof nor supplies these continuum inequalities.

The scalar proof of Proposition 4 uses a small cutoff with only one spin sector, a positivity-preserving Neumann inverse and a global scalar kernel bound. These estimates do not extend to \(b\asymp a\) as stated. Positive coupling at a fixed asymptotic ratio margin remains unresolved; even such a continuous coupling would still require a separate discrete integer-spectrum construction for C.

The [exact cutoff-response equation](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#threshold-compatible-flow) tracks this continuum through finite band increments, integer-spin openings and mandatory atom-subtraction jumps. Its kernel has mixed signs. It also proves a distinct failure regime: at fixed baseline, first sending the anchor to infinity and then the cutoff to zero forces a negative scalar interval. That order of limits does not include the positive finite anchor \(M=2b\) used in Proposition 4. At proportional cutoff, the [actual source packet](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#actual-proportional-cutoff-source) has a fixed energy width and a Gaussian spin width of order \(\sqrt a\); its inverse response and exterior signs still need control.

## Verification

The separate [remote-anchor edge certificate](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/remote-anchor-edge.md) proves failure of the unreserved construction at \(b=1/2\) for every sufficiently remote fixed \(M\), at all sufficiently large allowed charges. Its anchor is positive, but the spin-\(\pm2\) continuum is negative on an open interval above its edge. Exact Taylor coefficients include the full scalar low-band kernel, with a verified analytic remainder. This does not change Proposition 4 or determine proportional-cutoff signs.

The fixed-input arithmetic estimate is inherited from the independently reviewed seed note. The Selberg reduction, scalar coefficient comparison and nonzero-spin two-region argument were independently reconstructed during this investigation. The low-band kernel, Hilbert and total-variation correspondence, strict cutoff monotonicity and scalar compatibility also received independent subagent checks.

A complete independent review accepted the original baseline and signed-gap proof. A comparison with the detailed baseline derivation caught a missing addition sign in the transcription of (8); it was corrected before that review.

The positive-anchor limit, its scalar normalization, the constant and theta reserve argument, and the endpoint Bernoulli signs received independent derivations and complete proof reviews. Two independent branches checked the fixed-cutoff construction, including the exact \(b=0.01\), \(M=0.02\) constants, the global scalar loss below \(0.128r_b\), the full-denominator scalar upper bound and the uniform nonzero-spin comparison. The lead independently accepted these complete derivations.

A final independent review accepted this integrated note and its shared summaries, including the finite-variation source formulation, all atom bookkeeping, exact support infimum and unresolved proportional-cutoff qualification. Sequential equation labels, local paths, display delimiters and spacing, and whitespace were checked. The positive-reference and exact-cancellation proofs use no finite spin cutoff, numerical positivity scan or conjectural arithmetic estimate; the separate negative-edge result retains its full-kernel numerical certificate and analytic error proof.
