# Global integer correction

Date: 13 September 2026. Scope: Conjecture C and the exact spectrum class in [ENTRY.md](../../../ENTRY.md) and [the statement](../../statement.md). This note gives necessary conditions, obstructions and a conditional exact construction for turning a positive modular reference into a discrete integer spectrum. It does not supply a positive modular high-gap reference, construct an admissible counterexample, or prove C.

The main result is an order restriction on any two exact spectra above the threshold \(a=(c-1)/12\): unless their total dimension distributions agree, their cumulative primary counts differ with both signs arbitrarily far out in energy. A second result bounds the thermal error that bounded dimension shifts can repair. A third tests a specific infinite-dimensional Newton mechanism: its energy derivative is compact and fails surjectivity onto the analytic Banach completion of its own residual span. A fourth constructs exact modular packets that tend to zero in every fixed modular Sobolev norm while retaining nonzero negative primary mass on a fixed energy interval. This last result applies near a positive continuous threshold reference and does not assume the missing high-gap reference.

The first two statements use exact thermal modularity and positivity. They do not require parity, OPE, a uniform twist gap, or finite character blocks. Integrality is not assumed for a reference; this makes the restrictions applicable before a proposed integer conversion. Full modularity is retained wherever an exact reference or target is assumed.

The [integer-completion theorem](#integer-completion-at-a-small-proportional-cutoff) gives a conditional construction for the actual limiting reference at sufficiently small fixed \(\kappa=b/a>0\). At large allowed charge and an admitted initial cutoff, nonnegativity of its finite window implies an exact spectrum in the complete discrete positive-integer class, with gap at least \(a+b\). Square-root moments and prescribed-count quadrature verify the initial and later mass requirements without a doubling assumption. The [ordinary moment construction](#moment-matched-integer-construction) and [absolutely continuous anchor](#continuous-anchor-and-linear-moment-degree) remain valid intermediate results. Every finite correction is fully modular and the completed outputs converge in absolute thermal variation. The actual sign premise is unproved, so no counterexample is constructed.

## Exact vacuum cancellation

Fix \(c>1\), put

$$
a=\frac{c-1}{12},\qquad
v(y)=(1-e^{-2\pi y})^2,
$$

and let the raw total primary sum be

$$
P(y)=\int_0^\infty e^{-2\pi y\Delta}\,d\mu(\Delta).
\tag{1}
$$

Here \(\mu\) forgets spin and retains multiplicity. The arguments in this section and the order theorem apply to positive locally finite measures, including positive real atomic or continuous references, provided the displayed sums converge at every \(y>0\). An eligible integer spectrum is a special case. Assume that every primary lies at \(\Delta\ge g>0\).

The reduced thermal partition function is

$$
F(y)=\sqrt y\,e^{2\pi ay}[v(y)+P(y)].
$$

Its modular equation gives

$$
P(y)+v(y)
=L(y)[P(1/y)+v(1/y)],
\qquad
L(y)=y^{-1}e^{2\pi a(1/y-y)}.
\tag{2}
$$

If two exact spectra have the same \(c\) and the prescribed unit vacuum, subtraction cancels that vacuum exactly:

$$
P_1(y)-P_2(y)
=L(y)[P_1(1/y)-P_2(1/y)].
\tag{3}
$$

For any fixed \(t_0>0\), positivity and the common gap imply

$$
P_i(1/y)
\le P_i(t_0)e^{-2\pi g(1/y-t_0)}
=O(e^{-2\pi g/y})
\qquad (y\downarrow0).
\tag{4}
$$

The constants may depend on the two fixed spectra. No uniform estimate over central charge is asserted.

Two consequences will be used separately. First,

$$
P_1(y)-P_2(y)
=O\!\left(y^{-1}e^{-2\pi(g-a)/y-2\pi ay}\right).
\tag{5}
$$

Second, the exact ratio difference is

$$
\frac{P_1(y)}{P_2(y)}-1
=
\frac{P_1(1/y)-P_2(1/y)}
{v(1/y)+P_2(1/y)-L(y)^{-1}v(y)}.
\tag{6}
$$

The denominator tends to one. Thus, already for \(g>0\),

$$
\frac{P_1(y)}{P_2(y)}
=1+O(e^{-2\pi g/y}),
\qquad
\log\frac{P_1(y)}{P_2(y)}
=O(e^{-2\pi g/y}).
\tag{7}
$$

There is no extra vacuum approximation error in (5) or (7): cancellation occurred in (3) before estimation.

## Cumulative order theorem

Define the right-continuous total primary counts

$$
N_i(D)=\mu_i([0,D]),\qquad H(D)=N_1(D)-N_2(D).
\tag{8}
$$

**Theorem.** Suppose both exact spectra have the same \(c\), unit vacuum and a common gap \(g>a\). If \(H\) is eventually nonnegative, or eventually nonpositive, then \(N_1=N_2\) everywhere. Equivalently, if the total dimension distributions differ, then for every finite \(R\) there are \(D_+,D_->R\) with

$$
N_1(D_+)>N_2(D_+),\qquad
N_1(D_-)<N_2(D_-).
\tag{9}
$$

This concerns total dimension distributions. Two spectra with different spin assignments but identical total counts are not distinguished by the theorem.

**Proof.** All-temperature convergence makes each cumulative count exponentially integrable at every positive rate. For example, for any \(s>0\),

$$
N_i(D)\le e^{sD}P_i(s/(2\pi)).
$$

Taking \(s<t\) justifies integration by parts and gives

$$
\mathcal F(t):=\int_0^\infty H(D)e^{-tD}\,dD
=\frac{P_1(t/(2\pi))-P_2(t/(2\pi))}{t}.
\tag{10}
$$

Equation (5), with \(t=2\pi y\), implies

$$
\mathcal F(t)
=O\!\left(t^{-2}e^{-\kappa/t-at}\right),
\qquad
\kappa=4\pi^2(g-a)>0.
\tag{11}
$$

In particular \(\mathcal F(t)\) tends to zero faster than every positive power of \(t\).

It suffices to treat eventual nonnegativity. Choose \(L<\infty\) with \(H(D)\ge0\) for \(D>L\). Write

$$
d\nu_+(D)=H_+(D)\,dD,
\qquad
d\nu_-(D)=H_-(D)\,dD.
$$

The negative measure is finite and supported on \([0,L]\); let its mass be \(M\). Since \(\mathcal F(t)\to0\), monotone convergence applied to the positive measure gives

$$
\nu_+([0,\infty))
=\lim_{t\downarrow0}\int e^{-tD}\,d\nu_+
=\lim_{t\downarrow0}\left[\mathcal F(t)+\int e^{-tD}\,d\nu_-\right]
=M.
\tag{12}
$$

Both measures are therefore finite, with equal mass. Only now define \(\mathcal F(0)=0\).

For each fixed integer \(m\ge1\), a finite difference of the Laplace transform is exactly

$$
\frac1{t^m}\sum_{j=0}^m(-1)^j\binom mj\mathcal F(jt)
=\int\left(\frac{1-e^{-tD}}{t}\right)^m d(\nu_+-\nu_-)(D).
\tag{13}
$$

Every term on the left tends to zero by (11), including the zero term by its definition. As \(t\downarrow0\), the nonnegative integrand on the right increases to \(D^m\). Monotone convergence for \(\nu_+\), and bounded convergence on the compact support of \(\nu_-\), establish finite equal moments:

$$
\int D^m\,d\nu_+
=\int D^m\,d\nu_-
\le ML^m.
\tag{14}
$$

For \(R>L\),

$$
\nu_+([R,\infty))
\le R^{-m}\int D^m\,d\nu_+
\le M(L/R)^m.
$$

Sending \(m\to\infty\) shows that \(\nu_+\) is also supported on \([0,L]\). If \(L=0\), both measures already have zero mass. Otherwise, equality of all moments and uniform polynomial approximation on \([0,L]\) imply \(\nu_+=\nu_-\). Since they are the positive and negative parts of the same signed density, \(H=0\) almost everywhere. Right continuity of \(H\) upgrades this to equality at every \(D\). Replacing \(H\) by \(-H\) treats eventual nonpositivity. This proves the theorem.

### Consequence for conversion

Suppose a fixed positive modular high-gap reference is quantized into another exact spectrum with the same unit vacuum and gap still above \(a\). If the two total dimension distributions differ, their cumulative discrepancy must take both signs arbitrarily far out. A quantization whose cumulative count stays everywhere, or eventually, below the reference cannot itself be the exact target. The same holds for cumulative count above the reference. For a continuous reference and an integer atomic target, the distributions necessarily differ.

A coefficient-preserving one-sided motion of dimensions is even more rigid. If every labeled dimension moves upward, the target cumulative count is everywhere below the reference; if every dimension moves downward, it is everywhere above. Provided both endpoints satisfy the theorem's hypotheses, the total Laplace sums must agree. But their termwise Laplace differences all have one sign, so every labeled displacement is zero. This conclusion does not require bounded displacements. It assumes positivity, fixed multiplicities, and convergent admissible endpoints; it does not establish that an arbitrary displacement produces such an endpoint.

### Threshold test

The strict inequality \(g>a\) is essential to the flatness in (11). At \(g=a\), that bound is only \(O(t^{-2})\). There is an explicit positive homogeneous modular block at precisely this threshold:

$$
\mathcal B_c(\tau,\bar\tau)
=\frac1{|\eta(\tau)|^2}
\sum_{m,n\in\mathbb Z}
q^{(m+n)^2/4}\bar q^{(m-n)^2/4}.
\tag{15}
$$

Interpret (15) in the \(c>1\) nonvacuum Virasoro basis. Its primary weights are

$$
h_{m,n}=\frac a2+\frac{(m+n)^2}{4},\qquad
\bar h_{m,n}=\frac a2+\frac{(m-n)^2}{4}.
\tag{16}
$$

All are strictly positive, their spins \(mn\) are integers, their dimensions are \(a+(m^2+n^2)/2\), and their multiplicities after combining coincident pairs are positive integers. Local finiteness and all-temperature convergence follow from the Gaussian lattice sum. The block has no vacuum and has lowest primary dimension exactly \(a\).

For completeness, its full modularity follows directly from Poisson summation. Its numerator is

$$
\Theta(x,y)=\sum_{m,n}e^{-\pi y(m^2+n^2)+2\pi ixmn}.
$$

The Gaussian matrix \(A=\left(\begin{smallmatrix}y&-ix\\-ix&y\end{smallmatrix}\right)\) has determinant \(x^2+y^2\). Under \(S\), the corresponding matrix becomes \(A^{-1}\). Two-dimensional Poisson summation gives \(\Theta(-1/\tau)=|\tau|\Theta(\tau)\), which cancels the transformation of \(|\eta|^2\). Integer spin gives \(T\) invariance.

Its raw primary thermal sum satisfies

$$
P_{\mathcal B}(y)
=e^{-2\pi ay}\left(\sum_{m\in\mathbb Z}e^{-\pi ym^2}\right)^2
\sim y^{-1}e^{-2\pi ay}.
\tag{17}
$$

Thus its cumulative Laplace transform has the \(t^{-2}\) behavior excluded by (11) when \(g>a\). Conditional on the existence of a unit-vacuum exact reference with gap at least \(a\), adding \(\mathcal B_c\) gives a distinct exact spectrum with the same vacuum, gap at least \(a\), and cumulative count everywhere larger. This is a threshold mechanism, not an unconditional construction of that missing reference or a counterexample to C.

## Bounded shift test

Now let a positive exactly modular reference have raw sum \(P_d\). Suppose a chosen integer multiplicity rounding on a discrete support produces

$$
P_m(y)=\sum_n m_ne^{-2\pi y\Delta_n},
\qquad m_n\in\mathbb Z_{>0}.
$$

Assume this sum converges at every temperature. If a subsequent correction keeps the \(m_n\) and moves every dimension by at most \(B<\infty\), positivity gives

$$
e^{-2\pi yB}P_m(y)
\le P_{\mathrm{target}}(y)
\le e^{2\pi yB}P_m(y).
\tag{18}
$$

If the target is exactly modular with the same unit vacuum and both reference and target have gap at least \(g>0\), (7) and (18) imply the necessary condition

$$
\boxed{
\left|\log\frac{P_m(y)}{P_d(y)}\right|
\le2\pi By+O(e^{-2\pi g/y})
\qquad(y\downarrow0).
}
\tag{19}
$$

A nonunit limiting thermal amplitude after rounding rules out bounded repair. So does a relative rounding error proportional to \(\sqrt y\), even though that error tends to zero. A leading Cardy exponent alone is insufficient to check (19). The condition is necessary, not sufficient; no proposed high-gap reference is known here to satisfy the entire correction problem.

There is a direct linearized range statement. For bounded dimension shifts \(u_n\) at the exactly modular reference, the variation of the reduced sum is

$$
H_u(y)=-2\pi y^{3/2}e^{2\pi ay}
\sum_n d_nu_ne^{-2\pi y\Delta_n}.
$$

Writing \(F_d(y)\) for the reduced modular reference, positivity and \(F_d(y)=F_d(1/y)\) give

$$
\frac{|H_u(y)-H_u(1/y)|}{F_d(y)}
\le2\pi\|u\|_\infty
\left[y+\frac1y\frac{P_d(1/y)}{v(1/y)+P_d(1/y)}\right]
=2\pi\|u\|_\infty y
+O\!\left(\|u\|_\infty y^{-1}e^{-2\pi g/y}\right).
\tag{20}
$$

Consequently, a normalized rounding crossing residual larger than \(O(y)\) cannot lie in this bounded-shift linearized range. Unlike a generic compactness argument, (19) and (20) can test the particular residual of a specified rounding rule.

## Analytic Newton test

This section specifies a support-preserving chart and refutes a usual Banach-space surjectivity claim for its crossing derivative. It does not assume the center of the chart is modular.

Start with positive integer \(m_n\), integer spins \(J_n\), locally finite dimensions \(\Delta_n\), and all-temperature convergence. Choose a lower floor \(g\) strictly below the gap and positive numbers

$$
0<b_n\le\min\left\{1,\frac{\Delta_n-|J_n|}{2},\frac{\Delta_n-g}{2}\right\}.
\tag{21}
$$

For \(u\in\ell^\infty\) with \(\|u\|_\infty\le1\), replace \(\Delta_n\) by \(\Delta_n+b_nu_n\), leaving every spin, multiplicity, and the unit vacuum unchanged. Every real spectrum in this chart has strict \(\Delta_n+b_nu_n>|J_n|\), gap greater than \(g\), local finiteness, and convergence at every temperature. Bounded shifts prove the last two statements; no uniform lower bound on twist was assumed.

Put

$$
\phi_n(x,y)=\sqrt y\,e^{-2\pi y(\Delta_n-a)+2\pi ixJ_n},
\qquad
g_n=(I-S)[-2\pi y\,m_nb_n\phi_n].
\tag{22}
$$

The derivative of the crossing residual at \(u=0\) is

$$
Au=\sum_n u_ng_n.
\tag{23}
$$

For a compact physical domain \(K\), set

$$
\eta=\min_{K\cup S(K)}y>0,\qquad
Y=\max_{K\cup S(K)}y,\qquad
C_K=4\pi Y^{3/2}e^{2\pi aY}.
$$

Then

$$
\|g_n\|_{C(K)}\le C_Km_nb_ne^{-2\pi\eta\Delta_n}.
\tag{24}
$$

Let \(A_R\) retain only dimensions at most \(R\); it has finite rank. With \(M_m(t)=\sum_n m_ne^{-2\pi t\Delta_n}\),

$$
\|A-A_R\|
\le C_K\sum_{\Delta_n>R}m_nb_ne^{-2\pi\eta\Delta_n}
\le C_KM_m(\eta/2)e^{-\pi\eta R}.
\tag{25}
$$

Thus \(A:\ell^\infty\to C(K)\) is compact.

The same conclusion holds in a Banach space of analytic residuals, so the obstruction does not depend on adding arbitrary nonanalytic functions to the target. Complexify \(x,y\) near \((0,1)\), using the polydisc

$$
U=\{|x|<1/20,\ |y-1|<1/20\}.
$$

The complexified modular operation is

$$
(x,y)\longmapsto
\left(-\frac{x}{x^2+y^2},\frac{y}{x^2+y^2}\right).
$$

It is regular on \(U\). Both before and after this operation, \(\operatorname{Re}y-|\operatorname{Im}x|>4/5\), and the relevant \(|y|\) are bounded by two. To check the transformed bound, write \(d=x^2+y^2\), \(x'=-x/d\), \(y'=y/d\). Then \(|d-1|<0.105\), \(|y'-1|<0.055/0.895\), and \(|x'|<0.05/0.895\), so

$$
\operatorname{Re}y'-|\operatorname{Im}x'|
>1-\frac{0.105}{0.895}>\frac45.
$$

The principal square root is regular there. Since \(|J_n|<\Delta_n\), each column in (22) is bounded holomorphic on \(U\), with a bound of the form (24), now in \(H^\infty(U)\) and with \(\eta=4/5\). Hence (25) proves compactness in this analytic Banach norm as well. The nonlinear spectral map is analytic from bounded \(\ell^\infty\) balls into this space, by the same normally convergent exponential series.

An exact zero of the crossing residual on the physical slice of \(U\) would give full \(S\) invariance by real analytic continuation on the upper half-plane: every spectrum in the chart already converges at all temperatures. Its integer spins give \(T\) invariance. Thus the analytic residual tests the global equation through a neighborhood, rather than a finite modular jet.

If the support is infinite, this derivative has infinite rank. Local finiteness permits selection of arbitrarily many atoms with distinct dimensions greater than \(a\). A finite relation between their columns, restricted to \(x=0\), would imply

$$
P(1/t)=t^3P(t),\qquad
P(t)=\sum_{k=1}^N\alpha_ke^{-2\pi E_kt},\quad E_k>0,
\tag{26}
$$

first near \(t=1\) and then at every real \(t>0\) by analyticity. The right side is smaller than every power of \(1/t\) at infinity. Analyticity of the finite exponential sum \(P(z)\) at zero forces all its Taylor coefficients to vanish. Thus \(P\) is identically zero and all \(\alpha_k\) vanish, since the \(E_k\) are distinct.

Let \(Y_A\) be the closed linear span of these crossing columns in \(H^\infty(U)\). It is an infinite-dimensional Banach space, and \(A\) takes values in it by normal convergence. A compact operator cannot surject onto an infinite-dimensional Banach space: the open mapping theorem and compactness would make its unit ball compact. Therefore

$$
A:\ell^\infty\longrightarrow Y_A
\quad\text{is not surjective and has no bounded right inverse.}
\tag{27}
$$

This refutes a Banach implicit-function argument whose codomain is this natural analytic completion of the derivative's own residual span. It does not exclude a stronger target norm in which the derivative is no longer compact, a scale of function spaces with norm loss, or a smaller residual class for which an inverse is proved separately. In particular, failure on the completed residual space alone does not show that a specific integer rounding residual is outside the range.

One necessary test for an individual residual follows directly from (25). If \(Au=r\), then

$$
\operatorname{dist}\!\left(r,\operatorname{span}\{g_n:\Delta_n\le R\}\right)
\le\|u\|_\infty C_KM_m(\eta/2)e^{-\pi\eta R},
\tag{28}
$$

with the corresponding constant in the chosen compact or analytic norm. An unbounded ratio of the left side to the tail bound proves that no linear correction with bounded chart coordinates exists. It also excludes a linear correction from any uniformly bounded physical dimension shifts: replace \(g_n\) by \(g_n/b_n\), which leaves each finite span unchanged, and repeat (25) using \(\|g_n/b_n\|\le C_Km_ne^{-2\pi\eta\Delta_n}\).

## Prerequisite for rounding

If a real-positive discrete reference has coefficients \(d_n>0\), all-temperature convergence of \(\sum_n d_ne^{-s\Delta_n}\) does not by itself permit upward integer rounding. With \(m_n=\lceil d_n\rceil\), the inequalities

$$
1\le m_n\le d_n+1
$$

show that rounded convergence at every temperature is equivalent to the additional unweighted support-count condition

$$
\sum_n e^{-s\Delta_n}<\infty
\qquad\text{for every }s>0.
\tag{29}
$$

For example,

$$
\Delta_n=g+\log\log(n+e),\qquad J_n=0,\qquad d_n=e^{-n}
$$

has locally finite strictly nonchiral support and weighted convergence at every temperature. Upward rounding gives \(m_n=1\), and the resulting sums diverge at every temperature. Any uniformly bounded dimension shifts preserve this divergence. This example is not asserted modular; it demonstrates a condition that a proposed modular reference must separately supply.

For a continuous reference, a different chart issue arises. A spinwise \(C^1\) transport \(\Delta\mapsto\Delta+u_J(\Delta)\) with \(\|u_J'\|_\infty<1\) is locally bi-Lipschitz and preserves absolute continuity. It cannot convert a nonzero continuous component into a discrete spectrum. Quantizing by collapsing intervals leaves this small \(C^1\) chart. Arbitrary bounded measurable transports are outside this argument and may collapse intervals; the obstruction is not a claim about all transport schemes.

## Harmonic inversion and coefficient positivity

A correction estimate in modular function norms does not by itself control the signs of the primary spectral measure. This section gives explicit smooth, fully modular corrections that tend to zero in every fixed spectral Sobolev norm, and in every derivative on compact subsets of the upper half-plane, while their spin-one spectral measures retain a nonzero amount of negative mass on one fixed energy interval. Adding a fixed multiple of these corrections to any reference with bounded local spin-one density produces negative primary density. The construction does not need an eligible high-gap reference and does not supply one.

The correction is an auxiliary signed continuous spectrum. Its full scalar inverse is an ordinary measure of finite total variation, not a formal finite part. Together with an all-spin absolute thermal bound, this makes the positivity failure a statement about actual spectral measures. The construction retains full modularity, strict positive chiral weights and any separately prescribed vacuum, but does not retain primary positivity or discreteness. The central charge is fixed while the harmonic frequency tends to infinity.

### Normalization

Put

$$
a=\frac{c-1}{12}>0,\qquad E=\Delta-a,\qquad
F(\tau)=\sqrt y\,|\eta(\tau)|^2Z(\tau),\qquad
\mathscr D=-y^2(\partial_x^2+\partial_y^2).
\tag{30}
$$

The modular inner product uses \(dx\,dy/y^2\) on the standard fundamental domain. Let \(\mathcal E_s\) denote the Eisenstein series with constant Fourier coefficient \(y^s+\varphi(s)y^{1-s}\), and define

$$
\Lambda(s)=\pi^{-s}\Gamma(s)\zeta(2s),\qquad
\varphi(s)=\frac{\Lambda(1-s)}{\Lambda(s)},\qquad
\mathcal E_t^*=\Lambda(1/2+it)\mathcal E_{1/2+it}.
\tag{31}
$$

These conventions, the Eisenstein functional equation and the continuous spectral measure \(dt/(4\pi)\) are those of [Benjamin–Collier–Fitzpatrick–Maloney–Perlmutter, arXiv:2107.10744v3, 27 May 2022, equations (2.7)–(2.10) and (A.2)–(A.4)](https://arxiv.org/html/2107.10744v3). The functional equation makes \(\mathcal E_t^*\) real and even in \(t\). Its constant Fourier coefficient is \(2\sqrt y\,\operatorname{Re}[\Lambda(1/2+it)y^{it}]\). At every nonzero integer spin \(j\), its coefficient is

$$
2\sqrt y\,\tau_{it}(|j|)K_{it}(2\pi|j|y),\qquad
\tau_{it}(n)=n^{-it}\sigma_{2it}(n)\in\mathbb R,\qquad
|\tau_{it}(n)|\le d(n),
\tag{32}
$$

where \(d(n)\) is the divisor-counting function. Pairing divisors \(d\) and \(n/d\) proves reality, and the triangle inequality proves the bound. In particular, \(\tau_{it}(1)=1\). Also \(\mathscr D\mathcal E_t^*=(1/4+t^2)\mathcal E_t^*\).

Fix \(\delta>0\) and a nonzero even function \(\beta\in C_c^\infty(\mathbb R)\), with \(\beta\ge0\) and support in \([-\delta,\delta]\). For \(T>\delta\), set

$$
\beta_T(t)=\beta(t-T),\qquad
B=\int_{-\delta}^{\delta}\beta(v)\,dv>0,\qquad
H_T(\tau)=\int_0^\infty\beta_T(t)\mathcal E_t^*(\tau)\,dt.
\tag{33}
$$

Every \(H_T\) is a real, smooth, exactly \(S,T\)-modular function. No cutoff in spin or modular derivatives is taken.

### Smallness in modular function norms

**Lemma.** For every fixed nonnegative integer \(m\), the packet belongs to the domain of \((1+\mathscr D)^m\), and

$$
\begin{aligned}
\|(1+\mathscr D)^mH_T\|_2^2
&=2\pi\int_0^\infty\beta_T(t)^2
\left(\frac54+t^2\right)^{2m}
|\Lambda(1/2+it)|^2\,dt\\
&=O_{\beta,m}\!\left(T^{4m}\log^2T\,e^{-\pi T}\right).
\end{aligned}
\tag{34}
$$

Consequently \(H_T\to0\) in every fixed spectral Sobolev norm, and in \(C^r(K)\) for every fixed nonnegative integer \(r\) and compact \(K\subset\mathbb H\).

**Proof.** In the full-line spectral convention, the compatible coefficient representing (33) is

$$
\alpha_T(t)=2\pi\beta(|t|-T)\Lambda(1/2+it).
$$

It obeys \(\alpha_T(-t)=\varphi(1/2+it)\alpha_T(t)\). Thus the positive- and negative-frequency terms represent the same completed Eisenstein mode, rather than independent copies. Plancherel gives the first identity in (34), including its factor \(2\pi\).

Square-integrability can also be seen directly at the cusp. The constant Fourier coefficient of \(H_T\) is \(\sqrt y\) times a Schwartz function of \(\log y\): it is the Fourier transform of a smooth compactly supported function of \(t\). Its squared norm in the cusp reduces to an integrable function of \(\log y\). The nonzero Fourier coefficients decay exponentially in \(y\). Multiplication of the harmonic weight by any fixed power of \(5/4+t^2\) preserves these properties.

Gamma reflection, in the form [DLMF 5.4.4](https://dlmf.nist.gov/5.4.E4), gives

$$
|\Lambda(1/2+it)|^2
=\frac{|\zeta(1+2it)|^2}{\cosh(\pi t)}.
$$

The elementary bound \(\zeta(1+2it)=O(\log t)\) follows from Euler summation with a cutoff comparable to \(t\). Since \(\beta_T\) has fixed support width, the second line of (34) follows. Local elliptic regularity for \(1+\mathscr D\), followed by Sobolev embedding on a compact neighborhood of \(K\), bounds any prescribed \(C^r(K)\) norm by finitely many norms in (34). This proves the final assertion. These are spectral Sobolev norms on the modular quotient; no claim about an unspecified uniform Euclidean norm throughout the cusp is used.

### Full signed primary measure

The [integral representation DLMF 10.32.9](https://dlmf.nist.gov/10.32.E9), with \(E=|j|\cosh u\), gives

$$
K_{it}(2\pi|j|y)
=\int_{|j|}^\infty e^{-2\pi yE}
\frac{\cos(t\,\operatorname{arcosh}(E/|j|))}
{\sqrt{E^2-j^2}}\,dE.
$$

Therefore the nonzero-spin density of \(H_T/\sqrt y\) is the ordinary locally integrable function

$$
\rho_{T,j}(E)
=\frac{2\mathbf1_{E>|j|}}{\sqrt{E^2-j^2}}
\int_0^\infty\beta_T(t)\tau_{it}(|j|)
\cos\!\left(t\,\operatorname{arcosh}(E/|j|)\right)dt,
\qquad j\ne0.
\tag{35}
$$

The endpoint singularity is integrable. There is no endpoint atom in this formula.

The scalar inverse requires a separate convergence argument. Define, for each fixed \(T>\delta\),

$$
\begin{aligned}
b_T(t)&=\frac{\beta_T(t)\Lambda(1/2+it)(2\pi)^{-it}}{\Gamma(-it)},\\
\rho_{T,0}(E)&=2\operatorname{Re}\int_0^\infty
b_T(t)E^{-1-it}\,dt,\qquad E>0.
\end{aligned}
\tag{36}
$$

Extend \(b_T\) by zero outside its positive compact support. It is a smooth compactly supported function. Its Fourier transform in \(v=\log E\) is Schwartz, so

$$
\int_0^\infty|\rho_{T,0}(E)|\,dE
\le2\int_{\mathbb R}
\left|\int_0^\infty b_T(t)e^{-itv}\,dt\right|dv<\infty.
$$

The primitive

$$
N_T(E)=2\operatorname{Re}\int_0^\infty
\frac{b_T(t)}{-it}E^{-it}\,dt
\tag{37}
$$

has derivative \(\rho_{T,0}\) and tends to zero at both \(E\downarrow0\) and \(E\to\infty\). This follows again from the Schwartz Fourier transform, because the support of \(b_T\) stays away from \(t=0\). For \(s=2\pi y>0\), integration by parts is now justified with no endpoint term. Fubini in the primitive integral is justified by \(|E^{-it}|=1\), compact \(t\) support and the integrability of \(e^{-sE}\). Hence

$$
\begin{aligned}
\int_0^\infty e^{-2\pi yE}\rho_{T,0}(E)\,dE
&=s\int_0^\infty e^{-sE}N_T(E)\,dE\\
&=2\operatorname{Re}\int_0^\infty
\frac{b_T(t)}{-it}\Gamma(1-it)s^{it}\,dt\\
&=2\operatorname{Re}\int_0^\infty
\beta_T(t)\Lambda(1/2+it)y^{it}\,dt.
\end{aligned}
\tag{38}
$$

The last step uses \(\Gamma(1-it)=(-it)\Gamma(-it)\). Equation (38) is exactly the scalar Fourier coefficient of \(H_T/\sqrt y\). It establishes the inverse as an ordinary finite signed measure and introduces no threshold atom or finite-part distribution. In particular, the total signed scalar mass is \(N_T(\infty)-N_T(0)=0\).

Every nonzero spin also has an absolute thermal bound. Using (32), (35), and the same Bessel integral at \(t=0\), one obtains

$$
\begin{aligned}
\int_{|j|}^\infty e^{-2\pi yE}|\rho_{T,j}(E)|\,dE
&\le2B\,d(|j|)K_0(2\pi|j|y),\\
\sum_{j\ne0}\int_{|j|}^\infty
e^{-2\pi yE}|\rho_{T,j}(E)|\,dE
&\le4B\sum_{j=1}^\infty d(j)K_0(2\pi jy)<\infty.
\end{aligned}
\tag{39}
$$

The last series converges for every \(y>0\), since \(K_0(2\pi jy)=O_y(j^{-1/2}e^{-2\pi jy})\). Together with the finite total variation of (36), this proves absolute all-temperature convergence of the full signed primary measure. It also proves finite total variation below every fixed total dimension: only finitely many spins have \(|j|\le E\) in that range. These statements concern local finiteness of a measure, not the finite number of primary weight pairs required in the discrete class.

At the target central charge, the associated primary weights are

$$
h=\frac{a+E+j}{2},\qquad
\bar h=\frac{a+E-j}{2}.
$$

The scalar density has \(E>0\), and each nonzero-spin density has \(E>|j|\), so both weights are strictly positive. No vacuum or chiral primary is added. Thus \(H_T/(\sqrt y|\eta|^2)\) has a genuine signed Virasoro-primary expansion satisfying the stated support and convergence properties, as well as full \(S,T\) modularity. It is continuous and signed; it is not an element of \(\mathcal T_c\).

### Persistent variation on a fixed interval

Define the cosine transform

$$
C_\beta(u)=\int_{-\delta}^{\delta}\beta(v)\cos(vu)\,dv.
$$

Choose once and for all a nondegenerate closed interval \(U=[u_1,u_2]\subset(0,\pi/(2\delta))\), and write \(I=[\cosh u_1,\cosh u_2]\). Then \(C_\beta(u)\ge B\cos(\delta u_2)>0\) on \(U\). Since \(\beta\) is even and \(\tau_{it}(1)=1\), the spin-one measure under \(E=\cosh u\) is exactly

$$
\rho_{T,1}(E)\,dE
=2C_\beta(u)\cos(Tu)\,du.
\tag{40}
$$

**Proposition.** Let \(\mu_{T,1}\) be the spin-one signed measure in (40). Its positive and negative parts on the fixed interval \(I\) obey

$$
\begin{aligned}
|\mu_{T,1}|(I)
&\longrightarrow\frac4\pi\int_U C_\beta(u)\,du>0,\\
\mu_{T,1}^+(I),\ \mu_{T,1}^-(I)
&\longrightarrow\frac2\pi\int_U C_\beta(u)\,du>0.
\end{aligned}
\tag{41}
$$

In contrast, \(H_T\to0\) in all the modular function norms in (34) and locally in \(C^\infty\).

**Proof.** The means of the periodic functions \(|\cos v|\), \((\cos v)_+\), and \((\cos v)_-\) are \(2/\pi\), \(1/\pi\), and \(1/\pi\), respectively. For any continuous weight on \(U\), averaging these functions at frequency \(T\to\infty\) gives their means times the integral of the weight. This follows, for example, by uniform trigonometric approximation and the Riemann–Lebesgue lemma. Apply this to the weight \(2C_\beta\) in (40). The change of variable is a bijection on these fixed intervals and preserves the masses of the positive, negative and total-variation measures. This proves (41).

Thus inverse transformation from modular functions to even the local spin-one spectral measure is not continuous from these modular Sobolev norms, or from local \(C^\infty\) convergence, into total variation on \(I\). The signed spin-one measures themselves converge weakly to zero on this interval; their positive and negative parts do not. This is an explicit failure of coefficient control, not a failure of modularity or of the inverse formula.

### Perturbation of a reference

**Proposition.** Suppose a reference reduced partition function \(F_{\mathrm{ref}}\) has, on the fixed spin-one interval \(I\), a nonnegative density \(r_{\mathrm{ref}}(E)\) whose pullback

$$
q(u)=r_{\mathrm{ref}}(\cosh u)\sinh u
$$

is bounded on \(U\). Then one fixed multiplier \(A>0\), independent of \(T\), makes

$$
F_T=F_{\mathrm{ref}}+A H_T
\tag{42}
$$

have a negative spin-one spectral part of mass bounded below on \(I\) for all sufficiently large \(T\). Nevertheless \(F_T-F_{\mathrm{ref}}\to0\) in every fixed spectral Sobolev norm and locally in \(C^\infty\). This statement assumes no global existence or positivity theorem for a reference; it applies to any reference satisfying the displayed local density hypothesis.

**Proof.** Put \(M=\|q\|_{L^\infty(U)}\), \(c_0=\min_U C_\beta>0\), and choose \(A\) with \(Ac_0\ge M+1\). On

$$
S_T=\{u\in U:\cos(Tu)\le-1/2\},
$$

the perturbed density in \(u\) is

$$
q(u)+2A C_\beta(u)\cos(Tu)
\le M-Ac_0\le-1.
$$

The set where \(\cos v\le-1/2\) occupies one third of each period, so \(|S_T|\to|U|/3\). Therefore the negative part \(\nu_{T,1}^-\) of the perturbed spin-one measure satisfies

$$
\nu_{T,1}^-(I)\ge|S_T|\ge\frac{|U|}{4}
\qquad\text{for every sufficiently large }T.
\tag{43}
$$

The norm assertions follow from (34), because \(A\) is fixed. The same argument would work with any fixed positive lower bound in place of one. The multiplier may depend on the reference, the fixed central charge and the chosen interval; no uniform bound as \(c\to\infty\) is asserted.

There is a published continuous reference to which this local test applies. [Di Ubaldo–Perlmutter, arXiv:2308.01787v1, 3 August 2023, equations (5)–(13) and Appendix B](https://arxiv.org/html/2308.01787v1) gives a fully modular unit-vacuum construction and states positivity for sufficiently large \(\xi=(c-1)/24\). Taking \(\xi=2k\) gives the allowed charges \(c=48k+1\). Fix one sufficiently large charge in that stated positive regime. Its spin-one continuum is smooth on every compact interval \(E>1\), so it satisfies the local hypothesis above. The positivity down to the smallest allowed charges is described in that source as numerical evidence; no assertion for every \(k\ge1\) is needed here. The published reference claim is an input to this application, not a new consequence of the instability proof.

For this reference, (42) retains exact \(S,T\) modularity, the prescribed unit Virasoro vacuum, strict \(h,\bar h>0\) for the nonvacuum signed measure, and absolute all-temperature convergence. It fails primary positivity by (43). The reference itself has a continuous component and gap exactly \(a\). Its positive scalar threshold atom is unchanged, since (36) adds no atom at \(E=0\); therefore the perturbed signed spectrum also has support infimum \(a\), rather than a gap above \(a\). Neither the reference nor its perturbations meet the discrete target class. Also \(F_{\mathrm{ref}}\) itself is not in modular \(L^2\) because of its vacuum growth: only the difference in (42) is measured in the norms above.

### Consequence and review

A correction theorem formulated through small modular Sobolev norms or local smooth convergence still requires a separate estimate on its actual inverse primary measure. Positive weights in the completed Eisenstein expansion do not provide that estimate: the packets in (33) already have such weights, yet (41) gives persistent negative spectral mass. Applying a sufficiently large fixed multiplier produces the same defect around the stated continuous reference, even though the modular correction tends to zero in every fixed norm considered here.

This does not exclude an inverse theorem for specially constrained residuals, a norm that directly controls the spectral measure, or a coupled correction that proves every required coefficient inequality. It supplies neither a positive discrete reference obtained by relaxing integrality alone, nor a positive continuous reference with a fixed gap margin above \(c/12\). The full Conjecture C construction problem remains open.

The inverse Bessel normalization, scattering-compatible Plancherel coefficient, spectral Sobolev estimate, fixed-interval variation limits and perturbation lower bound were independently checked. The full scalar primitive argument and all-spin thermal variation estimate were included to distinguish an ordinary signed spectral measure from a merely formal inverse. The versioned external sources above were inspected on 12 September 2026; DLMF was version 1.2.7, released 15 June 2026. No finite-jet computation or numerical positivity extrapolation enters the propositions proved here.

## Moment-matched integer construction

The following theorem gives a conditional construction in the complete torus class. It uses the proved finite-measure inverse and selected denominator to complete each finite moment-matched cell exactly, while a quantitative positive reserve controls every later output. The reserve and initial quadrature capacity are assumptions, not consequences of positivity alone. No such complete reference has been verified for the conjecture-violating gap.

### Convention and retained input

Write shifted energy as \(E=\Delta-a\), with \(a=(c-1)/12\), and spin as \(J\). The uncensored input region is \(E\ge |J|\). Put

$$
w_0(E)=E,\qquad w_J(E)=\sqrt{E^2-J^2}\ (J\ne0),\qquad d\mu_J=dE/w_J.
\tag{Q1}
$$

The full kernel is the canonical \(Q\) of the [low-band note](low-band-kernel.md), its positive rank-one modification is \(R=Q+12gg^*\), and \(g\) has scalar component \(\sqrt E\) and all other components zero. An ordinary measure is represented by \(f\,d\mu\) when it has numerator \(f\). The scalar threshold row is

$$
\mathfrak a(\sigma)=-\sigma_0((0,B))+
\sum_{0<|J|<B}2d(|J|)\sigma_J([|J|,B)).
\tag{Q2}
$$

Write \(\mathcal L_B=\{(E,J):0<E<B,\ |J|\le E\}\) for the full low band. The scalar atom at \(E=0\) is separate and is excluded from these measure spaces. The retained [finite-measure inverse](low-band-kernel.md#finite-measure-inverse) and [denominator selection](low-band-kernel.md#quantitative-denominator-selection) give, at selected \(B=b_N\in[N+3/8,N+5/8]\),

$$
P_B=I+R_{\mathcal L_B\mathcal L_B},\qquad
\|P_{B,\mathcal M}^{-1}\|\le e^{CB},\qquad
|H_B|=|\mathfrak a(P_B^{-1}g)|
\ge e^{-CB^5\log(2+B)}.
\tag{Q3}
$$

The norm bound holds in ordinary and divisor-weighted total variation as well as in the retained Hilbert space. Constants may change from line to line. All kernels and completions below use the ordinary compact-seed Poincaré prescription of the existing notes. No analytic continuation of an infinite aggregate seed is asserted.

### A moment-cancelled shell and its exact completion

Fix an integer input spin \(J\), an interval \(I=[L,U]\) with \(L\ge\max(2,|J|)\), and \(0<U-L=\ell\le1\). For an integer \(k\ge0\), let \(\nu\) be a finite real signed measure on \(I\) with

$$
\int_I E^r\,d\nu(E)=0\qquad(0\le r\le k).
\tag{Q4}
$$

Take a selected cutoff \(B>U\). For the approximation argument choose the Bernstein ellipse of \(I\) with parameter

$$
\varrho=1+\frac1{4(1+\ell)}.
\tag{Q5}
$$

It stays within distance \(\ell(\varrho-1)/2\le1/8\) of \(I\). Thus, throughout the ellipse, \(|\operatorname{Im}\sqrt{E\pm J}|\le1\), including when the interval starts at the input edge. The square-root scalar rank term is analytic there because \(L\ge2\). The higher part of the [exact input kernel](low-band-kernel.md#quantitative-denominator-selection) is a sum of products of cosines,

$$
2\sum_{s\ge1}\frac{S(j,J;s)}s
\left[
\cos\!\left(\frac{2\pi}{s}\sqrt{e+j}\sqrt{E+J}\right)
\cos\!\left(\frac{2\pi}{s}\sqrt{e-j}\sqrt{E-J}\right)-1
\right].
\tag{Q6}
$$

The entire power-series interpretation makes this independent of square-root branch choices. On the physical output cone \(|j|\le e\), use \(|S(j,J;s)|/s\le1\) and

$$
|\cos u\cos v-1|
\le C\min(1,|u|^2+|v|^2)e^{|\Im u|+|\Im v|}.
\tag{Q7}
$$

The ellipse bounds give \(|\operatorname{Im}u|+|\operatorname{Im}v|\le C\sqrt e/s\) and \(|u|^2+|v|^2\le CeB/s^2\). Consequently the sum in (Q6) is bounded by

$$
Ce^{C\sqrt e}\sum_{s\ge1}\min(1,eB/s^2)
\le C\sqrt{eB}\,e^{C\sqrt e}.
\tag{Q8}
$$

The central Kloosterman-zeta coefficient is independent of \(E\) and vanishes after integration against \(\nu\), by its zero mass. The rank term obeys the same bound. To justify the approximation explicitly, map \(I\) to \([-1,1]\), and put \(z=(\zeta+\zeta^{-1})/2\). A function bounded by \(M_{\rm ell}\) on the ellipse becomes a symmetric analytic Laurent series on \(\varrho^{-1}<|\zeta|<\varrho\). Cauchy estimates bound its degree-\(n\) Chebyshev coefficient by \(2M_{\rm ell}\varrho^{-n}\). Summing the tail after degree \(k\) bounds the uniform approximation error on \(I\) by \(2M_{\rm ell}\varrho^{-k}/(\varrho-1)\). Approximate the higher kernel and rank term this way and use (Q4). Since \((\varrho-1)^{-1}=4(1+\ell)\), this proves the uniform numerator estimate

$$
|(R\nu)_j(e)|
\le C\varepsilon\sqrt e\,e^{C\sqrt e},\qquad
\varepsilon=\|\nu\|_{\rm TV}(1+\ell)\varrho^{-k}\sqrt B.
\tag{Q9}
$$

This is a numerator bound; the ordinary density is obtained by dividing by \(w_j(e)\), with its integrable edge singularity. No absolute summation of uncancelled central coefficients is needed here.

Put \(r=(R\nu)|_{\mathcal L_B}\), \(u=P_B^{-1}r\), \(y=P_B^{-1}g\), and define

$$
\eta=-\frac{\mathfrak a(u\,d\mu)}{H_B},\qquad
\sigma=\nu-u\,d\mu-\eta y\,d\mu.
\tag{Q10}
$$

Here and below the conventional abbreviated row on a numerator means its associated ordinary measure. The finite-measure inverse formula and zero mass of \(\nu\) give

$$
P_{B,\mathcal M}\sigma=\nu-\eta g\,d\mu,
\qquad \mathfrak a(\sigma)=0.
\tag{Q11}
$$

Complete \(\sigma\) by the ordinary [compact-seed Poincaré operation](spinning-seed-route.md). It has no induced scalar threshold atom because its row in (Q11) is zero. Add the reduced modular constant

$$
\frac{\eta+12m_g(\sigma)}{\sqrt2},\qquad
m_g(\sigma)=\int g\,d\sigma.
\tag{Q12}
$$

Indeed a continuum numerator \(\gamma g\) represents the reduced constant \(\gamma/\sqrt2\). Denote the resulting modular spectral correction by \(C_B(\nu)\). Its complete restriction to \(0<E<B\) is exactly \(\nu\), while its exterior numerator is

$$
q_{C_B(\nu),j}(e)=(R\sigma)_j(e)+\eta g_j(e),
\qquad e>B.
\tag{Q13}
$$

It has no vacuum change and no scalar threshold atom. Its exterior has no new atoms. Its only direct atoms are those of \(\nu\), which lie strictly below \(B\). Backward seed corrections are allowed; their total modular output on the old band is exactly zero outside the prescribed \(\nu\).

The retained Hilbert-to-measure and smoothing estimates, applied first to \(r\) and then to \(y\), give

$$
\|u\|_H+\|u\,d\mu\|_c+|\mathfrak a(u\,d\mu)|
\le\varepsilon e^{CB},\qquad
\|y\|_H+\|y\,d\mu\|_c\le e^{CB}.
\tag{Q14}
$$

The \(c\)-subscript denotes divisor-weighted total variation. Combining these with (Q3), and using the physical compact-input bound for the correction \(\sigma-\nu\), yields

$$
|\eta|+\|\sigma-\nu\|_c+
|\eta+12m_g(\sigma)|
\le \varepsilon e^{CB^5\log(2+B)},
\tag{Q15}
$$

$$
|q_{C_B(\nu),j}(e)|
\le\varepsilon e^{CB^5\log(2+B)}
\sqrt e\,e^{C\sqrt e},\qquad e>B,\quad |j|\le e.
\tag{Q16}
$$

For (Q15), \(m_g(\nu)\) is itself small by Chebyshev approximation of \(\sqrt E\). All constants are source-independent. This lemma was independently checked, including the scalar normalization and ordinary measure domain.

### Equal-weight quadrature input

The external input is [Gilboa–Peled, *Chebyshev-type Quadratures for Doubling Weights*, arXiv:1507.01505v2, Theorem 1.1, printed page 3](https://arxiv.org/pdf/1507.01505v2), inspected on 13 September 2026. The arXiv version stamp is 17 June 2017; the served manuscript title page is dated 3 August 2018. For a doubling weight \(w\) on \([-1,1]\), the theorem bounds the node threshold above which every prescribed integer node count admits degree-\(k\) equal-weight quadrature by \(C(D)\) times total mass divided by the smallest mass of a window of radius \(\sqrt{1-x^2}/k+1/k^2\). Repeated nodes are allowed and give integer multiplicity here.

For a cell \(I=[L,U]\), let \(z\) be its affine coordinate in \([-1,1]\), and define the physical resolution interval

$$
W_{I,k}(z)=I\cap
\left[L+\frac\ell2(1+z)-\frac\ell2\Delta_k(z),
L+\frac\ell2(1+z)+\frac\ell2\Delta_k(z)\right],
\quad
\Delta_k(z)=\frac{\sqrt{1-z^2}}k+\frac1{k^2}.
\tag{Q17}
$$

If the actual cell mass is the integer \(M\) and

$$
\inf_{z\in[-1,1]}\mu(W_{I,k}(z))\ge C(D),
\tag{Q18}
$$

then the theorem applies with exactly \(M\) nodes, each of weight one. This is a sufficient absolute local-mass condition. It is not asserted to be a necessary condition for all possible quadrature constructions.

### Conditional theorem

**Theorem.** Fix \(c>1\) and \(a=(c-1)/12\). Suppose an exactly \(S,T\)-modular, all-temperature positive ordinary reference at this \(c\) has a unique unit vacuum, no nonvacuum chiral primary, and nonvacuum spectral measure

$$
\mu^{\rm ref}=\mu^{\rm at}+\sum_J\rho^{\rm ref}_J(E)\,dE,
\qquad \operatorname{supp}\rho^{\rm ref}_J=[L_J^0,\infty),
\quad L_J^0=\max(b_0,|J|),\quad b_0\ge2.
\tag{Q19}
$$

The atomic measure \(\mu^{\rm at}\) is already locally finite with positive integer weights. It may contain physical censored atoms or any other fixed strictly nonchiral atoms; these are retained as a fixed summand. The continuum is locally integrable, positive almost everywhere in its support, and obeys the following quantitative hypotheses.

* Choose an absolute \(C_0>0\) at least as large as the coefficient of \(\sqrt e\) in the exponent in (Q16). There are \(m>0\) and a fixed calibration height \(E_*\ge b_0\) such that its numerator satisfies

$$
q^{\rm ref}_j(e)=w_j(e)\rho^{\rm ref}_j(e)
\ge m\sqrt e\,e^{C_0\sqrt e}
\qquad(e\ge\max(E_*,L_j^0)).
\tag{Q20}
$$

* There is a fixed doubling constant \(D\) such that the restriction of \(\rho_J^{\rm ref}(E)dE\) to every cell \([L,U]\), \(L\ge L_J^0\), \(1/2\le U-L\le1\), becomes a doubling weight of constant at most \(D\) after affine rescaling. Its mass on every half interval \([L+1/2,L+1]\) is at least four.

* For the degree function

$$
T(L)=3+\max(E_*,L),\qquad
k(L)=\left\lceil K T(L)^5\log T(L)\right\rceil,
\tag{Q21}
$$

every such cell satisfies

$$
\inf_z\mu^{\rm ref}_J(W_{I,k(L)}(z))
\ge 2C(2D).
\tag{Q22}
$$

Here \(K\) is a sufficiently large finite constant depending only on \(m\), the reference thermal mass at \(t=1\), and the universal constants in (Q3)–(Q16). In particular, it is fixed before (Q22) is tested, and does not grow during the construction.

Then there exists an exactly modular, discrete locally finite positive integer primary spectrum at this \(c\), with the same vacuum and with gap at least the reference gap. It satisfies all-temperature convergence and has no nonvacuum chiral primary.

### Construction and proof

**Proof.** Maintain one unprocessed front \(L_J\) for each integer spin, initially \(L_J^0\). Choose a spin with minimal front \(L\) and process it; break ties deterministically. At every finite stage, the density on the unprocessed set will lie between \(3/4\) and \(5/4\) of \(\rho^{\rm ref}\), while processed cells contain only their new integer atoms together with the original atomic measure.

Choose \(U\in[L+1/2,L+1]\) so that the current continuum mass \(M\) on \([L,U]\) is an integer. This is possible by continuity of the mass function: take the ceiling of the mass through \(L+1/2\), and use the remaining half interval, which has current mass at least three. An integer at the first endpoint is also allowed. Condition (Q22) and the invariant density comparison imply (Q18) for the current density: its doubling constant is at most \((5/3)D<2D\) and its window masses are at least \(3/4\) of the reference masses. Hence degree-\(k(L)\) equal-weight quadrature with exactly \(M\) nodes exists. Let

$$
\nu=\sum_{i=1}^M\delta_{E_i}
-\rho_J^{\rm current}(E)\,\mathbf 1_{[L,U]}dE.
\tag{Q23}
$$

It satisfies (Q4), has total variation \(2M\), and replaces only the continuum, retaining the original atomic measure as a fixed summand.

Take \(N=\lceil\max(E_*,L+1)\rceil\), and use the selected \(B=b_N\). All previously processed cells have left endpoints at most \(L\) and length at most one; hence their entire support lies below \(B\). The new cell also lies strictly below \(B\). Moreover \(B>E_*\) and \(B<T(L)\). Apply the completion \(C_B(\nu)\) above. It changes the complete spectrum below \(B\) exactly by \(\nu\), and is exactly zero on every other spin there and below \(L\) in the current spin. Quadrature nodes may lie at endpoints: the current left endpoint \(L\) can receive further integer weight, in addition to the previous cell’s right-endpoint atoms. Such shared-endpoint additions never remove an atom or change an integer weight to a noninteger weight; each endpoint belongs to at most two cells in its spin. Away from that shared endpoint, previous processed cells are frozen exactly. Until processed, the whole interval below \(E_*\) is unchanged exactly. In particular, its reference density need not have a positive pointwise minimum.

To check positivity outside \(B\), assign this cell the budget

$$
\delta(L)=\delta_*(2+L)^{-4}.
\tag{Q24}
$$

For each fixed unit interval of fronts \([r,r+1]\), there are \(O(r+1)\) cells: there are \(O(r+1)\) admissible spins, and each front advances by at least \(1/2\). Thus \(\delta_*\) can be chosen universally so that the sum of all budgets is at most \(1/8\).

The current cell mass is at most \(5/4\) of the reference mass. Since the reference has finite thermal mass at \(t=1\),

$$
M\le C_{\rm ref}e^{L+1},\qquad \log(2M)=O_{\rm ref}(1+L).
\tag{Q25}
$$

On cells of length between \(1/2\) and one, \(\varrho\ge9/8\). With \(B<T(L)\), the degree (Q21), for sufficiently large fixed \(K\), therefore makes the prefactor on the right of (Q16) at most \(m\delta(L)\). It can simultaneously make the right of (Q15) at most \(\delta(L)\). The former bound and (Q20), which applies throughout \(e>B>E_*\), imply

$$
|q_{C_B(\nu),j}(e)|\le\delta(L)q^{\rm ref}_j(e)
\qquad(e>B).
\tag{Q26}
$$

The unprocessed continuum consequently stays between \(7/8\) and \(9/8\) of the reference after any number of stages, which is stronger than the invariant used to apply quadrature. The original atomic measure remains a fixed summand; a new node at one of its locations only adds integer weight. New atoms have unit weights, with repeated positions and shared endpoints giving positive integer multiplicities. The vacuum and scalar threshold atom remain fixed exactly.

Every compact energy interval meets finitely many spins and finitely many cells. The minimal front tends to infinity because each chosen front advances at least \(1/2\) and there are finitely many cell starts below a fixed energy. Thus every continuum point is eventually processed, up to irrelevant cell endpoints of Lebesgue measure zero. Once every relevant front has passed strictly above a compact energy threshold, all future corrections vanish exactly on that compact region, including its endpoints.

It remains to justify the full modular limit, not merely compact stabilization. For every \(t>0\), let \(\|\cdot\|_t\) be ordinary total variation weighted by \(e^{-tE}\), summed over all spins. On a cell of width at most one, the direct quadrature and density masses obey

$$
\|\nu\|_t\le C_t\int_I e^{-tE}\rho_J^{\rm ref}(E)dE.
\tag{Q27}
$$

The cell interiors are disjoint within each spin and their density measures give zero mass to the shared endpoints, so these bounds sum to a finite number. The exterior part of each completed output is bounded by (Q26), so its weighted variation sums to at most \((\sum\delta)\|\mu^{\rm ref}_{\rm cont}\|_t\). Hence

$$
\sum_{\rm cells}\|C_B(\nu)\|_t<\infty
\qquad\hbox{for every }t>0.
\tag{Q28}
$$

Each summand is itself an ordinary exactly modular correction. On compact sets of independent chiral temperatures, the physical cone \(E\ge|J|\) makes an appropriate \(e^{-tE}\) majorant sufficient. Therefore the partition functions converge normally, preserve exact \(S,T\) crossing, and have the claimed all-temperature ordinary spectrum. Compact stabilization proves discreteness and local finiteness. Every new node satisfies \(E_i\ge b_0\), so the gap is preserved together with the fixed original atomic measure. New atoms are uncensored, hence both chiral weights are at least \(a/2>0\). The fixed original atoms were strictly nonchiral by hypothesis. This proves the conditional theorem.

### Convergence of completed outputs

The absolute half-energy variation of the aggregate direct seed sum is generally infinite. The proof does not interchange the ungrouped all-shell seed integral with the Poincaré kernel. It sums the ordinary completed modular output of each finite cell. Equation (Q9) gives moment-cancelled kernel convergence, (Q15) makes the backward continuous seed corrections and modular constants summable, and (Q27)–(Q28) give absolute thermal variation convergence of the complete outputs. Thus the argument specifies the needed grouping and ordinary domain rather than replacing divergent total variation by a formal kernel sum.

### Quantitative start requirement and application limit

A useful sufficient local regularity estimate is

$$
\mu_J^{\rm ref}(I')\ge A e^{d\sqrt L}|I'|^p
\tag{Q29}
$$

for all subintervals \(I'\) of all eligible unit cells, with fixed \(A,d,p>0\) and uniform doubling. The smallest interval in (Q17) has length at least \(1/(4k^2)\). Thus (Q29) implies (Q22) once \(Ae^{d\sqrt L}k(L)^{-2p}\) is sufficiently large. In fact (Q20) already gives a tail version with \(p=1\): since \(w_J(E)\le E\), its ordinary density is at least \(mE^{-1/2}e^{C_0\sqrt E}\), which is at least \(Ae^{d\sqrt L}\) on a unit cell for sufficiently large \(L\) and any fixed \(0<d<C_0\). Thus, assuming uniform doubling, the local-mass budget is affordable eventually at fixed \(c\). This argument does not verify the first finite interval of cells or itself establish doubling. For the actual limiting family, the separate [uniform-doubling theorem](cutoff-response.md#uniform-doubling-of-the-actual-continuum) supplies a finite common doubling constant under its finite-window positivity premise.

The [actual positive-tail theorem](cutoff-response.md#quantitative-positive-tail) supplies a strong numerator lower bound only beyond its proved onset. It does not yet prove the initial proportional reference is positive. Under the [finite-window positivity premise](cutoff-response.md#a-linear-window-for-actual-positivity), the [actual calibration below](#actual-reference-calibration) permits \(m=1\), \(E_*=C_*a\), and one charge-independent degree constant \(K\). No strict pointwise minimum is needed below \(E_*\), since all exterior corrections begin above it. The same premise supplies a finite common doubling constant \(D_{a,b}\), but neither an effective bound on its compact-region contribution nor the absolute local masses (Q22). For initial \(L=O(a)\), the earlier completion (Q10)–(Q16) gives degree \(O(a^5\log a)\) with a charge-independent constant and resolution length of order \(a^{-10}(\log a)^{-2}\). The [continuous-anchor completion](#continuous-anchor-and-linear-moment-degree) below improves these sufficient scales to \(O(a)\) and \(a^{-2}\). The masses at the improved resolutions and the threshold \(2C(2D_{a,b})\) are not established by these estimates. For a nonatomic positive cell measure of total integer mass \(M\), no \(M\)-node quadrature can match every polynomial through degree \(2M\): the square of the polynomial vanishing at its nodes is a direct contradiction. Thus a fixed finite first-cell mass cannot give arbitrarily high exact moment order. The [small-cutoff construction](#integer-completion-at-a-small-proportional-cutoff) supplies a different finite initial procedure with square-root moments and avoids these doubling-based tests.

The theorem assumes all retained atoms already have integer weights. The actual [selected limiting constant-anchor family](cutoff-response.md#selected-cutoff-positive-tail) satisfies this atomic requirement: its surviving high atoms are the multiplicity-one censored pair and the integer theta atoms, its scalar threshold is cancelled, and its limiting constant direction is continuous. A finite remote-anchor variant is a different family and may retain a noninteger scalar atom. To apply the theorem to such a variant, a separate finite preprocessing or a quadrature theorem for mixed atomic and continuous input would be needed; the doubling-weight theorem above does not directly cover arbitrary mixed measures.

The conclusion is therefore an exact conditional route from a quantitative reserve to the complete integer class. It does not assert that arbitrary positive continuous modular spectra can be integerized, does not establish the quantitative start hypotheses for the current reference, and gives no unconditional Conjecture C counterexample.

### Actual reference calibration

Assume the prescribed [limiting constant-anchor family](cutoff-response.md#the-actual-threshold-compatible-correction) satisfies the finite-window positivity condition (W1) at an admitted \(b=\kappa a\), with \(\kappa\in[1/400,1/200]\) and sufficiently large \(a=100K_{\rm pair}/31\). Its continuum is then globally nonnegative. All surviving theta and censored-pair atoms have positive integer weights and shifted energies at least \(b\): the pair energy is \(a/100>b\), the low theta atoms have been removed by the prescribed preprocessing, and the scalar threshold atom is canceled. There is no independently growing reserve. The following calibration is conditional on that actual positivity premise.

Let \(\mu\) be the full nonvacuum ordinary primary measure, including every remaining atom and spin, and define \(\mathcal M(t)=\int e^{-tE}\,d\mu(E,J)\). The exact reduced partition function on the imaginary axis is

$$
F(iy)=V_a(y)+\sqrt y\,\mathcal M(2\pi y),
\qquad
V_a(y)=\sqrt y\,e^{2\pi ay}(1-e^{-2\pi y})^2.
\tag{Q30}
$$

The two vacuum null factors are retained. All-temperature convergence justifies one derivative at \(y=1\), since a slightly smaller positive temperature dominates the extra energy factor. By \(S\) invariance, the derivative at this self-dual point is zero. Consequently

$$
\int(2\pi E-\tfrac12)e^{-2\pi E}\,d\mu
=V_a'(1)
=e^{2\pi a}
\left[
(\tfrac12+2\pi a)(1-e^{-2\pi})^2
+4\pi e^{-2\pi}(1-e^{-2\pi})
\right].
\tag{Q31}
$$

The right side is at most \(Ca e^{2\pi a}\). Since \(E\ge b\) throughout this positive measure, and \(2\pi b-\tfrac12\ge ca\) uniformly in the stated cutoff ratios for large \(a\), it follows that

$$
\mathcal M(2\pi)\le Ce^{2\pi a},\qquad
\mathcal M(4\pi^2)\le
e^{-(4\pi^2-2\pi)b}\mathcal M(2\pi).
\tag{Q32}
$$

These bounds concern the complete nonnegative measure after the positivity premise is imposed. They are not bounds on the signed continuum without that premise. Apply \(S\) invariance again, between \(y=1/(2\pi)\) and \(y=2\pi\). Equation (Q30) gives the exact identity

$$
\mathcal M(1)
=2\pi e^{4\pi^2a}(1-e^{-4\pi^2})^2
+2\pi\mathcal M(4\pi^2)
-e^a(1-e^{-1})^2.
\tag{Q33}
$$

Thus the constant in (Q25), including its fixed current-to-reference mass factor, can be chosen with \(C_{\rm ref}\le Ce^{4\pi^2a}\). In particular, \(\log(2+C_{\rm ref})=O(a)\) with an absolute constant. The actual inverse coefficient and compatibility denominator do not appear in this thermal bound.

The finite-window theorem also gives \(|\lambda_b|\le e^{Ca}\). Insert this into the [quantitative half-baseline estimate](cutoff-response.md#quantitative-positive-tail), (F21). There is an absolute \(C_*\ge1\) such that \(E_*=C_*a\) gives

$$
q_{b,j}(e)\ge\frac{c_*}{2}a^{-3/2}e^{D_*\sqrt{ae}},
\qquad e\ge\max(E_*,|j|),\qquad
D_*=2\pi\sqrt{0.59},
\tag{Q34}
$$

uniformly at all sufficiently large allowed charges and admitted cutoffs satisfying the premise. Fix the universal \(C_0\) required in (Q20). The ratio of the right side of (Q34) to \(\sqrt e\,e^{C_0\sqrt e}\) is \(\frac{c_*}{2a^{3/2}\sqrt e}\exp[(D_*\sqrt a-C_0)\sqrt e]\). For large \(a\), this is increasing for \(e\ge E_*\), and its value at \(E_*\) tends to infinity. Hence (Q20) holds with the single choice \(m=1\).

The [actual-continuum doubling theorem](cutoff-response.md#uniform-doubling-of-the-actual-continuum) supplies a finite \(D_{a,b}\), common to every spin and every eligible cell at each fixed admitted pair \((a,b)\). Its analytic-zero argument also gives positivity almost everywhere and the full continuum support required by (Q19), with \(b_0=b\). That theorem supplies no effective compact-region bound on \(D_{a,b}\). In particular, these conclusions do not bound the number, order, amplitude or spacing of the initial analytic zeros uniformly as the charge varies.

Write \(K_{\rm quad}\) for the constant called \(K\) in (Q21), to distinguish it from the charge label. For a cell with front \(L\), put \(T=3+\max(E_*,L)\). The mass bound (Q25) and (Q33) give \(\log(2M)\le Ca+L+C\). All constants in (Q3)–(Q16) are universal, the selected cutoff satisfies \(B<T\), and the ellipse parameter is at least \(9/8\). The logarithm of the prefactor that must be dominated to achieve both smallness requirements (Q15) and (Q26) is bounded by

$$
C_1T^5\log T+C_2a+L+C_3\log T+C_4.
\tag{Q35}
$$

The first term includes the inverse-denominator cost. The remaining terms include the cell mass, the square-root cutoff prefactor, and the logarithm of the budget \(\delta_*(2+L)^{-4}\). There is no loss from \(m^{-1}\), since \(m=1\). As \(T\ge E_*=C_*a\ge a\) and \(T\ge L\), one absolute \(K_{\rm quad}\), fixed independently of the charge, makes \(k(L)\log(9/8)\) dominate (Q35). This proves both required smallness inequalities with the degree in (Q21).

For initial \(L=O(a)\), the resulting degree is \(O(a^5\log a)\) with a charge-independent constant, and the smallest resolution length in (Q17) is of order \(a^{-10}(\log a)^{-2}\). Thus the actual reference constants do not introduce an additional asymptotic loss in this degree scale. The separate mass threshold \(2C(2D_{a,b})\), every initial half-cell mass, and the initial resolution-interval masses are not verified by this calibration. It exhibits neither enough initial quadrature mass nor a subunit-mass interval of the actual reference. The same thermal and reserve calibration also applies to the [linear-degree construction below](#linear-degree-integer-construction), which avoids the first term of (Q35). Its improved scales are \(O(a)\) degree and resolution length of order \(a^{-2}\). The [small-cutoff theorem](#integer-completion-at-a-small-proportional-cutoff) subsequently closes a different initial quadrature criterion using the sharper reserve onset \(R_*b\).

## Continuous anchor and linear moment degree

An absolutely continuous scalar anchor removes the inverse-denominator cost in (Q15)–(Q16). It gives a controlled completion at every sufficiently large real cutoff, including zeros of \(H_B\). This reduces the sufficient polynomial degree for unit cells to a linear function of their calibration height. The earlier theorem remains valid; the following construction weakens its quantitative local-mass premise without establishing that premise for the actual reference.

### Extended threshold row

Fix any real \(B\ge2\). Use the full physical low band \(\mathcal L_B\), the ordinary divisor-weighted finite-measure norm, \(P_B=I+R_{\mathcal L_B\mathcal L_B}\), and the threshold row of (Q1)–(Q3). No nonzero condition on \(H_B\) and no selected cutoff is imposed. The [finite-measure inverse theorem](low-band-kernel.md#finite-measure-inverse) gives \(\|P_{B,\mathcal M}^{-1}\|_c\le e^{CB}\) at every such cutoff, including integer spin openings.

For an ordinary uncensored column \((E,J)\), with \(E\ge|J|\) and no scalar zero atom, define

$$
\zeta_B(E,J)=c_J-\mathfrak a_B\!\left(
P_{B,\mathcal M}^{-1}[R_{\mathcal L_B,(E,J)}\,d\mu]\right),
\qquad c_0=-1,\quad c_J=2d(|J|)\quad(J\ne0).
\tag{A1}
$$

This extends the [threshold dual row](cutoff-response.md#threshold-compatible-flow) to inputs outside the low band. For every compact finite seed measure \(\psi\) in the physical cone, ordinary Fubini and the bounded measure inverse give

$$
\mathfrak a(\psi)-
\mathfrak a_B\!\left(
P_{B,\mathcal M}^{-1}[(R\psi)|_{\mathcal L_B}\,d\mu]\right)
=\int\zeta_B(E,J)\,d\psi(E,J).
\tag{A2}
$$

Here \(\mathfrak a(\psi)\) uses the same spin coefficients over the seed's complete compact support; the second row is restricted to \(\mathcal L_B\). Scalar zero atoms remain excluded. The kernel columns, rather than point masses in total variation, are integrated before applying the bounded inverse.

The scalar coordinate

$$
F_B(z)=\zeta_B(Bz^2,0)\qquad(z\ge0)
\tag{A3}
$$

has an entire continuation in \(z\), with \(\sqrt{Bz^2}=\sqrt B\,z\) in the scalar rank term. It is real on the real axis and has \(F_B(0)=-1\). To establish its norm and domain directly, fix a complex disk \(|z|\le R\). The scalar-input central coefficient is zero. The intact subtracted cosine product gives, at every physical low output \((e,j)\),

$$
|Q_{j0}(e,Bz^2)|\le C_RBe\,e^{C_RB}.
\tag{A4}
$$

Indeed its squared arguments sum to \(O_R(Be/s^2)\), and its imaginary arguments sum to \(O_R(\sqrt{Be}/s)\). Sum the product-minus-one bound using \(|S(j,0;s)|/s\le1\) and the resulting \(s^{-2}\) decay. This also gives the continuous scalar limit at \(e=0\) and every nonzero-spin edge. The scalar rank term is \(12\sqrt e\sqrt B\,z\). The ordinary integral of \(e/w_j(e)\) over each low spin interval is at most \(B\), while \(\sum_{1\le j<B}d(j)\le CB\log(2+B)\); the scalar rank has finite ordinary mass as well. The column's divisor-weighted variation is therefore at most \(e^{C_RB}\). Composition with the bounded finite-measure inverse proves

$$
\sup_{|z|\le R}|F_B(z)|\le e^{C_RB}.
\tag{A5}
$$

The local uniform bounds also prove entire dependence as a finite-measure-valued column. Applying the fixed bounded inverse and threshold row preserves holomorphy. At \(z=0\), the full scalar column vanishes, so \(F_B(0)=-1\) exactly. For negative real \(z\), the rank branch is this entire continuation; only positive \(z\) will define a physical seed. No threshold mass functional on arbitrary Hilbert input is used.

### A controlled absolutely continuous anchor

Apply the [fixed-disk propagation estimate](low-band-kernel.md#a-fixed-disk-propagation-estimate), (R161), with radius \(1000\) and observation interval \([\sqrt2,\sqrt3]\). Since \(\sup_{[0,1]}|F_B|\ge1\) and its disk bound is \(M\le e^{CB}\), it gives

$$
\|F_B\|_{L^2([\sqrt2,\sqrt3])}\ge14^{-3}M^{-2}.
$$

In particular,

$$
I_B:=\int_{2B}^{3B}\zeta_B(E,0)^2\,\frac{dE}{E}
=2\int_{\sqrt2}^{\sqrt3}|F_B(t)|^2\,\frac{dt}{t}
\ge e^{-CB}>0.
\tag{A6}
$$

Define the real, absolutely continuous scalar seed

$$
d\psi_B(E,J)=
\mathbf1_{J=0}\mathbf1_{[2B,3B]}(E)
\frac{\zeta_B(E,0)}{I_B}\,\frac{dE}{E}.
\tag{A7}
$$

It has no atoms and may have either sign. Its density need not be continuous at the two cutoff endpoints. Cauchy–Schwarz gives \(\|\psi_B\|_{\rm TV}\le[\log(3/2)/I_B]^{1/2}\), and its numerator is bounded by \(\sup_{[2B,3B]}|\zeta_B|/I_B\). Thus its numerator, ordinary variation and divisor-weighted variation are all at most \(e^{CB}\), as is its half-energy variation after changing \(C\). Its extended threshold row is exactly

$$
\int\zeta_B\,d\psi_B=1.
\tag{A8}
$$

Write the regular inverse measure as

$$
v_B\,d\mu=
P_{B,\mathcal M}^{-1}[(R\psi_B)|_{\mathcal L_B}\,d\mu],
\qquad \theta_B=\psi_B-v_B\,d\mu.
\tag{A9}
$$

The full compact-input bound and finite-measure inverse give \(\|v_B\,d\mu\|_c\le e^{CB}\). Equation (A2) yields \(\mathfrak a(\theta_B)=1\). The ordinary Poincaré completion of \(\theta_B\), after adding the reduced modular constant \(12m_g(\theta_B)/\sqrt2\), has positive-energy low output exactly zero. Its scalar threshold atom has coefficient one. This intermediate measure is only an auxiliary signed anchor; the final combination below cancels that threshold row. Its exterior has no atoms and includes the direct seed (A7) together with \(R\theta_B\). Its complete exterior numerator is bounded by \(e^{CB}\sqrt e\) for \(e>B\), after enlarging \(C\). All direct and threshold contributions remain separate.

### Exact cell completion without the scalar denominator

Let \(\nu\) be a real signed cell measure as in (Q4): one integer spin \(J\), an interval \(I=[L,U]\) with \(L\ge\max(2,|J|)\), width \(0<\ell\le1\), and energy moments zero through integer degree \(k\ge0\). Take any \(B>U\) with \(B\ge2\). The full moment-cancelled estimate (Q9) gives

$$
|(R\nu)_j(e)|\le C\varepsilon\sqrt e\,e^{C\sqrt e},
\qquad
\varepsilon=\|\nu\|_{\rm TV}(1+\ell)\varrho^{-k}\sqrt B,
\qquad
\varrho=1+\frac1{4(1+\ell)}.
\tag{A10}
$$

This estimate does not require denominator selection. Set

$$
u\,d\mu=
P_{B,\mathcal M}^{-1}[(R\nu)|_{\mathcal L_B}\,d\mu],
\qquad
t=\mathfrak a_B(u\,d\mu),
\qquad
\sigma=\nu-u\,d\mu+t\theta_B.
\tag{A11}
$$

The smoothing proof of (Q14) uses only the full inverse upper bound and gives \(\|u\,d\mu\|_c+|t|\le\varepsilon e^{CB}\). Zero mass of \(\nu\) in its one spin implies \(\mathfrak a(\nu)=0\). Consequently

$$
\mathfrak a(\sigma)=0,
\qquad
\sigma|_{\mathcal L_B}
+(R\sigma)|_{\mathcal L_B}\,d\mu=\nu.
\tag{A12}
$$

The second identity includes the high seed \(\psi_B\) and its canceled low response: \(\theta_B\) has zero positive-energy low output for \(I+R\). Complete \(\sigma\) by the ordinary [compact-seed Poincaré prescription](spinning-seed-route.md), and add the reduced modular constant \(12m_g(\sigma)/\sqrt2\). Its scalar threshold is zero by (A12), and its complete restriction below \(B\) is exactly \(\nu\). Denote this completed correction by \(\mathcal D_B(\nu)\). It changes no vacuum and has no exterior atoms. Its complete exterior numerator is

$$
q_{\mathcal D_B(\nu),j}(e)
=t\mathbf1_{j=0}\mathbf1_{[2B,3B]}(e)
\frac{\zeta_B(e,0)}{I_B}
+(R\sigma)_j(e),
\qquad e>B.
\tag{A13}
$$

The direct remote continuum in this formula is essential. It is not separately positive in general.

The measure \(\sigma-\nu\) is supported in the physical cone up to energy \(3B\). Its weighted variation and half-energy variation are at most \(\varepsilon e^{CB}\). The original \(\nu\)'s scalar half moment is small by the polynomial approximation of \(\sqrt E\) already used in (Q15). Hence

$$
\|\sigma-\nu\|_c+
\left|\frac{12m_g(\sigma)}{\sqrt2}\right|
\le\varepsilon e^{CB}.
\tag{A14}
$$

Use (A10) on \(R\nu\) and the full physical compact-input bound on \(R(\sigma-\nu)\). The latter is at most \(C\sqrt e\log(2+3B)\) times the half-energy variation of \(\sigma-\nu\). The direct numerator in (A13) is at most \(\varepsilon e^{CB}\) and is supported at \(e\ge2B\). Absorbing polynomial factors proves

$$
|q_{\mathcal D_B(\nu),j}(e)|
\le\varepsilon e^{CB}\sqrt e\,e^{C\sqrt e},
\qquad e>B,\quad |j|\le e.
\tag{A15}
$$

The constants are universal, and the coefficient of \(\sqrt e\) in the exponential can be the same as in (A10), hence is covered by the retained tail envelope (Q20). These estimates hold at every real \(B\ge2\) with \(B>U\), even if \(H_B=0\). The anchor uses the ordinary finite-measure inverse of \(P_B\) and a proved nonzero remote observation of its threshold row. It requires neither the indefinite rank-one inverse nor division by \(H_B\). This freedom at the correction cutoff does not remove the admitted-cutoff condition on the initial actual reference.

### Linear-degree integer construction

**Theorem.** Impose the same reference, integer atomic part, support, doubling, tail envelope and half-cell hypotheses as in the [conditional theorem](#conditional-theorem). Replace its degree function by

$$
T(L)=3+\max(E_*,L),
\qquad k(L)=\lceil K T(L)\rceil.
\tag{A16}
$$

Require (Q22) at this new degree, with \(K\) fixed first from \(m\), the reference thermal mass at \(t=1\), and universal constants. Then an exactly modular, discrete locally finite positive integer spectrum exists at the same charge, with the same vacuum, no nonvacuum chiral primary and no decrease in gap.

**Proof.** Keep the minimal spin front, adaptive integer-mass cells, prescribed-count Gilboa–Peled quadrature and budgets \(\delta(L)=\delta_*(2+L)^{-4}\). For the current cell choose

$$
B=2+\max(E_*,L).
\tag{A17}
$$

It is strictly above \(E_*\) and every old or current cell endpoint. Complete the moment-matched difference by \(\mathcal D_B\). Every backward seed contribution cancels in the complete output below \(B\). The new direct remote seed lies in \([2B,3B]\), where the reference tail reserve applies and which has not yet been processed. It is absolutely continuous, so it adds no fractional atom.

The current integer cell mass obeys \(M\le C_{\rm ref}e^{L+1}\), and \(\varrho\ge9/8\). The logarithm of the prefactor that must be absorbed for (A14) and the relative bound \(|q_{\mathcal D_B}|\le\delta(L)q^{\rm ref}\) outside \(B\) is at most

$$
C_1B+\log(2+C_{\rm ref})+L
+C_2\log(2+B)+4\log(2+L)
+\log(1+m^{-1})+C_3.
\tag{A18}
$$

One fixed \(K\) in (A16) makes \(k(L)\log(9/8)\) dominate this expression. This gives both the summable seed and rank-constant bound and the relative exterior density bound, including the direct remote continuum. The invariant comparison with the original reference, its doubling control and the quadrature mass margin persist exactly as in (Q23)–(Q26).

The convergence argument of (Q27)–(Q28) applies to the complete modular corrections \(\mathcal D_B(\nu)\). The direct cell variations sum under every thermal weight because cell interiors are disjoint. Every exterior variation, including the remote scalar seed, is bounded by its summable relative budget times the reference thermal mass. Their partition functions therefore converge normally on compact torus domains. Minimal fronts tend to infinity; once all relevant fronts lie strictly beyond a compact threshold, every future complete output vanishes there. The limit is locally finite and integer atomic, including possible integer additions at shared endpoints or fixed original atom locations. The vacuum, strict nonchiral support, full modularity and original gap are preserved. The signed remote density is part of the temporary unprocessed continuum and is removed when its region is later processed. No ungrouped infinite seed transform is used.

For the actual limiting family under (W1), equations (Q30)–(Q35) supply \(m=1\), \(E_*=C_*a\) and \(\log(2+C_{\rm ref})\le Ca\). Thus \(K\) in (A16) can be one absolute constant. On initial cells with \(L=O(a)\), the sufficient moment degree is \(O(a)\), and the smallest resolution length in (Q17) is of order \(a^{-2}\). The actual doubling theorem supplies a finite common \(D_{a,b}\), but these estimates do not verify its effective compact contribution or the initial absolute masses relative to \(C(2D_{a,b})\). The theorem weakens the quantitative start condition. The next section uses the same anchor with square-root moments and closes the actual initial construction at a sufficiently small fixed cutoff ratio, conditional only on its finite sign window.

## Integer completion at a small proportional cutoff

The actual reference admits a stronger conditional conclusion at sufficiently small fixed cutoff ratio. Square-root energy moments let a finite initial cell use its large-mass upper part without paying the long-cell cost of ordinary energy polynomials. A prescribed-count quadrature estimate then closes both the initial phase and every later unit cell. No doubling or separate initial-mass hypothesis is needed in the following theorem.

### Statement and calibrated reference

**Theorem.** There are absolute constants \(R_*>1\) and \(\kappa_0>0\) with this property. Fix any \(\kappa\in(0,\kappa_0)\). For all sufficiently large allowed \(a=100K_{\rm pair}/31\), with threshold \(a_0(\kappa)\), put \(b=\kappa a\) and assume \(H_b\ne0\). Use the prescribed actual limiting constant-anchor family, with its full low-theta preprocessing and no independently growing reserve. If

$$
q_{b,j}(e)\ge0
\qquad
j\in\mathbb Z,\quad \max(b,|j|)<e\le R_*b,
\tag{B1}
$$

then there exists \(Z\in\mathcal T_{12a+1}\) with \(\Delta_1(Z)\ge a+b\). In particular the resulting spectrum is discrete and locally finite, has positive integer primary multiplicities and the same unit vacuum, converges at all independent positive chiral temperatures, obeys full \(S,T\) modularity, and has no nonvacuum chiral primary. The charge threshold can be chosen uniformly when \(\kappa\) ranges over any fixed compact subinterval of \((0,\kappa_0)\).

The sign premise (B1) is not established here. Nonvanishing of \(H_b\) is part of the actual reference's definition; the theorem asserts neither its existence at a chosen ratio nor separation from its zeros. No corresponding restriction is imposed on the later correction cutoffs.

The [small-cutoff calibration](cutoff-response.md#small-cutoff-calibration), (T1)–(T34), gives absolute constants independent of \(1\le b<a/100\). Under (B1), its actual continuum is globally nonnegative and, with \(E_*=R_*b\) and \(D_*=2\pi\sqrt{0.59}\),

$$
\begin{aligned}
q_{b,j}(e)&\ge c_*a^{-3/2}e^{D_*\sqrt{ae}}
&&\bigl(e\ge\max(E_*,|j|)\bigr),\\
\log\!\left(2+\mu_j^{\rm ref}([\max(b,|j|),V])\right)
&\le A_*\sqrt{aV}+A_*V+C_*\log(2+a)
&&\bigl(V\ge b\bigr).
\end{aligned}
\tag{B2}
$$

The constant \(c_*>0\) here includes the factor one half in the calibrated baseline margin. Nonzero-spin edge values are numerator limits. The ordinary continuum measure is

$$
d\mu_j^{\rm ref}(e)=\frac{q_{b,j}(e)}{w_j(e)}\,de,
\qquad w_0(e)=e,\quad w_j(e)=\sqrt{e^2-j^2}\quad(j\ne0).
\tag{B3}
$$

The scalar-origin factor and all edge singularities have already been controlled in the calibration. Its mass formula (T33) holds also for \(V>a\); the additional \(\log V\) is absorbed by \(A_*V\). These estimates retain every denominator, the continued central coefficients, the full actual compatibility coefficient and its signed rank moment. They do not add a new reserve to the reference.

The surviving original atoms are retained as a fixed summand. Their weights are positive integers, their energies are at least \(b\), and both chiral weights are strictly positive. In particular the censored pair has energy \(a/100>b\), the lower theta atoms have been removed, and the scalar threshold atom is canceled. Choose \(\kappa_0<1/100\) and later decrease it as required. Increase \(a_0(\kappa)\) so that \(b\ge2\).

### Entire square-root coordinate and completion

Fix an absolute \(\eta>0\) so small that

$$
\gamma:=2\pi\eta\le D_*/8.
\tag{B4}
$$

Consider a real signed measure \(\nu\) in one spin \(J\), on \(2\le L<V\), with \(|J|\le L\). Write \(j_0=|J|\), \(x=\sqrt{E-j_0}\), and suppose

$$
\int (E-j_0)^{r/2}\,d\nu(E)=0
\qquad(0\le r\le k),\qquad k\ge1.
\tag{B5}
$$

Thus its ordinary mass and threshold row vanish. Its scalar half-energy moment \(m_g(\nu)\) is also zero exactly: at \(J=0\) it is the first \(x\) moment, and at other spins \(g\) vanishes.

For \(A\ge0\), \(z=p+iq\in\mathbb C\), and either square root \(w\) of \(z^2+A\),

$$
|\operatorname{Im}w|\le|\operatorname{Im}z|,
\qquad |w|^2\le |z|^2+A.
\tag{B6}
$$

Indeed \((\operatorname{Im}w)^2\) is one half of \(\sqrt{(p^2-q^2+A)^2+4p^2q^2}-(p^2-q^2+A)\). The difference between \((p^2+q^2+A)^2\) and the radicand is \(4Aq^2\ge0\), proving the first inequality; the second is the triangle inequality. Under \(E=z^2+j_0\), the two input factors \(E+J,E-J\) are \(z^2,z^2+2j_0\), in either order. The even cosine series is entire in each squared argument, so the entire numerator kernel continues in \(z\). Its scalar rank term is \(12g(e,j)z\) when \(J=0\).

First assume \(V\le\tau_0a\), where the absolute \(\tau_0\) is at most \(\min(\eta^2,1/10)\). On the \(x\)-interval of width \(d_x=\sqrt{V-j_0}-\sqrt{L-j_0}\), choose its Bernstein ellipse with

$$
\varrho=1+\frac{\eta\sqrt a}{d_x}\ge2,
\qquad
|\operatorname{Im}z|\le\frac{\eta\sqrt a}{2},
\qquad |z|^2+2j_0\le Ca.
\tag{B7}
$$

The semiminor axis is \(d_x(\varrho-\varrho^{-1})/4\), and the horizontal semiaxis and center give the second bound. At every physical output \((e,j)\), (B6) bounds the sum of the absolute imaginary cosine arguments at denominator \(s\) by \(\gamma\sqrt{ae}/s\); their squared moduli sum to at most \(Cae/s^2\). The intact product-minus-one estimate, together with \(|S(j,J;s)|/s\le1\), therefore gives

$$
|Q^{\rm higher}_{jJ}(e,z^2+j_0)|
\le C\sqrt{ae}\,e^{\gamma\sqrt{ae}},
\qquad
|(R\nu)_j(e)|
\le C\varepsilon\sqrt e\,e^{\gamma\sqrt{ae}},
\quad
\varepsilon=\|\nu\|_{\rm TV}\sqrt a\,\varrho^{-k}.
\tag{B8}
$$

For the first bound use \(\sum_{s\ge1}\min(1,ae/s^2)\le C\sqrt{ae}\). The continued central coefficient is independent of \(z\) and cancels by the zeroth moment. The scalar rank term cancels by the first moment. Chebyshev approximation then proves the second bound, using the Laurent coefficient and geometric-tail argument preceding (Q9); its factor \((\varrho-1)^{-1}\) is at most one. These estimates include every output spin and physical edge.

Choose \(B\) with \(2V+2\le B\le2V+4\), and use the ordinary continuous anchor \(\theta_B\) from (A7)–(A9). Put \(u\,d\mu=P_{B,\mathcal M}^{-1}[(R\nu)_L\,d\mu]\), \(t=\mathfrak a_B(u\,d\mu)\), and \(\sigma=\nu-u\,d\mu+t\theta_B\). The exact algebra of (A11)–(A13) again gives complete output \(\nu\) below \(B\), threshold row zero and no exterior atoms, after the reduced modular constant \(12m_g(\sigma)/\sqrt2\) is added. The ordinary smoothing and finite-measure inverse estimates give

$$
\begin{aligned}
\|\sigma-\nu\|_c+\left|12m_g(\sigma)/\sqrt2\right|
&\le C\varepsilon e^{CB+\gamma\sqrt{aB}},\\
|q_{\mathcal D_B(\nu),j}(e)|
&\le C\varepsilon e^{CB+\gamma\sqrt{aB}}
\sqrt e\,e^{\gamma\sqrt{ae}}
&& (e>B).
\end{aligned}
\tag{B9}
$$

All polynomial powers of \(B\) are absorbed in \(e^{CB}\). There is no half-moment approximation loss, since \(m_g(\nu)=0\). The complete exterior in (B9) includes the direct signed scalar density \(t\zeta_B(e,0)/I_B\) on \([2B,3B]\), in addition to \(R\sigma\). Bound \(R\nu\) by (B8), and \(R(\sigma-\nu)\) by \(C\sqrt e\log(2+3B)\) times its half-energy variation. The direct numerator obeys the same bound. It is neither discarded nor assumed positive.

If \(B>E_*\), divide (B9) by (B2). The function \(\sqrt e\,e^{-(D_*-\gamma)\sqrt{ae}}\) decreases for \(e\ge B\) at sufficiently large \(a\). Thus

$$
\sup_{e>B,\ |j|\le e}
\frac{|q_{\mathcal D_B(\nu),j}(e)|}{q_{b,j}(e)}
\le C\|\nu\|_{\rm TV}a^2\sqrt B\,
e^{CB-(D_*-2\gamma)\sqrt{aB}}\varrho^{-k}
\le C\|\nu\|_{\rm TV}a^2\sqrt B\,e^{CB}\varrho^{-k}.
\tag{B10}
$$

Equivalently, the low-output factor \(e^{\gamma\sqrt{aB}}\) in (B9) can be absorbed into \(e^{2\gamma\sqrt{ae}}\) for \(e>B\), and \(2\gamma<D_*/2\). Either form gives the needed estimate on the entire physical exterior. The constants in this subsection are fixed before \(\kappa\) is chosen.

### Prescribed integer count without doubling

The external input is [Kane, arXiv:1112.4900v3, Proposition 20 and its preceding variation definition, printed pages 15–16](https://arxiv.org/pdf/1112.4900v3), inspected 13 September 2026. The version stamp is 25 June 2012; the served title-page date is 15 June 2018. For a positive interval measure \(\mu\) of integer mass \(M\), this result supplies exactly \(M\) unit nodes matching polynomials through degree \(k\), provided

$$
\inf_{\substack{p\ge0,\ \deg p\le k\\ \operatorname{Var}(p)=1}}
\int p\,d\mu>\frac12.
\tag{B11}
$$

To see the prescribed-count normalization, apply Kane to the probability measure \(\mu/M\) and the path traversing the interval once. Its variation ratio is \(M\sup_{p\ge0}\operatorname{Var}(p)/\int p\,d\mu\). The condition that \(N=M\) exceed half this ratio is precisely (B11). Repeated nodes and endpoints are allowed. Nonconstant polynomials have positive integral in the application below, since the measure has positive density on a subinterval. No doubling estimate enters this criterion.

Set \(U=8E_*\). For each integer spin \(|j|\le E_*\), let \(L_j=\max(b,|j|)\) and consider any endpoint \(V\in[U,U+1]\). The pushforward of its ordinary continuum on \([L_j,V]\) under \(x=\sqrt{e-|j|}\) is

$$
\frac{d\mu_j^{\rm ref}}{dx}
=\frac{2q_{b,j}(|j|+x^2)}{\sqrt{x^2+2|j|}}.
\tag{B12}
$$

For \(j=0\), the interval starts at \(\sqrt b>0\); for nonzero \(j\), the formula extends at \(x=0\) by the numerator limit and adds no atom. Write \(I_x=[x_-,x_+]\), and let \(J_x\) be its upper half. Since \(V\ge8E_*\), \(x_+\ge\sqrt{7V/8}\) and \(x_-\le\sqrt{V/8}\). Therefore \(J_x\) has length at least \(\sqrt V/4\). Every point of it has energy at least \(V/4\ge2E_*\), and the denominator in (B12) is at most \(\sqrt{2V}\). Its density is at least \(c a^{-3/2}V^{-1/2}e^{(D_*/2)\sqrt{aV}}\).

Let \(p\ge0\) have degree at most \(k\ge1\) on \(I_x\), and put \(S=\sup_{J_x}p\). The Chebyshev coefficients of its restriction to \(J_x\) have size at most \(2S\). The affine coordinate of \(I_x\) relative to \(J_x\) lies in \([-3,1]\), where \(|T_r|\le6^r\). Thus \(\sup_{I_x}p\le C6^kS\), and the at most \(k\) monotonicity intervals imply \(\operatorname{Var}_{I_x}(p)\le Ck6^kS\). On \(J_x\), the derivative estimate from \(\sup|T_r'|\le r^2\) is \(Ck^3S/|J_x|\). Hence \(p\ge S/2\) on an interval of length at least \(c|J_x|/k^3\). Combining these estimates with (B12) proves

$$
\int_{I_x}p\,d\mu_j^{\rm ref}
\ge c a^{-3/2}k^{-4}
e^{(D_*/2)\sqrt{aV}-k\log6}
\operatorname{Var}_{I_x}(p).
\tag{B13}
$$

Choose

$$
k=\left\lfloor c_0\sqrt{aU}\right\rfloor,
\qquad c_0=\frac{D_*}{4\log6}.
\tag{B14}
$$

The remaining exponent in (B13) is at least \((D_*/4)\sqrt{aU}\). At every fixed \(\kappa>0\), this dominates the polynomial factors as \(a\to\infty\), uniformly over all \(|j|\le E_*\) and \(V\in[U,U+1]\). Thus (B11) holds. The ordinary continuum mass on \([U,U+1]\) exceeds one by (B2), uniformly in these spins. Continuity of its mass function permits an endpoint \(V_j\in[U,U+1]\) for which the whole cell mass \(M_j\) is an integer. Kane then gives exactly \(M_j\) unit nodes in that \(x\)-cell. Their energies are at least \(L_j\ge b\). The original atomic measure remains separate.

### Initial error and order of constants

Take the common completion cutoff \(B=2U+4\). Every endpoint \(V_j\in[U,U+1]\) satisfies \(2V_j+2\le B\le2V_j+4\). The moment difference \(\nu_j\) between the unit-node rule and this continuum cell has \(\|\nu_j\|_{\rm TV}=2M_j\) and satisfies (B5). Its ellipse from (B7) has the common lower bound

$$
\varrho_j\ge\eta\sqrt{\frac a{U+1}}.
\tag{B15}
$$

Choose \(\kappa\) small enough that \(U/a=8R_*\kappa\) is below a fixed strict subinterval of \((0,\tau_0)\) and the right side of (B15) exceeds two for large \(a\). The mass estimate (B2), the full completion estimate (B9) and the relative bound (B10) show that the logarithm of each error prefactor is at most

$$
A'\sqrt{a(U+1)}+A'B+C'\log(2+a)
-k\log\!\left(\eta\sqrt{\frac a{U+1}}\right).
\tag{B16}
$$

The low-output factor in (B9) is absorbed by the first term since \(B=2U+4\). There are \(N_*=2\lfloor E_*\rfloor+1\) initial spins. Requiring a relative exterior error at most \(1/(16N_*)\) per spin costs only an additional \(O(\log a)\), which is included in (B16).

All constants above are absolute and are now fixed. Put \(\tau=8R_*\kappa\). At fixed \(\tau>0\), as \(a\to\infty\),

$$
\frac{k\log(\eta\sqrt{a/(U+1)})}{\sqrt{aU}}
\longrightarrow c_0\log\frac{\eta}{\sqrt\tau},
\qquad
\frac{B}{\sqrt{aU}}\longrightarrow2\sqrt\tau.
\tag{B17}
$$

The first limit becomes arbitrarily large when the fixed parameter \(\tau\) is chosen sufficiently small, while the second tends to zero. Decrease \(\kappa_0\) so that the difference in (B16), divided by \(\sqrt{aU}\), has a strictly negative limiting upper bound throughout \(0<\kappa<\kappa_0\). Then every fixed such \(\kappa\) admits a sufficiently large \(a_0(\kappa)\) for all initial budgets. The same bound also makes the backward seed and rank-constant costs small if desired. This uses the sharp \(\sqrt{aU}\) mass bound, not a coarse \(e^{Ca}\) estimate.

Process these finitely many initial spins at this same \(B\). Each complete correction equals \(\nu_j\) below \(B\) and is exactly zero on all other spins there. Thus an initial row is still its original actual continuum when it is processed, and previously processed initial rows stay integer. Their combined exterior change is at most \(1/16\) of the reference. The signed remote scalar densities are included in this comparison and introduce no exterior atoms.

### Tail quadrature and complete convergence

After the finite phase, fix the permanent calibration

$$
\widehat E_*=U+2,\qquad B_{\rm next}=2+\max(\widehat E_*,L).
\tag{B18}
$$

All remaining fronts are at least \(E_*\): the processed spins start again at \(V_j\), and each unprocessed spin has \(|j|>E_*\). A later cell may begin between \(E_*\) and \(U\); (B18) nevertheless lies strictly above every initial long-cell endpoint. Continue by choosing a minimal front \(L\), with deterministic tie breaking, and a cell of energy width between \(1/2\) and one.

Maintain the current continuum between \(3/4\) and \(5/4\) of the original reference on the unprocessed set. This will follow from the smaller budgets below. For a cell \([L,V]\), the lower bound (B2), its square-root pushforward and its width \(d_x\) give

$$
\frac{d\mu_j^{\rm current}}{dx}
\ge c a^{-3/2}(L+1)^{-1/2}e^{D_*\sqrt{aL}},
\qquad
d_x\ge\frac1{4\sqrt{L+1}}.
\tag{B19}
$$

The derivative argument used for (B13), now on the whole \(x\)-cell without extrapolation, gives \(\int p\,dx\ge c d_x\operatorname{Var}(p)/k_{\rm tail}^4\) for nonnegative degree-\(k_{\rm tail}\) polynomials. Hence the Kane margin is at least \(c a^{-3/2}(L+1)^{-1}e^{D_*\sqrt{aL}}k_{\rm tail}^{-4}\).

The arbitrary-energy kernel estimate required for this phase is separate from the restriction \(V\le\tau_0a\). Use an \(x\)-ellipse of parameter two. A unit energy cell has \(d_x\le1\); its imaginary height is at most \(3/8\), and \(|z|^2+2|j|\le C(L+1)\le CB_{\rm next}\). By (B6), the summed imaginary cosine arguments are at most \(C\sqrt e/s\), while their squared moduli sum to at most \(CeB_{\rm next}/s^2\). Thus the intact higher kernel is bounded by \(C\sqrt{eB_{\rm next}}e^{C\sqrt e}\). The central coefficient, rank term and scalar half moment again cancel exactly. Chebyshev approximation and the same finite-measure anchor give

$$
\begin{aligned}
|(R\nu)_j(e)|&\le C\epsilon\sqrt e\,e^{C\sqrt e},
&\epsilon&=\|\nu\|_{\rm TV}\sqrt{B_{\rm next}}\,2^{-k_{\rm tail}},\\
|q_{\mathcal D_{B_{\rm next}}(\nu),j}(e)|
&\le C\epsilon e^{CB_{\rm next}}\sqrt e\,e^{C\sqrt e}
&& (e>B_{\rm next}).
\end{aligned}
\tag{B20}
$$

Low-output factors \(e^{C\sqrt{B_{\rm next}}}\) and all polynomial factors are absorbed in \(e^{CB_{\rm next}}\). The complete output below the cutoff is exactly \(\nu\); the exterior estimate includes the direct remote scalar continuum and there are no threshold or exterior atoms. Its backward seed and constant costs obey the same prefactor without the exterior factors. This proves the needed completion for all later energies.

The mass estimate (B2) and the maintained density comparison imply \(\log(2M)\le C(a+L)\). Also \(B_{\rm next}\le C(a+L)\). At sufficiently large \(a\), division by (B2) absorbs \(\sqrt e\,e^{C\sqrt e-D_*\sqrt{ae}}\) uniformly on the full exterior. Therefore one fixed absolute \(K_{\rm tail}\) permits

$$
k_{\rm tail}=\left\lceil K_{\rm tail}(a+L)\right\rceil,
\qquad
|q_{\mathcal D_{B_{\rm next}}(\nu),j}(e)|
\le\delta(L)q_{b,j}(e),
\qquad
\delta(L)=\delta_*(2+L)^{-4},
\tag{B21}
$$

with the backward seed and constant costs at most the same budget. The logarithms of all these budgets are absorbed by \(C(a+L)\).

This degree remains feasible for quadrature. The lower bound following (B19) is at least

$$
c_\kappa
\frac{e^{D_*\sqrt{aL}}}
{a^{3/2}(L+1)(a+L)^4}
\longrightarrow\infty
\quad\hbox{uniformly for }L\ge E_*=R_*\kappa a
\quad(a\to\infty).
\tag{B22}
$$

For example \(a+L\le C_\kappa L\), and the logarithmic derivative of \(L^{-5}e^{D_*\sqrt{aL}}\) is positive on this range for all sufficiently large \(a\). Its value at \(R_*\kappa a\) grows exponentially in \(a\). Thus (B11) holds uniformly for every later cell. The same lower density makes every half-cell mass exceed four. Its continuous mass function then supplies an endpoint \(V\in[L+1/2,L+1]\) with integer continuum mass, and Kane supplies exactly that many unit nodes. This verifies the inputs used to choose \(\nu\) in (B20)–(B21), without a doubling assumption.

For each unit interval of fronts \([r,r+1]\), only \(O(r+1)\) cells occur, since there are \(O(r+1)\) available spins and each front advances at least \(1/2\). Choose \(\delta_*\) so the later budgets sum to at most \(1/16\). Together with the initial \(1/16\), the current continuum remains between \(7/8\) and \(9/8\) of the reference, which verifies the stronger comparison used above. Every original atom stays as a fixed summand. Repeated quadrature nodes and collisions with original atoms add positive integer weights. A later cell can add further integer weight at a shared endpoint, including an endpoint \(V_j\) of an initial long cell; it never removes an old atom or changes its weight to a noninteger.

Every compact energy interval meets finitely many initial cells, later cells and spins. The minimal front tends to infinity, and the enlarged calibration in (B18) puts each correction above all previously processed initial cells. Once all relevant fronts have passed strictly beyond a compact threshold, future complete outputs vanish there. The limiting spectrum is therefore locally finite and integer atomic.

For completeness, the convergence is ordinary and global. The finite initial block consists of finitely many ordinary modular corrections. For every \(t>0\), later direct cell variations obey (Q27) and sum because their interiors are disjoint, while complete exterior variations sum by their relative budgets against the reference thermal measure. Consequently

$$
\sum_{\rm later\ cells}
\|\mathcal D_{B_{\rm next}}(\nu)\|_t<\infty
\qquad(t>0).
\tag{B23}
$$

On every compact domain of independent positive chiral temperatures, the physical cone \(E\ge|J|\) supplies an exponential majorant in \(E\). Thus the completed modular partition functions converge normally and preserve full \(S,T\) crossing. No ungrouped infinite seed transform is used. The signed remote continuum is always in the unprocessed region and is eventually replaced by unit nodes. Every new atom has \(E\ge b\) and \(h,\bar h\ge a/2>0\); the original atoms retain their strictly positive chiral weights and energy at least \(b\). The vacuum and scalar threshold remain unchanged. This proves the theorem.

All estimates used to choose \(a_0(\kappa)\) are uniform for \(\kappa\) in a fixed compact subinterval of \((0,\kappa_0)\): the lower ratio bounds control \(b\), \(E_*\) and (B22), while the upper ratio bound leaves a strict margin in (B17). This proves the stated compact-interval uniformity. It allows a charge-dependent admitted ratio in such an interval if (B1) holds, without asserting that either admissibility or the sign premise occurs.

The theorem leaves only the actual sign premise, together with the admitted definition \(H_b\ne0\), as its unverified application condition. The older doubling-based local-mass inequalities need not be established for this construction. A sequence satisfying (B1) at one fixed positive \(\kappa<\kappa_0\), or in a compact positive ratio interval, would give complete-class gaps with limiting ratio strictly larger than \(1/12\). No such positive sequence is produced here.

## Relation to the existing route

The [growing-jet theorem](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/growing-jet-route.md) proves finite-dimensional right-inverse estimates in a specified derivative range. Its witnesses have finite primary support and do not obey full thermal modularity. Equation (27) identifies why a fixed Banach inverse bound cannot be inferred by simply completing that finite-dimensional target. The cumulative theorem and (19) impose additional exact conditions on an eventual global correction; they are not additional finite jet constraints.

The [shared-schedule criterion](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/global-primal-reassessment.md) remains a separate route to exact integer compactness with strict chiral support. The chart (21) preserves strict support around a fixed spectrum, but supplies neither such a spectrum nor the shared schedule needed to construct it by compactness. Under its explicit reserve hypotheses, the [moment-matched theorem](#moment-matched-integer-construction) instead proves compact spectral stabilization and absolute thermal convergence directly. Its new uncensored atoms have both chiral weights at least \(a/2\); fixed original atoms retain their strict support. The construction is not a bounded smooth transport or an application of the failed surjective Newton chart.

For the prescribed actual family at sufficiently small fixed admitted cutoff ratio, (B1)–(B23) verify a square-root-moment construction directly from the finite sign window. This closes the integer-conversion step in that conditional setting. The initial actual sign premise is still unproved, and the earlier general-reference conditions remain useful outside this setting.

The checked external motivation is [Keller–Maloney, arXiv:1407.6008v1, 22 July 2014, §5 near Equation (104)](https://arxiv.org/html/1407.6008v1), accessed 12 September 2026. That passage asserts a discrete modular completion involving order-one changes of weights. It gives no right-inverse estimate or rounding asymptotic that verifies the mechanisms tested here. This observation concerns the displayed argument, not the impossibility of every completion.

## Verification

The lead derived the cumulative-order theorem. The investigator independently checked exact vacuum cancellation, the constant \(\kappa=4\pi^2(g-a)\), exponential integrability of the cumulative difference, the order of the mass and finite-difference steps, moment finiteness, compact support from moment growth, right continuity, and the limitation to total dimension distributions. The threshold block was derived explicitly and sent to the lead as a conditional sharpness test.

A separate checker independently accepted the bounded-shift thermal obstruction, including the exact coefficient \(2\pi B\) and the absence of extra vacuum error, and the compactness tail estimate. The checker emphasized the necessary qualification about the norm of the residual space; it is included in (27). The explicit complex polydisc and infinite-rank proof are recorded here to make the analytic Banach conclusion independently checkable.

The lead then read the full draft and accepted its proofs. A fresh full-note reviewer independently accepted the cumulative theorem, threshold block, bounded repair estimates, explicit complex-domain bounds, passage from local to global modularity, infinite rank, compactness conclusion and rounding prerequisites. That review requested a clarification distinguishing bounded chart coordinates from bounded physical shifts in (28); the column rescaling justification is now stated there. A delegated source audit also checked the exact Keller–Maloney version, date and attribution. No numerical truncation or finite jet computation is used in these results.

No globally positive modular reference with conjecture-violating gap was produced. For the prescribed actual family at sufficiently small fixed admitted ratio, the final theorem supplies the quantization and exact correction conditional on its finite sign window. Establishing that window, or finding an independent primal construction, remains necessary for a counterexample.

The moment-matched kernel estimate and ordinary completion were independently checked before integration. Review verified the complex ellipse estimate at input edges, cancellation of the central coefficient by zero mass, the finite-measure inverse, the sign of the threshold correction, the modular constant normalization, and the all-output numerator bound. A separate full construction check accepted the stable doubling and local-mass conditions, prescribed integer node count, calibrated cutoffs, summable positive reserve, local finiteness and absolute thermal convergence of completed outputs. The lead separately checked the complete proof and corrected shared-endpoint wording: a neighboring cell may add further integer weight at its left endpoint, and compact stabilization holds once all fronts pass strictly beyond the compact threshold. The Gilboa–Peled theorem and both recorded dates were checked directly on 13 September 2026.

A fresh independent reviewer then read the complete durable construction and its opening, relation and handoff changes, accepting the proof and actual-family qualification. Scoped checks confirmed that every earlier proof was unchanged, all 29 new equation tags were unique and their references resolved, all local file targets existed, and display and inline delimiters were balanced. No numerical computation was needed.

The earlier conditional theorem isolates concrete starting data: positivity of the actual finite window, initial half-cell masses and absolute masses at quadrature resolutions relative to a doubling threshold. The continuous-anchor theorem (A1)–(A18) lowers its sufficient degree to \(O(a)\). The small-cutoff theorem (B1)–(B23) closes the actual construction by a different initial quadrature procedure and verifies all later prescribed counts without doubling. At sufficiently small fixed admitted ratio, the remaining application condition is the actual finite-window sign. The limiting reference already has the required integer atomic part; a finite remote-anchor variant need not. No claim that an arbitrary nonnegative continuous modular reference automatically yields an integer spectrum is made.

The actual-reference calibration was independently derived and reviewed before integration. The lead and a separate reviewer accepted the complete durable (Q30)–(Q35) and all changed application-limit paragraphs, including the exact reduced vacuum factor, both thermal transformations, surviving atom support, half-baseline reserve, charge-independent degree constant and distinction between finite doubling and effective compact-region control. Scoped checks passed eleven fixed input hashes, one Markdown file, sixteen relative links, eight Python syntax checks and fourteen JSON parses. All seven added heading links, 78 unique equation tags, 45 local Q references, 101 display pairs, inline delimiters, heading nesting and whitespace passed. Every equation (Q1)–(Q29) and every proof preceding the application-limit discussion was preserved exactly. No new external source, numerical artifact or initial-mass conclusion is used in this calibration.

The continuous-anchor completion was independently reconstructed before integration. The lead and separate reviewers checked the entire scalar input continuation, the ordinary finite-measure mass domain, fixed-disk propagation, remote normalization, threshold-one auxiliary anchor, threshold-zero final combination, modular constant factor and direct remote density in the all-output bound. That conditional construction retains local spectral stabilization and absolute thermal convergence, with no scalar-denominator assumption at the correction cutoff. It did not itself establish the initial actual positivity or mass hypotheses. No numerical artifact or new external source was used in that step.

A fresh reviewer accepted the complete durable (A1)–(A18) and all changed scope paragraphs after comparison with the independently checked proof. Scoped checks passed 96 unique equation tags, all 18 new A tags and their references, 19 new display pairs and 120 display pairs overall, all five new-section links, 106 balanced inline pairs in the new section and 593 pairs in the full file, heading nesting and whitespace. Every equation (Q1)–(Q35), every earlier proof preceding the application-limit discussion, and the relation section were preserved exactly.

The small-cutoff integer-completion theorem was independently reconstructed from the complete source calibration, square-root kernel estimate and initial-to-tail schedule before integration. Separate reviewers checked the entire cosine continuation, every denominator, exact central and scalar-rank moment cancellation, finite-measure anchor, low-output exponential, direct remote continuum, initial upper-half geometry, prescribed integer count, order of constants, arbitrary-energy unit-cell bound, summable positive reserve and complete-output thermal convergence. The investigator, research lead and independent reviewers inspected Kane's version-specific definitions and Proposition 20 directly, including both recorded dates.

A fresh reviewer then accepted the complete durable (B1)–(B23), the integrated calibration (T1)–(T34) and all changed opening, application and handoff paragraphs. The review confirmed the mass bound at every endpoint \(V\ge b\), the admitted initial cutoff, fixed-ratio and compact-ratio-interval quantifiers, and the absence of any additional doubling or initial-mass assumption. Actual finite-window positivity remains unproved. No numerical experiment or truncation is used.

Scoped checks passed 119 unique equation tags, all 23 new B tags and their references, 23 new display pairs and 143 overall, 239 balanced inline pairs in the new section and 833 overall, all 31 relative file targets, both newly introduced heading targets, heading nesting and whitespace. All 96 preceding tagged equation blocks and every proof preceding the application-limit discussion were preserved exactly.
