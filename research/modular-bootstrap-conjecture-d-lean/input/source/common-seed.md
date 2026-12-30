# Spinning seed route

Date: 12 September 2026. This note tests regularized Poincaré completion by seeds with a small chiral weight but a large total dimension. Such seeds can subtract scalar density near the black hole threshold. Nevertheless, in the standard Keller–Maloney regularization, **no finite signed collection of seeds above that total threshold can cancel the vacuum scalar continuum on any open interval**. The statement holds for every \(c>1\), at arbitrary integer seed spins.

Consequently, a positive partition function obtained by a finite correction of this kind has scalar support arbitrarily close to \((c-1)/12\), and retains a nonzero continuous component. No counterexample to Conjecture C, including a complete positive continuous family with a fixed positive gap margin, is constructed. An infinite resummation that changes the analytic character of the scalar density remains outside the obstruction.

## Seed and regularization

Use

\[
\xi=\frac{c-1}{24},\qquad
a=2\xi,\qquad
E=H+\bar H-a,\qquad
J=H-\bar H\in\mathbb Z
\]

for a seed, and \(e=h+\bar h-a\), \(j=h-\bar h\) for a state in the completed spectrum. The seed is called censored if \(H<\xi\) or \(\bar H<\xi\). This is a condition on a chiral weight, not on \(H+\bar H\).

For example,

\[
0<H<\xi,\qquad
\bar H>a+\varepsilon c-H
\]

can be censored while having total dimension above \(a+\varepsilon c\). More precisely, the above-threshold censored regime is

\[
E>0,\qquad |J|>E,
\]

with strict physical weights equivalent to \(|J|<E+a\). Thus a total gap above \(a\) does not imply an empty censored sector.

The reduced primary partition function is \(F(\tau)=\sqrt y\,|\eta(\tau)|^2Z(\tau)\). For the seed \(y^{1/2}e^{-2\pi yE}e^{2\pi ixJ}\), use the analytic continuation to \(s=1/2\) of

\[
\mathcal P_{E,J}(\tau;s)
=
\sum_{\gamma\in\Gamma_\infty\backslash PSL(2,\mathbb Z)}
(\operatorname{Im}\gamma\tau)^s
e^{-2\pi E\operatorname{Im}\gamma\tau}
e^{2\pi iJ\operatorname{Re}\gamma\tau}.
\tag{1}
\]

The initial series converges for \(\operatorname{Re}s>1\). The regularization and scalar Fourier coefficients used here are those of [Keller–Maloney, arXiv:1407.6008v1, 22 July 2014, equations (38)–(39), (51), (72), and (76)](https://arxiv.org/pdf/1407.6008v1). In particular, this note is about that specified completion. Adding an independent modular function after the continuation changes the construction.

Separate the identity seed from the induced spectrum:

\[
\mathcal P_{E,J}(\tau;1/2)
=
\sqrt y\,e^{-2\pi yE}e^{2\pi ixJ}
+
\sqrt y\sum_{j\in\mathbb Z}e^{2\pi ijx}
\int_{|j|}^{\infty}
e^{-2\pi ye}\,d\mu_{E,J}(e,j).
\tag{2}
\]

The lower limit in (2) describes the support of the induced spectrum. The identity seed itself can lie outside this region. The scalar measure, including its threshold distribution, will suffice for the obstruction, so no positivity claim about an unevaluated nonzero-spin regularization is needed.

## Exact scalar formula

Let \(\sigma_p(n)=\sum_{d\mid n}d^p\), let \(T_m\) denote the Chebyshev polynomial of the first kind, and put

\[
c_m=\frac{2^{3m+1}\pi^{2m}}{(2m)!}.
\]

For \(J\neq0\), the induced scalar measure is

\[
d\mu_{E,J}(e,0)
=
2\sigma_0(|J|)\delta_0(de)
+r_{E,J}(e)\mathbf1_{e>0}\,de,
\]

where

\[
r_{E,J}(e)=
\sum_{m=1}^{\infty}
\frac{c_m}{\zeta(2m+1)}
\frac{\sigma_{2m}(|J|)}{|J|^m}
T_m\!\left(-\frac{E}{|J|}\right)e^{m-1}.
\tag{3}
\]

For \(J=0\), the corresponding formula is

\[
d\mu_{E,0}(e,0)
=-\delta_0(de)+r_{E,0}(e)\mathbf1_{e>0}\,de,
\]

\[
r_{E,0}(e)=
\sum_{m=1}^{\infty}
\frac{c_m}{\zeta(2m+1)}
2^{m-1}\zeta(2m)(-E)^m e^{m-1}.
\tag{4}
\]

The identity seed in (2) is not included in these formulas for the induced measure.

In particular, a positive-energy spinning seed has the exact threshold value

\[
\boxed{
r_{E,J}(0)=
-\frac{8\pi^2 E}{\zeta(3)}
\frac{\sigma_2(|J|)}{J^2}<0
\quad(E>0,\ J\neq0).
}
\tag{5}
\]

It can therefore subtract vacuum scalar density immediately above threshold. Nonnegative coefficients of the seed list do not imply nonnegative induced continuum coefficients.

There is a useful equivalent expression in the censored above-threshold regime \(0<E<K=|J|\). Let

\[
c_s(J)=\sum_{\substack{d\bmod s\\(d,s)=1}}
e^{2\pi iJd/s}
\]

be the Ramanujan sum. Then

\[
r_{E,J}(e)
=
\frac2e\sum_{s=1}^{\infty}\frac{c_s(J)}s
\left[
\cosh\!\left(\frac{2\pi}{s}\sqrt{(K-E)e}\right)
\cos\!\left(\frac{2\pi}{s}\sqrt{(K+E)e}\right)
-1
\right].
\tag{6}
\]

The factor multiplying the growing hyperbolic function is oscillatory. Equation (6) follows either by expanding (3), or from the scalar expression in [Li, arXiv:2604.14492v2, 22 August 2026, equation (6)](https://arxiv.org/html/2604.14492v2#S2), with \(e=2t\) and the density Jacobian \(r(e)=\tilde\rho(e/2)/2\). The Ramanujan Dirichlet identity needed for the expansion is \(\sum_s c_s(J)s^{-2m-1}=\sigma_{-2m}(|J|)/\zeta(2m+1)\).

All apparent square roots in (6) occur inside even entire functions, so there is no branch ambiguity in the product.

## Analyticity

**Lemma 1.** For every fixed real \(E\) and integer \(J\), the continuous function \(r_{E,J}\) extends to an entire function of the complex variable \(e\).

**Proof.** If \(J\neq0\), write \(K=|J|\) and

\[
\lambda_{d,\pm}
=\frac{d^2}{K^2}
\left(-E\pm\sqrt{E^2-K^2}\right),
\qquad d\mid K.
\tag{7}
\]

The two choices of square root only exchange the signs. The elementary Chebyshev identity gives

\[
\frac{\sigma_{2m}(K)}{K^m}
T_m(-E/K)
=
\frac12\sum_{d\mid K}
\left(\lambda_{d,+}^m+\lambda_{d,-}^m\right).
\tag{8}
\]

There are finitely many bases \(\lambda_{d,\pm}\). Since \(c_m\) has a factorial denominator and \(\zeta(2m+1)>1\), (3) converges normally on every compact \(e\) set. The same factorial estimate proves the assertion for (4), using the boundedness of \(\zeta(2m)\) for \(m\geq1\). \(\square\)

The sum over modular denominators in (6) is also locally normal. On a compact complex \(e\) set the bracket is \(O(|e|/s^2)\), uniformly in \(s\). Since \(|c_s(J)|\leq\phi(s)\leq s\), dividing by \(e\) leaves a summable \(O(s^{-2})\) bound. This verifies directly that the apparent singularity at \(e=0\) is removable.

For physical above-threshold censored seeds one can also bound growth along the positive real axis. Set

\[
A=2\pi\sqrt{K-E},
\qquad B=2\pi\sqrt{K+E}.
\]

The function \(u\mapsto\cosh(Au)\cos(Bu)\) has value one and first derivative zero at \(u=0\), and its second derivative is bounded in absolute value by \((A+B)^2e^{Au}\) for \(u\geq0\). Substitution into (6) yields

\[
|r_{E,J}(e)|\leq C_{E,J}e^{2\pi\sqrt{(K-E)e}},
\qquad e\geq0.
\tag{9}
\]

Because \(K-E=a-2\min(H,\bar H)<a\), this grows more slowly than the leading vacuum scalar continuum, whose exponent is \(4\pi\sqrt{ae}\). Thus physical mixed seeds cannot cancel that leading term in any finite sum. The next proof gives a stronger statement without needing a physical-weight bound or restricting the spin regime.

## Finite correction obstruction

The MWK vacuum combination is

\[
F_{\mathrm{vac}}
=
\mathcal P_{-a,0}
-\mathcal P_{1-a,1}
-\mathcal P_{1-a,-1}
+\mathcal P_{2-a,0}.
\tag{10}
\]

Its identity terms give the exact Virasoro vacuum factor. Its induced scalar measure has threshold coefficient \(-6\), and its continuous part is

\[
r_{\mathrm{vac}}
=r_{-a,0}-2r_{1-a,1}+r_{2-a,0}.
\tag{11}
\]

**Proposition 2.** Let \(a>0\). For a finite collection of real weights \(w_\ell\), real shifted seed energies \(E_\ell\geq0\), and integer spins \(J_\ell\), the entire function

\[
r(e)=r_{\mathrm{vac}}(e)
+\sum_{\ell=1}^N w_\ell r_{E_\ell,J_\ell}(e)
\tag{12}
\]

cannot vanish on any nonempty open interval of the real axis.

The weights in this proposition may be signed. The number of seeds, their weights, and their spins may all depend on \(c\); the collection only needs to be finite at each fixed \(c\).

**Proof.** For an entire scalar density \(r\) of the displayed kind, normalize its Taylor coefficients by

\[
b_m(r)=
\frac{\zeta(2m+1)}{c_m}[e^{m-1}]r(e),
\qquad
G_r(z)=\sum_{m=1}^{\infty}b_m(r)z^m.
\tag{13}
\]

For a fixed seed the latter series has a positive radius of convergence. Equation (8) gives, for \(J\neq0\),

\[
G_{E,J}(z)
=
\frac12\sum_{d\mid |J|}\sum_{\pm}
\frac{\lambda_{d,\pm}z}{1-\lambda_{d,\pm}z}.
\tag{14}
\]

If \(E\geq0\), every base in (7) has nonpositive real part. For \(E<|J|\), the two bases have real part \(-d^2E/J^2\); for \(E\geq|J|\), both are nonpositive real numbers. Therefore (14) is holomorphic on a neighborhood of the entire positive real axis.

For a scalar seed, (4) similarly gives

\[
G_{E,0}(z)
=
\frac12\sum_{n=1}^{\infty}
\frac{-2Ez}{n^2+2Ez}.
\tag{15}
\]

For \(E\geq0\), this converges normally near the positive real axis and has no pole there.

For the vacuum, equations (3), (4), and (11) give

\[
b_m(r_{\mathrm{vac}})
=2^{m-1}\zeta(2m)
\left[a^m+(a-2)^m\right]
-2T_m(a-1).
\]

Using the elementary generating function for \(T_m\), its continuation is

\[
\begin{aligned}
G_{\mathrm{vac}}(z)
={}&
\frac12\sum_{n=1}^{\infty}
\left[
\frac{2az}{n^2-2az}
+
\frac{(2a-4)z}{n^2-(2a-4)z}
\right]\\
&-2\left[
\frac{1-(a-1)z}{1-2(a-1)z+z^2}-1
\right].
\end{aligned}
\tag{16}
\]

At the positive point \(z_0=1/(2a)\), the first summand with \(n=1\) has a simple pole of residue \(-1/(4a)\). No other term has a pole there. The terms with \(n\geq2\) have nonzero denominators; the second fraction in the sum would require \(n^2=1-2/a<1\); and the Chebyshev denominator has value

\[
1-2(a-1)z_0+z_0^2
=\frac1a+\frac1{4a^2}>0.
\]

The normally convergent tails of the sum are holomorphic near \(z_0\). In fact, (16) has no earlier singularity along \(0<z<z_0\), so its germ at zero can be continued along this segment to the pole.

If (12) vanished on an open interval, Lemma 1 and the identity theorem would make it identically zero. Its Taylor coefficients would all vanish, giving

\[
G_{\mathrm{vac}}(z)+
\sum_{\ell=1}^N w_\ell G_{E_\ell,J_\ell}(z)=0
\]

near zero and hence along the continuation to \(z_0\). Every correction is holomorphic there, while (16) has a nonzero pole. This contradiction proves the proposition. \(\square\)

**Corollary 2.1.** Suppose the standard finite completion

\[
F=F_{\mathrm{vac}}+
\sum_{\ell=1}^N w_\ell\mathcal P_{E_\ell,J_\ell},
\qquad E_\ell\geq0,
\tag{17}
\]

has a nonnegative full primary spectral measure. Its nonvacuum gap cannot exceed \(a=(c-1)/12\), and its scalar measure is not purely atomic.

**Proof.** The induced continuous scalar density is the real analytic function (12). It is nonnegative on \(e>0\), since an atomic measure cannot repair a negative continuous density on an open interval. By Proposition 2, it cannot be zero on any interval \(0<e<\delta\). Hence its positive scalar support meets every such interval. Those scalars have dimension \(a+e\), proving the gap statement. A nonzero continuous density also excludes a purely atomic scalar measure. \(\square\)

Any additional scalar seed atoms can only add another obstruction to a proposed high gap. The result already follows from the induced continuum alone, irrespective of the threshold delta coefficient.

## Threshold constraint

For a finite collection of spinning seeds with positive weights and \(E_\ell>0\), the total scalar atom at \(e=0\) has coefficient

\[
D_0=-6+2\sum_\ell w_\ell\sigma_0(|J_\ell|).
\tag{18}
\]

A gap strictly above \(a\) requires \(D_0=0\), not merely \(D_0\geq0\). Thus the weights would need to satisfy

\[
\sum_\ell w_\ell\sigma_0(|J_\ell|)=3.
\tag{19}
\]

For positive integer weights this permits at most three seed copies, counted with multiplicity. If the seed list consists entirely of spin-parity pairs with equal integer multiplicities, the left side is even and cannot equal three. Such a positive completion necessarily either fails positivity at threshold or retains a scalar atom at dimension \(a\).

Even when (19) can be arranged without parity symmetry, Proposition 2 prevents opening an interval above that atom's removed location. Equation (5) allows cancellation of finitely many Taylor coefficients near threshold, but the moment pole in (16) prevents cancellation of the full analytic function.

## Existing spinning completion and its scope

The seed mechanism is concrete. [Di Ubaldo–Perlmutter, arXiv:2308.01787v1, 3 August 2023, equations (5)–(6), (13), (32), and Appendix B](https://arxiv.org/html/2308.01787v1) use a parity pair with weights \((H,\bar H)=(5\xi/4,3\xi/4)\), each of degeneracy two, with \(\xi\in2\mathbb Z_{>0}\). Its total seed dimension is \(a\), and its completed scalar threshold atom has coefficient \(-6+8\sigma_0(\xi/2)>0\). Their claimed positive construction therefore has threshold gap \(a\), not a fixed positive margin.

[Li, arXiv:2604.14492v2, 22 August 2026, §2.3–2.4](https://arxiv.org/html/2604.14492v2#S2.SS3) moves the pair to \((17\xi/12,3\xi/4)\), with total dimension \(13\xi/6>a\), while retaining the scalar threshold. Its seed spin \(2\xi/3\) is integral on an unbounded arithmetic sequence. The revised paper distinguishes semiclassical positivity from complete finite-\(\xi\) control: its numerical test evaluates a convergent remainder but leaves the analytically continued constant unevaluated. This note does not upgrade that evidence to a proof of positivity for every spin and energy.

The finite-correction obstruction applies whether or not those positivity claims are strengthened. Raising the added seed's total dimension leaves the induced scalar continuum at the original threshold. It cannot produce a positive continuous counterexample with a fixed gap margin by finitely many further above-threshold seeds.

## Infinite resummation

Proposition 2 does not automatically extend to an infinite seed list. A series of entire densities can have a nonanalytic or distributional limit. This is precisely a mechanism by which an infinite completion might replace a continuum with atomic support, and it must not be excluded by assuming the desired conclusion about convergence.

There is nevertheless a useful conditional obstruction. Suppose all spinning seeds have

\[
E_\ell\geq\delta>0,\qquad w_\ell\geq0,
\]

and the sum of their continuous scalar contributions converges termwise at \(e=0\). Equation (5), whose terms all have the same sign, forces

\[
\sum_\ell
w_\ell E_\ell
\frac{\sigma_2(|J_\ell|)}{J_\ell^2}<\infty.
\tag{20}
\]

Since \(\sigma_2(|J|)/J^2\geq1\), infinitely many positive integer weights violate (20). Scalar seeds have the same sign and a comparable bound: equation (4) gives

\[
r_{E,0}(0)=-\frac{8\pi^2\zeta(2)}{\zeta(3)}E.
\]

Including scalar seeds therefore also forces \(\sum_{J_\ell=0}w_\ell E_\ell<\infty\). In particular, a normally convergent scalar-density completion near \(e=0\) with a positive integer seed list and a fixed positive total margin reduces to a finite list, and Corollary 2.1 then applies.

This assumption is not a consequence of convergence of the original positive thermal trace. It concerns a separately regularized sum of induced signed densities. A different infinite regularization could combine oscillatory continuous terms into singular distributions and would require a new analysis. Formal addition of the individual positive threshold delta coefficients is likewise insufficient to rule out such a singular limit, because an accompanying signed continuum can concentrate at the same point.

No globally defined infinite completion with this singular behavior, positive full measure, and gap above \(a+\varepsilon c\) has been obtained here. The original discrete integer counterexample problem remains more restrictive.

## Compact uncensored repair

A compact seed measure can have a continuous direct identity contribution, so Proposition 2, which treats finite seed lists, does not address that proposed low-band cancellation. There is a separate global positivity obstruction. Fix \(a>2\), and take the baseline \(B_a=F_{\mathrm{vac}}+6\Theta\) defined in the [Hecke wave note](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/hecke-wave-route.md#baseline). Its scalar threshold atom is zero. Let \(\nu_J\) be real signed finite measures with

\[
\operatorname{supp}\nu_J\subset\{E:|J|\leq E\leq M\},
\qquad
\sum_J\|\nu_J\|_{\mathrm{TV}}<\infty,
\qquad M<\infty.
\tag{21}
\]

The input spins therefore form a finite set. Define the repair by linear integration of the specified continuation (1). This includes ordinary convergent Poincaré sums of compact seeds whose total mass vanishes separately at each input spin. The resulting claim is stronger than failure to open a scalar gap: **every such repair of \(B_a\) fails global primary positivity**. The support and coefficients can depend arbitrarily on \(a\); the proof first fixes them and then takes output spin to infinity.

Write \(w_j(e)=\sqrt{e^2-j^2}\), with \(w_0(e)=e\), and write \(q_j=w_jr_j\) for a continuous density. Put

\[
f_{j,J;s}=\frac{S(j,J;s)}s,
\qquad
S(j,J;s)=\sum_{d\in(\mathbb Z/s\mathbb Z)^\times}
e^{2\pi i(jd+Jd^{-1})/s}.
\]

For an uncensored input, the part of its induced density of order \(m\geq1\) is

\[
\begin{aligned}
k_{jJ}(e,E)=\frac2{w_j(e)}\sum_{s\geq1}f_{j,J;s}
\bigg[&\cos\!\left(\frac{2\pi}s\sqrt{(E+J)(e+j)}\right)\\
&\times\cos\!\left(\frac{2\pi}s\sqrt{(E-J)(e-j)}\right)-1\bigg],
\qquad e>|j|.
\end{aligned}
\tag{22}
\]

This kernel is obtained by resumming the exact inverse coefficients in [Keller–Maloney, equations (72) and (76)–(78)](https://arxiv.org/pdf/1407.6008v1), with the same normalization as [equation (17a) of the Hecke wave note](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/hecke-wave-route.md#nonzero-requirement-at-large-central-charge). The subtracted constant is essential: the omitted zeroth-order term is separately continued. For \(j\ne0\), that term is

\[
\frac{2Z_{j,J}(1/2)}{w_j(e)}\,de.
\tag{23}
\]

Here \(Z_{j,J}(z)\) is the analytic continuation of \(\sum_{s\geq1}S(j,J;s)s^{-2z}\), initially convergent for \(\operatorname{Re}z>1\). The scalar zeroth-order term is \(-\delta_0\) for \(J=0\), and \(2d(|J|)\delta_0\) otherwise. Here \(d(n)=\sigma_0(n)\). For nonzero output spin, \(Z_{j,0}(1/2)=0\).

Both cosine arguments in (22) are real. Using \(|f_{j,J;s}|\leq1\), the product minus one has absolute value at most

\[
\min\!\left(\frac{4\pi^2(Ee+Jj)}{s^2},2\right)
\leq\min\!\left(\frac{8\pi^2Me}{s^2},2\right).
\]

Splitting the denominator sum at \(s\asymp\sqrt e\) therefore gives, for \(e\geq1\),

\[
\left|\sum_J\int w_j(e)k_{jJ}(e,E)\,d\nu_J(E)\right|
\leq C_\nu\sqrt e.
\tag{24}
\]

At scalar energy zero, the stronger local estimate is \(q_0^{(\geq1)}(e)=O_\nu(e)\), so the actual scalar density \(r_0^{(\geq1)}=q_0^{(\geq1)}/e\) is bounded. These estimates use the entire denominator sum and imply absolute thermal convergence of the higher-order measures at every temperature, including after any fixed Fourier–Laplace derivative.

### Fixed input spin estimate

**Lemma 3.** For each fixed nonzero integer \(J\),

\[
|Z_{j,J}(1/2)|\leq C_J|j|,
\qquad j\ne0.
\tag{25}
\]

No control of the constant as \(|J|\to\infty\) is asserted.

**Proof.** Use the auxiliary modular function \(A_J=\mathcal P_{|J|,J}(\cdot;1/2)\). Its finite smooth continuation is the input from Keller–Maloney (38)–(39); no arithmetic growth bound is presumed. Equations (22) and (24) construct its smooth higher-order Fourier–Laplace part with \(|q_j^{(\geq1)}(e)|\leq C_J\sqrt e\). Its scalar density is bounded near zero.

Subtract the direct seed, the scalar contribution and the higher-order contribution from \(A_J\). The smooth periodic residual has nonzero Fourier coefficients

\[
R_j(y)=2Z_{j,J}(1/2)\sqrt y\,K_0(2\pi|j|y).
\tag{26}
\]

At any fixed height \(t>0\), boundedness of this residual and the positive large-argument asymptotic of \(K_0\) imply

\[
|Z_{j,J}(1/2)|\leq C_{J,t}\sqrt{|j|}e^{2\pi|j|t}.
\]

For each desired temperature \(y>0\), choose \(t=y/2\). This first establishes absolute thermal convergence of (23) at every temperature, and smooth convergence after derivatives by taking a smaller \(t\). This is the fixed-height argument already used in [equations (2b)–(2d)](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/hecke-wave-route.md#baseline); it precedes, and does not assume, a bound at a height depending on \(j\).

The now justified full Fourier expansion gives, uniformly in \(x\),

\[
A_J(x+iy)=2d(|J|)\sqrt y+O_J(y^{-1/2}),
\qquad y\longrightarrow\infty.
\tag{27}
\]

Indeed, the scalar atom supplies the displayed term, the bounded scalar density supplies the error, and the seed and all nonzero-spin terms decay exponentially. The auxiliary function is not an ordinary \(L^2\) function. On the standard fundamental domain, smoothness and (27) give \(|A_J(x+iY)|\leq C_J\sqrt Y\). Reducing a point \(x+iy\), \(0<y\leq1\), to that domain produces height \(Y\leq1/y\): a nonidentity reduction has \(Y=y/|c\tau+d|^2\leq1/(c^2y)\), while an identity translation leaves \(Y=y\). Modularity yields

\[
\sup_x|A_J(x+iy)|\leq C_Jy^{-1/2}.
\tag{28}
\]

Set \(n=|j|\) and \(y=1/n\). The higher-order spin-\(j\) Fourier coefficient has absolute value at most

\[
n^{-1/2}\int_n^\infty
\frac{C_J\sqrt e\,e^{-2\pi e/n}}{\sqrt{e^2-n^2}}\,de
=C_J\int_1^\infty\frac{\sqrt v\,e^{-2\pi v}}{\sqrt{v^2-1}}\,dv
=O_J(1).
\tag{29}
\]

The direct seed coefficient is at most \(n^{-1/2}\). Comparing (26) with (28) thus bounds \(2|Z_{j,J}(1/2)|n^{-1/2}K_0(2\pi)\) by \(C_J\sqrt n+O_J(1)\), proving (25). \(\square\)

The distinction from a joint arithmetic bound matters. [BOSW, §6.1 after (6.7)](https://arxiv.org/html/1906.04184v2#S6.SS1) uses a polynomial Kloosterman estimate attributed to MWK. [Keller–Maloney, Appendix B, final paragraph and (B14)](https://arxiv.org/pdf/1407.6008v1) calls its full extension conjectural. Lemma 3 supplies only the fixed-input estimate needed here, using smooth modular continuation and explicit ordinary inverse densities. It does not import that conjecture or an \(L^2\) resolvent estimate for \(A_J\).

The subsequent [continuous reference construction](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/gapped-continuous-reference.md) combines the case \(J=1\) of Lemma 3 with Selberg's finite divisor identity. It obtains the uniform bound \(|Z_{m,n}(1/2)|\leq C|mn|\) for all nonzero integer indices, of either sign. This is an additional deduction from the fixed-input result and the exact arithmetic identity; the proof above does not assume it. The new bound permits input spin proportional to central charge in an explicit positive censored-pair reference.

### Odd spin edge

The negative MWK edge was identified in [BOSW, §6.2](https://arxiv.org/html/1906.04184v2#S6.SS2). Here the full denominator remainder and the continued constant can both be bounded for the compact-repair application. For positive output spin \(j\), put

\[
A_j=2\pi\sqrt{2aj},\qquad D_j=2\pi\sqrt{2(a-2)j}.
\]

The exact four-term vacuum combination (10) gives

\[
\begin{aligned}
Q_{B,j}:=\lim_{e\downarrow j}q_{B,j}(e)
=q^{(0)}_{B,j}+2\sum_{s\geq1}\big[&
(f_{j,0;s}-f_{j,-1;s})(\cosh(A_j/s)-1)\\
&+(f_{j,0;s}-f_{j,1;s})(\cosh(D_j/s)-1)\big].
\end{aligned}
\tag{30}
\]

Theta atoms do not contribute to this continuous density. Lemma 3 gives \(q^{(0)}_{B,j}=-2[Z_{j,1}(1/2)+Z_{j,-1}(1/2)]=O(j)\). The \(s=1\) differences vanish exactly. For odd \(j\), \(f_{j,0;2}=-1/2\) and \(f_{j,\pm1;2}=1/2\), so the \(s=2\) term is

\[
-2\cosh(A_j/2)-2\cosh(D_j/2)+4.
\]

For all \(s\geq3\), use \(\cosh(x/s)-1\leq Cx^2s^{-2}e^{x/3}\) and \(|f|\leq1\). The entire remaining sum is \(O_a(j e^{A_j/3})\). Since \(a>2\) is fixed and \(D_j<A_j\), this proves

\[
\boxed{
Q_{B,j}=-\exp\!\left(\pi\sqrt{2aj}\right)
\,[1+o_a(1)],
\qquad j\longrightarrow\infty\text{ through odd integers}.
}
\tag{31}
\]

**Proposition 4.** Under (21), \(B_a+\sum_J\int\mathcal P_{E,J}\,d\nu_J(E)\) does not have a nonnegative primary spectral measure.

**Proof.** The finitely many input masses \(\nu_J(\mathbb R)\), together with Lemma 3, bound the repair's zeroth-order edge contribution by \(O_\nu(j)\). Equation (24) bounds its higher-order edge contribution by \(O_\nu(\sqrt j)\). For \(j>M\), there is no direct seed at that output spin. Equation (31) therefore remains the asymptotic edge value of the total continuous density after multiplication by \(w_j\). Locally uniform convergence of the subtracted denominator sum makes that product continuous at \(e=j\), for each fixed \(j\). For every sufficiently large odd \(j\), it is negative on some nonempty interval \((j,j+\delta_j)\). Division by \(w_j(e)>0\) gives a negative absolutely continuous measure there. Discrete theta atoms cannot change its sign as a measure. \(\square\)

No uniform lower bound on \(\delta_j\) is required. Neither the size of the compact support nor its total variation is required to be uniform in central charge. The proposition excludes this entire compact uncensored repair family before any rounding to integer atoms is attempted. It does not exclude noncompact seed distributions, a singular resummation, or an additional independent modular function.

### Necessary censored support

**Corollary 4.1.** Allow instead a real finite-variation compact seed measure with \(E\geq0\) and arbitrary integer input spins, and define its directional deficits on its total-variation support by

\[
m_+=\sup[-E-J]_+,\qquad m_-=\sup[-E+J]_+.
\tag{32}
\]

If its canonical repair of \(B_a\) has a nonnegative primary measure, then \(m_+\geq a/4\) and \(m_-\geq a/4\).

**Proof.** At the positive-spin edge \(e=j\), the second factor in (22) is one. The first becomes a hyperbolic cosine when \(E+J<0\). For output spins beyond the input-spin support, compactness and the subtracted denominator bound now give

\[
|Q_{\mathrm{repair},j}|
\leq C_\nu j\exp\!\left(2\pi\sqrt{2m_+j}\right),
\qquad j\longrightarrow\infty,
\tag{33}
\]

including the \(O_\nu(j)\) zeroth-order term. If \(m_+<a/4\), this is exponentially smaller than (31), so the same negative-interval argument applies. At the negative-spin edge, the roles of \(E+J\) and \(E-J\) exchange, giving the condition on \(m_-\). \(\square\)

For physical input weights, \(|J|<E+a\). Compactness attains each positive supremum in (32); since \(E\geq0\), the respective support point has seed twist

\[
H+\bar H-|H-\bar H|=a+E-|J|
\leq\frac{3a}{4}=\frac{c-1}{16}.
\tag{34}
\]

Thus both input-spin orientations need such support. Equality is not excluded by this argument, and the necessary support condition is not sufficient for positivity. It concerns the signed seed representation, not the actual spectrum of an arbitrary torus partition function. In particular, [BOSW, §5, (5.5)–(5.7) and footnote 11](https://arxiv.org/html/1906.04184v2#S5) explicitly retains uncontrolled corrections and an order-of-limits problem in its proposed general twist bound. Corollary 4.1 does not remove those gaps or prove Conjecture C.

## Verification record

* The primary formulas were checked against Keller–Maloney v1, especially (51), (72), and (76), and against Li v2 equation (6). The conversion \(e=2t\) includes the density Jacobian and preserves the threshold delta coefficient.
* An independent agent reconstructed the scalar resummation, its negative threshold value, and the finite-seed obstruction. A further independent checker supplied and checked the moment generating function proof. The lead independently derived the vacuum-growth obstruction for physical overspinning seeds.
* The moment pole proof was rechecked here: all \(E\geq0\) seed poles avoid the positive axis, the vacuum residue is nonzero for every \(a>0\), and the scalar continuum is entire before applying the identity theorem.
* The complete artifact was independently read and accepted. The lead's final review requested explicit inclusion of scalar seeds in the conditional infinite-list argument; their threshold coefficient from (4) is now displayed, completing that quantifier.
* The distinction between scalar-sector control, fixed-spin semiclassical evidence, and full positivity is explicit. No finite cutoff or formal series is treated as an eligible spectrum.
* The compact-repair extension received independent checks of the full cosine kernel, the auxiliary fixed-input estimate, the odd-spin edge and both censored orientations. The auxiliary smooth continuation is used before the fixed-height argument; the later modular bound is not assumed in proving absolute thermal convergence. Its scalar \(\sqrt y\) term is retained, so no ordinary \(L^2\) assumption or conjectural joint Kloosterman estimate enters.
* Status: the finite-correction obstruction, conditional infinite-list statement and compact-repair obstruction are accepted within their stated hypotheses. The last result excludes global positivity for compact uncensored seed measures at fixed \(c>25\); it does not exclude general positive references. No complete fixed-margin positive continuous or atomic family is established.
