# Discrete counterexample

Date: 13 September 2026.

Status: **Reviewed proof.**

This note joins the ordinary finite-measure inverse, the positive censored-pair baseline, an absolutely continuous threshold anchor, and prescribed-count quadrature. The signed reference is allowed to have a negative continuum on a finite initial interval. A larger initial cell makes its polynomial moment functional positive, and square-root moments permit completing the resulting integer replacement while preserving the positive tail. The resulting discrete integer spectrum disproves Conjecture C in the stated genus-one class.

## Statement and scope

**Theorem.** There exists a fixed \(\kappa>0\) such that, for every sufficiently large integer \(K\), at

\[
a=\frac{100K}{31},\qquad c=12a+1=\frac{1200K}{31}+1,
\]

there is a partition function in the complete class \(\mathcal T_c\) of the [authoritative statement](../statement.md) whose nonvacuum primary gap is at least \((1+\kappa)a\). Its vacuum is unique with multiplicity one; every other primary has strictly positive left and right weights and positive integer multiplicity. Its spectrum is discrete and locally finite, converges at every positive temperature, and obeys full \(S,T\) modular invariance on the upper half-plane.

The constant is chosen by strict inequalities between the proved universal bounds. No numerical value of \(\kappa\) is claimed. In particular, putting \(\varepsilon=\kappa/24\) gives a fixed positive asymptotic margin. The construction does not impose OPE or higher-genus consistency, which are not part of \(\mathcal T_c\).

## Kernel and ordinary measure

Write \(E=h+\bar h-a\), \(J=h-\bar h\). The uncensored physical cone is \(E\ge|J|\), and its ordinary continuum coordinates are

\[
w_0(E)=E,\qquad w_J(E)=\sqrt{E^2-J^2}\quad(J\ne0),\qquad
d\omega_J(E)=\frac{dE}{w_J(E)},\qquad
g_J(E)=\mathbf1_{J=0}\sqrt E.
\tag{K1}
\]

The reference weight \(d\omega\) is distinguished throughout from an actual signed spectral measure. The scalar atom at \(E=0\) is separate. For a compact physical seed measure \(\sigma\), define

\[
m_g(\sigma)=\int g\,d\sigma,\qquad
\mathfrak a(\sigma)=\sum_J c_J\sigma_J(\mathbb R),\qquad
c_0=-1,\quad c_J=2d(|J|)\quad(J\ne0),
\qquad
\|\sigma\|_c=\sum_J|c_J|\|\sigma_J\|_{\rm TV}.
\tag{K2}
\]

Here \(d(n)\) is the divisor-counting function. These are ordinary finite-measure quantities. The threshold row is not applied as a bounded functional on arbitrary Hilbert input.

The canonical induced numerator kernel is

\[
\begin{aligned}
Q_{jJ}(e,E)={}&2\mathbf1_{jJ\ne0}Z_{j,J}(1/2)\\
&+2\sum_{s\ge1}\frac{S(j,J;s)}s
\left[
\cos\!\left(\frac{2\pi}{s}\sqrt{(E+J)(e+j)}\right)
\cos\!\left(\frac{2\pi}{s}\sqrt{(E-J)(e-j)}\right)-1
\right].
\end{aligned}
\tag{K3}
\]

Each cosine of a square root means its even entire series. The central Kloosterman-zeta coefficient uses the fixed canonical continuation. It is independent of \(E\) and vanishes if either index is zero. Thus no branch choice or omitted central coefficient is hidden in the displayed formula. Put \(R=Q+12g\otimes g\).

The [canonical compact-seed prescription](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/spinning-seed-route.md) assigns direct measure \(\sigma\), induced ordinary measure \(Q\sigma\,d\omega\), and scalar threshold atom \(\mathfrak a(\sigma)\delta_0\). Adding the reduced modular constant \(12m_g(\sigma)/\sqrt2\) replaces \(Q\) by \(R\) in its ordinary output, because

\[
\sqrt y\int_0^\infty
12m_g(\sigma)E^{-1/2}e^{-2\pi yE}\,dE
=\frac{12m_g(\sigma)}{\sqrt2}.
\tag{K4}
\]

A reduced constant is not an atom at \(E=0\), whose transform would instead be proportional to \(\sqrt y\).

The [complete compact-kernel estimate](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#complete-compact-kernel-estimate), including its signed-index arithmetic proof, gives

\[
|R_{jJ}(e,E)|\le C\log(2+B)\sqrt{eE},
\qquad 0<E\le B,\quad |J|\le E,\quad |j|\le e.
\tag{K5}
\]

It also gives the corresponding bound for \(Q\); the scalar-origin refinement of the higher kernel retains a factor \(e\). The [joint arithmetic estimate](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/gapped-continuous-reference.md#joint-arithmetic-estimate) supplies the weaker bound \(|Z_{j,J}(1/2)|\le C|jJ|\) used for the finite vacuum/pair input list below. Both are proved bounds, with the continued constants included.

For the full physical band \(\mathcal L_B=\{(E,J):0<E<B,\ |J|\le E\}\), with a fixed upper-endpoint convention for atoms, let \(P_{B,\mathcal M}=I+R_{\mathcal L_B\mathcal L_B}\) on ordinary divisor-weighted finite measures. The [finite-measure inverse theorem](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/low-band-kernel.md#finite-measure-inverse) states

\[
\|P_{B,\mathcal M}^{-1}\|_c\le e^{CB},\qquad B\ge1.
\tag{R1}
\]

It applies at every real cutoff, including spin births and finite atoms at a closed upper cutoff. Its singular part is the input singular part, while the smoothing part has finite ordinary scalar mass and integrable nonzero-spin edges. The underlying [exponential inverse bound](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/low-band-kernel.md#exponential-inverse-upper-bound) and finite-measure passage do not require a nonzero scalar compatibility denominator. A fixed consistent convention for an atom exactly at a cutoff is used throughout.

## Continuous threshold anchor

The [continuous-anchor construction](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/global-integer-correction.md#continuous-anchor-and-linear-moment-degree), (A1)–(A9), will be needed both for the signed reference and for its later corrections. Its proof is recorded here to make the normalization and domain explicit.

For any compact physical input \(p=(E,J)\), define the extended row

\[
\zeta_B(E,J)=c_J-
\mathfrak a_B\!\left(
P_{B,\mathcal M}^{-1}[R_{\mathcal L_B,(E,J)}\,d\omega]
\right).
\tag{R2}
\]

Every kernel column here is an admitted ordinary finite measure. The bounded inverse and ordinary Fubini imply, for a compact finite seed \(\psi\),

\[
\mathfrak a(\psi)-
\mathfrak a_B\!\left(
P_{B,\mathcal M}^{-1}[(R\psi)_{\mathcal L_B}\,d\omega]
\right)
=\int\zeta_B(E,J)\,d\psi(E,J).
\tag{R3}
\]

The scalar function \(F_B(z)=\zeta_B(Bz^2,0)\), with rank branch \(\sqrt{Bz^2}=\sqrt B\,z\), is entire, real on the real axis, and satisfies \(F_B(0)=-1\). To check the ordinary domain directly, on the fixed disk \(|z|\le1000\) the scalar-input central coefficient is zero, and the complete subtracted cosine sum is bounded by \(CBe\,e^{CB}\) at every low physical output. The squared arguments give \(Be/s^2\), their imaginary parts give \(C\sqrt{Be}/s\), and summation uses \(|S(j,0;s)|/s\le1\). Each reference-weight integral \(\int_{|j|}^B e\,dE/w_j(E)\) is at most \(B\), and \(\sum_{1\le j<B}d(j)\le CB\log(2+B)\). The scalar rank has finite ordinary mass too. The column is therefore entire in the finite-measure norm and bounded by \(e^{CB}\) on that disk. Composition with (R1) preserves this bound. At \(z=0\) the complete scalar column vanishes, leaving exactly \(c_0=-1\).

Apply the proved [fixed-disk propagation estimate](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/low-band-kernel.md#a-fixed-disk-propagation-estimate), (R161), on this disk, observing \([\sqrt2,\sqrt3]\). Since the supremum on \([0,1]\) is at least one, it gives a lower bound \(14^{-3}e^{-CB}\) for the observed \(L^2\) norm, after changing \(C\). Hence

\[
I_B=\int_{2B}^{3B}\zeta_B(E,0)^2\,\frac{dE}{E}
=2\int_{\sqrt2}^{\sqrt3}|F_B(t)|^2\,\frac{dt}{t}
\ge e^{-CB}>0.
\tag{R4}
\]

Define an absolutely continuous scalar seed and its low response by

\[
d\psi_B(E,J)=
\mathbf1_{J=0}\mathbf1_{[2B,3B]}(E)
\frac{\zeta_B(E,0)}{I_B}\,\frac{dE}{E},
\qquad
v_B=P_{B,\mathcal M}^{-1}[(R\psi_B)_{\mathcal L_B}\,d\omega],
\qquad
\theta_B=\psi_B-v_B .
\tag{R5}
\]

The seed may have either sign and its density may jump at its support endpoints; it has no atoms. Equations (R3)–(R5) give exactly

\[
\mathfrak a(\theta_B)=1,\qquad
\theta_B|_{\mathcal L_B}+(R\theta_B)|_{\mathcal L_B}\,d\omega=0.
\tag{R6}
\]

Cauchy–Schwarz bounds \(\|\psi_B\|_{\rm TV}\) by \([\log(3/2)/I_B]^{1/2}\); the disk bound controls its numerator. The compact kernel and finite-measure inverse then give

\[
\|\theta_B\|_c+M_{1/2}(\theta_B)
+\sup_{2B\le E\le3B}\left|\frac{\zeta_B(E,0)}{I_B}\right|
\le e^{CB},\qquad
M_{1/2}(\sigma)=\int\sqrt E\,d|\sigma|.
\tag{R7}
\]

The anchor has zero complete positive-energy output on the low band after the modular constant (K4) is included, and threshold row one. Its exterior contains the direct signed scalar density as well as \(R\theta_B\). It is an auxiliary correction, not a separately positive reserve.

## Signed gapped reference

Use the [proved positive censored-pair baseline](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/gapped-continuous-reference.md#positive-censored-pair)

\[
C_a=F_{\rm MWK}+6\Theta+
\mathcal P_{a/100,K}+\mathcal P_{a/100,-K},\qquad
a=\frac{100K}{31},
\]

\[
\Theta(x+iy)=\sqrt y\sum_{m,n\in\mathbb Z}
e^{-\pi y(m^2+n^2)+2\pi imnx}.
\]

The vacuum inputs are \((-a,0),(1-a,1),(1-a,-1),(2-a,0)\), with coefficients \(1,-1,-1,1\). The pair has multiplicity one and spins \(\pm K=\pm31a/100\). Its direct energy is \(a/100\), and \(a+E-|J|=7a/10>0\). Theta atoms have energy \((m^2+n^2)/2\), spin \(mn\), and their full integer multiplicities.

The baseline theorem proves positivity of the continuum, including all denominators and physical edges, for all sufficiently large allowed charges. Its quantitative margin is

\[
q_{C_a,j}(e)\ge m_a(e):=
c_*a^{-3/2}e^{D\sqrt{ae}},
\qquad e\ge1,\quad |j|\le e,\qquad
D=2\pi\sqrt{0.59}.
\tag{R8}
\]

### Low-band cancellation

Fix \(2\le b<a/100\). The vacuum completion has scalar threshold \(-6\), and \(6\Theta\) contributes \(+6\). Each pair seed has threshold \(2d(K)\), so the remaining baseline threshold is

\[
D_a=4d(K).
\tag{R9}
\]

Let \(\mu_{C,\mathcal L_b}\) be the complete baseline ordinary positive-energy measure below the cutoff, with the fixed upper-atom convention. It includes the low continuum and every low positive-energy theta atom, and excludes (R9). The pair atoms lie above \(b\). Set

\[
\nu=-\mu_{C,\mathcal L_b},\qquad
\sigma_0=P_{b,\mathcal M}^{-1}\nu,\qquad
t=-D_a-\mathfrak a(\sigma_0),\qquad
\sigma=\sigma_0+t\theta_b.
\tag{R10}
\]

The inverse and (R6) give

\[
\sigma|_{\mathcal L_b}+(R\sigma)|_{\mathcal L_b}\,d\omega=\nu,
\qquad
\mathfrak a(\sigma)=-D_a.
\tag{R11}
\]

Complete \(\sigma\) by the canonical ordinary Poincaré prescription, and add

\[
c_\sigma=\frac{12m_g(\sigma)}{\sqrt2},\qquad
F^{\rm sgn}_{a,b}=C_a+\mathcal P_\sigma+c_\sigma.
\tag{R12}
\]

The scalar threshold and complete low ordinary measure cancel exactly. The singular part of \(\sigma_0\) is the singular part of \(\nu\), so it cancels precisely the low theta atoms, including upper-cutoff and spin-birth atoms. Its remainder and the entire anchor are ordinary densities. No new exterior atom is added; the high original theta and pair atoms keep their positive integer weights. No negative-energy vacuum term is changed.

This is an ordinary modular reference, without a sign assumption or division by a compatibility denominator. The scalar source is integrable at zero, as verified next; the finite-measure inverse and compact kernel give finite ordinary seed variation. Individual canonical completions can therefore be integrated over the compact seed support with their threshold, direct and induced parts kept separate. At scalar input approaching zero, the induced column vanishes while the direct and threshold terms stay bounded. All two-temperature transforms converge absolutely; no original unregularized Poincaré sum or arbitrary Hilbert-space mass row is invoked.

### Seed and exterior bound

All six vacuum/pair inputs satisfy \(|E+J|,|E-J|\le a\). At physical output, the sum of the argument moduli in (K3) is at most \(4\pi\sqrt{ae}/s\), and their squared moduli sum to at most \(8\pi^2ae/s^2\). The intact product-minus-one bound, followed by \(\sum s^{-2}<\infty\), bounds the full higher denominator sum by \(Cae\,e^{4\pi\sqrt{ae}}\). The continued central constants are bounded by \(Ca|j|\le Cae\) and vanish at scalar output. Thus

\[
|q_{C_a,j}(e)|\le Cae\,e^{4\pi\sqrt{ae}},
\qquad e\ge|j|.
\tag{R13}
\]

In particular \(q_{C_a,0}(e)=O(e)\) at the origin, so its ordinary scalar density has finite low mass. The full physical reference-weight integral satisfies
\(\sum_{|j|<b}\int_{|j|}^b e\,de/w_j(e)\le Cb^2\).
The scalar term is \(b\); each nonzero-spin term is \(\sqrt{b^2-j^2}\). Low theta atoms have total multiplicity \(O(b)\). Since \(|c_J|\le4\sqrt b\) on the band, this gives

\[
\|\nu\|_c\le C a b^{5/2}e^{4\pi\sqrt{ab}}.
\tag{R14}
\]

Also \(D_a\le C\sqrt a\). Equations (R1), (R7), and (R10) imply

\[
\|\sigma\|_c+|t|
\le C a b^{5/2}e^{4\pi\sqrt{ab}+Cb},
\qquad
|m_g(\sigma)|\le\sqrt{3b}\,\|\sigma\|_c.
\tag{R15}
\]

For \(e>b\), the only direct part of \(\sigma\) is the remote scalar seed. The exact exterior numerator is

\[
q^{\rm sgn}_{a,b,j}(e)=q_{C_a,j}(e)+(R\sigma)_j(e)
+t\mathbf1_{j=0}\mathbf1_{[2b,3b]}(e)
\frac{\zeta_b(e,0)}{I_b}.
\tag{R16}
\]

By (K5), (R7), and (R15), including the direct term in (R16),

\[
|q^{\rm sgn}_{a,b,j}(e)-q_{C_a,j}(e)|
\le\sqrt e\,V_{a,b},\qquad
V_{a,b}\le C a b^4e^{4\pi\sqrt{ab}+Cb},
\]

\[
\log(2+V_{a,b})\le A_0\sqrt{ab}+B_0b+C_0\log a.
\tag{R17}
\]

No cancellation with the remote density is presumed. That direct term is zero for \(e>3b\).

### Positive tail and absolute mass

Let \(z=\sqrt{ae}\). Dividing the error in (R17) by the margin (R8) gives \((aV_{a,b}/c_*)z e^{-Dz}\). For \(z\ge1\), \(\log z\le z\le Dz/2\), because \(D>2\). The error is therefore below half the margin whenever

\[
\frac D2\sqrt{ae}\ge
\log\!\left(2+\frac{2aV_{a,b}}{c_*}\right).
\tag{R18}
\]

For \(2\le b<a/100\), one has \(b\le\sqrt{ab}/10\), and \(\log a/\sqrt{ab}\le\log a/\sqrt{2a}\to0\). Thus the right side is at most \((A_1+B_1/10+1)\sqrt{ab}\) for all sufficiently large \(a\), uniformly in \(b/a\). Choose one absolute \(R_0>3\) with

\[
\frac D2\sqrt{R_0}>A_1+B_1/10+2.
\tag{R19}
\]

It follows at every physical output that

\[
q^{\rm sgn}_{a,b,j}(e)\ge
\tfrac12q_{C_a,j}(e)\ge\tfrac12m_a(e)>0,
\qquad e\ge R_0b,\quad |j|\le e.
\tag{R20}
\]

The remote direct density lies below \(3b<R_0b\), but was already included in the global error bound. This positive tail requires no initial sign premise.

For any \(U\ge b\), let \(M_J^{\rm abs}(U)\) be the ordinary absolute continuum mass on \([\max(b,|J|),U]\), zero for an empty interval. At nonzero spin,
\(\int_\ell^U e\,de/\sqrt{e^2-J^2}=\sqrt{U^2-J^2}-\sqrt{\ell^2-J^2}\le U\), including \(\ell=|J|\); the \(\sqrt e\) numerator has a smaller integral because \(e\ge1\). At scalar spin the two integrals are \(U-b\) and \(2(\sqrt U-\sqrt b)\), bounded by \(U\) and \(2U\). Hence

\[
M_J^{\rm abs}(U)\le
CU\left[a e^{4\pi\sqrt{aU}}+V_{a,b}\right].
\tag{R21}
\]

At most \(3U\) physical spins occur, so the stronger absolute-mass bound is

\[
\sum_JM_J^{\rm abs}(U)
\le CU^2\left[a e^{4\pi\sqrt{aU}}+V_{a,b}\right].
\tag{R22}
\]

For each fixed \(a,b\), this grows subexponentially in \(U\) and proves ordinary absolute convergence at every positive temperature. Indeed summing its bound over unit energy intervals with \(e^{-tU}\) converges for each \(t>0\). The retained atoms have polynomial counting growth. Taking logarithms, using \(b\le U\), \(\log U\le U\), and (R17), also proves the all-\(U\) estimate

\[
\log\!\left(2+\sum_JM_J^{\rm abs}(U)\right)
\le A\sqrt{aU}+BU+C\log a,\qquad U\ge b.
\tag{R23}
\]

Every single spin or collection of subintervals obeys the same upper bound. Retained theta atoms below \(U\) cost \(O(U)\), and the pair costs at most two, so including the separate atoms preserves it.

Finally, positivity of the baseline and (R17) imply
\((q^{\rm sgn}_{a,b,j})_-\le\sqrt e\,V_{a,b}\).
Negativity is confined to \(b<e<R_0b\). Since \(\sqrt e\le e\) there and

\[
\sum_{|j|\le R_0b}\int_{|j|}^{R_0b}
\frac{e\,de}{w_j(e)}\le C(R_0b)^2,
\]

with scalar lower limit zero and scalar integrand one, the full Jordan negative variation satisfies

\[
N_-:=\|(\mu^{\rm sgn})_-\|_{\rm TV}
\le C_{R_0}b^2V_{a,b}
\le C_{R_0}a b^6e^{4\pi\sqrt{ab}+Cb}.
\tag{R24}
\]

These are reference-weight integrals, not integrals against the signed continuum. All remaining direct atoms are nonnegative. The fixed \(R_0\) affects only an absolute constant; no later initial-cell scale enters this bound.

## Square-root cell completion

This section gives the approximation refinement of the exact [continuous-anchor correction](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/global-integer-correction.md#exact-cell-completion-without-the-scalar-denominator), (A11)–(A15). It retains the entire denominator sum and the direct remote continuum.

### Initial cell

Fix \(\eta>0\) so small that \(\gamma=2\pi\eta\le D/8\), and fix \(\tau_0\le\min(\eta^2,1/10)\). For a cell \([L,V]\) in input spin \(J\), assume \(2\le L<V\le\tau_0a\), \(|J|\le L\). Put

\[
x=\sqrt{E-|J|},\qquad
d_x=\sqrt{V-|J|}-\sqrt{L-|J|},\qquad
\int x^r\,d\nu(E)=0\quad(0\le r\le k),\quad k\ge1.
\tag{C1}
\]

The ordinary mass vanishes. The scalar half-energy moment also vanishes exactly, by \(r=1\) if \(J=0\), while \(g\) is zero at other input spins.

For any complex \(z\) and \(A\ge0\),

\[
|\operatorname{Im}\sqrt{z^2+A}|\le|\operatorname{Im}z|,
\qquad
|\sqrt{z^2+A}|^2\le|z|^2+A.
\tag{C2}
\]

The second statement is the triangle inequality. For the first, write \(z=p+iq\); the formula for the squared imaginary part is
\([\sqrt{(p^2-q^2+A)^2+4p^2q^2}-(p^2-q^2+A)]/2\).
It is at most \(q^2\), since the squared comparison differs by \(4Aq^2\ge0\).

Under \(E=z^2+|J|\), the two input factors \(E\pm J\) are \(z^2\) and \(z^2+2|J|\), in either order. The cosine product is entire in \(z\); the scalar rank term is \(12g_j(e)z\). Use the admissible Bernstein ellipse of the \(x\)-interval with

\[
\rho=1+\frac{\eta\sqrt a}{d_x}\ge2.
\tag{C3}
\]

Its imaginary height is at most \(\eta\sqrt a/2\), and \(|z|\le C(\sqrt V+\eta\sqrt a)\). Therefore \(|z|^2+2|J|\le Ca\). By (C2), the two imaginary kernel arguments at denominator \(s\) sum to at most \(\gamma\sqrt{ae}/s\), and their squared moduli sum to at most \(Cae/s^2\). The intact product-minus-one estimate and \(|S(j,J;s)|/s\le1\) give \(C\sqrt{ae}\,e^{\gamma\sqrt{ae}}\), using \(\sum_s\min(1,ae/s^2)\le C\sqrt{ae}\).

The central coefficient cancels by zero mass and the scalar rank cancels by the first moment. Chebyshev approximation on the ellipse now yields

\[
|(R\nu)_j(e)|\le C\epsilon\sqrt e\,e^{\gamma\sqrt{ae}},
\qquad
\epsilon=\|\nu\|_{\rm TV}\sqrt a\,\rho^{-k}.
\tag{C4}
\]

For clarity, mapping the cell to \([-1,1]\) and then \(z=(\zeta+\zeta^{-1})/2\), Cauchy's estimate bounds each degree-\(r\) Chebyshev coefficient by twice the ellipse supremum times \(\rho^{-r}\). The tail after degree \(k\) sums to that supremum times \(C\rho^{-k}/(\rho-1)\). Here \(\rho-1\ge1\), and integration against (C1) cancels the approximating polynomial. Thus (C4) is a full-kernel estimate.

Choose \(2V+2\le B\le2V+4\), and use the anchor (R5). Write the regular inverse measure as \(u=P_{B,\mathcal M}^{-1}[(R\nu)_{\mathcal L_B}\,d\omega]\), set \(t=\mathfrak a_B(u)\), and put

\[
\sigma_\nu=\nu-u+t\theta_B.
\tag{C5}
\]

Zero mass in its one spin gives \(\mathfrak a(\nu)=0\). Equations (R6) and (C5) imply \(\mathfrak a(\sigma_\nu)=0\) and complete low \(I+R\) output exactly \(\nu\). Complete \(\sigma_\nu\) and add the constant (K4). Denote the modular output by \(\mathcal D_B(\nu)\). It has no vacuum change or scalar threshold and has no exterior atoms. Its full exterior numerator is

\[
q_{\mathcal D_B(\nu),j}(e)=
t\mathbf1_{j=0}\mathbf1_{[2B,3B]}(e)
\frac{\zeta_B(e,0)}{I_B}+(R\sigma_\nu)_j(e),
\qquad e>B.
\tag{C6}
\]

The direct signed scalar term is essential. Smoothing (C4) on the low band and applying (R1), (R7) gives backward variation and constant cost at most \(C\epsilon e^{CB+\gamma\sqrt{aB}}\). The scalar moment \(m_g(\nu)\) is zero exactly. Using (C4) on \(R\nu\), (K5) on the compact remainder, and (R7) on the direct term, gives

\[
|q_{\mathcal D_B(\nu),j}(e)|
\le C\epsilon e^{CB+\gamma\sqrt{aB}}
\sqrt e\,e^{\gamma\sqrt{ae}},
\qquad e>B,\quad |j|\le e.
\tag{C7}
\]

For \(e\ge B>E_*=R_0b\), the signed reference is in the positive tail (R20). Dividing (C7) by that tail and maximizing the decreasing function \(\sqrt e\,e^{-(D-\gamma)\sqrt{ae}}\) at \(B\) gives

\[
\sup_{e>B,\ |j|\le e}
\frac{|q_{\mathcal D_B(\nu),j}(e)|}{q^{\rm sgn}_{a,b,j}(e)}
\le C\|\nu\|_{\rm TV}a^2\sqrt B\,
e^{CB-(D-2\gamma)\sqrt{aB}}\rho^{-k}
\le C\|\nu\|_{\rm TV}a^2\sqrt B\,e^{CB}\rho^{-k}.
\tag{C8}
\]

The factor two is explicit: the low-output factor \(e^{\gamma\sqrt{aB}}\) combines with the exterior factor at \(e=B\). Equivalently both are at most \(e^{2\gamma\sqrt{ae}}\) for \(e>B\). The choice \(\gamma\le D/8\) leaves a strict positive reserve exponent.

### Unit cell

For a later energy cell \([L,V]\) of width between \(1/2\) and one, at arbitrary large energy, use the same \(x\) moments and an ellipse with \(\rho=2\). Its \(x\)-width is at most one; its height is at most \(3/8\), and \(|z|^2+2|J|\le C(V+1)\le CB\) whenever \(B>V\), \(B\ge2\). Equation (C2) bounds the imaginary arguments by \(C\sqrt e/s\), and the squared moduli by \(CeB/s^2\). The entire denominator sum is therefore bounded on that ellipse by \(C\sqrt{eB}e^{C\sqrt e}\). The same central and rank cancellations and Chebyshev proof give
\(|R\nu|\le C\epsilon\sqrt e\,e^{C\sqrt e}\), now with \(\epsilon=\|\nu\|_{\rm TV}\sqrt B\,2^{-k}\).

Apply (C5)–(C6) at any such \(B\). Low-output \(e^{C\sqrt B}\) and polynomial factors are absorbed into \(e^{CB}\), yielding

\[
|q_{\mathcal D_B(\nu),j}(e)|
\le C\|\nu\|_{\rm TV}\sqrt B\,2^{-k}e^{CB}
\sqrt e\,e^{C\sqrt e},
\qquad e>B,\quad |j|\le e.
\tag{C9}
\]

This proves the arbitrary-energy unit-cell variant separately; it does not extend the initial restriction \(V\le\tau_0a\) without proof. The exact low output, zero threshold and lack of exterior atoms are unchanged.

## Positive integer quadrature of a signed cell

Now put \(b=\kappa a\), with a fixed positive \(\kappa<1/100\) to be chosen after the absolute constants below. Put \(q_j:=q^{\rm sgn}_{a,b,j}\) and write \(d\mu_j=q_j\,d\omega_j\), let \(N_-\) be its full negative variation from (R24), and put \(E_*=R_0b\). All original atoms remain a fixed separate summand. The positive tail is (R20), the absolute mass estimate is (R23), and the exact completions are (C8) and (C9).

### Positive polynomial functional

Choose one absolute \(R_{\rm init}\ge8R_0\), to be increased below, and put \(U=R_{\rm init}b\). For every integer \(|j|\le E_*\), let \(L_j=\max(b,|j|)\), allow an endpoint \(V\in[U,U+1]\), and use

\[
I_x=[x_-,x_+]=[\sqrt{L_j-|j|},\sqrt{V-|j|}],\qquad
\mathcal L_{j,V}(p)=\int_{L_j}^{V}
p(\sqrt{E-|j|})\,d\mu_j(E).
\tag{I1}
\]

Every original atom is excluded from this input. Its negative variation is at most \(N_-\). The pushed-forward ordinary density is exactly

\[
\frac{d\mu_j^x}{dx}
=\frac{2q_j(|j|+x^2)}{\sqrt{x^2+2|j|}}.
\tag{I2}
\]

For scalar spin the interval begins at \(\sqrt b>0\). At a nonzero-spin opening \(x=0\), the quotient has its ordinary one-sided interpretation and adds no atom.

Let \(J_x\) be the upper half of \(I_x\), of length \(h\). As \(V\ge8E_*\), the endpoints of \(I_x\) obey \(x_+\ge\sqrt{7V/8}\), \(x_-\le\sqrt{V/8}\). Hence \(h\ge\sqrt V/4\). On that upper half, \(E\ge V/4\ge2E_*\), and \(\sqrt{x^2+2|j|}\le\sqrt{2V}\). Its measure is therefore positive with density at least \(c'a^{-3/2}V^{-1/2}e^{(D/2)\sqrt{aV}}\).

For a nonzero polynomial \(p\ge0\) on \(I_x\), of degree at most \(k\ge1\), put \(S=\sup_{J_x}p>0\). Expanding on \(J_x\) in Chebyshev polynomials gives coefficient magnitudes at most \(2S\). The affine coordinate of \(I_x\) lies in \([-3,1]\), where \(|T_r|\le6^r\), while \(|T_r'|\le r^2\) on \([-1,1]\). Summing the finite series and its derivative yields

\[
\sup_{I_x}p\le C6^kS,\qquad
\operatorname{Var}_{I_x}(p)\le Ck6^kS,\qquad
\int_{J_x}p(x)\,dx\ge c\,h\,k^{-3}S.
\tag{I3}
\]

For the variation bound divide at the at most \(k-1\) derivative zeros. For the integral bound the derivative is at most \(Ck^3S/h\), so \(p\ge S/2\) on a one-sided interval of length at least \(ch/k^3\) adjacent to a maximizer. Constant polynomials have zero variation and also satisfy these bounds.

The positive upper-half contribution and the complete negative contribution give

\[
\mathcal L_{j,V}(p)\ge
S\left[
c_1a^{-3/2}k^{-3}e^{(D/2)\sqrt{aV}}
-C_1N_-6^k
\right].
\tag{I4}
\]

Every other positive contribution was discarded. No positivity of the original measure outside the upper half was assumed.

Fix

\[
c_0=\frac{D}{4\log6},\qquad
k=\lfloor c_0\sqrt{aU}\rfloor .
\tag{I5}
\]

First restrict \(\kappa\le1\), so \(b\le a\). Equation (R24) implies
\(\log(2+N_-)\le C_2\sqrt{ab}+C_3\log(2+a)\), with absolute constants. Increase the fixed \(R_{\rm init}\), before choosing small \(\kappa\), until \(C_2/\sqrt{R_{\rm init}}\le D/8\). Since \(\sqrt{ab}=\sqrt{aU}/\sqrt{R_{\rm init}}\), the negative term in (I4) has logarithm at most \((3D/8)\sqrt{aU}+O(\log a)\). The positive coefficient has logarithm at least \((D/2)\sqrt{aU}-O(\log a)\). For each fixed \(\kappa>0\), \(\sqrt{aU}=\sqrt{R_{\rm init}\kappa}\,a\), so the negative term is less than half the positive one for sufficiently large \(a\), uniformly in the stated spins and endpoints.

Consequently every nonzero nonnegative polynomial satisfies

\[
\mathcal L_{j,V}(p)\ge
c_2a^{-3/2}k^{-3}e^{(D/2)\sqrt{aV}}S>0,
\qquad
\mathcal L_{j,V}(p)\ge
\beta_a\,\operatorname{Var}_{I_x}(p),
\tag{I6}
\]

where

\[
\beta_a=c_3a^{-3/2}k^{-4}
e^{(D/2)\sqrt{aU}-k\log6}\longrightarrow\infty.
\tag{I7}
\]

This is strict positivity on the complete polynomial cone, including constants, and a uniform variation margin. In particular \(M=\mathcal L_{j,V}(1)>0\) and tends to infinity. The original continuum itself can still have a negative part.

### Positive representation and prescribed count

The finite moment functional has a positive representing measure through degree \(k\). To see this, normalize its vector \(m=(\mathcal L(x)/M,\ldots,\mathcal L(x^k)/M)\), and write \(v(x)=(x,\ldots,x^k)\). The convex hull of this compact moment curve is compact: affine dependence reduces every convex combination to at most \(k+1\) points, so the hull is the continuous image of the compact product of \(I_x^{k+1}\) and the weight simplex. If \(m\) were outside the hull, let \(v_0\) be its closest point. Minimality gives \((v_0-m)\cdot(v-v_0)\ge0\) for every hull point \(v\). Thus \(p(x)=(v_0-m)\cdot(v(x)-v_0)\) is a polynomial nonnegative on all of \(I_x\), but \(\mathcal L(p)/M=-|m-v_0|^2<0\), contrary to (I6). Hence a finite convex combination gives a positive probability measure \(\sigma\) on \(I_x\) with

\[
\int p\,d\sigma=\frac{\mathcal L(p)}M,\qquad p\in\Pi_k.
\tag{I8}
\]

Its representation weights are not spectral multiplicities.

Apply [Kane, arXiv:1112.4900v3, Proposition 20, printed page 16](https://arxiv.org/pdf/1112.4900v3), to ambient space \(X=I_x\), positive probability measure \(\sigma\), polynomial space \(\Pi_k\), and the affine path across the whole interval. The source was inspected directly on 13 September 2026, including the probability normalization preceding the proposition and the definition allowing repeated nodes on printed page 2. Its version stamp is 25 June 2012 and served title-page date is 15 June 2018. The theorem requires a positive Borel measure, but no density or full support. Its relevant ratio is

\[
K_\gamma
=M\sup_{\substack{p\in\Pi_k,\ p\ge0\\p\ne0}}
\frac{\operatorname{Var}_{I_x}(p)}{\mathcal L(p)}
\le\frac M{\beta_a}.
\tag{I9}
\]

Every denominator is positive by (I6); constants have zero variation. For large \(a\), \(\beta_a>1/2\), so an integer \(M\) satisfies \(M>K_\gamma/2\). Kane supplies exactly \(M\) unit nodes matching \(\mathcal L\) through degree \(k\). Repeated nodes and endpoints are allowed. Only the auxiliary positive probability measure is passed to Kane's theorem.

The mass can be made integral. On \([U,U+1]\) the original measure is positive and has mass exceeding one by (R20), uniformly over these spins. Thus \(V\mapsto\mathcal L_{j,V}(1)\) is continuous and increasing there. Some \(U_j\in[U,U+1]\) gives positive integer mass \(M_j\). All estimates were uniform over that adjustment, and \(k\) was fixed in advance.

Map the resulting unit nodes back to physical energy. Let \(Q_j\) be their counting measure and \(\nu_j=Q_j-\mu_j|_{[L_j,U_j]}\). Then every \(x\) moment through degree \(k\) vanishes, and

\[
\|\nu_j\|_{\rm TV}
\le M_j+|\mu_j|([L_j,U_j])
\le2|\mu_j|([L_j,U_j]).
\tag{I10}
\]

The bound \(2M_j\) would generally be false for signed input. In fact the first expression is \(2M_j+2\mu_j^-([L_j,U_j])\); for this nonatomic input and atomic \(Q_j\), it is the exact variation. Equation (R23) controls the correct quantity.

## Complete integer spectrum

### Initial block and constant order

Take one common \(B=2U+4\). It lies in every interval \([2U_j+2,2U_j+4]\), so (C8) applies once \(U+1\le\tau_0a\). A common lower bound on ellipse parameters is \(\rho_{\min}=\eta\sqrt{a/(U+1)}\), at least two for sufficiently small fixed ratio. Equations (R23), (C8), and (I10) give

\[
\log\sup_{e>B,j}
\frac{|q_{{\rm corr},j}(e)|}{q_j(e)}
\le A_1\sqrt{aU}+A_1B+C_1\log a-k\log\rho_{\min}.
\tag{I11}
\]

The backward factor \(e^{\gamma\sqrt{aB}}\), if a small auxiliary norm is desired, only enlarges \(A_1\), because \(B\sim2U\).

Now all constants, including \(R_{\rm init}\), are fixed. Put \(\tau=R_{\rm init}\kappa\), and choose the single positive \(\kappa\) sufficiently small. At this fixed ratio,

\[
\frac{k\log\rho_{\min}}{\sqrt{aU}}
\longrightarrow c_0\log\frac{\eta}{\sqrt\tau},
\qquad
\frac B{\sqrt{aU}}\longrightarrow2\sqrt\tau.
\tag{I12}
\]

The first coefficient tends to infinity as \(\tau\downarrow0\), so it can exceed the positive constants in (I11) by a strict margin. Errors are then exponentially small in \(a\). There are at most \(2\lfloor E_*\rfloor+1=O(a)\) initial rows; each can therefore receive relative budget \(1/[16(2\lfloor E_*\rfloor+1)]\). This choice also ensures the initial small-cell-ratio domain. The order is fixed constants, then fixed small \(\kappa\), then sufficiently large charge.

Process all these rows first at the common \(B\). Below \(B\), each complete correction is exactly its own \(\nu_j\) and is zero on every other row. Each initial signed row is therefore still the original measure when processed, and earlier replaced cells remain integer. Outside \(B\), the original reference was already in its positive tail; the combined error is at most one sixteenth of that positive continuum. Intermediate references may still be signed in unprocessed initial rows; no positivity is claimed there before the finite phase ends.

At the end every possible negative continuum point has been removed: it had \(e\le E_*\), hence \(|j|\le E_*\), and lies in one of the replaced initial cells. Every remaining continuum front is at least \(E_*\). On the unprocessed set the continuum lies between \(15/16\) and \(17/16\) of the original positive tail. All original atoms are unchanged, and all new atoms have positive integer weights.

### Tail cell and exact stabilization

Use permanent calibration \(\widehat E_*=U+2\). Later cutoffs \(B_{\rm next}=2+\max(\widehat E_*,L)\) then exceed every previous initial cell even for unprocessed spins with fronts near \(E_*\). Process later fronts minimally, with energy-cell width between \(1/2\) and one and \(x=\sqrt{E-|j|}\) moments.

On a current tail cell with front \(L\ge E_*\), its pushed-forward density is at least \(c a^{-3/2}(L+1)^{-1/2}e^{D\sqrt{aL}}\). Its \(x\)-width is at least \(1/[4\sqrt{L+1}]\). The whole-cell version of (I3), without extrapolation, gives

\[
\inf_{\substack{p\ge0,\ \deg p\le k_{\rm tail}\\
\operatorname{Var}(p)=1}}\int p\,d\mu^{x,{\rm current}}
\ge c\frac{e^{D\sqrt{aL}}}
{a^{3/2}(L+1)k_{\rm tail}^4}.
\tag{I13}
\]

The absolute-mass upper bound and relative comparison imply \(\log(2M)\le C(a+L)\). The unit completion (C9) permits \(k_{\rm tail}=\lceil K_{\rm tail}(a+L)\rceil\), with a fixed coefficient \(K_{\rm tail}\) independent of the charge label \(K\), to meet inverse-polynomial cell budgets. Its comparison to the strong tail is valid on the entire output exterior: \(\sqrt e\,e^{C\sqrt e-D\sqrt{ae}}\) is uniformly small there for large \(a\).

For that degree, the right side of (I13) tends to infinity uniformly in \(L\ge R_0\kappa a\). Indeed \(a+L\le C_\kappa L\), and \(L^{-5}e^{D\sqrt{aL}}\) is increasing throughout the range for large \(a\); its value at the initial front is exponentially large. The density bound also makes every half-cell mass exceed four. Thus the usual endpoint adjustment produces integer mass and Kane gives exactly that many unit nodes, without any doubling assumption.

Assign tail budgets proportional to \((2+L)^{-4}\), with sum at most \(1/16\). There are \(O(L+1)\) cells with fronts in each unit interval because finitely many admissible spins occur and each front advances by at least \(1/2\). The full relative error remains below one eighth of the original positive tail, stronger than the comparison used in (I13). This sustains the induction.

The exact low-output property preserves old atoms. A later cell can add integer weight at a shared endpoint but cannot remove or fractionalize it. The enlarged calibration protects interiors of the initial long cells. Compact stabilization occurs once all relevant fronts pass strictly beyond the compact threshold.

### Thermal convergence and fixed margin

For each thermal parameter \(t>0\), the later direct cell differences satisfy

\[
\sum_{\rm tail\ cells}\|\nu\|_t
\le C_t\sum_j\int_{E_*}^{\infty}e^{-tE}\,d\mu_j^+(E)<\infty.
\tag{I14}
\]

The reference is positive on this integration region, cell interiors are disjoint within each spin, and energy widths are at most one. The complete exterior variations sum by their relative budgets against the same finite positive thermal tail. The initial block consists of finitely many ordinary all-temperature modular outputs. Therefore the COMPLETE modular corrections converge absolutely in thermal variation; no aggregate uncompleted seed transform is interchanged.

Minimal fronts tend to infinity; every compact energy region meets finitely many spins and cells. The limit is consequently locally finite, discrete and positive integer. Vacuum, zero scalar-threshold atom and shifted gap at least \(b\) are preserved. New nodes are uncensored and have both physical chiral weights at least \(a/2>0\); original atoms retain strict nonchiral support. Normal convergence on compact independent chiral-temperature domains preserves full modular crossing.

The absolute convergence in (I14) can be made explicit. On a unit cell \(I=[L,V]\), the current continuum is at most \(9/8\) of the original positive tail. Its quadrature has the same mass and nodes in that cell, so

\[
\|\nu_I\|_t
\le\frac98(1+e^t)\int_I e^{-tE}\,d\mu_j^+(E).
\tag{I15}
\]

The fixed-charge all-temperature finiteness follows from the stronger subexponential bound (R22), not from the coarser logarithmic estimate (R23) alone. Each completed exterior variation is bounded by its relative budget times the same positive tail. The finite initial block has finite ordinary thermal variation at every \(t>0\), regardless of its longer cell widths. Therefore the entire completed-output series converges in ordinary thermal total variation.

On compact sets of independent positive chiral temperatures, the uncensored cone \(E\ge|J|\) supplies an appropriate \(e^{-tE}\) majorant for every new correction. The finitely many original censored atoms remain separately absolutely convergent. Hence partition functions and their derivatives converge normally on such compact sets. Each completed summand is fully modular, so the limit preserves \(S,T\) invariance throughout the upper half-plane. This is stronger than matching virtual moments or imaginary-axis crossing alone.

The final measure has no continuum on any compact energy region: every unprocessed front eventually passes it. It is a locally finite sum of positive integer atoms, with the unique unit vacuum unchanged and no scalar threshold atom. Every new node obeys \(E\ge|J|\) and \(E\ge b\), so \(h=(a+E+J)/2\) and \(\bar h=(a+E-J)/2\) are both at least \(a/2>0\). Every original atom retains its strict nonchiral support. Multiplicities at coincident nodes and shared endpoints add as positive integers. The retained pair atoms guarantee a nonempty nonvacuum spectrum with finite lowest gap.

All constants were fixed before selecting one sufficiently small positive \(\kappa\). Choose it additionally below \(1/100\), and take the unbounded allowed sequence

\[
a_K=\frac{100K}{31},\qquad
b_K=\kappa a_K,\qquad
c_K=\frac{1200K}{31}+1.
\tag{I16}
\]

For sufficiently large \(K\), every preceding charge threshold holds and \(b_K\ge2\). The constructed partition function belongs to \(\mathcal T_{c_K}\), and

\[
\Delta_1\ge (1+\kappa)a_K,\qquad
\frac{\Delta_1}{c_K}\ge
\frac{(1+\kappa)a_K}{12a_K+1}
\longrightarrow\frac{1+\kappa}{12}.
\tag{I17}
\]

In particular, set \(\varepsilon=\kappa/24>0\). Direct subtraction gives

\[
(1+\kappa)a-
\left(\frac1{12}+\frac{\kappa}{24}\right)(12a+1)
=\frac{\kappa a}{2}-\frac{2+\kappa}{24}>0
\quad\text{when}\quad
a>\frac{2+\kappa}{12\kappa}.
\tag{I18}
\]

Thus the theorem's fixed-margin conclusion follows on an unbounded charge sequence. No positive-continuum premise, scalar-denominator condition or independently growing reserve is present in the construction. The signed scalar anchors are parts of controlled modular corrections, and their direct continuous outputs are subsequently processed.

## Verification

The signed-reference construction and every scalar normalization were independently checked before integration. Separate reviews accepted the full finite-measure domain, anchor observation, threshold cancellation, exact low atom removal, positive-tail onset, all-energy absolute-mass estimate and negative-variation bound. The complete square-root approximation was checked with all denominators, continued constants, both input-spin orientations and the explicit factor of two in the output exponent.

The signed polynomial-functional argument was independently checked against the primary Kane source. Review included the complete polynomial cone, constant polynomials, finite positive representation on the full interval, probability normalization, repeated nodes, integer endpoint adjustment and the variation \(M+\|\mu\|_{\rm TV}\) for signed input. Independent joined reviews checked the order of constants, common initial cutoff, initially signed pending cells, enlarged permanent calibration, later cell count, shared endpoints, strict-front compact stabilization and full thermal convergence.

Two fresh adversarial reviews accepted the complete temporary join and its foundational inverse, kernel and baseline dependencies without a substantive gap. A separate complete durable review accepted the entire transcription and authoritative spectrum definition, including the stronger all-temperature bound, signed-cell domains and fixed-margin arithmetic. The final independent integrated review accepted the complete durable proof and six-path synthesis after the local labels were made sequential.

Scoped checks passed on 13 September 2026: eleven input hashes, this Markdown file and its ten relative links, eight Python syntax checks, fourteen JSON parses, and eight added heading targets. Additional checks verified all fifty-six unique sequential local equation tags and references, sixty-one blank-separated display pairs, paired inline mathematics, and the absence of temporary-file links or trailing whitespace.
