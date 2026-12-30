# The low-band kernel

Date: 13 September 2026. Scope: the full integer-spin, uncensored energy kernel used in the [continuous reference construction](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/gapped-continuous-reference.md). The kernel is independent of the central charge. Its canonical zeroth terms are included throughout.

This note proves that the low-band equation is a rank-one subtraction from a strictly positive operator. There is exactly one exceptional cutoff, already in the scalar band,

\[
\sqrt{\frac{\zeta(3)}{4\pi^2\zeta(2)}}<b_*<\frac14.
\]

Every cutoff \(b\ge1/4\) is consequently invertible. The constant-response denominator \(H_b=\mathfrak a_b(P_b^{-1}g_b)\) has only locally finitely many zeros. The [quantitative selection proof](#quantitative-denominator-selection) chooses \(b_N\in[N+3/8,N+5/8]\) with \(|H_{b_N}|\ge\exp[-C(N+1)^5\log(N+3)]\). Fixed angular-window thermal nulls prove that both full Hilbert-space inverse norms have lower logarithmic growth rate at least \(4\pi\): \(\liminf_{b\to\infty}b^{-1}\log\|P_b^{-1}\|\ge4\pi\) and the same for \(A_b^{-1}\). The [quantitative compression proof](#exponential-inverse-upper-bound) also gives \(\|P_b^{-1}\|,\|A_b^{-1}\|\le e^{Cb}\) for \(b\ge1\). Both full Hilbert inverses therefore have exponential growth order, with no sharp rate claimed. The [finite-measure transfer](#finite-measure-inverse) gives exponential growth order for both inverses in ordinary and divisor-weighted total variation as well, including positive-energy atoms and other singular input parts. Scalar threshold atoms at zero remain separate. The actual preprocessed continuum also has no bounded global Gram representative, although every finite-band Riesz representative exists. For the actual source, its full Gram Rayleigh quotient tends to one, but exact thermal crossing null tests show that both its inverse energy and its dual defect energy grow beyond every fixed multiple of its ordinary squared norm. This amplification is uniform over the prescribed proportional-cutoff interval. It also survives [arbitrary scalar subtraction](#amplification-after-scalar-subtraction), including the exact threshold-compatible inverse source, with the original source squared norm retained as the comparison scale. The [linear-degree Laguerre family](#exponential-actual-source-amplification) strengthens this to a positive lower logarithmic rate in \(a\), uniformly in the prescribed cutoff ratio, for the source and defect themselves after arbitrary complex scalar subtraction and with the original source squared norm as denominator. A polynomial bound for \(P_b\) transfers this positive lower rate to the ordinary squared norms of the corresponding inverse vectors. The inverse upper bound proves exponential growth order for the unshifted source and defect on this original-source scale, and for the corresponding infima over scalar subtraction. The [projected response estimate](#actual-absolute-moment-amplification) now proves exponential growth order for their squared absolute half-energy moments and squared total variations as well, after taking the same scalar-subtraction infima and retaining the original source squared Hilbert norm as denominator. The lower bounds include the actual compatible response and survive restoring its mandatory low atoms. For a specified shifted source, the upper bound instead uses its own norm. The [quantitative threshold-mass estimate](#quantitative-threshold-mass) now bounds the full actual compatibility numerator by \(e^{Ca}\), including preprocessing and even at denominator zeros. Combining these bounds gives \(|\lambda_{b_a}|\le\exp[Ca^5\log(2+a)]\) at selected cutoffs \(b_a/a\to3/800\), for every sufficiently large allowed charge. The stronger unconditional bound \(e^{Ca}\), a coefficient bound at every proportional cutoff, and actual numerator cancellation remain open. The [actual exterior estimate](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#actual-large-output-response) then places the all-spin positive tail above \(Ca^9\log^2(2+a)\) along these selected cutoffs; the intervening continuum sign remains unresolved. These results do not determine the sign of the repair continuum or prove Conjecture C.

The [linear-window sign theorem](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#a-linear-window-for-actual-positivity) subsequently reuses the capacity, inverse upper bound and fixed-disk propagation proof to show that the universal exterior scalar forcing direction has both signs with weighted mass at least \(e^{-Cb}\) below a fixed multiple of the cutoff. Applied to the actual source, positivity on that window forces \(|\lambda_b|\le e^{Ca}\). The resulting global continuum sign problem is equivalent to its restriction to \(b<e\le C_0a\), at every admitted proportional cutoff. This is a conditional coefficient estimate from finite-window positivity; it supplies neither unconditional quotient control nor the missing sign.

## Convention

Use \(e=\Delta-a\), integer spin \(j\), and

\[
w_0(e)=e,\qquad w_j(e)=\sqrt{e^2-j^2}\ (j\ne0),\qquad
\mathcal H_b=\bigoplus_{|j|<b}L^2((|j|,b),de/w_j(e)).
\]

A continuous primary density \(\rho_j\) is represented by \(f_j=w_j\rho_j\). Let \(Q_{jJ}\) be the exact entire numerator kernel in equation (2) of the [reference construction](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/gapped-continuous-reference.md#convention), and define

\[
(K_bf)_j(e)=\sum_{|J|<b}\int_{|J|}^bQ_{jJ}(e,E)f_J(E)\frac{dE}{w_J(E)},\qquad A_b=I+K_b.
\tag{1}
\]

The [compact-operator argument](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/gapped-continuous-reference.md#compact-low-band-operator) proves that \(K_b\) is self-adjoint and Hilbert–Schmidt. Its output is entire in energy; its scalar component is \(O(e)\) at zero. It also identifies the \(-1\) eigenspace with that on the finite signed-measure space \(X_b\). Thus a conclusion about invertibility of \(A_b\) below applies to the total-variation formulation used for exact gap cancellation. The quantitative conditioning bounds below are specifically Hilbert-space bounds.

Write

\[
(g_b)_0(e)=\sqrt e,\qquad (g_b)_j=0\ (j\ne0),\qquad
P_b=I+K_b+12|g_b\rangle\langle g_b|.
\tag{2}
\]

The inner product is antilinear in its first argument, and \(|g\rangle\langle g|f=g\langle g,f\rangle\). In particular \(\|g_b\|^2=b\). Scalar threshold atoms remain separate; none is an element of \(\mathcal H_b\).

## Canonical point-pair identity

Let \(u(z,w)=|z-w|^2/(4yy')\), \(k_s(u)=\frac14(1+u)^{-s}\), and \(\mathcal A_s(z,w)=\sum_{\gamma\in\Gamma}k_s(u(z,\gamma w))\), where \(\Gamma=PSL(2,\mathbb Z)\). For \(\Re s>1\), all the following operations are absolutely convergent. Horizontal Fourier transformation of the translation sum gives the exact formula

\[
\mathcal A_s(z,w)=C_s(y')^s\sum_{J\in\mathbb Z}e^{-2\pi iJx'}\int_{|J|}^{\infty}(E^2-J^2)^{s-1}e^{-2\pi Ey'}\mathcal P_{E,J}(z;s)\,dE,
\qquad C_s=\frac{2^{2s-1}\pi^{2s}}{\Gamma(s)^2}.
\tag{G1}
\]

In particular \(C_{1/2}=1\). To check constants, the Fourier transform in the horizontal difference of \(4^{s-1}(yy')^s(X^2+(y+y')^2)^{-s}\) equals the Laplace integral in (G1) multiplied by \(C_s(yy')^s\). For nonzero \(J\), this follows from the standard integral representation of \(K_{s-1/2}\). The scalar case follows directly from the Gamma integral and agrees with the \(J\to0\) limit.

The point of (G1) is that its Poincaré family is exactly the canonical family fixed in the [seed note](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/spinning-seed-route.md#seed-and-regularization), with the same parameter \(s\); no guess about compatibility between two regularizations is needed.

For each fixed \(J\), the nonconstant part of the seed can also be written

\[
\mathcal P_{E,J}(z;s)=\mathcal P_{0,J}(z;s)+\sum_{\gamma\in\Gamma_\infty\backslash\Gamma}y_\gamma^s e^{2\pi iJx_\gamma}\bigl(e^{-2\pi E y_\gamma}-1\bigr).
\tag{G2}
\]

The second series is locally normal for \(\Re s>0\), for complex \(E\) in compact sets. For real \(E\ge0\), it grows at most linearly in \(E\), locally in \(s,z\), by \(|1-e^{-t}|\le t\). Thus continuation of (G1) can be done at each fixed input Fourier mode without a problematic large-energy remainder. The only endpoint pole near \(s=1/2\) is the scalar factor \(E^{2s-2}\).

Write \(s=1/2+\epsilon\). In the sense of distributions on the closed positive half-line,

\[
E_+^{-1+2\epsilon}=\frac{\delta_0}{2\epsilon}+\operatorname{FP}\frac1E+O(\epsilon).
\]

Since \(\mathcal P_{0,0}(z;s)=\mathcal E(z,s)\), \(\mathcal E(z,1/2)=0\), and \(\mathcal P_{E,0}(z,1/2)=O(E)\), the product has finite limit

\[
\lim_{\epsilon\to0}E_+^{-1+2\epsilon}\mathcal P_{E,0}(z;1/2+\epsilon)
=\frac12\mathcal E_s'(z,1/2)\delta_0(E)+\frac{\mathcal P_{E,0}(z;1/2)}E\,dE.
\tag{G3}
\]

This proves that the scalar endpoint correction is confined to the input zero-energy axis. There is no remaining pole, so the factor \((y')^{s-1/2}\) tends to one without creating an off-axis logarithmic correction. The continuation therefore introduces no additional kernel on positive input energy.

After restricting to positive input energy and then positive output energy, the double primary inverse of \(\mathcal A_{1/2}\) is therefore exactly the identity plus the full kernel \(K\) from equation (2) of the [reference construction](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/gapped-continuous-reference.md#convention), including all nonzero-spin continued Kloosterman constants. The output scalar atoms \(c_J\delta_0\) are deliberately discarded by the restriction to positive output energy. In the coordinates of that note, the identity kernel is \(w_j(e)\delta_{jJ}\delta(e-E)\).

## Spectral representation

We use the noncompact automorphic spectral expansion with continuous measure \(dr/(4\pi)\), as recorded in [Huang–Xu, arXiv:1508.02799v2, §2.3, immediately after (2.27)](https://arxiv.org/pdf/1508.02799v2), inspected on 12 September 2026. The transform and its continuation to the present parameter are derived here.

The Selberg transform can be checked by integrating against \(y^{1/2+ir}\) at the base point \(i\). Integrating over \(x\) first and then applying the beta integral gives

\[
h_s(r)=\pi\frac{\Gamma(s-1/2+ir)\Gamma(s-1/2-ir)}{\Gamma(s)^2}.
\tag{G4}
\]

The duplication formula cancels the intermediate factors \(4^{s-1}\sqrt\pi\Gamma(s-1/2)/\Gamma(2s-1)\). At the target parameter,

\[
h_{1/2}(r)=\frac\pi{r\sinh(\pi r)}>0\quad(r\in\mathbb R\setminus\{0\}),
\qquad h_{1/2}(i/2)=-2\pi.
\tag{G5}
\]

Here \(\mathcal E(z,s)=\mathcal P_{0,0}(z;s)\) is normalized with constant term \(y^s+\varphi(s)y^{1-s}\), where \(\varphi(s)=\xi(2s-1)/\xi(2s)\) and \(\xi(s)=\pi^{-s/2}\Gamma(s/2)\zeta(s)\). The normalized constant eigenfunction has squared value \(3/\pi\), so its kernel contribution is exactly \(-6\).

There are no nonconstant complementary-series eigenfunctions for this group. One can avoid reliance on numerical spectral certification: if \(S=\{|x|\le1/2,\ y\ge\sqrt3/2\}\) and \(\mathcal F\) is the standard domain, inversion injects \(S\setminus\mathcal F\) into \(\mathcal F\). Conformal invariance of Dirichlet energy gives \(\mathcal D_S(f)\le2\mathcal D_{\mathcal F}(f)\). A cusp eigenfunction has zero horizontal mean, so the circle Poincaré inequality gives

\[
2\lambda\|f\|_{L^2(\mathcal F,d\mu)}^2\ge4\pi^2\int_S|f|^2\,dxdy\ge3\pi^2\|f\|_{L^2(\mathcal F,d\mu)}^2.
\]

Thus every cuspidal eigenvalue is at least \(3\pi^2/2>1/4\). Nonconstant residual spectrum is absent because \(\varphi(s)=\xi(2s-1)/\xi(2s)\) has no pole on \((1/2,1)\); the denominator has no zero there, and the numerator is finite.

The continuous integrand at \(r=0\) is regular after pairing: \(\mathcal E(z,1/2+ir)=O(r)\) by the functional equation and \(\varphi(1/2)=-1\), whereas \(h_{1/2+\epsilon}(r)=O((\epsilon^2+r^2)^{-1})\). The product of the two Eisenstein factors is \(O(r^2)\). This justifies the limiting continuous contribution locally in the spatial variables, including the endpoint \(r=0\). After subtracting the constant term, the continued spectral expansion has nonnegative multipliers. The passage to the energy quadratic form requires the test-domain argument below.

### Energy test domain

It is insufficient to say merely that inverse Laplace transformation preserves positivity. Use first the dense domain

\[
\mathcal D_b=\bigoplus_{|j|<b}C_c^\infty((|j|,b))\subset\mathcal H_b.
\tag{G6}
\]

For a Maass form with expansion \(u(z)=\sqrt y\sum_{j\ne0}\rho_u(j)K_{ir}(2\pi|j|y)e^{2\pi ijx}\), the primary inverse numerator on \(e>|j|\) is

\[
v_{u,j}(e)=\rho_u(j)\cos\!\left(r\operatorname{arcosh}(e/|j|)\right),\qquad v_{u,0}=0.
\tag{G7}
\]

For \(\mathcal E(z,1/2+ir)\), the nonzero-spin numerator has the same cosine with the usual Eisenstein Fourier coefficient. Its scalar numerator is

\[
v_{r,0}(e)=\frac{(2\pi e)^{-ir}}{\Gamma(-ir)}+\varphi(1/2+ir)\frac{(2\pi e)^{ir}}{\Gamma(ir)}.
\tag{G8}
\]

The generalized inverse at \(e=0\) is not an ordinary finite measure; (G8) is asserted only on \(e>0\). This is sufficient on (G6). Every spectral pairing with \(f\in\mathcal D_b\) decays faster than any power of \(r\), after extracting the standard Gamma/Fourier-coefficient exponential factors. In (G7), integrate repeatedly in \(t=\operatorname{arcosh}(e/|j|)\); the test is supported away from \(t=0\). In (G8), integrate repeatedly in \(\log e\).

For completeness, the required fixed-spin Maass coefficient estimate \(|\rho_u(j)|\ll_j e^{\pi r/2}(1+r)^N\) need not be a conjectural arithmetic estimate. Integrate the fixed Fourier mode over the cusp strip \(1\le y\le2\), whose norm is bounded by \(\|u\|_2=1\). The identity relating \(K_{ir}\) to \(I_{\pm ir}\), together with the latter's power series, gives on a fixed compact positive argument interval an amplitude comparable to \(e^{-\pi r/2}r^{-1/2}\) times \([\cos(\mathrm{phase})+O_j(r^{-1})]\). Its squared integral in \(dy/y\) is bounded below by a positive multiple of \(e^{-\pi r}/r\). Hence one may take a polynomial bound of order \(r^{1/2}\). The polynomial counting bound \(\#\{u:|r_u|\le T\}=O(T^2)\) follows from [Miller, arXiv:math/0006058v1, Theorem 1.1](https://arxiv.org/pdf/math/0006058v1), inspected on 12 September 2026. Together with (G5), it gives absolute convergence after testing. The analogous Eisenstein estimate follows from its explicit Gamma and zeta factors and the standard bound for \(1/\zeta(1+2ir)\).

Termwise inverse on this test domain is consequently justified in distributions. It yields

\[
\langle f,(I+K_b)f\rangle+12|\langle g_b,f\rangle|^2
=\sum_u h_{1/2}(r_u)|\langle v_u,f\rangle|^2+\frac1{4\pi}\int_{\mathbb R}h_{1/2}(r)|\langle v_r,f\rangle|^2\,dr\ge0,
\tag{G9}
\]

where \((g_b)_0(e)=\sqrt e\) and \((g_b)_j=0\) otherwise. The rank-one constant is checked directly: the inverse of \(y^{-1/2}\) under the convention \(e^{-2\pi ey}\) is \(\sqrt2 e^{-1/2}\), so the inverse of the modular constant \(-6\) has scalar numerator \(-12\sqrt{eE}\).

The left side is bounded on \(\mathcal H_b\), since \(K_b\) is Hilbert–Schmidt and \(g_b\in\mathcal H_b\), with \(\|g_b\|^2=b\). Density extends its positivity to every \(f\in\mathcal H_b\).

## Positive compression

**Theorem 1.** For every finite \(b>0\), \(P_b\) is strictly positive and boundedly invertible on \(\mathcal H_b\).

The Gram identity (G9) proves nonnegative quadratic form. Suppose \(\langle f,P_bf\rangle=0\), and extend \(f\) by zero to any larger band \(B>b\). The operators and \(g_b\) are consistent under compression, so \(\langle f,P_Bf\rangle=0\). Positivity implies \(P_Bf=0\).

For each old nonzero spin, the equation on the new energy interval gives \((K_Bf)_j=0\) on \((b,B)\). Entire dependence on energy makes this component identically zero. For the scalar component, put \(m=\langle g_b,f\rangle\). Its exterior equation is

\[
(K_Bf)_0(e)=-12m\sqrt e,\qquad b<e<B.
\]

Both sides are real analytic on \(e>0\), so the equation holds on that whole interval. The left side is \(O(e)\) at zero. Dividing by \(\sqrt e\) and taking \(e\downarrow0\) gives \(m=0\), and then the scalar component also vanishes identically. Returning to the equation inside the old band proves \(f=0\).

Thus \(P_b\) is positive and injective. Since it is identity plus compact, it has a bounded inverse and a strictly positive coercivity constant for this fixed \(b\). No uniform lower bound on that constant is asserted.

### Rank-one formula

Set

\[
C_b=\langle g_b,P_b^{-1}g_b\rangle>0.
\]

Conjugating \(A_b=P_b-12|g_b\rangle\langle g_b|\) by \(P_b^{-1/2}\) gives identity minus one rank-one operator. It follows that \(A_b\) has at most one negative eigenvalue and at most a one-dimensional kernel. It is invertible exactly when \(12C_b\ne1\), in which case

\[
A_b^{-1}=P_b^{-1}
+\frac{12}{1-12C_b}
|P_b^{-1}g_b\rangle\langle P_b^{-1}g_b|.
\tag{3}
\]

This formula is a quadratic-form statement. It does not say that \(P_b^{-1}\) preserves pointwise nonnegativity.

The variational identity

\[
C_b=\sup_{f\in\mathcal H_b}
\left(2\operatorname{Re}\langle g_b,f\rangle-\langle f,P_bf\rangle\right)
\tag{4}
\]

shows that \(C_b\) is nondecreasing under extension of the band. The unique optimizer is \(P_b^{-1}g_b\). We need no growth rate for \(C_b\) below.

## Unique exceptional cutoff

**Theorem 2.** There is exactly one \(b_*>0\) for which \(A_b\) fails to be invertible. It satisfies

\[
\boxed{\sqrt{\frac{\zeta(3)}{4\pi^2\zeta(2)}}<b_*<\frac14.}
\tag{5}
\]

At \(b=b_*\) the kernel is one-dimensional. Below \(b_*\), \(A_b\) is strictly positive; above \(b_*\), it has exactly one negative eigenvalue and no kernel. This conclusion holds when arbitrarily many integer-spin sectors have entered the band.

First recall why negative eigenvalue branches of \(K_b\) strictly decrease with \(b\). Compression and min–max give nonincrease. Equality for the \(k\)-th negative branch would produce a nonzero vector in the span of the first \(k\) old eigenvectors, orthogonal to the first \(k-1\) new ones, whose old and new Rayleigh bounds coincide. It would be a new eigenvector supported in the old band. The exterior equation and entire kernel would make every old spin component vanish identically, a contradiction. The Hilbert–Schmidt compression is norm-continuous, including at integer thresholds, where the new reference mass is \(O(\sqrt{b-|j|})\). This proves the strict monotonicity and continuity needed here.

Theorem 1 allows at most one eigenvalue of \(K_b\) below \(-1\). If the \(k\)-th negative branch with \(k\ge2\) reached \(-1\), strict decrease would put at least \(k\) eigenvalues below \(-1\) at a larger cutoff. Hence only the lowest branch can reach \(-1\), and it can do so at most once.

Existence and the bracket require only the scalar region \(b<1\). There,

\[
Q_{00}(e,E)=\sum_{s\ge1}\frac{\phi(s)}s
\left[\cos\!\left(\frac{4\pi\sqrt{eE}}s\right)-1\right],
\tag{6}
\]

with \(\phi\) the Euler totient. The quadratic cosine estimate gives

\[
|Q_{00}(e,E)|<8\pi^2\frac{\zeta(2)}{\zeta(3)}eE,\qquad e,E>0.
\]

Consequently,

\[
\|K_b\|\le\|K_b\|_{\rm HS}
<4\pi^2\frac{\zeta(2)}{\zeta(3)}b^2.
\tag{7}
\]

This proves the strict lower endpoint in (5). At \(b=1/4\), the denominator-one cosine argument belongs to \([0,\pi]\). The inequality \(1-\cos x\ge2x^2/\pi^2\), strict for \(0<x<\pi\), gives \(Q_{00}(e,E)<-32eE\); all other denominators are nonpositive. Testing with \(f(e)=e\) yields

\[
\frac{\langle f,K_bf\rangle}{\|f\|^2}
<-\frac{32(b^2/2)^2}{b^2/2}=-16b^2=-1.
\tag{8}
\]

Thus the lowest eigenvalue crosses \(-1\) between the stated endpoints. The rank-one form gives its nullity, and strict monotonicity gives the asserted inertia on either side.

In particular, a proportional cutoff such as \(b=a/400\) is automatically invertible for all sufficiently large \(a\). The formerly generic-cutoff step in the signed construction requires no avoidance of further exceptional energies. This removes an existence restriction but does not estimate the solved seed or its exterior continuum.

## Constant-response zero

Let \(P_b\) and \(g_b\) be as in (2), and let \(\mathfrak a_b\) be the scalar-threshold functional in equation (30) of the [continuous reference construction](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/gapped-continuous-reference.md#exact-signed-cancellation). In weighted density coordinates,

\[
(g_b)_0(e)=\sqrt e,
\qquad
(g_b)_j=0\quad(j\ne0),
\]

and

\[
\mathfrak a_b(f)
=-\int_0^b f_0(e)\frac{de}{e}
+2\sum_{0<|j|<b}d(|j|)
\int_{|j|}^b f_j(e)\frac{de}{\sqrt{e^2-j^2}}.
\]

Define the real response

\[
d_b=\mathfrak a_b(P_b^{-1}g_b).
\tag{D1}
\]

Its mass integrals converge: the equation for \(P_b^{-1}g_b\) gives scalar coordinate \(O(\sqrt e)\), while every nonzero coordinate is bounded at its lower endpoint. The following result concerns the actual full set of spins \(|j|<b\).

**Theorem 3.** The zero set of \(d_b\) in \((0,\infty)\) is locally finite. The response is real analytic between integer spin openings and is real analytic in \(\sqrt{b-N}\) on the upper side of each integer \(N\ge1\), including its endpoint value. This local zero theorem gives no global sign or effective separation from zero; the later [quantitative selection](#quantitative-denominator-selection) supplies a lower bound at one cutoff in each integer interval.

In particular, for every interval \([\kappa_1a,\kappa_2a]\) with fixed \(\kappa_2>\kappa_1>0\), there are cutoffs outside this zero set. For sufficiently large \(a\), these also lie above the unique exceptional cutoff of \(A_b\), so the threshold-compatible Schur formula can be used there without an additional nonvanishing assumption. This does not justify a preassigned cutoff such as \(b=a/400\).

For the allowed sequence \(a_K=100K/31\), one can also choose a single real \(\kappa\in[1/400,1/200]\) for which \(d_{\kappa a_K}\ne0\) for every \(K\). Indeed the locally finite zero set is countable, so the union of its rescaled copies \(\{z/a_K:d_z=0\}\) over all \(K\) is countable. Every \(\kappa\) outside that union works, and \(A_{\kappa a_K}\) is invertible for all sufficiently large \(K\). This existence statement does not specify a value or guarantee a rational choice. It permits the fixed-ratio source asymptotics to be combined with nonzero threshold denominators along the same sequence.

### Fixed finite spin system

Fix an integer \(N\ge0\), keep the spin set \(|j|\le N\), and initially take real \(b>N\). For \(n=|j|\ge1\), use rapidity coordinates

\[
L_n(b)=\operatorname{arcosh}(b/n),
\qquad
e_j(t;b)=n\cosh(tL_n(b)),
\qquad 0\le t\le1.
\tag{D2}
\]

Then \(de/w_j(e)=L_n(b)dt\). In the scalar sector use \(e=bt\) and \(de/e=dt/t\).

Work on the fixed complex Banach space

\[
\mathcal Y_N=C([0,1])\oplus\bigoplus_{0<|j|\le N}C([0,1]),
\]

where the first coordinate \(F_0(t)\) represents the weighted scalar density \(f_0(bt)=\sqrt t\,F_0(t)\), and each other coordinate is simply \(f_j(e_j(t;b))\). This scalar normalization supplies ordinary finite mass and does not claim that scalar mass is bounded on the full Hilbert space.

Use the exact numerator kernel \(Q_{jJ}\), including its continued zeroth terms, to define an operator \(\mathcal P_N(b)\) on this fixed space. Its kernel part is the identity plus the continued version of \(K\), and in the scalar block it also includes

\[
12b\int_0^1F_0(s)\,ds.
\tag{D3}
\]

Equation (D3) is the scalar coordinate of the kernel \(12\sqrt{eE}\) after dividing the output by \(\sqrt t\). Outside the real axis this is a holomorphic kernel continuation; it is not formed by conjugating the complex parameter inside a Hilbert-space bra.

The scalar kernel zeros

\[
Q_{00}(e,E)=O(eE),\qquad
Q_{0J}(e,E)=O(e),\qquad
Q_{j0}(e,E)=O(E)
\tag{D4}
\]

make all scalar integrals norm-convergent on \(\mathcal Y_N\). For example the scalar-input integrand is \(Q_{j0}(e,bs)F_0(s)/\sqrt s\), and division of a scalar output kernel by \(\sqrt t\) leaves a continuous function at \(t=0\). Every kernel is continuous on its fixed compact parameter square after these factors are extracted. Thus \(\mathcal P_N(b)\) is identity plus compact.

### Continuation to a reversed censored interval

Continue \(b\) from the real region \(b>N\) through the upper half-plane, taking the branch of \(L_n\) that is positive on \((n,\infty)\). On the open first quadrant these functions and the operator \(\mathcal P_N\) are holomorphic. They also continue to a neighborhood of \(b=0\) on this branch, where

\[
L_n(0)=\frac{i\pi}{2},
\qquad
e_j(t;0)=n\cos(\pi t/2).
\tag{D5}
\]

The nonzero-spin energy interval has become the real censored interval from \(n\) down to zero, while its continued integration weight is imaginary:

\[
L_n(0)dt=\frac{i\pi}{2}dt
=i\frac{|de|}{\sqrt{n^2-e^2}}.
\]

There is no singularity in the energy kernel on this interval. Each cosine in its defining formula is an entire even power series, so \(Q_{jJ}(e,E)\) is real for real energies even when they are censored. Reciprocity remains

\[
Q_{jJ}(e,E)=Q_{Jj}(E,e).
\]

The continued Kloosterman constants are real as well: they are real in their original real domain of absolute convergence and retain Schwarz reflection under continuation.

At \(b=0\), (D4) kills both mixed scalar blocks and the scalar kernel block; (D3) also vanishes. The remaining nonzero-spin block is

\[
I+iT_N,
\]

where \(T_N\) has kernel

\[
\frac\pi2 Q_{jJ}\!\left(n\cos(\pi t/2),\,|J|\cos(\pi s/2)\right)
\tag{D6}
\]

on the finite direct sum of ordinary \(L^2([0,1],dt)\) spaces. It is a real symmetric bounded kernel, hence compact self-adjoint. Therefore \(I+iT_N\) is invertible on that Hilbert space: its quadratic pairing has real part \(\|f\|^2\).

It is also invertible on the corresponding finite sum of continuous-function spaces. The operator is identity plus compact there. A continuous null vector is an \(L^2\) null vector and is zero, so the Fredholm alternative gives surjectivity and a bounded inverse. Consequently

\[
\mathcal P_N(0)=I\oplus(I+iT_N)
\tag{D7}
\]

is invertible on \(\mathcal Y_N\). When \(N=0\), the second summand is absent and the same conclusion is immediate.

All complex continuations in this argument concern an auxiliary finite-spin operator. They make no positivity assertion about censored seed measures or about a physical spectrum.

### A nonzero germ

Let \(G\in\mathcal Y_N\) have scalar coordinate one and all other coordinates zero. It represents \(g_b/\sqrt b\). Near \(b=0\), the scalar block of \(\mathcal P_N(b)\) is \(I+O(b)\), both mixed blocks are \(O(b)\), and its nonzero-spin block is \(I+iT_N+O(b)\). These estimates follow directly from (D3), (D4), and the analyticity of (D2). Hence

\[
V_N(b):=\mathcal P_N(b)^{-1}G
\]

is holomorphic near zero and satisfies, in the fixed Banach norm,

\[
(V_N(b))_0=1+O(b),
\qquad
(V_N(b))_j=O(b)\quad(j\ne0).
\tag{D8}
\]

The mass functional in these coordinates is holomorphic and bounded:

\[
\mathcal A_N(b)F
=-\int_0^1F_0(t)\frac{dt}{\sqrt t}
+2\sum_{0<|j|\le N}d(|j|)L_{|j|}(b)\int_0^1F_j(t)dt.
\tag{D9}
\]

Thus the normalized response

\[
D_N(b)=\mathcal A_N(b)\mathcal P_N(b)^{-1}G
\]

has the exact nonzero germ

\[
D_N(b)=-2+O(b),\qquad b\to0
\tag{D10}
\]

on the continued branch. For real \(b>N\), it equals \(d_b^{(N)}/\sqrt b\), where the superscript denotes the fixed spin set.

The analytic Fredholm theorem applies on the connected first quadrant, with the above neighborhood of zero and real intervals adjoined. The compact family is invertible near zero, so its inverse is meromorphic, with isolated poles. Equation (D10) proves that its response cannot vanish identically on any real interval \(b>N\).

For these real cutoffs, the compact Banach inverse agrees with the inverse of the corresponding Hilbert principal compression. This principal compression is strictly positive by the full \(P_b\) theorem, even if \(b>N+1\) and additional physical spins have deliberately been omitted in the auxiliary system. Every vector in \(\mathcal Y_N\) defines a Hilbert vector; any Banach null vector is therefore zero by positivity, and Fredholm index zero gives the inverse. The solution to input \(g_b\) lies in this Banach class by its equation and (D4). In particular, when \(N<b<N+1\), it is precisely the physical full-spin response (D1).

It follows that \(d_b\) is real analytic and has isolated zeros on each open interval \((N,N+1)\).

### Integer opening

It remains to exclude accumulation at an integer \(N\ge1\). On the upper side put \(s=\sqrt{b-N}\). The new-channel length has expansion

\[
L_N(N+s^2)=\sqrt{2/N}\,s+O(s^3).
\]

Its energy coordinate in (D2) is analytic in \(s^2\), and every old channel is analytic in \(b=N+s^2\). Therefore the full fixed-space operator and the mass functional are holomorphic in \(s\) near zero.

At \(s=0\), the new input-channel integration weights vanish. The operator has block form

\[
\begin{pmatrix}
P_{\rm old}&0\\
B&I
\end{pmatrix}.
\tag{D11}
\]

The lower-left block records the evaluation of old inputs at the new energy endpoint; it need not vanish. The old block is invertible because it is the positive compression at cutoff \(N\), with spins \(|j|<N\). Hence (D11) is invertible, and the response is holomorphic in \(s\) through zero. It cannot be identically zero in that neighborhood, since that would contradict the fixed-spin nonzero germ just proved for \(N\).

On the lower side the old spin system is analytic in \(b\) through \(N\), and its response likewise cannot vanish identically. Thus zeros cannot accumulate at an integer from either side. Combining this with the open-interval result proves the theorem.

### Consequence for the Schur limit

The relation between the two constant responses is exact wherever \(A_b\) is invertible:

\[
\mathfrak a_b(A_b^{-1}g_b)
=\frac{d_b}{1-12\langle g_b,P_b^{-1}g_b\rangle}.
\]

Therefore the only zeros of the earlier \(L_b=-\mathfrak a_b(A_b^{-1}g_b)\) are the locally finite zeros of \(d_b\), away from the unique exceptional cutoff of \(A_b\). The theta-reserve argument remains a valid way of handling those zeros, but the constant-compatible exterior formula is available at every other cutoff, including generic cutoffs proportional to \(a\).

This theorem gives no sign of \(d_b\) at large cutoff and no lower bound on its magnitude. The later [determinant and propagation argument](#quantitative-denominator-selection) supplies a quantitative lower bound at selected cutoffs. Pointwise positivity of the exterior Schur response remains separate from either zero-control result.

## Exact null seed and conditioning

The scalar-seed construction first excludes polynomial control of the full inverse. The fixed angular-window family below strengthens this to an exponential lower bound for both inverses. The scalar input restriction in the first construction does not restrict the output spins.

### Mellin identity

For scalar input and output, write

\[
q(t)=\sum_{n\ge1}\frac{\phi(n)}n\left[\cos\left(\frac{4\pi\sqrt t}{n}\right)-1\right],
\qquad Q_{00}(e,E)=q(eE).
\tag{N1}
\]

The original cosine-product formula reduces to (N1) by \(2(\cos^2x-1)=\cos2x-1\). Summing the quadratic bound at small argument and the uniform bound at large argument gives

\[
|q(t)|\le C\min(t,\sqrt t).
\tag{N2}
\]

With \(\mathcal Mg(s)=\int_0^\infty g(e)e^sde/e\), absolute integration in \(-1<\operatorname{Re}s<-1/2\) gives

\[
\begin{aligned}
m(s):=\mathcal Mq(s)
&=2(4\pi)^{-2s}\Gamma(2s)\cos(\pi s)
\frac{\zeta(-2s)}{\zeta(1-2s)}\\
&=2^{-2s}\frac{\zeta(-2s)}{\zeta(2s)}.
\end{aligned}
\tag{N3}
\]

Here \(\sum\phi(n)n^{-1+2s}=\zeta(-2s)/\zeta(1-2s)\); the final simplification is the zeta functional equation and gamma reflection/duplication. The standard functional equation is recorded in [DLMF §25.4](https://dlmf.nist.gov/25.4), version 1.2.7, released 15 June 2026, inspected 12 September 2026. There is no contour shift to a boundary containing a reciprocal-zeta problem.

Put

\[
A=2\pi\sqrt2,\quad x=A\sqrt e,\quad h(e)=\frac{x}{e^x-1},
\quad D=e\frac d{de},\quad P(s)=s^2(s^2-1/4),
\quad f(e)=-\frac{P(D)h(e)}{2\pi}.
\tag{N4}
\]

The expansion \(h=1-A\sqrt e/2+A^2e/12+O(e^2)\) shows that

\[
f(e)=-\frac{A^2}{32\pi}e+O(e^2),\qquad e\downarrow0.
\]

Thus \(f\ne0\). Differentiating \(h=x\sum_{n\ge1}e^{-nx}\) gives

\[
f(e)=O(e^{5/2}e^{-A\sqrt e}),\qquad e\to\infty.
\tag{N5}
\]

The Bose integral, integration by parts, and the same functional equation give

\[
\begin{aligned}
\mathcal Mh(s)&=2(8\pi^2)^{-s}\Gamma(2s+1)\zeta(2s+1)
=-2\pi\,2^{-s}\frac{\zeta(-2s)}{\sin\pi s},\\
F(s):=\mathcal Mf(s)&=2^{-s}\frac{\zeta(-2s)P(s)}{\sin\pi s}.
\end{aligned}
\tag{N6}
\]

The calculation first holds for \(\operatorname{Re}s>0\); the second identity continues to \(\operatorname{Re}s>-1\), where the actual Mellin integral of \(f\) is analytic. All apparent poles there are removable. Since \(P\) is even,

\[
m(s)F(-s)=-F(s),\qquad F(0)=F(1/2)=0.
\tag{N7}
\]

For \(-1<\operatorname{Re}s<-1/2\), the double integral for the Mellin transform of \(\int q(eE)f(E)dE/E\) is absolutely convergent: its absolute value factors into the finite weighted integrals of \(|q|\) and \(|f|\), using (N2) and (N5). Ordinary Mellin uniqueness proves

\[
\boxed{\int_0^\infty Q_{00}(e,E)f(E)\frac{dE}{E}=-f(e),\qquad e>0.}
\tag{N8}
\]

This exact identity requires no distributional contour shift.

### Full-spin null seed

Let \(d\nu(E)=f(E)dE/E\), a real signed measure with finite absolute moments of every nonnegative order. Its total mass is \(F(0)=0\). Define the scalar seed

\[
\psi(y)=\sqrt y\int_0^\infty e^{-2\pi Ey}d\nu(E).
\tag{N9}
\]

The zero mass and finite first absolute moment give \(\psi(y)=O(y^{3/2})\) as \(y\downarrow0\). Since \(f(E)=O(E)\) at zero, \(\psi(y)=O(y^{-1/2})\) as \(y\to\infty\). Therefore its ordinary incomplete Eisenstein sum

\[
U(\tau)=\sum_{\gamma\in\Gamma_\infty\backslash PSL(2,\mathbb Z)}\psi(\operatorname{Im}\gamma\tau)
\tag{N10}
\]

is absolutely convergent, smooth, modular, and \(O(y^{-1/2})\) in the cusp. To bound its nonidentity part directly, for \(y\ge1\) all nonidentity heights are at most \(1/y\), and

\[
\sum_{c\ge1}\sum_{d\in\mathbb Z}
\frac{y^{3/2}}{((cx+d)^2+c^2y^2)^{3/2}}
\le C\sum_{c\ge1}\frac1{c^2\sqrt y}
\le Cy^{-1/2}.
\]

Dropping the coprimality restriction only enlarges this bound. Thus \(U\in L^2(\Gamma\backslash\mathbb H)\), and \(U\) is globally bounded by modularity and cusp decay.

For completeness, the canonical primary inverse of (N10) agrees with the integrated canonical kernel. Fix \(M>0\), put \(m_R=\nu((0,R))\), and approximate by the compact mean-zero measures

\[
\nu_R=\mathbf1_{(0,R)}\nu-m_R\delta_M.
\tag{N11}
\]

Each combined seed has \(O(y^{3/2})\) small-height decay. In the half-plane where the regularized individual Poincaré series converge absolutely, integration against \(\nu_R\) agrees with the combined series. The latter is already absolutely convergent at the canonical parameter and in a neighborhood of it, so analytic continuation identifies its ordinary sum with the canonical compact-seed completion.

The differences \(\delta\nu_R=\nu_R-\nu\) have zero mass and \(\int(1+E)d|\delta\nu_R|\to0\). Once \(R>M\), their support lies in \(\{M\}\cup[R,\infty)\); hence their scalar seeds are bounded by

\[
\epsilon_R\min(y^{3/2},y^{-1/2}),\qquad\epsilon_R\to0.
\]

The preceding orbit bound then shows convergence of the ordinary completions, locally uniformly and in \(L^2\). On the primary-inverse side, the canonical kernel estimate

\[
|Q_{j0}(e,E)|\le C\sqrt{eE},\qquad e\ge|j|,
\tag{N12}
\]

holds uniformly in all output spins because the continued zeroth term vanishes for scalar input. It makes the induced measures of \(\delta\nu_R\) converge in absolute thermal variation at every positive temperature. Indeed \(\int\sqrt E\,d|\delta\nu_R|\to0\), and the remaining sum of \(\int_{|j|}^\infty\sqrt e\,e^{-2\pi ye}de/w_j(e)\) is finite. Scalar threshold atoms vanish because all these seed measures have zero mass. This proves the claimed identification without exchanging an unregularized individual seed sum with a noncompact signed integral.

In particular, (N8) says that the constant Fourier term of \(U\) is identically zero. Its scalar direct and induced continua cancel, and its scalar threshold atom is zero. Absolute self-unfolding now gives

\[
\|U\|_2^2
=\int_0^\infty\int_0^1\psi(y)\overline{U(x+iy)}\,\frac{dx\,dy}{y^2}
=0.
\tag{N13}
\]

The interchange is justified by global boundedness of \(U\): near zero the absolute integrand is \(O(y^{-1/2})\), and near infinity it is \(O(y^{-3})\). Thus \(U=0\). The uniqueness of Fourier and Laplace transforms of the ordinary thermally convergent inverse measures gives the full null-seed identity

\[
\boxed{
\int_0^\infty Q_{j0}(e,E)f(E)\frac{dE}{E}
=-\mathbf1_{j=0}f(e),\qquad e>|j|.
}
\tag{N14}
\]

This also explains why simply treating the scalar principal block as the full operator would have been insufficient: the vanishing of the other spin outputs is a separately proved Poincaré identity.

### Conditioning bound

Regard \(v_b\in\mathcal H_b\) as having only scalar component \(\mathbf1_{(0,b)}f\). It obeys \(\|v_b\|\to\|f\|_{L^2(de/e)}>0\). By (N14), the residual is entirely the omitted tail:

\[
((I+K_b)v_b)_j(e)
=-\int_b^\infty Q_{j0}(e,E)f(E)\frac{dE}{E}.
\]

Equations (N5) and (N12) imply

\[
|((I+K_b)v_b)_j(e)|
\le C\sqrt e\,T_b,
\qquad
T_b=\int_b^\infty E^{-1/2}|f(E)|dE
\le Cb^{5/2}e^{-A\sqrt b}.
\]

For nonzero \(j\),

\[
\int_{|j|}^b\frac{e\,de}{\sqrt{e^2-j^2}}=\sqrt{b^2-j^2},
\]

while the scalar integral equals \(b\). Summing over the \(O(b)\) included integer spins proves

\[
\|(I+K_b)v_b\|_{\mathcal H_b}
\le Cb\,T_b
\le Cb^{7/2}e^{-2\pi\sqrt{2b}},\qquad b\ge1.
\tag{N15}
\]

Self-adjointness now gives, for all sufficiently large \(b\),

\[
\boxed{
\operatorname{dist}(-1,\operatorname{spec}K_b)
\le Cb^{7/2}e^{-2\pi\sqrt{2b}}.
}
\tag{N16}
\]

At every such nonexceptional cutoff,

\[
\boxed{
\|(I+K_b)^{-1}\|_{\mathcal H_b\to\mathcal H_b}
\ge c b^{-7/2}e^{2\pi\sqrt{2b}}.
}
\tag{N17}
\]

Thus a polynomial Hilbert-space inverse bound is impossible even after selecting generic large cutoffs. This earlier scalar-null lower bound alone remains subexponential in \(b\) and does not exclude an upper bound \(e^{o(b)}\). The [fixed angular-window family](#fixed-angular-window-and-exponential-conditioning) below does exclude such an upper bound for both full inverses. Neither conditioning argument supplies a quantitative total-variation inverse estimate or a conclusion about the inverse applied to the particular low-band source. This conditioning estimate alone gives no sign information for a direct anchor or for the finite energy continuum. The [reference construction](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/gapped-continuous-reference.md#positive-scalar-anchor) separately obtains a positive anchor by adding a positive modular reserve. Its proportional-cutoff continuum signs remain unresolved.

The [cutoff-dependent null-family analysis](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/null-seed-concentration.md) tests a stronger estimate using the same absolute moment \(T_b\). For exact Laguerre null seeds of degree at most \(2N\), it proves \(T_b(f)\ge c b^{1/4}(N+1)^{-1/2}e^{-C\sqrt b}\|f\|\). Thus subexponential degree growth cannot produce an \(e^{-\gamma b}\) residual certificate by making the right side of the absolute-tail estimate (N15) that small. This is a lower bound on the omitted absolute moment, not on the actual residual after oscillatory cancellations. The finite-band compressions are not conjugated by the arithmetic dilation used in that proof.

### Complementary-tail Gram bound

Put \(A=2\pi\sqrt2\), and retain the fixed real scalar seed \(f\) in (N4). Differentiating its leading Bose term gives the sharper asymptotic

\[
f(E)=-\frac{A^5}{32\pi}E^{5/2}e^{-A\sqrt E}(1+O(E^{-1/2})).
\tag{N18}
\]

Indeed \(D=(x/2)\partial_x\), so the highest term of \(D^4(xe^{-x})\) is \(x^5e^{-x}/16\), and the \(-D^2/4\) term has lower degree. Terms of the Bose sum with index at least two are exponentially smaller with their first four derivatives.

The [full scalar estimate](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#scalar-kernel), equation (B7), now improves the quadratic test. Extend \(P=I+Q+12g\otimes g\) as a quadratic form to the exponentially decaying scalar functions used below. Every integral is absolutely convergent by (N2), (N5), and \(F(1/2)=0\). This notation does not assert a bounded operator on an unbounded energy band. Let \(v_b=\mathbf1_{(0,b)}f\), \(w_b=\mathbf1_{(b,\infty)}f\), with zero nonzero-spin components. The full null identity and the zero scalar moment give \(Pf=0\). Pairing first with \(v_b\) and then with \(w_b\) gives

\[
0<\langle v_b,P_bv_b\rangle
=\mathcal P(w_b,w_b).
\tag{N19}
\]

Here \(v_b\in\mathcal H_b\), while \(w_b\in L^2((b,\infty),dE/E)\) has unbounded support. The mixed scalar form is absolutely convergent, so its identities remain legitimate despite the jumps at the cutoff. Strict positivity is the existing finite-band theorem and \(v_b\ne0\).

Writing \(R_{00}=Q_{00}+12\sqrt{eE}\), (B7) implies, for \(e,E\ge b\ge1\),

\[
|R_{00}(e,E)|\le C(eE)^{1/4}\log(2+eE).
\]

The exponential tail estimates are

\[
\begin{aligned}
\|w_b\|^2&\le C b^{9/2}e^{-2A\sqrt b},\\
I_0(b):=\int_b^\infty E^{-3/4}|f(E)|\,dE
&\le C b^{9/4}e^{-A\sqrt b},\\
I_1(b):=\int_b^\infty E^{-3/4}|f(E)|\log(2+E)\,dE
&\le C b^{9/4}\log(2+b)e^{-A\sqrt b}.
\end{aligned}
\]

They follow by \(x=\sqrt E\) and elementary exponential-tail integration. Since \(\log(2+eE)\le\log(2+e)+\log(2+E)\), (N19) therefore gives

\[
0<\langle v_b,P_bv_b\rangle
\le \|w_b\|^2+2C I_0(b)I_1(b)
\le C b^{9/2}\log(2+b)e^{-2A\sqrt b}.
\tag{N20}
\]

As \(\|v_b\|\to\|f\|>0\), the Rayleigh variational principle yields the stronger conditioning lower bound for the positive operator

\[
\boxed{\|P_b^{-1}\|\ge c\,b^{-9/2}[\log(2+b)]^{-1}e^{4\pi\sqrt{2b}}.}
\tag{N21}
\]

This is a lower bound, not an upper estimate, and it concerns \(P_b^{-1}\). The previously retained (N17) concerns \((I+K_b)^{-1}\). No bound for the latter is inferred just by comparing rank-one quadratic forms. The exponent in this scalar-null estimate remains sublinear in \(b\); the distinct thermal family below gives (N24) for both inverses.

### Null-direction source overlap

Now take the [actual proportional source](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#actual-proportional-cutoff-source) \(\rho_L\), \(b=\kappa a\), and \(S_a,A_\kappa\) from (P1), with fixed \(\kappa\in[1/400,1/200]\). Because \(v_b\) is scalar,

\[
\langle\rho_L,v_b\rangle
=\int_0^b f(E)\,d\nu_{a,0}(E).
\]

The total-variation error (B9) changes this pairing by at most \(C a^L e^{S_a/2}\), since \(f\) is bounded. On the scalar central region \(E\ge b/2\), (N18) gives, with \(t=b-E\),

\[
\left|\frac{f(b-t)}{f(b)}\right|
\le C\exp\!\left(\frac{A\sqrt2}{\sqrt b}\,t\right).
\]

The fixed-strip ratio tends to one. Multiplication by the packet domination \(C e^{-\lambda_\kappa t}\) makes the scaled integrand uniformly integrable for large \(a\). The region \(E<b/2\) has at most a polynomial times \(e^{S_a/\sqrt2}\) total mass; after division by \(e^{S_a}|f(b)|/a\) it tends to zero. Dominated integration of (P1), including the scalar weight \(1/E\), consequently proves

\[
\boxed{
\langle\rho_L,v_b\rangle
\sim \frac{A_\kappa}{2\pi\sqrt\kappa\,a}\,e^{S_a}f(b)
\sim-\frac{A_\kappa A^5\kappa^2}{64\pi^2}
a^{3/2}e^{S_a-A\sqrt{\kappa a}}.
}
\tag{N22}
\]

In particular this actual source pairing is eventually strictly negative. It is exponentially small relative to the source norm: (P2) and \(\|v_b\|\to\|f\|>0\) imply normalized magnitude of order \(a^{7/4}e^{-A\sqrt{\kappa a}}\), with a positive fixed constant depending on \(\kappa\).

Finally the dual variational formula (R4), tested on this one \(v_b\), and (N20) imply

\[
\boxed{J_b(\rho_L)\ge
c_\kappa\frac{e^{2S_a}}{a^{3/2}\log(2+a)}.}
\tag{N23}
\]

The exponentials \(e^{-2A\sqrt b}\) from the squared overlap and tail energy cancel in this certified lower estimate. Relative to \(\|\rho_L\|^2\asymp e^{2S_a}a^{-1/2}\), the displayed lower bound is only of order \(1/(a\log a)\). Thus it does not force source amplification. Because (N20) is an upper estimate for the denominator, this observation is not an upper bound on the actual Rayleigh quotient and does not exclude much larger \(J_b(\rho_L)\). It also estimates neither \(J_b((P_b-I)\rho_L)\) nor the threshold quotient or exterior continuum sign. Its role is to quantify exactly what the already exhibited fixed null direction presently certifies for the particular source, while improving the positive operator's conditioning lower bound.

### Fixed angular window and exponential conditioning

For the accepted full-spin operators \(P_b=I+K_b+12g_bg_b^*>0\) and \(A_b=I+K_b\), both inverses obey

\[
\boxed{
\liminf_{b\to\infty}\frac{\log\|P_b^{-1}\|}{b}\ge4\pi,
\qquad
\liminf_{b\to\infty}\frac{\log\|A_b^{-1}\|}{b}\ge4\pi.}
\tag{N24}
\]

These are full Hilbert-operator norm bounds. The second uses two independent thermal null vectors and the fact that \(A_b\) is a rank-one subtraction from the positive \(P_b\). The unique exceptional-cutoff theorem ensures that \(A_b\) is invertible for every \(b\ge1/4\). Both bounds exclude subexponential full-inverse estimates; they give no source-specific or exterior-continuum sign conclusion.

#### Two fixed thermal crossing nulls

Choose fixed heights

\[
0<y_0<y_2<y_*<1.
\]

Choose \(0<\epsilon<1/2\) sufficiently small that, for each \(y\in\{y_0,y_2,y_*\}\),

\[
\frac{y}{\epsilon^2+y^2}>y_*.
\tag{N25}
\]

This is possible because \(1/y>1>y_*\). Fix a nonnegative real even \(p\in C_c^\infty((-\epsilon,\epsilon))\) with integral one. There is no cutoff dependence in \(p\) or the heights. Its Fourier coefficients

\[
\widehat p(j)=\int p(x)e^{2\pi ijx}dx
\]

are real, even, and Schwartz: \(|\widehat p(j)|\le C_N(1+|j|)^{-N}\) for every \(N\), by repeated integration by parts. Also \(\widehat p(0)=1\).

Write \(S(x+iy)=x_y'(x)+iY_y(x)\), where \(x_y'=-x/(x^2+y^2)\) and \(Y_y=y/(x^2+y^2)\). For each physical \(E\ge|j|\), define

\[
U_{y,j}(E)=\int_{-\epsilon}^{\epsilon}p(x)
\left[
\sqrt y\,e^{-2\pi yE+2\pi ijx}
-\sqrt{Y_y(x)}e^{-2\pi Y_y(x)E+2\pi ijx_y'(x)}
\right]dx.
\]

This is real and even in \(j\) by reflection in \(x\). Set

\[
\tau(y)=U_{y,0}(0),
\qquad
f^{(k)}=U_{y_k}-\frac{\tau(y_k)}{\tau(y_*)}U_{y_*},
\qquad k=0,2.
\tag{N26}
\]

Condition (N25) and nonnegativity of \(p\) imply \(\tau(y_*)<0\), so this is well defined. Both scalar components vanish at zero and are \(O(E)\). Each individual crossing difference has zero \(g\)-moment, because

\[
\sqrt y\int_0^\infty E^{-1/2}e^{-2\pi yE}dE=1/\sqrt2
\]

for both the original thermal point and its \(S\)-image.

To prove the null identity with its exact threshold term, fix an uncensored input \((e,j)\), \(e>|j|\). The canonical completion has the ordinary thermal expansion

\[
\mathcal P_{e,j}(z)
=\sqrt y e^{-2\pi ey+2\pi ijx}+c_j\sqrt y
+\sqrt y\sum_J e^{2\pi iJx}
\int_{|J|}^\infty Q_{Jj}(E,e)e^{-2\pi yE}\frac{dE}{w_J(E)},
\]

where \(c_0=-1\) and \(c_j=2d(|j|)\) for \(j\ne0\). Apply the signed spatial crossing functional defining \(f^{(k)}\) to this equality. Its value on the modular left side is zero. On the right, the direct term gives \(f_j^{(k)}(e)\), and the scalar threshold atom gives exactly \(c_j f_0^{(k)}(0)=0\). Reciprocity of \(Q\) gives

\[
0=f_j^{(k)}(e)+c_j f_0^{(k)}(0)
+\sum_J\int_{|J|}^\infty Q_{jJ}(e,E)f_J^{(k)}(E)\frac{dE}{w_J(E)}.
\]

All thermal sums and integrals converge absolutely and uniformly over the fixed compact set of spatial points. The full joint bound \(|Q_{jJ}(e,E)|\le C(|jJ|+\sqrt{eE})\) controls the exponential tails; scalar input has \(Q_{j0}(e,E)=O(E)\) at zero. Thus no scalar-axis distribution or unproved spectral interchange is left in the identity. Including the zero \(g\)-moment proves, on every open physical output sector,

\[
A f^{(k)}=0,
\qquad \langle g,f^{(k)}\rangle=0,
\qquad P f^{(k)}=0.
\tag{N27}
\]

These are absolutely convergent integral identities, not a claim that the full untruncated operator is bounded. The ordinary Hilbert norms and all polynomially weighted primary moments are finite. Compact approximation at energy infinity, the scalar origin and nonzero-spin edges justifies all quadratic-form identities below.

Put \(\alpha_k=2\pi y_k\), \(\beta=2\pi y_*\). By (N25), all transformed terms have height greater than \(y_*\); the direct balancing term has height exactly \(y_*\). Thus, uniformly for every physical \(E\ge|j|\),

\[
f_j^{(k)}(E)=\sqrt{y_k}e^{-\alpha_k E}\widehat p(j)
+O(e^{-\beta E}),\qquad \beta>\alpha_2>\alpha_0.
\tag{N28}
\]

The implicit constant is independent of \(j,E,b\). The two vectors are linearly independent: their scalar components have nonzero leading coefficients and distinct slow exponential rates \(\alpha_0,\alpha_2\).

#### Tail estimate with every physical endpoint

Let \(f_H=\mathbf1_{E>b}f\) and \(f_L=\mathbf1_{E<b}f\), retaining the physical condition \(E\ge|j|\) in every spin. For one vector with slow rate \(\alpha\), define

\[
M_1(f_H)=\sum_j|j|\int_{\max(b,|j|)}^\infty |f_j(E)|\frac{dE}{w_j(E)},
\qquad
M_{1/2}(f_H)=\sum_j\int_{\max(b,|j|)}^\infty
\sqrt E|f_j(E)|\frac{dE}{w_j(E)}.
\]

We prove uniformly for real \(b\ge2\), including all integer openings,

\[
\boxed{
\|f_H\|^2\le Cb^{-1}e^{-2\alpha b},
\qquad M_1(f_H)\le Cb^{-1}e^{-\alpha b},
\qquad M_{1/2}(f_H)\le Cb^{-1/2}e^{-\alpha b}.}
\tag{N29}
\]

For the leading term in (N28), split the spins at \(|j|=b/2\). In the first part, \(w_j(E)\ge(\sqrt3/2)E\) for all \(E\ge b\), with the scalar convention \(w_0(E)=E\). Therefore the norm contribution is bounded by \(Cb^{-1}e^{-2\alpha b}\sum_j|\widehat p(j)|^2\); the first-spin moment by \(Cb^{-1}e^{-\alpha b}\sum_j|j\widehat p(j)|\); and the half-energy moment by \(Cb^{-1/2}e^{-\alpha b}\sum_j|\widehat p(j)|\). All three sums converge.

For \(b/2<|j|\le b\), write \(E=b+t\). Since \(E^2-j^2\ge bt\), for each fixed \(c>0\) and nonnegative fixed \(m\),

\[
\int_b^\infty\frac{E^m e^{-cE}}{\sqrt{E^2-j^2}}dE
\le C_{c,m}b^{m-1/2}e^{-cb}.
\tag{N30}
\]

This includes \(j=b\) exactly; its square-root singularity is integrable. The sum of \(|j|^n|\widehat p(j)|\), or \(|j|^n|\widehat p(j)|^2\), over this spin range is smaller than every inverse power of \(b\). Thus these terms obey (N29). For \(|j|>b\), put \(E=|j|+t\) and use \(E^2-j^2\ge|j|t\). The analogous estimate is \(C|j|^{m-1/2}e^{-c|j|}\); the Schwartz coefficients and exponential summation again imply (N29).

The remainder in (N28) need not be Schwartz in \(j\). Its uniform energy envelope suffices. The same two endpoint estimates, now summing all \(1\le|j|\le b\) without a Fourier weight and then \(|j|>b\), give

\[
\sum_{j\ne0}|j|^n\int_{\max(b,|j|)}^\infty
\frac{E^m e^{-cE}}{\sqrt{E^2-j^2}}dE
\le C_{c,m,n}b^{m+n+1/2}e^{-cb}.
\tag{N31}
\]

The scalar integral contributes at most \(Cb^{m-1}e^{-cb}\). Use (N31) with \(c=\beta\) for the moments and \(c=2\beta\) for the squared norm. Every resulting polynomial is absorbed by the fixed gap \(\beta-\alpha>0\). The norm cross term is controlled by Cauchy–Schwarz. This completes the proof of (N29) uniformly across spin births, with no bound depending on the distance from \(b\) to an integer.

#### Positive inverse lower bound

Write \(\mathcal B_Q\) for the double integral against the full reciprocal kernel \(Q\), and \(\mathcal B_P(v,v)=\|v\|^2+\mathcal B_Q(v,v)+12|\langle g,v\rangle|^2\). The full joint kernel estimate implies for any such tail

\[
|\mathcal B_Q(f_H,f_H)|
\le C[M_1(f_H)^2+M_{1/2}(f_H)^2],
\qquad
|\langle g,f_H\rangle|\le M_{1/2}(f_H).
\]

Hence (N29) gives

\[
0\le\mathcal B_P(f_H,f_H)
\le Cb^{-1}e^{-2\alpha b}.
\tag{N32}
\]

Pairing \(Pf=0\) with \(f_L\) and with \(f_H\), and using symmetry of the absolutely convergent mixed form, gives \(\langle f_L,P_bf_L\rangle=\mathcal B_P(f_H,f_H)\). The disjoint restrictions share no identity delta. Taking \(f=f^{(0)}\), one has \(\|f_L\|\to\|f\|>0\), so the Rayleigh variational principle yields

\[
\boxed{\|P_b^{-1}\|\ge c b e^{2\alpha b}
=c b e^{4\pi y_0b}.}
\tag{N33}
\]

The constants depend on the one fixed test, not on \(b\).

#### Two-dimensional test for the indefinite inverse

Use both fixed independent vectors from (N26), with \(\alpha_0<\alpha_2\). Their low restrictions remain linearly independent for all sufficiently large \(b\): their ordinary two-by-two Gram matrix converges to the positive definite Gram matrix of the full vectors. Thus for every real or complex coefficient pair \(c=(c_0,c_2)\),

\[
\left\|c_0f_L^{(0)}+c_2f_L^{(2)}\right\|^2\ge c_*|c|^2.
\]

The same combination is a full null vector before restriction. Applying the tail estimates and (N32), or their polarized Cauchy bounds, gives

\[
\left\langle c_0f_L^{(0)}+c_2f_L^{(2)},
P_b(c_0f_L^{(0)}+c_2f_L^{(2)})\right\rangle
\le C|c|^2b^{-1}e^{-2\alpha_0b}.
\tag{N34}
\]

Let \(V_b\) be this two-dimensional subspace. Since \(A_b=P_b-12g_bg_b^*\le P_b\), its Rayleigh quotient on \(V_b\) is at most \(Cb^{-1}e^{-2\alpha_0b}\). The operators are self-adjoint compact perturbations of the identity. The second min–max value of \(A_b\), in increasing order below its essential spectral point one, consequently satisfies

\[
\lambda_2(A_b)\le Cb^{-1}e^{-2\alpha_0b}<1
\]

for large \(b\), so the relevant two discrete eigenvalues exist. A rank-one subtraction from a strictly positive operator has at most one nonpositive direction: on \(g_b^\perp\), the quadratic form of \(A_b\) equals that of \(P_b\). Thus \(\lambda_2(A_b)>0\), using the known invertibility for \(b\ge1/4\). It follows that

\[
\boxed{
\|A_b^{-1}\|\ge\frac1{\lambda_2(A_b)}
\ge cb e^{2\alpha_0b}=cb e^{4\pi y_0b}.}
\tag{N35}
\]

This argument does not infer an eigenvalue from a small indefinite quadratic form of a single vector; the two-dimensional test and the rank-one bound on the nonpositive index are essential.

Finally \(y_0\) can be any fixed number below one, with \(y_2,y_*\) and \(p\) chosen afterward and then held fixed while \(b\to\infty\). Equations (N33) and (N35) give lower logarithmic rates \(4\pi y_0\) for every such choice. Taking the supremum over fixed \(y_0<1\) proves (N24). No cutoff-dependent angular width or source packet enters this conditioning argument. It supplies no estimate for a chosen source or threshold quotient and no continuum sign.

## Actual-source Gram representation

### Local Riesz lift

Use the accepted positive kernel and conventions

\[
P_b=I+K_b+12|g_b\rangle\langle g_b|>0,
\qquad g_0(e)=\sqrt e,\quad g_j(e)=0\quad(j\ne0),
\]

\[
\mathcal H_b=\bigoplus_{|j|<b}L^2((|j|,b),de/w_j(e)).
\]

Let \(\mathcal D=\bigcup_b\mathcal D_b\), where each \(\mathcal D_b\) is the smooth compactly supported test domain in (G6). Compression consistency defines a positive definite inner product

\[
(f,h)_{\mathcal G}=\langle f,P_Bh\rangle_{\mathcal H_B}
\tag{R1}
\]

for any common band \(B\) containing the two supports. Let \(\mathcal G\) be its completion. This is an abstract Gram completion; (G9) embeds it isometrically in the closure of the corresponding discrete-plus-continuous spectral feature range. No point-energy evaluation vector is assumed.

For each finite \(b\), inclusion of tests extends to a bounded map \(E_b:\mathcal H_b\to\mathcal G\) with

\[
E_b^*E_b=P_b.
\tag{R2}
\]

Strict positivity of \(P_b\) makes the range of \(E_b\) closed. Given any source \(r_b\in\mathcal H_b\), the unique minimum-norm vector \(V\in\mathcal G\) satisfying \(E_b^*V=r_b\) is

\[
V_b=E_bP_b^{-1}r_b,
\qquad
\|V_b\|_{\mathcal G}^2
=J_b(r):=\langle r_b,P_b^{-1}r_b\rangle.
\tag{R3}
\]

Indeed (R2) verifies the equation. Every other solution differs by a vector in \(\ker E_b^*=(\operatorname{ran}E_b)^\perp\), so Pythagoras proves minimality. In particular the relevant source-specific norm is exactly \(J_b\); bounded inversion at a fixed cutoff already gives this local Riesz vector.

If \(r\) is one fixed source compatible under restriction, then

\[
J_b(r)=\sup_{0\ne f\in\mathcal H_b}
\frac{|\langle r_b,f\rangle|^2}{\langle f,P_bf\rangle}
\tag{R4}
\]

is nondecreasing. A finite-norm \(V\in\mathcal G\) representing \(r\) on every compact test exists if and only if \(\sup_bJ_b(r)<\infty\). The forward implication is Cauchy–Schwarz. Conversely (R4) makes the linear functional continuous on the dense test union, and Riesz representation on its completion supplies \(V\). This statement uses one fixed source as \(b\) varies, with its preprocessing frozen. Changing preprocessing creates the explicit source jumps already retained in the [cutoff-response note](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md).

### Global actual-source obstruction

Fix one sufficiently large allowed value \(a=100K/31\), so the positive censored-pair baseline \(C_a\) has the bound in the [reference construction](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/gapped-continuous-reference.md#positive-censored-pair), equation (24). Fix any finite compact uncensored preprocessing measure \(\mu\). The actual continuum source is

\[
r_j(e)=q_{C_a,j}(e)-q_{\mu,j}(e),
\tag{R5}
\]

with all direct atoms and scalar threshold atoms kept separately. This includes the prescribed finite theta-atom subtraction at any one chosen proportional cutoff. The signs of \(\mu\) do not matter to the estimate.

The exact scalar-input/scalar-output identity is

\[
Q_{00}(e,E)=\sum_{s\ge1}\frac{\phi(s)}s
\left[\cos\!\left(\frac{4\pi\sqrt{eE}}s\right)-1\right]\le0,
\qquad e,E>0.
\tag{R6}
\]

The series converges absolutely at each positive \(e,E\), and each term is nonpositive. Choose once and for all a nonnegative \(\psi\in C_c^\infty((0,1))\) with \(\int\psi=1\), and define the scalar-only test

\[
(f_R)_0(e)=\sqrt e\,\psi(e-R),\qquad R>1.
\]

It lies in every sufficiently large \(\mathcal D_B\), including when other integer-spin sectors have entered; those components are exactly zero. Its ordinary norm and scalar pairing are

\[
\|f_R\|_{\mathcal H_B}^2=\int_0^1\psi(t)^2dt,
\qquad \langle g_B,f_R\rangle=1.
\]

Since \(f_R\ge0\), (R6) gives the uniform positive-Gram upper bound

\[
0<\|f_R\|_{\mathcal G}^2
=\langle f_R,P_Bf_R\rangle
\le C_\psi:=\int_0^1\psi(t)^2dt+12.
\tag{R7}
\]

This does not claim that \(P_B\) preserves positive functions. Only the sign of the explicit scalar quadratic kernel is used.

On the other hand, reference equations (24) and (8) give

\[
q_{C_a,0}(e)\ge c_*a^{-3/2}
e^{2\pi\sqrt{(59/100)ae}},
\qquad
|q_{\mu,0}(e)|\le C_\mu\sqrt e.
\tag{R8}
\]

Here the arithmetic zeroth term vanishes at scalar output. All constants may depend on the one fixed source; \(c_*\) itself is uniform in the accepted baseline theorem. Hence

\[
\begin{aligned}
\langle r_B,f_R\rangle
&=\int_0^1\frac{r_0(R+t)}{\sqrt{R+t}}\psi(t)dt\\
&\ge\frac{c_*a^{-3/2}}{\sqrt{R+1}}
e^{2\pi\sqrt{(59/100)aR}}-C_\mu
\longrightarrow+\infty.
\end{aligned}
\tag{R9}
\]

Equations (R7) and (R9) prove that the actual-source functional is unbounded on the global Gram completion. In particular:

**There is no vector of finite global Gram norm that represents the actual preprocessed continuum on every compact uncensored energy test.**

This is stronger than a failure of one choice of continued spectral coefficients: it is independent of any termwise spectral continuation or branch choice. Any finite constant modular reserve changes the scalar numerator by a constant multiple of \(\sqrt e\), which only changes the constant on the right of (R9). The same conclusion remains valid.

Equivalently, the local source costs (R3) tend to infinity when the band grows at fixed \(a\) with this fixed preprocessing. Quantitatively, taking \(R=B-1\) in (R4), for all sufficiently large \(B\),

\[
J_B(r)\ge\frac1{C_\psi}
\left[
\frac{c_*a^{-3/2}}{\sqrt B}
e^{2\pi\sqrt{(59/100)a(B-1)}}-C_\mu
\right]^2.
\tag{R10}
\]

The bracket is taken positive by increasing \(B\). This is a fixed-source statement, not a lower bound on inverse amplification relative to the already exponential size of the source. It does not show that the costs are unusually large at \(b=\kappa a\), and it does not rule out a useful local Riesz estimate whose representing vector depends on that chosen band.

### Formal censored feature

A separate spectral calculation identifies why the naive continued vacuum feature is not a finite vector. It is weaker in scope than the branch-free argument above, but records the failure of the proposed feature assignment explicitly.

For an even \(L^2\)-normalized joint Hecke–Maass form with parameter \(r\), use the primary feature

\[
v_{u,j}(E)=\rho_u(j)\cos(r\operatorname{arcosh}(E/|j|)),
\qquad j\ne0,\quad v_{u,0}=0.
\]

For completeness, the required Hecke and Fourier estimates admit an elementary proof in the normalization of (G7). The normalized Hecke correspondence is

\[
T_nu(z)=\frac1{\sqrt n}\sum_{ad=n}\sum_{b\bmod d}u((az+b)/d).
\]

It has \(\sigma_1(n)\) branches and is self-adjoint: reversing the finite correspondence replaces an integral determinant-\(n\) matrix by its adjugate, again an integral determinant-\(n\) matrix, while hyperbolic area is invariant under its projective map. This is the finite-cover unfolding argument and does not assert that an individual branch defines an operator on the quotient. Thus \(U_n=\sqrt n\,T_n/\sigma_1(n)\) is positive, unital and preserves the area integral. Its finite average satisfies \(|U_nu|^2\le U_n|u|^2\). Integration gives \(\|U_n\|_{2\to2}\le1\), proving \(|\lambda_u(n)|\le\sigma_1(n)/\sqrt n\le d(n)\sqrt n\).

Taking the Fourier coefficient of index one in \(T_nu=\lambda_u(n)u\) gives the coefficient identity below. Explicitly, the sum over \(b\bmod d\) forces the original index to be \(d\ell\). An output index one then forces \(a=\ell=1,d=n\), and the prefactor \(n^{-1/2}d\sqrt{a/d}\) is exactly one. Hence

\[
\rho_u(n)=\lambda_u(n)\rho_u(1),
\qquad |\lambda_u(n)|\le d(n)\sqrt n.
\tag{R11}
\]

Put \(y_0=\sqrt3/2\). The usual fundamental domain is contained in \(\{|x|\le1/2,y\ge y_0\}\). Since \(u\) has norm one and is even, Parseval on that enclosing strip gives

\[
1\le2|\rho_u(1)|^2\sum_{n\ge1}|\lambda_u(n)|^2
\int_{y_0}^\infty |K_{ir}(2\pi ny)|^2\frac{dy}{y}.
\]

The directly inspected integral representation [DLMF 10.32.9](https://dlmf.nist.gov/10.32.E9) gives

\[
K_{ir}(x)=\int_0^\infty e^{-x\cosh t}\cos(rt)dt,
\qquad
|K_{ir}(x)|\le K_0(x)\le\sqrt{\frac\pi{2x}}e^{-x},
\]

where the last inequality uses \(\cosh t\ge1+t^2/2\). Consequently

\[
1\le2|\rho_u(1)|^2\sum_{n\ge1}d(n)^2n
\int_{\sqrt3/2}^\infty K_0(2\pi ny)^2\frac{dy}{y}
=C_0|\rho_u(1)|^2,
\tag{R12}
\]

where \(C_0<\infty\). For an explicit convergence check,

\[
\int_{y_0}^\infty K_0(2\pi ny)^2\frac{dy}{y}
\le\frac{e^{-4\pi ny_0}}{16\pi n^2y_0^2},
\]

so even the elementary bound \(d(n)\le n\) is sufficient. Thus \(|\rho_u(1)|\ge c_0:=C_0^{-1/2}>0\) uniformly. This uses no Ramanujan hypothesis or symmetric-square estimate. Infinitely many even forms with unbounded parameters follow from [Lindenstrauss–Venkatesh, arXiv:math/0503724v1, §2, Proposition 2](https://arxiv.org/pdf/math/0503724v1), with the identification of even modular forms on page 2. Both this fixed arXiv version and the DLMF integral representation were directly inspected on 12 September 2026; the independent review checked them again.

At fixed \(a>2\), the vacuum four-null combination has seed points \((-a,0),(1-a,1),(1-a,-1),(2-a,0)\), with signs \(+,-,-,+\). Continuing the identical spin \(\pm1\) functions coherently on the upper branch gives

\[
V_u^{\rm vac}=-2\rho_u(1)\cos(r(A+i\pi)),
\qquad A=\operatorname{arcosh}(a-1)>0.
\]

The lower coherent branch has the same modulus. Since \(|\cos(x+iy)|^2=\cos^2x+\sinh^2y\),

\[
|V_u^{\rm vac}|\ge2|\rho_u(1)|\sinh(\pi r).
\tag{R13}
\]

The actual censored pair has \(E_0/K=1/31\). On the standard upper or lower continuation without added windings, its feature has magnitude at most

\[
2d(K)\sqrt K\,|\rho_u(1)|\cosh(\theta r),
\qquad \theta=\arccos(1/31)<\pi/2.
\]

Every fixed uncensored preprocessing atom has \(E\ge|J|\), so its feature is at most \(d(|J|)\sqrt{|J|}|\rho_u(1)|\) times its absolute multiplicity; scalar atoms contribute zero in this cuspidal calculation. The finite list therefore contributes in total at most

\[
C_{a,\mu}|\rho_u(1)|e^{\theta r}.
\tag{R14}
\]

Consequently the actual finite formal assignment satisfies, for all sufficiently large \(r\) at this fixed \(a,\mu\),

\[
|V_u^{\rm actual}|\ge|\rho_u(1)|\sinh(\pi r),
\qquad
h(r)|V_u^{\rm actual}|^2
\ge\pi c_0^2\frac{\sinh(\pi r)}r\longrightarrow\infty,
\tag{R15}
\]

where \(h(r)=\pi/(r\sinh\pi r)\). The positive cusp sum diverges without use of the continuous spectrum.

This formal calculation is deliberately narrower than (R7)–(R9). The canonical full kernel \(Q\) is entire in input energy, whereas the individual spectral feature has nontrivial continuation at \(E=-|J|\). A divergent positive feature sum cannot be identified termwise with that canonical continuation. Ordinary point-energy seeds also lie outside the dense Gram test domain. Equations (R13)–(R15) reject the proposed naive finite-norm assignment; equations (R7)–(R9) independently reject every bounded global representative of the actual continuum functional.

### Local sign criterion

At one nondegenerate cutoff, retain \(R=Q+12gg^*\), the actual threshold datum \(D\), and

\[
y=P_b^{-1}g_b,\qquad H_b=\mathfrak a_b(y)\ne0,
\qquad
\lambda=\frac{\mathfrak a_b(P_b^{-1}r_b)-D}{H_b}.
\]

The solved interior vector is \(f=P_b^{-1}(r_b-\lambda g_b)\), and the exterior numerator is

\[
q_b(z)=r(z)-\lambda g(z)-R_{zL}f.
\tag{R16}
\]

For a fixed exterior point, including the continuous weighted limit at a nonzero-spin edge, \(R_{Lz}\in\mathcal H_b\). Therefore the exact local source-specific Cauchy–Schwarz estimate is

\[
|q_b(z)-r(z)+\lambda g(z)|^2
\le D_b(z)\,J_b(r-\lambda g),
\qquad
D_b(z)=\langle R_{Lz},P_b^{-1}R_{Lz}\rangle.
\tag{R17}
\]

It would suffice for continuum positivity to show

\[
r(z)-\lambda g(z)>\sqrt{D_b(z)J_b(r-\lambda g)}
\]

at every exterior point, with separate treatment of the direct and threshold atoms. This is only an exact criterion: neither factor on the right has been bounded at \(b=\kappa a\). For each fixed finite \(\lambda\), (R9) precludes replacing the source factor \(J_b(r-\lambda g)\) by a bounded global actual-source norm. A bound on the uncensored response-column factor \(D_b(z)\) requires its own argument. Also \(\mathfrak a_b\) is unbounded in the ordinary Hilbert topology and is used here only on the admitted response-column mass domain, as proved in the [cutoff-response note](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md). Thus the threshold quotient does not arise from an ordinary bounded Hilbert-space constraint without an additional domain argument.

The useful surviving target is a bound for the actual finite-band minimum lift, or a controlled approximate lift whose defect is measured in the dual Gram norm. Global Gram positivity by itself provides neither a sign nor such a quantitative local estimate.

### Exact source identity

Use the threshold coefficients \(c_0=-1\) and \(c_J=2d(|J|)\) for \(J\ne0\). The threshold-compatible exterior kernel already defined in the [cutoff-response note](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md) is

\[
T_b(z,p)=S_b(z,p)+\frac{\eta_{g,b}(z)\zeta_b(p)}{H_b},
\]

where \(S_b=R-R_{\cdot L}P_b^{-1}R_{L\cdot}\), \(\eta_{g,b}=g-R_{\cdot L}P_b^{-1}g_b\), and \(\zeta_b(p)=c_J-\mathfrak a_b(P_b^{-1}R_{Lp})\). Initially let \(p=(E,J)\) be uncensored. Expanding \(R_{Lp}=Q_{Lp}+12g(p)g_b\) in both terms cancels every occurrence of \(g(p)\), giving

\[
\boxed{
T_b(z,p)=Q(z,p)-R_{zL}P_b^{-1}Q_{Lp}
+\frac{\eta_{g,b}(z)}{H_b}
\left[c_J-\mathfrak a_b(P_b^{-1}Q_{Lp})\right].}
\tag{R18}
\]

For each fixed input spin \(J\), (R18) is entire in the input energy \(E\). On compact complex input sets the scalar output of \(Q_{Lp}\) is uniformly \(O(e)\), and every nonzero-spin row is uniformly bounded up to its finite-band endpoint. These estimates give holomorphic dependence in \(\mathcal H_b\). The inverse \(P_b^{-1}\) is fixed. Finally, if \(x=P_b^{-1}Q_{Lp}\), the equation \(x=Q_{Lp}-R_bx\) and the admitted bound \(R_b:\mathcal H_b\to L^1(de/w)\) show that its finite mass and threshold pairing are also locally bounded and holomorphic in the input parameter. One can equivalently take contour integrals in that equation; boundedness of the mass map permits passing them through. Thus the entire continuation of (R18) has no hidden scalar square-root branch. Real input energy gives real values. There is no claim of entire output energy: \(\eta_g(z)\) retains its scalar \(\sqrt e\) term.

Let the finite signed list \((m_i,p_i)\) consist of the vacuum four-null rows, the two censored-pair rows, and the negative of every prescribed positive-energy low theta atom whose Poincare completion was subtracted. Then

\[
r(z)=\sum_i m_iQ(z,p_i),
\qquad D=\sum_i m_i c_{J_i}+6.
\tag{R19}
\]

To check the constant, the vacuum four rows contribute \(-1-2-2-1=-6\), the censored pair contributes \(4d(K)\), and the original \(6\Theta\) contributes its separate threshold mass \(+6\). That original threshold atom is not included in the positive-energy preprocessing list. Removing an atom changes both sides by \(-m c_J\). The theta continuum itself is zero. Every direct atom remains separate from the displayed continuum numerator.

Linearity of (R16), (R18), and the threshold quotient therefore yields the exact finite-column formula

\[
\boxed{
q_b(z)=\sum_i m_iT_b(z,p_i)
+\frac{6\eta_{g,b}(z)}{H_b}.}
\tag{R20}
\]

The censored values here mean the entire continuation in (R18), not termwise continuation of the divergent positive spectral feature sum. Equations (R18)–(R20) expose the actual source and all its threshold data, but do not give a sign to its terms. They remain valid at every finite cutoff with \(H_b\ne0\), including integer cutoffs under the established endpoint interpretation. A change of preprocessing changes the list explicitly and agrees with the exact jump \(-mT_b(z,p)\).

### Actual-source defect

One exact identity connects a first-action calculation to the missing inverse estimate. At any fixed band, let \(r\in\mathcal H_b\), put \(\delta=(P_b-I)r\), and write \(\|v\|_{P_b}^2=\langle v,P_bv\rangle\). Then

\[
\boxed{
J_b(r)=\|r\|^2-\langle r,\delta\rangle+J_b(\delta),
\qquad
\|P_b^{-1}r-r\|_{P_b}^2=J_b(\delta).}
\tag{R21}
\]

The first equality follows from the bounded operator identity

\[
P_b^{-1}=2I-P_b+(P_b-I)P_b^{-1}(P_b-I).
\]

The second follows from \(P_b^{-1}r-r=-P_b^{-1}\delta\). Thus an approximate lift obtained by using \(r\) itself has error measured exactly by the dual Gram energy of its defect. This identity invokes no bound on the norm of the whole inverse.

For the actual source along \(a=100K/31\to\infty\), the [full scalar first action](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#full-scalar-first-action) proves at \(b=\kappa a\), with fixed \(\kappa\in[1/400,1/200]\) and uniformly for bounded \(t\ge0\),

\[
\frac{(P_b\rho_L)_0(b-t)}{\rho_{L,0}(b-t)}
=1+O\!\left(\frac{\log^2a}{\sqrt a}\right).
\tag{R22}
\]

This controls only the indicated scalar component of \(\delta=(P_b-I)\rho_L\). It does not estimate the full defect or \(J_b(\delta)\). Even a small ordinary Hilbert norm of the defect would not imply a small dual Gram norm in the presence of a poorly conditioned positive operator. The actual threshold quotient remains part of (R16)–(R20). The thermal null tests below prove that this dual defect energy exceeds every fixed multiple of the actual source's squared norm; the component estimate alone gives no such conclusion.

#### Microscopic scalar scale

The source is the exact preprocessed censored-pair reference, with no additional constant or theta reserve whose coefficient grows independently. Fix \(\kappa\in[1/400,1/200]\), take the allowed sequence \(a=100K/31\to\infty\), and put \(b=\kappa a\). All coordinates below are weighted primary numerators, and scalar threshold atoms remain separate.

Write

\[
S_a=4\pi a\sqrt\kappa,
\quad A_\kappa=\tfrac12(1-e^{-2\pi\sqrt\kappa})^2,
\quad \lambda_\kappa=\frac{2\pi}{\sqrt\kappa},
\quad \gamma_\kappa=\frac{\pi}{2\kappa^{3/2}},
\quad C_\kappa=\frac{A_\kappa\kappa^{1/4}}{\sqrt2\pi}.
\]

Let \(\rho_L\in\mathcal H_b\) be the actual preprocessed source, \(\nu_a\) its primary measure, and

\[
\delta_a=(P_b-I)\rho_L,
\qquad
J_b(\delta_a)=\langle\delta_a,P_b^{-1}\delta_a\rangle.
\tag{R23}
\]

The microscopic variable is \(x=ae\); thus the output energy is \(e=x/a\), not \(e=xa\). The following statements hold locally uniformly for \(x\in(0,\infty)\):

\[
\boxed{
\sqrt a\,e^{-S_a}\delta_{a,0}(x/a)
\longrightarrow
C_\kappa\,[\cos(4\pi\sqrt{\kappa x})-1].}
\tag{R24}
\]

The same limit holds with \(\delta_{a,0}\) replaced by \((P_b\rho_L)_0\). Consequently this actual first Gram action is strictly negative on every fixed compact \(x\)-interval disjoint from \(\{n^2/(4\kappa):n\in\mathbb Z_{\ge0}\}\), for all sufficiently large allowed \(a\). This concerns microscopic interior scalar output, not the solved inverse response or exterior continuum.

#### Residue-class packet limit

Use the exact positive denominator-one vacuum packet from the [cutoff-response note](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md) (A1)–(A2), where \(D_a(v)=\cosh(2\pi\sqrt{av})-\cosh(2\pi\sqrt{(a-2)v})\):

\[
q^{[1]}_J(E)=2D_a(E+J)D_a(E-J),
\qquad
d\nu^{[1]}_J(E)=\frac{q^{[1]}_J(E)}{\sqrt{E^2-J^2}}dE.
\]

The scalar denominator is \(E\). The exact packet has the same leading Gaussian expansion and integrated domination as (P1)–(P2), and the actual-source replacement is

\[
\|\nu_a-\nu^{[1]}\|_{\rm TV}\le Ca^L e^{S_a/2}.
\tag{R25}
\]

For every fixed positive integer \(c\) and residue \(d\bmod c\),

\[
\boxed{
\sqrt a\,e^{-S_a}
\sum_{\substack{J\in\mathbb Z\\J\equiv d\pmod c}}
\int_{|J|}^b d\nu^{[1]}_J(E)
\longrightarrow \frac{C_\kappa}{c}.}
\tag{R26}
\]

To prove this with all input endpoints included, set \(E=b-t\), \(s=J/\sqrt a\). On bounded \(t\ge0\), \(s\), the weighted edge denominator satisfies \(w_J(E)=\kappa a(1+o(1))\), uniformly, and the packet density is

\[
\frac{A_\kappa e^{S_a}}{\kappa a}
e^{-\lambda_\kappa t-\gamma_\kappa J^2/a}(1+o(1))dt.
\]

Along one residue class, the mesh in \(s\) is \(c/\sqrt a\). Multiplication by \(\sqrt a e^{-S_a}\), Riemann summation and integration therefore give the limit

\[
\frac{A_\kappa}{c\kappa}
\int_0^\infty e^{-\lambda_\kappa t}dt
\int_{\mathbb R}e^{-\gamma_\kappa s^2}ds
=\frac{C_\kappa}{c}.
\]

Passage from bounded scaled sets to the whole input uses exactly the positive Gaussian domination already proved for (P2): the central region has an integrable Gaussian-energy envelope, and the complementary origin/edge region has exponentially smaller total mass. Restricting a positive packet to one residue class cannot increase either tail. Its origin is integrable and its nonzero-spin edge densities vanish as a square root, so no endpoint atom is present. This also proves the uniform bound \(\sqrt a e^{-S_a}\|\nu^{[1]}\|_{\rm TV}=O(1)\).

#### Full scalar denominator sum at microscopic output

Because the continued zeroth coefficient vanishes at scalar output, the complete ordinary scalar-output numerator kernel is

\[
Q_{0J}(x/a,E)
=2\sum_{c\ge1}\frac{c_c(J)}c
\left[
\cos\!\left(\frac{2\pi}{c}\sqrt{\frac{x(E+J)}a}\right)
\cos\!\left(\frac{2\pi}{c}\sqrt{\frac{x(E-J)}a}\right)-1
\right],
\tag{R27}
\]

where \(c_c(J)\) is the Ramanujan sum. All input energies are uncensored, so both square roots in (R27) are real. For fixed \(c\), on bounded scaled packet sets \((t,J/\sqrt a)\), the bracket tends locally uniformly in \(x\) to

\[
B_c(x)=\cos^2(2\pi\sqrt{\kappa x}/c)-1.
\]

The Ramanujan coefficient is constant on a residue class. Its complete residue sum is

\[
\sum_{d\bmod c}c_c(d)=
\begin{cases}1,&c=1,\\0,&c>1.\end{cases}
\tag{R28}
\]

For \(c>1\), this follows by summing each nontrivial additive character \(e^{2\pi iud/c}\), \((u,c)=1\), over \(d\). The convention \(c_1(J)=1\) gives the first case. Equations (R26)–(R28), with the dominated scaled packet limit, show that the normalized action of every fixed \(c>1\) tends to zero. The \(c=1\) action tends to

\[
2C_\kappa B_1(x)
=C_\kappa[\cos(4\pi\sqrt{\kappa x})-1].
\]

Unlike the macroscopic nonzero-output problem, the denominator tail here is uniformly controlled before taking the limit. Put the two cosine arguments equal to \(u,v\). The elementary identity

\[
|\cos u\cos v-1|
\le |\cos u-1|+|\cos v-1|
\le\frac{u^2+v^2}{2}
=\frac{4\pi^2xE}{ac^2}
\]

and \(|c_c(J)|\le c\) yield, for \(0\le x\le X\), all \(|J|\le E\le b\),

\[
\left|2\sum_{c>N}\frac{c_c(J)}c[\cos u\cos v-1]\right|
\le8\pi^2\kappa X\sum_{c>N}c^{-2}
\le\frac{8\pi^2\kappa X}{N}.
\tag{R29}
\]

Multiplying (R29) by the packet total variation and its normalization gives an \(O_X(N^{-1})\) action error uniformly in \(a\). Thus one may take \(a\to\infty\) at fixed \(N\), then \(N\to\infty\), obtaining the asserted locally uniform full-kernel limit. This is a full-denominator estimate, not an isolated-channel sign inference.

Taking the same bound from \(c=1\) gives a kernel bound depending only on \(X,\kappa\). Therefore (R25) changes the normalized action by at most \(C_X a^{L+1/2}e^{-S_a/2}\to0\), and the limit holds for the exact actual source.

The rank-one part of \(P_b-I\) is negligible on this scale. Its scalar contribution is \(12\sqrt{x/a}\,m_a\), where the exact source moment obeys \(m_a\sim A_\kappa e^{S_a}/(2\pi\sqrt a)\). Hence its normalized contribution is

\[
\sqrt a e^{-S_a}\,12\sqrt{x/a}\,m_a
=\frac{6A_\kappa\sqrt x}{\pi\sqrt a}(1+o(1))\to0
\]

uniformly on bounded \(x\). This proves (R24).

Finally the retained scalar-origin bounds give

\[
|\rho_{L,0}(e)|
\le C ae\,e^{4\pi\sqrt{ae}}+C b^2e.
\]

At \(e=x/a\), this is \(O_X(1+a)\). Its normalization \(\sqrt a e^{-S_a}\) tends to zero. Thus \(P_b\rho_L\) has the same microscopic limit as its defect, with the strict sign and zero exclusions stated above. The original threshold atom at \(e=0\) is absent from all these continuum statements.

#### Actual dual defect-energy lower bound

Let \(F\in C_c^\infty((0,\infty))\) and define a scalar test \(f_{a,0}(e)=F(ae)\), with every nonzero-spin component zero. For large \(a\), this is in \(\mathcal D_b\). Change variables \(x=ae\) to obtain

\[
\|f_a\|^2=\int_0^\infty|F(x)|^2\frac{dx}{x},
\qquad
\langle g_b,f_a\rangle
=a^{-1/2}\int_0^\infty F(x)\frac{dx}{\sqrt x}.
\]

The global quadratic scalar bound \(|Q_{00}(e,E)|\le C eE\) proves

\[
\langle f_a,P_bf_a\rangle
=\int_0^\infty|F(x)|^2\frac{dx}{x}
+\frac{12}{a}\left|\int_0^\infty F(x)\frac{dx}{\sqrt x}\right|^2
+O_F(a^{-2}).
\tag{R30}
\]

This deals directly with the scalar endpoint; there is no finite-reference-mass assumption near zero. The support of each individual test is separated from zero. New integer-spin sectors affect neither this scalar quadratic form nor the validity of the full positive-operator variational bound.

Using the exact variational characterization of \(J_b\), (R24), and (R30),

\[
\liminf_{a\to\infty}a e^{-2S_a}J_b(\delta_a)
\ge C_\kappa^2
\frac{\left|\int_0^\infty [\cos(4\pi\sqrt{\kappa x})-1]F(x)\,dx/x\right|^2}
{\int_0^\infty |F(x)|^2dx/x}.
\]

Taking smooth tests approximating the cosine difference on any fixed compact interval \(I\subset(0,\infty)\) gives

\[
\boxed{
\liminf_{a\to\infty}a e^{-2S_a}J_b(\delta_a)
\ge C_\kappa^2\int_I
[\cos(4\pi\sqrt{\kappa x})-1]^2\frac{dx}{x}.}
\tag{R31}
\]

The right side is unbounded as the upper endpoint of \(I\) tends to infinity, with its lower endpoint fixed positive. Indeed, setting \(u=4\pi\sqrt{\kappa x}\) gives \(dx/x=2du/u\), while

\[
(\cos u-1)^2=\tfrac32-2\cos u+\tfrac12\cos(2u).
\]

The oscillatory integrals against \(du/u\) have finite tails by one integration by parts. Therefore the integral in (R31), on \([\epsilon,M]\), is \(\tfrac32\log M+O_{\epsilon,\kappa}(1)\). Since each such interval is fixed before taking \(a\to\infty\), (R31) proves

\[
\boxed{a e^{-2S_a}J_b(\delta_a)\longrightarrow+\infty.}
\tag{R32}
\]

No rate of this divergence is asserted: the proof does not exchange a growing \(x\)-window with the charge limit. It rules out \(J_b(\delta_a)=O(e^{2S_a}/a)\), and in particular any fixed exponential saving from that scale. This is an actual-source defect estimate, not an inference from the norm of the whole inverse or from a generic near-null vector.

The established squared source norm is \(\|\rho_L\|^2\sim A_\kappa^2\kappa^{1/4}e^{2S_a}/(4\pi\sqrt a)\). Thus (R32) alone does not decide whether \(J_b(\delta_a)=o(\|\rho_L\|^2)\), is comparable to that squared norm, or exceeds it. The thermal null argument below resolves this comparison by proving a divergent ratio. It does not control the threshold quotient, exterior-column factors, or the solved continuum sign. It shows that the scalar identity estimate near the upper cutoff cannot be made a global pointwise description of the actual first action, and gives a quantitative lower target that a source-specific inverse estimate must respect.

#### Scalar norm versus full-source norm

The same local limit yields a distinction between the scalar component and the full source. Let \(\|\cdot\|_0\) denote the ordinary scalar \(L^2((0,b),de/e)\) norm. For every fixed compact \(I\subset(0,\infty)\), (R24) directly gives

\[
a e^{-2S_a}\int_{I/a}|\delta_{a,0}(e)|^2\frac{de}{e}
\longrightarrow C_\kappa^2\int_I
[\cos(4\pi\sqrt{\kappa x})-1]^2\frac{dx}{x}.
\]

The same fixed-interval exhaustion used for (R32) therefore proves

\[
\boxed{a e^{-2S_a}\|\delta_{a,0}\|_0^2\longrightarrow+\infty.}
\tag{R33}
\]

There is also a uniform upper bound in this ordinary norm. Summing the quadratic estimate in (R27) from \(c=1\) gives \(|Q_{0J}(e,E)|\le CeE\), with an absolute constant for every uncensored input. The actual packet total variation and scalar moment obey

\[
\|\nu_a\|_{\rm TV}=O(e^{S_a}/\sqrt a),
\qquad |m_a|=O(e^{S_a}/\sqrt a).
\]

Since \(E\le b=\kappa a\), this implies at the scalar origin

\[
|\delta_{a,0}(e)|
\le C e^{S_a}\left(\sqrt a\,e+\frac{\sqrt e}{\sqrt a}\right).
\]

Squaring and integrating with \(de/e\) over \((0,1/a)\) gives \(O(e^{2S_a}/a)\). On \([1/a,b]\), the complete scalar action estimate (B17) gives a squared supremum bound \(O(e^{2S_a}\log^4(2+a)/a)\); the remaining reference mass is \(\log(ab)=O(\log(2+a))\). Hence

\[
\boxed{
\|\delta_{a,0}\|_0^2
\le C\frac{e^{2S_a}}a[\log(2+a)]^5.}
\tag{R34}
\]

For comparison, the scalar source itself has an explicit smaller normalization:

\[
\|\rho_{L,0}\|_0^2
\sim\frac{A_\kappa^2}{4\pi\sqrt\kappa\,a}e^{2S_a}.
\]

Indeed the \(J=0\) instance of (P1), squared and integrated at \(E=b-t\), gives \(A_\kappa^2e^{2S_a}(\kappa a)^{-1}\int_0^\infty e^{-2\lambda_\kappa t}dt\). The result is the displayed constant. The same scalar-origin bounds and exponentially smaller complementary region used for (P2) justify this one-spin integration for the actual source, including its polynomial theta preprocessing.

Combining this scalar normalization, the full norm in (P2), (R33), and (R34) gives

\[
\boxed{
\frac{\|\delta_{a,0}\|_0}{\|\rho_{L,0}\|_0}\longrightarrow\infty,
\qquad
\frac{\|\delta_{a,0}\|_0}{\|\rho_L\|_{\mathcal H_b}}
=O\!\left(a^{-1/4}[\log(2+a)]^{5/2}\right)\longrightarrow0.}
\tag{R35}
\]

Thus the scalar first-action defect is larger than the entire scalar input in its ordinary norm, despite vanishing relative error in the fixed upper boundary strip. It remains small compared with the many-spin source in the full ordinary norm. Neither statement estimates the nonzero-spin components of the defect or gives an upper bound for its full dual energy \(J_b(\delta_a)\). In particular, the latter ordinary-norm comparison is not an inverse estimate.

The separate [calculation through the Gaussian spin range](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#full-first-action-through-the-gaussian-spin-range) gives \(\delta_{a,j}(e)=O_L(e^{S_a}a^{-1/4}\log(2+a))\) uniformly for \(|j|\le L\sqrt a\), for every fixed \(L\), on compact positive ranges of \(e/a\) inside the low band. Its upper boundary-strip relative error tends to zero uniformly in that range. The scalar bound (B17) is stronger. These are first-action estimates and do not control the full defect norm or its dual Gram energy. The following argument instead pairs the full action with the actual source and sums all output spins.

### Actual-source Gram Rayleigh estimate

The source is the exact preprocessed censored-pair reference along \(a=100K/31\to\infty\), without an independently growing constant or theta reserve. Put \(X=\sqrt a\), \(b=\kappa a\), with \(\kappa\in[1/400,1/200]\), and retain the packet constants \(S_a,A_\kappa,\lambda_\kappa,\gamma_\kappa\) introduced above. All constants below are uniform in this compact cutoff-ratio interval. Scalar threshold atoms remain separate. The proof uses the [uniform actual-source reduction and central arithmetic estimate](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#full-first-action-through-the-gaussian-spin-range), then sums both source variables over their full physical bands.

Let \(r=\rho_L\) be the weighted source vector, \(\nu=\nu_a\) its ordinary signed primary measure, and \(\delta=(P_b-I)r\). We prove

\[
\boxed{
|\langle r,(P_b-I)r\rangle|
\le C e^{2S_a}X^{-3/2}\log(2X).}
\tag{R36}
\]

Since \(\|r\|^2\sim A_\kappa^2\kappa^{1/4}e^{2S_a}/(4\pi X)\), this gives

\[
\frac{\langle r,P_br\rangle}{\|r\|^2}
=1+O(X^{-1/2}\log(2X)).
\tag{R37}
\]

This is a quadratic first-action estimate on the actual full-spin source. It is not an inverse upper bound.

#### Bilinear source replacement

Use the Gaussian measure \(\nu^G\) on \(\Omega_a=\{b/2\le E\le b,\ |J|\le E/2\}\) from the uniform source reduction:

\[
d\nu^G_J(E)=\frac{A_\kappa e^{S_a}}b
e^{-\lambda_\kappa(b-E)-\gamma_\kappa J^2/X^2}\,dE.
\]

Its proved weighted variation error is

\[
\sum_J(1+|J|/X)\|\nu_J-\nu^G_J\|_{\rm TV}
\le C e^{S_a}X^{-3}.
\tag{R38}
\]

For completeness, the pointwise density error on \(\Omega_a\), with \(t=b-E\) and \(z=J/X\), is at most

\[
\frac{C e^{S_a}}{bX^2}
e^{-\lambda_\kappa t-\gamma_\kappa z^2}(1+t^2+z^4).
\]

This is the bound proving (C3) and (D4) in the cutoff-response note. The odd terms from the two vacuum-null factors cancel before taking their product error. Multiplication by \(1+|z|\) still leaves an integrable Gaussian polynomial; its energy integral is bounded and its spin sum is \(O(X)\). Thus its weighted variation is \(O(e^{S_a}X^{-3})\). The complementary physical region has a fixed exponential loss, and the exact packet-to-source error is polynomial times \(e^{S_a/2}\). Both remain exponentially smaller after multiplication by \(1+|J|/X\le1+\kappa X\). This proves (R38) for the signed actual source, including its prescribed preprocessing and all scalar and spin endpoints.

Write \(m_k(\mu)=\sum_J\int|J|^k d|\mu_J|\) for \(k=0,1\). The Gaussian integrals and (R38) give

\[
\begin{aligned}
m_0(\nu)+m_0(\nu^G)&\le C e^{S_a}/X,\\
m_1(\nu)+m_1(\nu^G)&\le C e^{S_a},\\
m_0(\nu-\nu^G)&\le C e^{S_a}/X^3,\\
m_1(\nu-\nu^G)&\le C e^{S_a}/X^2.
\end{aligned}
\tag{R39}
\]

For two measures on this physical band, define the real symmetric bilinear form

\[
\mathcal B_Q(\mu,\eta)
=\sum_{j,J}\iint Q_{jJ}(e,E)\,d\mu_j(e)\,d\eta_J(E).
\]

All these integrals are absolutely convergent: on the band the accepted joint and higher-kernel estimates give \(|Q_{jJ}(e,E)|\le C(|jJ|+X^2)\), with the scalar corners included. Thus

\[
|\mathcal B_Q(\mu,\eta)|
\le C[m_1(\mu)m_1(\eta)+X^2m_0(\mu)m_0(\eta)].
\]

Apply this to \(\mathcal B_Q(\nu,\nu)-\mathcal B_Q(\nu^G,\nu^G)
=\mathcal B_Q(\nu-\nu^G,\nu)+\mathcal B_Q(\nu^G,\nu-\nu^G)\). Equations (R39) prove

\[
\mathcal B_Q(\nu,\nu)
=\mathcal B_Q(\nu^G,\nu^G)+O(e^{2S_a}/X^2).
\tag{R40}
\]

The use of both spin moments is essential; a worst-case pointwise bound \(O(X^4)\) would be insufficient.

#### Collapse and phase reduction in both variables

On \(\Omega_a\times\Omega_a\), \(e,E\ge b/2\), \(|j|\le e/2\), and \(|J|\le E/2\). The two energy derivatives of the normally convergent higher kernel are bounded by \(C\log(2X)\), uniformly in all spins there: each cosine derivative is \(O(1/c)\), with sine bounded by \(\min(1,CX^2/c)\), and \(|S|/c\le1\). The central coefficients do not depend on either energy. The same derivative bound holds while increasing either energy to \(b\), with its spin held fixed.

The Gaussian energy-deficit moment \(\sum_J\int(b-E)d\nu^G_J(E)\) is \(O(e^{S_a}/X)\), as is its mass. Consequently collapsing both energies to \(b\) costs \(O(e^{2S_a}\log(2X)/X^2)\).

Put \(W(J/X)=e^{-\gamma_\kappa J^2/X^2}\) and \(M=A_\kappa e^{S_a}/(b\lambda_\kappa)\). The collapsed masses equal \(M W(J/X)\) for \(|J|\le b/2\), up to exponentially small total mass and spin moments. Indeed, when \(|J|\le b/4\), the omitted energy tail begins at \(b-E=b/2\); when \(|J|>b/4\), the Gaussian already has a fixed exponential loss in \(a\). Polynomial kernel factors leave these errors negligible.

At the collapsed energies the two phases are

\[
p_\pm(j,J)=2\pi[\sqrt{(b+J)(b+j)}\pm\sqrt{(b-J)(b-j)}].
\]

For \(|j|,|J|\le b/2\), the same uniform square-root Taylor bound as in the growing-spin reduction gives

\[
|p_+(j,J)-4\pi b|+|p_-(j,J)-2\pi(j+J)|
\le C(j^2+J^2)/a.
\tag{R41}
\]

To verify (R41), put \(u=j/b\), \(v=J/b\). Both square-root products have bounded Hessians on \(|u|,|v|\le1/2\); their sum has constant term \(2\) and vanishing linear term, and their difference has linear term \(u+v\). The denominator sum for real phases satisfies

\[
\sum_{c\ge1}\frac{|S(j,J;c)|}{c}
|\cos(P/c)-\cos(Q/c)|
\le C|P-Q|[1+\log(2+|P|+|Q|)].
\]

Split at \(c=\max(1,|P|+|Q|)\); on the tail the sine in the mean-value theorem supplies the additional factor \((|P|+|Q|)/c\). All physical phases in (R41) are \(O(X^2)\), so the cost is at most its error times \(C\log(2X)\). The double Gaussian sum of \((j^2+J^2)/a\) is \(O(X^2)\), since \(\sum_jW(j/X)=O(X)\), \(\sum_jj^2W(j/X)=O(X^3)\), and \(a=X^2\). Multiplication by \(M^2=O(e^{2S_a}/X^4)\) therefore incurs another \(O(e^{2S_a}\log(2X)/X^2)\) error.

The resulting model has real phases \(T=4\pi b\) and \(2\pi(j+J)\) for every integer pair. Its kernel is bounded by \(C(|jJ|+T+|j+J|)\). Thus both Gaussian sums can now be extended over all integers with exponentially small error; no nonphysical square roots of the original kernel are used in this extension. The canonical zeroth term is unchanged.

Set \(\mathcal Z_j(X)=\sum_{J\ne0}Z_{j,J}(1/2)W(J/X)\), with \(\mathcal Z_0=0\), and define the complete linearized higher sum by

\[
H_j(X,T,1)=\sum_{J\in\mathbb Z}W(J/X)
\sum_{c\ge1}\frac{S(j,J;c)}c
\left[\cos(T/c)+\cos\!\left(\frac{2\pi(j+J)}c\right)-2\right].
\]

The cosine-product identity leaves exactly this bracket and the separate coefficient \(2Z_{j,J}(1/2)\). Hence we have proved

\[
\mathcal B_Q(\nu,\nu)
=M^2\left[2\sum_{j\ne0}W(j/X)\mathcal Z_j(X)
+\sum_{j\in\mathbb Z}W(j/X)H_j(X,T,1)\right]
+O(e^{2S_a}\log(2X)/X^2).
\tag{R42}
\]

#### Central double sum

The [complete arithmetic-progression estimate](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#central-sum-on-arithmetic-progressions), equation (D34), includes the quantified approach to the positive Eisenstein pole and is valid for every nonzero integer \(j\):

\[
|\mathcal Z_j(X)|\le C\left[X\sqrt{|j|}+X^{5/4}|j|^{1/4}\right]
\log(2+|j|X).
\tag{R43}
\]

For every fixed \(r\ge0\), Gaussian integral comparison gives

\[
\sum_{j\ne0}|j|^rW(j/X)\log(2+|j|X)
\le C_r X^{r+1}\log(2X).
\]

For example use \(\log(2+|j|X)\le C\log(2X)+\log(1+|j|/X)\), and the last factor is integrable against the Gaussian after scaling. Applying this for \(r=1/2,1/4\) proves

\[
\sum_{j\ne0}W(j/X)|\mathcal Z_j(X)|
\le C X^{5/2}\log(2X).
\tag{R44}
\]

#### Higher double sum

For nonzero \(j\), the full reciprocal proof can retain its spin dependence instead of fixing a bound on \(|j|/X\). It gives

\[
|H_j(X,T,1)|
\le CX\left[d(|j|)\log^2(2X)
+(1+j^2/X^2)\log(2X)\right]
\quad(j\ne0).
\tag{R45}
\]

Here is a full proof retaining that dependence. Take \(X\ge2\) and fix \(C_T\) such that \(|T|=4\pi\kappa X^2\le C_TX^2\) throughout the cutoff-ratio interval. Write \(\operatorname e(x)=e^{2\pi i x}\), \(\beta=\pi^2/\gamma_\kappa\), and \(C_\gamma=\sqrt{\pi/\gamma_\kappa}\). The Kloosterman convention is

\[
S(j,J;c)=\sum_{r\bmod c}^{*}
\operatorname e\!\left(\frac{j\bar r+Jr}{c}\right),
\qquad S(j,J;1)=1.
\]

The original sum defining \(H_j\) is absolutely convergent. At fixed \(j,J\), the sum over denominators of the absolute higher bracket, using \(|S|/c\le1\), is at most \(C(1+|T|+|j|+|J|)\). This remains true after expanding the finite Kloosterman sum before taking absolute values. Both Gaussian spin sums of that polynomial are finite. The central double sum is separately absolutely convergent by \(|Z_{j,J}(1/2)|\le C|jJ|\).

Gaussian Poisson summation at each fixed denominator gives

\[
\sum_JW(J/X)\operatorname e(\xi J)
=C_\gamma X\sum_k e^{-\beta X^2(k+\xi)^2}.
\]

Apply this to the three frequencies and put \(n=ck+r\). With a finite denominator cutoff one obtains \(H_j=C_\gamma X(A+B)\), where

\[
\begin{aligned}
A&=\sum_{c\ge1}\frac1c
\sum_{\substack{n\in\mathbb Z\\(n,c)=1}}
\operatorname e(j\bar n/c)e^{-\beta X^2n^2/c^2}
[\cos(T/c)-1],\\
B&=\sum_{c\ge1}\frac1c
\sum_{\substack{n\in\mathbb Z\\(n,c)=1}}
\operatorname e(j\bar n/c)h_{n,c},\\
h_{n,c}&=\tfrac12e^{2\pi i j/c}e^{-\beta X^2(n+1)^2/c^2}
+\tfrac12e^{-2\pi i j/c}e^{-\beta X^2(n-1)^2/c^2}
-e^{-\beta X^2n^2/c^2}.
\end{aligned}
\]

The nonzero \(n\) terms of \(A\) are absolutely summable, since \(\sum_{n\ne0}e^{-\beta X^2n^2/c^2}\le Cc/X\) and \(\sum_c|\cos(T/c)-1|<\infty\). We prove absolute summability of \(B\) with the three terms grouped as \(h_{n,c}\) below; this justifies the denominator cutoff limit and all subsequent regrouping. The index \(n=0\) occurs only at \(c=1\) and contributes \(O(1)\) to both expressions, uniformly in \(j\).

For \(n\ne0\), put \(q=|n|\), \(L_n=Xq\), and \(\kappa_n=2\pi j/n\). Modular-inverse reciprocity gives

\[
\operatorname e(j\bar n/c)
=\operatorname e(-j\bar c/n)\operatorname e(j/(nc)).
\]

The sequence \(w_n(c)=\mathbf1_{(c,q)=1}\operatorname e(-j\bar c/n)\) has period \(q\), mean \(\mu_n=c_q(j)/q\), and discrepancy at most \(2q\) on every interval \(1\le c\le y\). The Ramanujan sum is real, so the same mean applies to both signs of \(n\). At \(q=1\), the modular phase is one. Define

\[
f_n(c)=c^{-1}e^{i\kappa_n/c}e^{-\beta L_n^2/c^2}
[\cos(T/c)-1].
\]

This function vanishes at both endpoints of \((0,\infty)\), and its derivative is integrable. Partial summation therefore gives

\[
\sum_{c\ge1}w_n(c)f_n(c)
=\mu_n I_n+O\!\left(q\int_0^\infty|f_n'(c)|dc\right).
\]

With \(u=L_n/c\), \(r=|T|/L_n\), and \(\omega=\kappa_n/L_n\), one has

\[
I_n=\int_0^\infty e^{-\beta u^2}e^{i\omega u}
[\cos(ru)-1]\frac{du}{u},
\qquad |I_n|\le C\Phi(r),
\quad
\Phi(r)=\begin{cases}r^2,&0\le r\le1,\\1+\log r,&r\ge1.\end{cases}
\]

For \(r\le1\), use the quadratic cosine bound; for \(r>1\), split at \(u=1/r\) and \(u=1\). The Ramanujan divisor identity and \(r\le C_TX/q\) now yield

\[
\begin{aligned}
\sum_{n\ne0}|\mu_n I_n|
&\le C\sum_{q\ge1}\frac1q
\sum_{d\mid(q,|j|)}d\,\Phi(C_TX/q)\\
&=C\sum_{d\mid|j|}\sum_{k\ge1}\frac1k
\Phi(C_TX/(dk))
\le Cd(|j|)\log^2(2X).
\end{aligned}
\]

Indeed \(\sum_k k^{-1}\Phi(Y/k)=Y^2\zeta(3)\) for \(Y\le1\). For \(Y>1\), its part \(k\le Y\) is \(O(\log^2(2+Y))\), and its tail is \(Y^2\sum_{k>Y}k^{-3}=O(1)\). This bound applies to every divisor of every nonzero \(j\), with no condition on its size.

For the discrepancy term, the exact derivative substitution is

\[
\int_0^\infty|f_n'(c)|dc
=\frac1{Xq}\int_0^\infty
\left|\frac d{du}
\left[u e^{-\beta u^2}e^{i\omega u}(\cos(ru)-1)\right]\right|du.
\]

Differentiating the three factors bounds the last integral by

\[
C\left[\min(r^2,1)+\min(r^2,r)
+|\omega|\min(r^2,1)\right],
\qquad |\omega|=\frac{2\pi|j|}{Xq^2}.
\]

After multiplication by the discrepancy \(2q\) and summation over both signs, the first two terms cost

\[
\frac C X\sum_{q\ge1}
\min((C_TX/q)^2,C_TX/q)=O(\log(2X)).
\]

The additional phase term costs at most

\[
\frac{C|j|}{X^2}\sum_{q\ge1}q^{-2}
\min((C_TX/q)^2,1)
\le\frac{C|j|}{X^2}.
\]

Thus \(A=O(d(|j|)\log^2(2X)+\log(2X)+|j|/X^2)\), with constants independent of \(j\).

For \(B\), first consider the finitely many indices \(0<|n|\le3\). Write \(\vartheta=2\pi j/c\), \(G_\pm=e^{-\beta X^2(n\pm1)^2/c^2}\), and \(G_0=e^{-\beta X^2n^2/c^2}\). The exact grouping is

\[
h_{n,c}=\tfrac12[e^{i\vartheta}(G_+-1)
+e^{-i\vartheta}(G_--1)]-(G_0-1)+(\cos\vartheta-1).
\]

Using \(1-e^{-u}\le u\) and the quadratic cosine bound gives

\[
|h_{n,c}|\le C\min(1,(X^2+j^2)/c^2),
\qquad
\sum_{c\ge1}|h_{n,c}|/c
\le C\log(2+X+|j|).
\]

This includes the exact resonances \(n+1=0\) and \(n-1=0\); the sum retains the discrete lower endpoint \(c=1\).

For \(q=|n|>3\), set \(u=Xq/c\), \(\varepsilon_n=1/n\), and \(\theta=2\pi j/(Xq)\). Define

\[
F(\tau,u)=\exp[-\beta u^2(1+\tau\varepsilon_n)^2+i\tau\theta u].
\]

Then \(h_{n,c}=[F(1,u)+F(-1,u)]/2-F(0,u)\), and the exact second-difference identity gives

\[
\begin{aligned}
h_{n,c}&=\tfrac12\int_{-1}^1(1-|\tau|)F_{\tau\tau}(\tau,u)d\tau,\\
F_{\tau\tau}&=
\left\{[-2\beta\varepsilon_n u^2(1+\tau\varepsilon_n)+i\theta u]^2
-2\beta\varepsilon_n^2u^2\right\}F.
\end{aligned}
\]

Here \(|\varepsilon_n|<1/2\) and the imaginary phase has modulus one for every real \(\theta\); no smallness of \(j/(Xq)\) is required. Consequently, for a positive constant \(\beta_0\) uniform over the Gaussian family,

\[
|h_{n,c}|\le\frac{C(1+j^2/X^2)}{q^2}\Psi(Xq/c),
\qquad
\Psi(u)=(u^2+u^4)e^{-\beta_0u^2/4}.
\]

The bound \(\sum_{c\ge1}c^{-1}\Psi(L/c)\le C\) is uniform for \(L\ge1\). For \(c>L\), sum \(CL^2c^{-3}\); for \(c\le L\), split into dyadic blocks of \(L/c\), each with bounded harmonic mass, and use the Gaussian decay of \(\Psi\). Therefore the entire large-index shifted branch is absolutely bounded by \(C(1+j^2/X^2)\sum_{q>3}q^{-2}\). This proves the promised grouped absolute convergence and

\[
B=O(\log(2+X+|j|)+1+j^2/X^2).
\]

Finally \(\log(2+X+|j|)\le C(1+j^2/X^2)\log(2X)\) and \(|j|/X^2\le C(1+j^2/X^2)\). Restoring \(C_\gamma X\) proves (R45), uniformly for every nonzero integer \(j\), all denominators and the exact integer resonance.

The elementary Gaussian divisor mean \(\sum_{j\ge1}d(j)W(j/X)\le CX\log(2X)\), and the Gaussian second moment, therefore give

\[
\sum_{j\ne0}W(j/X)|H_j(X,T,1)|
\le C X^2\log^3(2X).
\tag{R46}
\]

The scalar row is treated separately. With the [Ramanujan function](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#scalar-kernel) \(\mathcal R_J\) of (B1), its exact model value is

\[
H_0(X,T,1)=\sum_J W(J/X)[\mathcal R_J(T)+\mathcal R_J(2\pi J)].
\]

The \(J=0\) term is \(\mathcal R_0(T)=O(T)=O(X^2)\), using the proved scalar kernel bound. For \(J\ne0\), (B4) bounds the two terms by \(C d(|J|)\log(2+T+|J|)\). The Gaussian divisor mean gives an \(O(X\log^2(2X))\) contribution. Thus

\[
|H_0(X,T,1)|\le C X^2.
\tag{R47}
\]

This step is necessary because the divisor bound for nonzero \(j\) cannot be used with \(j=0\).

#### Actual Gram energy and inverse criterion

Equations (R42), (R44), (R46), and (R47) give

\[
|\mathcal B_Q(\nu,\nu)|
\le C e^{2S_a}\left[X^{-3/2}\log(2X)+X^{-2}\log^3(2X)\right]
\le C'e^{2S_a}X^{-3/2}\log(2X).
\]

The exact scalar moment \(m_a=\langle g_b,r\rangle=O(e^{S_a}/X)\) contributes \(12m_a^2=O(e^{2S_a}/X^2)\) to \(\langle r,(P_b-I)r\rangle\). Adding it proves (R36) and (R37).

The exact defect identity (R21) now becomes

\[
\boxed{
J_b(r)=\|r\|^2+J_b(\delta)
+O(e^{2S_a}X^{-3/2}\log(2X)).}
\tag{R48}
\]

Consequently \(J_b(r)/\|r\|^2\to1\) if and only if \(J_b(\delta)/\|r\|^2\to0\). Independently, the positive-operator Cauchy–Schwarz inequality gives

\[
J_b(r)\ge\frac{\|r\|^4}{\langle r,P_br\rangle}
\ge\frac{\|r\|^2}{1+C X^{-1/2}\log(2X)}.
\tag{R49}
\]

These statements control the mixed term in the inverse identity. The thermal null argument below proves that \(J_b(\delta)/\|r\|^2\) diverges despite this Rayleigh estimate. Neither a Gram Rayleigh quotient close to one nor the local first-action bound supplies an upper estimate for the inverse, threshold quotient or exterior continuum.

### Thermal null test and actual-source amplification

The source is the same exact preprocessed censored-pair reference as in (R36), without an independently growing reserve. The small-defect possibility left by (R48) is excluded. Along the allowed sequence, at every fixed \(\kappa\in[1/400,1/200]\),

\[
\boxed{
\frac{J_b((P_b-I)r)}{\|r\|^2}\longrightarrow+\infty,
\qquad
\frac{J_b(r)}{\|r\|^2}\longrightarrow+\infty.
}
\tag{R50}
\]

The conclusion is uniform over the compact cutoff-ratio interval, as justified at the end. Each variational test uses finitely many fixed thermal heights before taking \(a\to\infty\). This fixed-family argument gives no divergence rate; the growing-family estimate (R88) below supplies an explicit power. No exterior-continuum sign is asserted. This is a source-dependent amplification result; a lower bound on the norm of a generic inverse would not imply it.

Retain \(X=\sqrt a\), \(b=\kappa a\), \(S=S_a\), \(A=A_\kappa\), \(\lambda=2\pi/\sqrt\kappa\), and \(\gamma=\pi/(2\kappa^{3/2})\). For the constants in the proof, put

\[
G=\int_{\mathbb R}e^{-2\gamma z^2}dz=\kappa^{3/4}.
\]

Thus the established source norm is \(\|r\|^2\sim A^2e^{2S}XG/(2\lambda b)\).

#### Exact full-spin null vector

On the period interval \([-1/2,1/2]\), use the positive even periodized Gaussian

\[
p_a(x)=\sqrt{\pi/\gamma}\,X
\sum_{n\in\mathbb Z}e^{-\pi^2X^2(x+n)^2/\gamma}.
\]

It has integral one and Fourier coefficients

\[
\int_{-1/2}^{1/2}p_a(x)e^{2\pi ijx}dx
=e^{-\gamma j^2/X^2}=:W_j.
\]

These identities follow by unfolding the periodized Gaussian integral. It concentrates at zero uniformly over the compact \(\kappa\) interval. For \(y\in[1/2,4/5]\), write \(z=x+iy\), \(Sz=-1/z=x_S+iy_S\), and define

\[
u_{y,j}(E)=\int_{-1/2}^{1/2}p_a(x)
\left[\sqrt y\,e^{-2\pi yE+2\pi ijx}
-\sqrt{y_S}\,e^{-2\pi y_SE+2\pi ijx_S}\right]dx,
\qquad E\ge|j|.
\tag{R51}
\]

The vector is real and even in \(j\): \(p_a,y_S\) are even in \(x\), while \(x_S\) is odd. Set \(\tau_a(y)=u_{y,0}(0)\). Gaussian concentration gives \(\tau_a(y)\to\sqrt y-1/\sqrt y\), uniformly on the displayed height interval. At the balancing height \(y_*=4/5\), one also has \(y_S\ge80/89>4/5\) throughout the period interval, so \(\tau_a(y_*)\) is negative and bounded away from zero.

Choose any fixed finite real coefficients \(c_i\) and exponents \(\alpha_i\in(\pi,3\pi/2)\). Put \(y_i=\alpha_i/(2\pi)\), \(\alpha_{\max}=\max_i\alpha_i\), and

\[
B_a=\frac{\sum_i c_i e^{\alpha_i b}\tau_a(y_i)/\sqrt{y_i}}
{\tau_a(y_*)},
\qquad
f_j(E)=\sum_i\frac{c_i e^{\alpha_i b}}{\sqrt{y_i}}u_{y_i,j}(E)
-B_a u_{y_*,j}(E).
\tag{R52}
\]

Then \(f_0(0)=0\) exactly, and bounded thermal derivatives give \(f_0(E)=O_a(E)\) at the scalar origin. Every component is continuous at its nonzero-spin edge and decays exponentially in \(E\), uniformly in \(j\), with a constant allowed to depend on \(a\) and the fixed finite test. Hence \(f\) is in the full direct sum of the ordinary weighted spaces, and its primary measure has every polynomially weighted absolute moment. To check the endpoints, for \(j\ne0\) one may use \(\int_{|j|}^\infty e^{-cE}dE/\sqrt{E^2-j^2}=K_0(c|j|)\) and its exponential large-\(|j|\) bound; the scalar origin is integrable because \(f_0(E)=O_a(E)\). No uniform bound on the untruncated vector is required.

The null identity follows directly from modularity of each uncensored seed completion. For a fixed input \((e,j)\), \(e>|j|\), its exact ordinary thermal inverse is

\[
\mathcal P_{e,j}(z)=\sqrt y\,e^{-2\pi ey+2\pi ijx}
+c_j\sqrt y
+\sqrt y\sum_J\int_{|J|}^{\infty}
Q_{Jj}(E,e)e^{-2\pi Ey+2\pi iJx}\frac{dE}{w_J(E)},
\]

where \(c_0=-1\) and \(c_j=2d(|j|)\) for \(j\ne0\). Apply the signed spatial functional defining (R52) to this equality. Modularity makes its action on the left zero; its action on \(\sqrt y\) is exactly \(f_0(0)=0\). Reciprocity of \(Q\) therefore gives

\[
f_j(e)+\sum_J\int_{|J|}^{\infty}Q_{jJ}(e,E)f_J(E)
\frac{dE}{w_J(E)}=0.
\tag{R53}
\]

Every interchange is absolute. All spatial heights lie in a fixed positive compact interval, and for fixed output the joint bound is \(|Q_{jJ}(e,E)|\le C(|jJ|+\sqrt{eE})\). In the scalar input, \(Q_{j0}(e,E)=O(E)\) at zero. Thus the threshold atom's contribution is the explicitly canceled \(c_jf_0(0)\); no hidden zero-axis distribution or continued spectral feature enters this proof.

Each crossing difference also has zero \(g\)-moment, because an individual thermal point contributes

\[
\sqrt y\int_0^\infty E^{-1/2}e^{-2\pi yE}dE=1/\sqrt2,
\]

independently of the point or its \(S\)-image. Hence \(\langle g,f\rangle=0\), and (R53) gives the full pointwise identity \(Pf=0\), where the global notation denotes this absolutely convergent integral identity rather than a bounded operator on the whole direct sum.

The ordinary-plus-kernel quadratic forms of \(f\) and its low and high restrictions are absolutely convergent by the same moments. Approximation that cuts off energy, spin edges and the scalar origin converges in the Hilbert norm, the absolute spin moment \(\sum_j|j|\int|f_j|d\mu_j\), and the absolute half-energy moment \(\sum_j\int\sqrt E|f_j|d\mu_j\). The joint kernel estimate makes the quadratic form continuous in these norms; positivity follows by approximation from the finite bands. Put \(f_L=\mathbf1_{E<b}f\) and \(f_H=\mathbf1_{E>b}f\), with their physical spin domains retained. Pairing \(Pf=0\) with both restrictions gives exactly

\[
\langle f_L,P_bf_L\rangle=\mathcal B_P(f_H,f_H),
\qquad
P_bf_L=-R_{LH}f_H.
\tag{R54}
\]

Here \(\mathcal B_P\) denotes the full absolutely convergent Gram form. The disjoint cross block has no identity delta. All newly opened spins \(|j|\ge b\) belong to \(f_H\); none has been discarded.

#### Exterior thermal profile

For the fixed finite test, set

\[
F(t)=\sum_i c_i e^{-\alpha_i t},\qquad t\in\mathbb R.
\]

The first term of each \(u_{y_i}\) has its exact Gaussian Fourier coefficient. Therefore, for every physical \((E,j)\),

\[
f_j(E)=W_jF(E-b)+h_{a,j}(E),
\qquad
|h_{a,j}(E)|\le C_F e^{\alpha_{\max}b}e^{-(8\pi/5)E}.
\tag{R55}
\]

Indeed, for \(|x|\le1/2\) the \(S\)-image heights for \(y\in[1/2,3/4]\) are at least \(12/13\), and the image height of \(y_*=4/5\) is at least \(80/89\). All exceed \(4/5\); the direct balancing height is exactly \(4/5\). Also \(|B_a|\le C_F e^{\alpha_{\max}b}\). On \(E\ge b\), the remainder has a fixed exponential gap because \(8\pi/5-\alpha_{\max}>\pi/10\).

The ordinary high-tail norm is

\[
\|f_H\|^2\sim\frac{XG}{b}\|F\|_{L^2(0,\infty)}^2.
\tag{R56}
\]

To prove it, first restrict to \(b\le E\le2b\) and \(|j|\le b/2\). On this region

\[
\left|w_j(E)^{-1}-b^{-1}\right|
\le C\left(\frac{E-b}{b^2}+\frac{j^2}{b^3}\right).
\]

Set \(E=b+t\), sum \(W_j^2\), and use \(\sum_jW_j^2\sim XG\). The energy integral is \(\|F\|_2^2\), with finite first moment. The omitted spins \(|j|>b/2\) have a fixed Gaussian exponential loss, including their integrable physical edge weights; the energy tail \(E>2b\) has a fixed exponential loss from \(F\). The remainder (R55) and its cross term have an exponential gap as well, using their common energy envelopes and only polynomial endpoint factors. These facts prove (R56), uniformly in \(\kappa\) for every fixed nonzero finite \(F\).

#### Quadratic and mixed tail remainder

The two-measure calculation (R38)–(R47) applies on either side of the cutoff with the following explicit modifications. Before lowering exterior energy to \(b\), retain the stricter region \(b\le E\le2b\), \(|j|\le b/2\). This keeps each spin at most half the energy throughout the collapse. On this region the exterior ordinary measure differs from

\[
\frac1b W_jF(E-b)dE
\]

by weighted variation \(O_F(X^{-3})\), with weight \(1+|j|/X\). This follows by integrating the preceding reciprocal-weight error: \(\sum W_j=O(X)\), \(\sum j^2W_j=O(X^3)\), and \(\int_0^\infty(1+t)|F(t)|dt<\infty\). Extra powers \(|j|/X\) are absorbed by Gaussian moments. The omitted physical region and (R55) have exponentially small polynomial moments. Cut the unbounded energy tail at \(2b\) before applying the finite-band bilinear bound, and control the discarded part by its exponential energy and spin moments and \(|Q|\le C(|jJ|+\sqrt{eE})\).

Thus the exterior mass and first-spin moment are \(O_F(X^{-1})\) and \(O_F(1)\), while the error moments are \(O_F(X^{-3})\) and \(O_F(X^{-2})\). For the actual source the corresponding bounds are \(O(e^S/X)\), \(O(e^S)\), \(O(e^S/X^3)\), and \(O(e^S/X^2)\), by (R38)–(R39). The bilinear replacements cost \(O_F(X^{-2})\) for two tails, and \(O_F(e^SX^{-2})\) for a source-tail pair.

On the remaining central regions both energies lie in \([b/2,2b]\), and all chiral ratios stay uniformly bounded while moving them to \(b\). Each energy derivative costs \(O(\log(2X))\). First deficit or excess moments have the same size as the mass, so the collapse costs \(O_F(X^{-2}\log(2X))\), or \(O_F(e^SX^{-2}\log(2X))\) for the mixed form. The phase errors at \(b,b\) are \(O((j^2+J^2)/a)\), whose double Gaussian sum is \(O(X^2)\) before the \(b^{-2}\) mass factor. Both signs of the energy displacement lead to the same real phases \(4\pi b\) and \(2\pi(j+J)\). Only this linearized model is extended over all integer pairs.

The unchanged central estimate (R43)–(R44) gives a double sum \(O(X^{5/2}\log(2X))\). The complete higher sum (R45)–(R47) gives \(O(X^2\log^3(2X))\), including its separate scalar row, all denominators and the exact integer resonance. The energy integrals multiply these expressions by fixed constants \(\int F\) and \(\int e^{-\lambda t}dt\). Their signs are immaterial to the absolute error bounds. Since \(X^{-2}\log^3(2X)=O(X^{-3/2}\log(2X))\), and the exact scalar moments are \(O_F(X^{-1})\) for the tail and \(O(e^S/X)\) for the source, adding the smaller rank-one pairing proves

\[
|\mathcal B_R(f_H,f_H)|\le C_F X^{-3/2}\log(2X),
\qquad
|\mathcal B_R(r,f_H)|\le C_F e^S X^{-3/2}\log(2X).
\tag{R57}
\]

Here \(\mathcal B_R\) is the kernel pairing of the weighted vectors, equivalently the pairing of their ordinary measures. Equations (R56)–(R57) give

\[
\mathcal B_P(f_H,f_H)
=\frac{XG}{b}\|F\|_2^2(1+o(1)).
\tag{R58}
\]

For a nonzero \(F\), this is positive. Constants may depend on the fixed finite test, and are uniform over the compact \(\kappa\) interval.

#### Actual-source overlap

The algebraic source variation estimate cannot be used alone against the exponentially large low restriction of this test. First replace the actual source by its exact positive vacuum packet using (R25). Since \(\sup|f_L|\le C_Fe^{\alpha_{\max}b}\), this replacement costs a polynomial times \(e^{S/2+\alpha_{\max}b}=o(e^S/X)\): uniformly in the cutoff-ratio interval, \(\alpha_{\max}\kappa<2\pi\sqrt\kappa\).

For the main term \(W_jF(E-b)\), use the pointwise Gaussian packet approximation in the proof of (R38). On \(E=b-t\), its error is bounded by a polynomial in \(t,j/X\) times \(e^{S-\lambda t-\gamma j^2/X^2}/(ba)\). The extra factor satisfies \(|F(-t)|\le C_Fe^{\alpha_{\max}t}\), and \(\lambda-\alpha_{\max}\) is uniformly positive. The weighted error therefore integrates with relative order \(O_F(a^{-1})\). This bound is additive even when the limiting signed overlap vanishes.

The complementary packet region remains exponentially small after this weight. Concavity gives, for \(E\le b\) and every relevant positive \(\alpha\le4\pi\),

\[
4\pi\sqrt{aE}-\alpha E
\le S-\alpha b-(\lambda-\alpha)(b-E),
\]

and the independent Gaussian spin loss remains in the exact square-root exponent. Hence \(\lambda>4\pi\) supplies uniform integrable domination and a fixed loss away from the upper central region. Scalar endpoints use the exact packet numerator's factor \(E\), and nonzero-spin edge weights are integrable. The same estimate bounds the remainder (R55) by a polynomial times \(e^{S-(8\pi/5-\alpha_{\max})b}\), which is negligible. These arguments apply to the actual signed source after its exact exponentially accurate replacement, rather than inferring an overlap from an unweighted local Gaussian limit.

Consequently,

\[
\langle r,f_L\rangle
=\frac{Ae^SXG}{b}\left[L_\lambda(F)+o(1)\right],
\qquad
L_\lambda(F)=\int_0^\infty e^{-\lambda t}F(-t)dt
=\sum_i\frac{c_i}{\lambda-\alpha_i}.
\tag{R59}
\]

The source norm is

\[
\|r\|^2\sim\frac{A^2e^{2S}XG}{2\lambda b}.
\tag{R60}
\]

#### Variational lower bound

The exact null relation (R54), self-adjointness and (R57) yield

\[
\begin{aligned}
\langle\delta,f_L\rangle
&=-\langle r,f_L\rangle-\mathcal B_R(r,f_H)\\
&=-\frac{Ae^SXG}{b}\left[L_\lambda(F)+o(1)\right].
\end{aligned}
\tag{R61}
\]

The mixed remainder is smaller than the displayed scale by \(O_F(X^{-1/2}\log(2X))\). This uses the full bilinear estimate, not positivity or Cauchy–Schwarz alone. Apply the exact variational characterization (R4) to \(\delta\), using the actual finite-band test \(f_L\). Equations (R54), (R58), (R60) and (R61) give, for each fixed nonzero finite \(F\),

\[
\liminf_{a\to\infty}\frac{J_b(\delta)}{\|r\|^2}
\ge\frac{2\lambda|L_\lambda(F)|^2}{\|F\|_2^2}.
\tag{R62}
\]

A single exponent gives \(4\alpha\lambda/(\lambda-\alpha)^2>0\). The full finite span makes this bound arbitrarily large.

#### Unbounded functional on the finite thermal span

Let \(V\) be the real finite linear span of \(t\mapsto e^{-\alpha t}\), \(\alpha\in(\pi,3\pi/2)\), inside \(L^2(0,\infty)\). Distinct exponentials are linearly independent, so the displayed coefficient definition of \(L_\lambda\) is unambiguous. If this functional were bounded on \(V\), continuous extension to its closure and Riesz representation would give \(g_\lambda\in L^2(0,\infty)\) with

\[
\int_0^\infty g_\lambda(t)e^{-\alpha t}dt
=\frac1{\lambda-\alpha},
\qquad \pi<\alpha<3\pi/2.
\tag{R63}
\]

Its Laplace transform is holomorphic on \(\operatorname{Re}z>0\), with absolute bound \(\|g_\lambda\|_2/(2\operatorname{Re}z)^{1/2}\). The identity theorem would make it equal to \(1/(\lambda-z)\) on that half-plane with the point \(\lambda\) removed, a connected domain. Approaching the positive real point \(\lambda\) contradicts that bound and holomorphy. Thus

\[
\sup_{0\ne F\in V}
\frac{2\lambda|L_\lambda(F)|^2}{\|F\|_2^2}=+\infty.
\tag{R64}
\]

For each fixed target \(M\), choose one finite \(F\) with the quotient above greater than \(2M\), and then take \(a\) large in (R62). This proves the first limit in (R50) without interchanging the charge limit and the number of thermal heights. Equation (R48) proves the second limit, because its remaining error is \(o(\|r\|^2)\).

The same conclusion is uniform in \(\kappa\). For each point of the compact cutoff-ratio interval choose a finite \(F\) with quotient greater than \(4M\). Its quotient is continuous in \(\kappa\), so it remains above \(2M\) on a neighborhood. Compactness gives a finite subcover and finitely many fixed tests. All fixed-test asymptotic errors above are uniform in \(\kappa\); taking the maximum of their finitely many charge thresholds leaves the actual quotient above \(M\) throughout the interval. Hence

\[
\inf_{\kappa\in[1/400,1/200]}
\frac{J_{\kappa a}((P_{\kappa a}-I)r_{a,\kappa})}
{\|r_{a,\kappa}\|^2}\longrightarrow+\infty,
\qquad
\inf_{\kappa\in[1/400,1/200]}
\frac{J_{\kappa a}(r_{a,\kappa})}{\|r_{a,\kappa}\|^2}
\longrightarrow+\infty.
\tag{R65}
\]

Here \(r_{a,\kappa}\) denotes the prescribed preprocessing at that cutoff.

#### Finite matrix certificate

The same thermal span has an explicit finite algebraic certificate. Choose distinct \(\alpha_1,\ldots,\alpha_N\in(\pi,3\pi/2)\), and put

\[
\mathsf C_{ij}=\frac1{\alpha_i+\alpha_j},\qquad
v_i=\frac1{\lambda-\alpha_i},\qquad c=\mathsf C^{-1}v.
\]

The matrix \(\mathsf C\) is positive definite: it is the \(L^2(0,\infty)\) Gram matrix of the linearly independent exponentials. For \(F(t)=\sum_i c_i e^{-\alpha_i t}\), both \(L_\lambda(F)\) and \(\|F\|_2^2\) equal \(v^T\mathsf C^{-1}v>0\).

Append the formal rate \(-\lambda\) to this rational Cauchy matrix. Its new column is \(-v\), and its last diagonal entry is \(-1/(2\lambda)\). The finite determinant identity

\[
\det\left(\frac1{\beta_i+\beta_j}\right)_{i,j=1}^m
=\frac{\prod_{i<j}(\beta_i-\beta_j)^2}
{\prod_i(2\beta_i)\prod_{i<j}(\beta_i+\beta_j)^2}
\]

gives the augmented-to-original determinant ratio

\[
-\frac1{2\lambda}\prod_{i=1}^N
\left(\frac{\lambda+\alpha_i}{\lambda-\alpha_i}\right)^2.
\]

The determinant formula follows by first treating row and column parameters as independent, clearing denominators and factoring the two alternating Vandermonde factors, then setting the two parameter lists equal; all denominators here are nonzero. The Schur complement gives the same ratio as \(-1/(2\lambda)-v^T\mathsf C^{-1}v\). The negative formal rate is used only in this finite rational-matrix identity, and represents no integrable thermal test. Consequently the lower quotient in (R62), for this explicit coefficient choice, is

\[
\boxed{
\frac{2\lambda|L_\lambda(F)|^2}{\|F\|_2^2}
=2\lambda v^T\mathsf C^{-1}v
=\prod_{i=1}^N
\left(\frac{\lambda+\alpha_i}{\lambda-\alpha_i}\right)^2-1.}
\tag{R66}
\]

For example choose \(\alpha_i=\pi+\pi i/[2(N+1)]\), independently of \(\kappa\). Since \(20\sqrt2\,\pi\le\lambda_\kappa\le40\pi\),

\[
2\lambda_\kappa v^T\mathsf C^{-1}v
\ge\left(\frac{41}{39}\right)^{2N}-1.
\tag{R67}
\]

For each fixed \(N\), the coefficient vector \(\mathsf C^{-1}v(\lambda_\kappa)\) varies continuously over the compact cutoff-ratio interval, and its nonzero squared norm has a positive minimum. The fixed-test estimates are uniform for this compact family of coefficients. Thus one can choose a finite \(N\) to exceed any target in (R67), and then take \(a\) uniformly large. This gives a finite-matrix proof of (R65) as well. At this fixed-family stage no rate in \(a\) follows, because the charge threshold has not been bounded in terms of \(N\). The growing-family argument below supplies that additional control.

This fixed-family conclusion excludes a bounded multiple of the ordinary squared source norm for either inverse energy, without yet giving a rate. It gives no sign of the solved continuum and no exclusion of all proportional-cutoff repairs. The next subsection proves that scalar subtraction cannot remove this amplification. Exterior columns and the discrete positive-integer spectrum conditions of Conjecture C remain separate.

### Amplification after scalar subtraction

The amplification in (R50) survives an arbitrary scalar subtraction from the prescribed actual preprocessed source. This includes the coefficient in the exact [threshold-compatible inverse equation](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#threshold-compatible-flow). No independently growing reserve is added. The conclusion remains an inverse-energy statement and supplies no exterior continuum sign.

Fix \(\kappa\in[1/400,1/200]\), let \(a=100K/31\to\infty\), and put

\[
X=\sqrt a,\quad b=\kappa a,\quad
r=\rho_L,\quad \delta=(P_b-I)r,
\quad \lambda=\frac{2\pi}{\sqrt\kappa},
\quad \gamma=\frac{\pi}{2\kappa^{3/2}},
\quad D_\kappa=\kappa^{-1/4}.
\]

The constants \(S=4\pi a\sqrt\kappa\) and \(A=\tfrac12(1-e^{-2\pi\sqrt\kappa})^2\) are the actual-source packet constants. The conclusion is

\[
\boxed{
\inf_{\eta\in\mathbb R}
\frac{J_b(r-\eta g_b)}{\|r\|^2}\longrightarrow\infty,
\qquad
\inf_{\eta\in\mathbb R}
\frac{J_b(\delta-\eta g_b)}{\|r\|^2}\longrightarrow\infty.}
\tag{R68}
\]

The same assertions hold with complex \(\eta\), uniformly over the displayed compact cutoff-ratio interval. The infimum is taken separately at every \(a\); no restriction on the size, sign, or dependence on \(a\) of that scalar coefficient is imposed.

#### Fixed finite thermal family

Let \(V\) be the real finite linear span in \(L^2(0,\infty)\) of \(t\mapsto e^{-\alpha t}\), with \(\alpha\in(\pi,3\pi/2)\). For a fixed element

\[
F(t)=\sum_{i=1}^m c_i e^{-\alpha_i t},
\quad
M(F)=\int_0^\infty F(t)dt=\sum_i\frac{c_i}{\alpha_i},
\quad
L_\lambda(F)=\int_0^\infty e^{-\lambda t}F(-t)dt
=\sum_i\frac{c_i}{\lambda-\alpha_i},
\tag{R69}
\]

both integrals converge absolutely. In the second integral \(F(-t)\) means the same finite exponential formula; \(\lambda>3\pi/2\).

Here is the exact probe construction, so its linear dependence on \(F\) is explicit. Use the normalized positive periodized Gaussian

\[
p_a(x)=\sqrt{\pi/\gamma}\,X
\sum_{n\in\mathbb Z}e^{-\pi^2X^2(x+n)^2/\gamma},
\qquad -\tfrac12\le x\le\tfrac12,
\]

whose Fourier coefficients are \(W_j=e^{-\gamma j^2/X^2}\). For \(z=x+iy\), write \(-1/z=x_S+iy_S\), and define

\[
u_{y,j}(E)=\int_{-1/2}^{1/2}p_a(x)
\left[\sqrt y e^{-2\pi yE+2\pi ijx}
-\sqrt{y_S}e^{-2\pi y_SE+2\pi ijx_S}\right]dx,
\quad \tau_a(y)=u_{y,0}(0).
\]

Put \(y_i=\alpha_i/(2\pi)\), \(y_*=4/5\), and

\[
\begin{aligned}
B_a(F)&=\frac{\sum_i c_i e^{\alpha_i b}\tau_a(y_i)/\sqrt{y_i}}
{\tau_a(y_*)},\\
f_a(F)_j(E)&=\sum_i\frac{c_i e^{\alpha_i b}}{\sqrt{y_i}}u_{y_i,j}(E)
-B_a(F)u_{y_*,j}(E).
\end{aligned}
\tag{R70}
\]

The denominator \(\tau_a(y_*)\) is bounded away from zero. In fact \(x^2+y_*^2\le89/100<1\) throughout the period interval, so \(\sqrt{y_S}>\sqrt{y_*}\) with a uniform gap. All these probes are real and even in spin, satisfy \(f_a(F)_0(0)=0\), and depend linearly on \(F\).

The exact canonical thermal-crossing identity, including the scalar atom, proves

\[
P f_a(F)=0,
\qquad \langle g,f_a(F)\rangle=0.
\tag{R71}
\]

These are ordinary absolutely convergent identities on the full physical energy cone. For completeness, applying the signed spatial functional in (R70) to a fixed uncensored seed completion gives its direct coordinate \(f_a(F)_j(e)\), the atom \(c_j f_a(F)_0(0)=0\), and the complete reciprocal-kernel integral. Modularity makes their sum zero. Every thermal point has scalar half-moment \(\sqrt y\int_0^\infty E^{-1/2}e^{-2\pi yE}dE=1/\sqrt2\); its crossing difference therefore has zero \(g\)-moment. Exponential energy decay, the scalar \(O(E)\) zero, and the integrable nonzero-spin edges give every polynomial absolute moment needed by \(|Q_{jJ}(e,E)|\le C(|jJ|+\sqrt{eE})\). No bounded global full-spin operator is assumed.

Write \(f_L(F)=\mathbf1_{E<b}f_a(F)\), \(f_H(F)=\mathbf1_{E>b}f_a(F)\). The exact null identities imply

\[
P_b f_L(F)=-R_{LH}f_H(F),
\quad
\langle f_L(F),P_bf_L(F)\rangle
=\mathcal B_P(f_H(F),f_H(F)),
\quad
\langle g_b,f_L(F)\rangle=-\langle g,f_H(F)\rangle.
\tag{R72}
\]

Equations (R57)–(R60) establish, for each fixed finite \(F\),

\[
\begin{aligned}
\mathcal B_P(f_H(F),f_H(F))
&=\frac{D_\kappa}{X}\bigl(\|F\|_2^2+o(1)\bigr),\\
\langle r,f_L(F)\rangle
&=\frac{Ae^S D_\kappa}{X}\bigl(L_\lambda(F)+o(1)\bigr),\\
\mathcal B_R(r,f_H(F))
&=O_F(e^S X^{-3/2}\log(2X)),\\
\|r\|^2&\sim\frac{A^2e^{2S}D_\kappa}{2\lambda X}.
\end{aligned}
\tag{R73}
\]

The errors in the overlaps are additive, so (R73) remains valid when \(L_\lambda(F)=0\). The proof retains all spins and every denominator: trim the tail to \(b\le E\le2b\), \(|j|\le b/2\) before collapsing energy to \(b\); the removed edge and energy regions have exponentially small polynomial moments. The weighted Gaussian replacement error is \(O_F(X^{-3})\), the central double sum is \(O(X^{5/2}\log X)\), and the complete higher double sum is \(O(X^2\log^3 X)\), with scalar output handled separately. Thus (R73) uses the full estimates proved in the preceding subsection.

#### Exact tail half-moment

The scalar tail of (R70) is particularly simple. Since \(W_0=1\),

\[
f_a(F)_0(b+t)=F(t)+h_{a,F}(b+t),
\qquad
|h_{a,F}(b+t)|\le C_F e^{-\varepsilon_F b}e^{-q_*t},
\quad q_*=\frac{8\pi}{5},
\quad \varepsilon_F=q_*-\max_i\alpha_i>\frac\pi{10}.
\tag{R74}
\]

Indeed, the original height \(y_i\) contributes exactly \(c_i e^{-\alpha_i(E-b)}\). The balancing height is \(4/5\). Every transformed height in (R70) exceeds \(4/5\), including the endpoints of the full period interval: its minimum for \(y_i\in[1/2,3/4]\) is \(12/13\), and for \(y_*\) it is \(80/89\). Also \(|B_a(F)|\le C_F e^{\alpha_{\max}b}\). This proves (R74) with constants uniform in the compact cutoff-ratio interval for fixed \(F\).

Define the exact scalar tail half-moment

\[
d_F(a)=\langle g,f_H(F)\rangle
=\int_b^\infty f_a(F)_0(E)\frac{dE}{\sqrt E}.
\]

The expansion

\[
(b+t)^{-1/2}=b^{-1/2}
\left[1-\frac{t}{2b}+O(t^2/b^2)\right],\qquad t\ge0,
\]

has a uniform remainder: the second derivative of \((1+u)^{-1/2}\) is bounded for \(u\ge0\). Every absolute polynomial moment of the fixed \(F\) is finite. Integrating this expansion and (R74) gives

\[
\boxed{
d_F(a)=b^{-1/2}\left[M(F)-\frac1{2b}\int_0^\infty tF(t)dt+O_F(b^{-2})\right]
+O_F(b^{-1/2}e^{-\varepsilon_F b}).}
\tag{R75}
\]

This is an exact-moment asymptotic, rather than an assertion that merely vanishing leading mass is enough for a threshold subtraction of arbitrary size.

#### Annihilation at each finite cutoff

Now fix a nonzero \(F\in V\) with \(M(F)=0\). Choose once and for all \(H(t)=e^{-\alpha_0t}\), with \(\alpha_0\in(\pi,3\pi/2)\). Then \(M(H)=1/\alpha_0>0\), and (R75) gives

\[
d_H(a)=\frac{b^{-1/2}}{\alpha_0}(1+O(b^{-1})),
\qquad d_F(a)=O_F(b^{-3/2}).
\]

In particular \(d_H(a)\ne0\) for all sufficiently large allowed \(a\). Define

\[
\theta_a=\frac{d_F(a)}{d_H(a)}=O_F(b^{-1}),
\qquad
\widetilde f_a=f_a(F)-\theta_a f_a(H),
\qquad v_a=\mathbf1_{E<b}\widetilde f_a.
\tag{R76}
\]

Both component probes have the exact full null and zero full half-moment. Equation (R76) cancels the tail half-moment exactly, so

\[
P\widetilde f_a=0,
\qquad
\langle g,\mathbf1_{E>b}\widetilde f_a\rangle=0,
\qquad
\boxed{\langle g_b,v_a\rangle=0.}
\tag{R77}
\]

The correction does not change the leading asymptotics. All probes use the one fixed finite union of the exponents of \(F\) and \(H\), and their coefficients remain bounded and converge to those of \(F\). Every linear overlap error in (R73) is uniform on bounded subsets of this finite coefficient space. For quadratic forms, the corresponding assertion follows from the finitely many polarized basis pairings. Therefore

\[
\begin{aligned}
\langle v_a,P_bv_a\rangle
&=\frac{D_\kappa}{X}\bigl(\|F\|_2^2+o(1)\bigr),\\
\langle r,v_a\rangle
&=\frac{Ae^SD_\kappa}{X}\bigl(L_\lambda(F)+o(1)\bigr),\\
\langle\delta,v_a\rangle
&=-\frac{Ae^SD_\kappa}{X}\bigl(L_\lambda(F)+o(1)\bigr).
\end{aligned}
\tag{R78}
\]

The last equality uses the exact disjoint-block null identity and the mixed estimate in (R73). It does not follow from positivity alone. For every fixed nonzero \(F\), the first line is positive for all sufficiently large \(a\).

#### The constrained source functional is still unbounded

The functional \(L_\lambda\) is unbounded in the ordinary \(L^2\) norm even on

\[
V_0=\{F\in V:M(F)=0\}.
\]

Suppose instead that \(|L_\lambda(F)|\le C\|F\|_2\) for every \(F\in V_0\). Extend this bounded functional continuously to the closure of \(V_0\) in real \(L^2(0,\infty)\). Riesz representation on that closed subspace gives a real \(h\in L^2(0,\infty)\) with

\[
L_\lambda(F)=\int_0^\infty h(t)F(t)dt,
\qquad F\in V_0.
\]

The difference of these two linear functionals on \(V\) vanishes on the algebraic kernel of \(M\). Since \(M(H)\ne0\), it must equal \(cM\) for some real constant \(c\). Applying the resulting identity to each exponential gives

\[
G(\alpha):=\int_0^\infty h(t)e^{-\alpha t}dt
=\frac1{\lambda-\alpha}-\frac c\alpha,
\qquad \pi<\alpha<3\pi/2.
\tag{R79}
\]

For \(\Re z>0\), the Laplace transform \(G(z)\) is holomorphic and satisfies \(|G(z)|\le\|h\|_2/(2\Re z)^{1/2}\), by Cauchy–Schwarz. Therefore

\[
(\lambda-z)\left[G(z)+\frac c z\right]
\]

is holomorphic throughout \(\Re z>0\). Equation (R79) makes it equal to one on a real interval inside that domain. The identity theorem makes it one everywhere there, whereas at \(z=\lambda\) it is zero. This contradiction proves

\[
\boxed{
\sup_{0\ne F\in V_0}
\frac{2\lambda|L_\lambda(F)|^2}{\|F\|_2^2}=\infty.}
\tag{R80}
\]

No continuity of the mass functional \(M\) on the full \(L^2\) space is asserted or used. Only its algebraic codimension-one kernel inside the finite exponential span is used.

#### Uniformity in the scalar subtraction

For any real or complex \(\eta\), equation (R77) gives the exact pairings

\[
\langle r-\eta g_b,v_a\rangle=\langle r,v_a\rangle,
\qquad
\langle\delta-\eta g_b,v_a\rangle=\langle\delta,v_a\rangle.
\]

Apply the variational Cauchy–Schwarz inequality for the fixed positive invertible \(P_b\). The denominator \(\langle v_a,P_bv_a\rangle\) does not depend on \(\eta\). Equations (R73) and (R78) therefore give, for each fixed nonzero \(F\in V_0\),

\[
\begin{aligned}
\liminf_{a\to\infty}\inf_{\eta\in\mathbb C}
\frac{J_b(r-\eta g_b)}{\|r\|^2}
&\ge\frac{2\lambda|L_\lambda(F)|^2}{\|F\|_2^2},\\
\liminf_{a\to\infty}\inf_{\eta\in\mathbb C}
\frac{J_b(\delta-\eta g_b)}{\|r\|^2}
&\ge\frac{2\lambda|L_\lambda(F)|^2}{\|F\|_2^2}.
\end{aligned}
\tag{R81}
\]

For any desired lower threshold, first choose one fixed finite \(F\in V_0\) using (R80), then let \(a\to\infty\). The coefficient correction in (R76) uses the same fixed finite basis and tends to zero. Equation (R81) proves (R68), including complex scalar subtraction. It does not exchange the charge limit with an increasing family of thermal heights.

The conclusion is also uniform over the compact cutoff-ratio interval when using the uniform fixed-family estimates already established there. For a target bound and each \(\kappa\), choose a fixed \(F\in V_0\) whose right side in (R81) exceeds twice that bound. This quotient is continuous in \(\kappa\). Each chosen \(F\) therefore works on a neighborhood; compactness gives a finite subcover and only finitely many fixed probes. Use the same \(H\) in (R76) throughout. The finitely many coefficient corrections, moment expansions and overlap errors are uniform, proving the corresponding limit after taking an additional infimum over \(\kappa\).

For the actual threshold-compatible solution, wherever its scalar compatibility denominator is nonzero, the inverse source has the form \(r-\lambda_b g_b\). Equation (R68) applies to that coefficient without any estimate of \(\lambda_b\). It proves divergent Gram-energy amplification relative to the ordinary squared norm of the original actual source. This fixed-family argument supplies no quantitative divergence rate; (R88) below provides one. Neither argument supplies a pointwise inverse or exterior continuum sign. Additional independently growing reserves still change the source and remain outside the claim. The second assertion in (R68) concerns subtraction from the defect itself. The defect of the shifted source \(r-\eta g_b\) is instead \(\delta-\eta(P_b-I)g_b\), and no claim about that different quantity is used.

#### Explicit finite zero-integral certificate

The constrained unboundedness in (R80) also has an explicit finite algebraic certificate. This independently checked calculation uses only positive distinct thermal rates in its actual test functions. A negative auxiliary rate below is used solely inside a finite rational determinant identity.

Fix distinct \(\alpha_1,\ldots,\alpha_N\in(\pi,3\pi/2)\), with \(N\ge2\), and define

\[
\mathsf C_{ij}=\frac1{\alpha_i+\alpha_j},
\qquad v_i=\frac1{\lambda-\alpha_i},
\qquad m_i=\frac1{\alpha_i},
\qquad A_\Sigma=\sum_i\frac1{\alpha_i},
\qquad
\mathscr P_N=\prod_{i=1}^N\frac{\lambda+\alpha_i}{\lambda-\alpha_i}.
\tag{R82}
\]

The Cauchy matrix \(\mathsf C\) is positive definite: it is the ordinary \(L^2(0,\infty)\) Gram matrix of the linearly independent real exponentials. For \(F(t)=\sum_i c_i e^{-\alpha_i t}\), one has \(\|F\|_2^2=c^T\mathsf C c\), \(L_\lambda(F)=c^Tv\), and \(M(F)=m^Tc\).

First, append the formal rate \(-\lambda\) to the Cauchy determinant. Its last column above the diagonal is \(-v\), and the last diagonal entry is \(-1/(2\lambda)\). The finite Cauchy determinant formula gives

\[
\frac{\det\widetilde{\mathsf C}}{\det \mathsf C}
=-\frac{\mathscr P_N^2}{2\lambda}.
\]

Equivalently, this follows from the product formula \(\det \mathsf C=\prod_{i<j}(\alpha_i-\alpha_j)^2/\prod_{i,j}(\alpha_i+\alpha_j)\), applied as a rational algebraic identity after adding \(-\lambda\). The ordinary finite Schur-complement determinant gives the same ratio as \(-1/(2\lambda)-v^T\mathsf C^{-1}v\). Hence

\[
2\lambda v^T\mathsf C^{-1}v=\mathscr P_N^2-1.
\tag{R83}
\]

No integrability or Gram positivity is attributed to the appended negative rate.

To impose the integral constraint, set \(d=\mathsf C^{-1}m\) and \(B(z)=\prod_i(z-\alpha_i)/(z+\alpha_i)\). The exact rational interpolation identity is

\[
\sum_i\frac{d_i}{z+\alpha_i}
=\frac{1-(-1)^N B(z)}z.
\tag{R84}
\]

The right side is regular at zero, decays at infinity, has only the simple poles \(-\alpha_i\), and takes the value \(1/\alpha_j\) at \(z=\alpha_j\). Its partial-fraction coefficients therefore solve precisely \(\mathsf C d=m\). Since \(B(0)=(-1)^N\) and \(B'(0)=-2A_\Sigma(-1)^N\), evaluation at zero gives the first identity below. Evaluation at \(-\lambda\), where \(B(-\lambda)=\mathscr P_N\), gives the second, with the minus sign from \(\alpha_i-\lambda\) included:

\[
m^T\mathsf C^{-1}m=2A_\Sigma,
\qquad
v^T\mathsf C^{-1}m=\frac{1-(-1)^N\mathscr P_N}{\lambda}.
\tag{R85}
\]

The \(\mathsf C\)-orthogonal projection of \(\mathsf C^{-1}v\) to \(m^Tc=0\) is

\[
c_N=\mathsf C^{-1}v-
\frac{v^T\mathsf C^{-1}m}{m^T\mathsf C^{-1}m}\mathsf C^{-1}m,
\qquad F_N(t)=\sum_i(c_N)_i e^{-\alpha_i t}.
\]

It satisfies \(M(F_N)=0\). It is nonzero for \(N\ge2\): otherwise \(v\) would be proportional to \(m\), forcing \(\alpha_i/(\lambda-\alpha_i)\) to be constant at distinct positive rates, which contradicts its strict monotonicity. Moreover \(c_N^Tv=c_N^T\mathsf C c_N>0\). Therefore (R83) and (R85) give the attained constrained quotient

\[
\boxed{
\frac{2\lambda|L_\lambda(F_N)|^2}{\|F_N\|_2^2}
=\mathscr P_N^2-1
-\frac{[1-(-1)^N\mathscr P_N]^2}{\lambda A_\Sigma}.}
\tag{R86}
\]

This is the constrained supremum over the fixed \(N\)-dimensional span, since \(c_N\) is its Riesz representative in the \(\mathsf C\) metric. The same algebra gives zero for \(N=1\), when there is no nonzero constrained vector.

Choose, for example,

\[
\alpha_i=\pi+\frac{\pi i}{2(N+1)},\qquad 1\le i\le N.
\]

These rates are independent of \(\kappa\). Since \(20\sqrt2\,\pi\le\lambda\le40\pi\),

\[
\mathscr P_N\ge\left(\frac{41}{39}\right)^N,
\qquad
\lambda A_\Sigma\ge\frac{40\sqrt2}{3}N,
\qquad
[1-(-1)^N\mathscr P_N]^2\le4\mathscr P_N^2.
\]

Substitution into (R86) yields the explicit uniform lower certificate

\[
\boxed{
\frac{2\lambda|L_\lambda(F_N)|^2}{\|F_N\|_2^2}
\ge\left(1-\frac{3}{10\sqrt2\,N}\right)
\left(\frac{41}{39}\right)^{2N}-1
\longrightarrow\infty.}
\tag{R87}
\]

For each fixed \(N\), the coefficients \(c_N(\kappa)\) are continuous and bounded on the compact cutoff-ratio interval, and \(\|F_N\|_2^2\) has a positive minimum there. The last fact follows from the established nonzero projection for every \(\lambda\) in that compact interval. Thus the fixed-basis estimates used in (R75)–(R78) are uniform for this explicit family.

To obtain exact threshold orthogonality, apply (R76) to \(F_N\) and the fixed auxiliary \(H(t)=e^{-\alpha_0t}\). The coefficient correction is \(O_N(b^{-1})\) uniformly in \(\kappa\), and preserves the limiting quotient (R86). It follows from (R81) that each of its two left sides, with an additional infimum over \(\kappa\), is bounded below by the right side of (R87). First choose one fixed finite \(N\) for a prescribed target bound, then take \(a\) large. This proves the uniform version of (R68) by an explicit finite matrix construction, independently of the Laplace/Riesz contradiction. A rate does not follow by varying \(N\) in these fixed-family asymptotics. The next subsection bounds the coefficients and errors uniformly before choosing a growing \(N(a)\).

### Quantitative amplification from a growing thermal family

The source \(r=r_{a,\kappa}\) is exactly the prescribed preprocessed censored-pair reference used in (R50)–(R87), with no additional growing reserve. Put \(\delta=(P_b-I)r\), \(X=\sqrt a\), \(b=\kappa a\), and \(\kappa\in[1/400,1/200]\). All limits use the allowed sequence \(a=100K_{\mathrm{seed}}/31\).

There are constants \(c>0,a_0<\infty\), independent of \(\kappa\), such that, for all allowed \(a\ge a_0\),

\[
\boxed{
\inf_{\eta\in\mathbb C}\frac{J_b(r-\eta g_b)}{\|r\|^2}
\ge c a^{\varepsilon_*},\qquad
\inf_{\eta\in\mathbb C}\frac{J_b(\delta-\eta g_b)}{\|r\|^2}
\ge c a^{\varepsilon_*},}
\tag{R88}
\]

where one explicit choice is

\[
\boxed{
\varepsilon_*=\frac{\log(41/39)}{8\log(2^{15})}
\approx0.00060125.}
\tag{R89}
\]

The small exponent is chosen for a simple error margin. No claim of optimality is made. The second expression concerns subtraction from the defect itself, not the defect of the shifted source. The result gives no pointwise inverse or exterior-continuum sign.

#### Uniform finite-family estimate

The first step supplies the uniformity that a fixed-family asymptotic by itself would not provide. Allow an arbitrary finite real sum

\[
F(t)=\sum_{i=1}^N c_i e^{-\alpha_i t},
\qquad \pi\le\alpha_i\le3\pi/2,
\qquad B=\sum_i|c_i|.
\]

The constants in this subsection do not depend on \(N\), rate spacing, or coefficients. The endpoints of the rate interval are harmless for these estimates. Write

\[
\lambda=\frac{2\pi}{\sqrt\kappa},\quad
\gamma=\frac{\pi}{2\kappa^{3/2}},\quad
S=4\pi a\sqrt\kappa,\quad
A=\tfrac12(1-e^{-2\pi\sqrt\kappa})^2,\quad
D_\kappa=\kappa^{-1/4},\quad
\epsilon_X=X^{-1/2}\log(2X).
\]

The constants \(A,D_\kappa,\lambda\) are bounded above and below by positive absolute constants on the stated interval.

For every fixed nonnegative integer \(k\),

\[
|F(t)|\le B e^{-\pi t}\quad(t\ge0),\qquad
|F(-t)|\le B e^{(3\pi/2)t},\qquad
\int_0^\infty t^k|F(t)|dt\le \frac{k!}{\pi^{k+1}}B.
\tag{R90}
\]

These bounds replace every implicit fixed-\(F\) constant in the retained argument. No rate derivative or inverse rate-spacing factor enters that analytic argument.

Use the exact thermal construction \(f_a(F)\) in (R70), with the same periodized Gaussian and balancing height \(y_*=4/5\). Its construction is linear in the coefficients. Uniformly for \(y_i=\alpha_i/(2\pi)\in[1/2,3/4]\), the balancing denominator is bounded away from zero and the height coefficients are bounded. All transformed heights are at least \(12/13\), or \(80/89\) for the balance. Thus, with \(q_*=8\pi/5\),

\[
f_a(F)_j(E)=W_jF(E-b)+h_{a,F,j}(E),
\qquad
|h_{a,F,j}(E)|\le C B e^{(3\pi/2)b}e^{-q_*E},
\quad W_j=e^{-\gamma j^2/X^2}.
\tag{R91}
\]

The uniform tail gap is at least \(\pi/10\). The exact identities \(Pf_a(F)=0\), \(\langle g,f_a(F)\rangle=0\), and \(f_a(F)_0(0)=0\) hold for every finite sum at every \(a\), irrespective of \(B\). Each such vector has the full moment domain required for the canonical kernel identities.

##### Quadratic tail error

The retained two-measure calculation gives the quantitative form

\[
\left|
\mathcal B_P(f_H(F),f_H(F))
-\frac{D_\kappa}{X}\|F\|_2^2
\right|
\le \frac{C D_\kappa}{X}B^2\epsilon_X.
\tag{R92}
\]

Here and below \(X\ge X_0\), for an absolute \(X_0\), suffices. Details of coefficient dependence are as follows.

Trim first to \(b\le E\le2b\), \(|j|\le b/2\). Replacing its ordinary measure by \(b^{-1}W_jF(E-b)dE\) costs weighted variation at most \(CBX^{-3}\), with weight \(1+|j|/X\), from (R90) and

\[
|w_j(E)^{-1}-b^{-1}|
\le C[(E-b)b^{-2}+j^2b^{-3}].
\]

Its mass, first-spin moment, and square-root-energy moment are \(O(B/X)\), \(O(B)\), and \(O(B)\). Its absolute excess-energy moment is \(O(B/X)\). The omitted physical spin edges and energies have exponential loss, uniformly in rates, and (R91) has the fixed gap \(\pi/10\). Their polynomial moments are \(O(B e^{-cX^2})\), after reducing \(c>0\) to absorb polynomial factors.

The joint bound \(|Q_{jJ}(e,E)|\le C(|jJ|+\sqrt{eE})\) therefore gives two-measure replacement errors \(CB^2X^{-2}\). Energy collapse and phase linearization give \(CB^2X^{-2}\log(2X)\). Both energy variables remain physically central along the collapse to \(b\). The continued zeroth double sum is \(O(X^{5/2}\log(2X))\); the full higher double sum is \(O(X^2\log^3(2X))\), including its scalar row, all denominators and resonance. The collapsed mass factor in each variable is \(b^{-1}\int F\), bounded by \(CB/X^2\). Hence their kernel pairing is at most

\[
CB^2[X^{-3/2}\log(2X)+X^{-2}\log^3(2X)]
\le CB^2X^{-3/2}\log(2X).
\]

The scalar rank-one term is \(O(B^2X^{-2})\). The ordinary tail norm has error \(O(B^2X^{-3})\) from the same reciprocal-weight expansion, Gaussian summation and fixed exponential tails. These statements prove (R92). Equivalently, apply these uniform estimates to every ordered pair of basis rates and sum \(|c_i c_j|\); this is exactly \(B^2\), not an additional factor depending on \(N\).

##### Actual-source and mixed errors

The same proof with one actual-source variable gives

\[
|\mathcal B_R(r,f_H(F))|
\le C B e^S X^{-3/2}\log(2X).
\tag{R93}
\]

Indeed the actual-source weighted replacement and moment estimates in (R38)–(R39) have amplitudes \(e^S\), while the other variable has amplitudes \(B\) just listed. Every bilinear error is therefore proportional to \(Be^S\). The central and higher sums depend on the common spin Gaussian and common collapsed energy, not on the thermal rate. The same scalar row and rank-one terms remain included.

The direct low-source overlap has the stronger bound

\[
\left|
\langle r,f_L(F)\rangle
-\frac{Ae^SD_\kappa}{X}L_\lambda(F)
\right|
\le \frac{CAe^SD_\kappa}{X}B X^{-2},
\qquad
L_\lambda(F)=\sum_i\frac{c_i}{\lambda-\alpha_i}.
\tag{R94}
\]

To check all exponential scales in this assertion, first replace the actual source by its exact positive vacuum packet. The retained global error is \(C a^L e^{S/2}\), with fixed absolute \(L\), and \(\sup|f_L(F)|\le CB e^{(3\pi/2)b}\). Its overlap cost is \(CBa^L e^{S/2+(3\pi/2)b}\). Uniformly in \(\kappa\),

\[
S/2-(3\pi/2)b
=[2\pi\sqrt\kappa-(3\pi/2)\kappa]a\ge c a.
\]

It is therefore at most the right side of (R94) for sufficiently large absolute \(X\), without any restriction on \(B\) or \(N\).

On the central packet region, the pointwise ordinary-density error is at most

\[
\frac{Ce^S}{bX^2}e^{-\lambda t-\gamma j^2/X^2}
(1+t^2+j^4/X^4),\qquad t=b-E.
\]

Multiplication by \(W_jF(-t)\), followed by (R90), leaves the uniform positive energy gap \(\lambda-3\pi/2\). Summation and integration cost \(CB e^SX^{-3}\). The main Gaussian sum is \(X\kappa^{3/4}\) up to exponentially small error, giving the coefficient \(D_\kappa/X\) in (R94).

For the complementary exact-packet region, use the global square-root bound, for \(E\le b\) and \(0\le s\le q_*\),

\[
2\pi\sqrt a[\sqrt{E+j}+\sqrt{E-j}]-sE
\le S-sb-(\lambda-s)(b-E)-\gamma j^2/X^2.
\tag{R95}
\]

The first part is concavity in \(E\); the spin part follows from \(\sqrt{1+u}+\sqrt{1-u}\le2-u^2/4\) for \(|u|\le1\), and \(E\le b\). On \(E<b/2\) there is a fixed energy loss; on \(E\ge b/2\), \(|j|>E/2\), there is a fixed Gaussian loss. The endpoint prefactor can be bounded explicitly. For \(a\ge2\), integrating the derivative of \(\cosh(2\pi\sqrt{av})\) and using \(\sinh t/t\le e^t\) gives

\[
0\le D_a(v)\le4\pi^2v e^{2\pi\sqrt{av}},
\qquad
\frac{q_j^{[1]}(E)}{w_j(E)}
\le32\pi^4\sqrt{E^2-j^2}\,
e^{2\pi\sqrt a[\sqrt{E+j}+\sqrt{E-j}]}
\le CE e^{2\pi\sqrt a[\sqrt{E+j}+\sqrt{E-j}]}.
\]

Thus the exact vacuum-null factors remove the scalar-origin and physical spin-edge singularities, with only polynomial prefactors. The complementary region is \(CB\operatorname{poly}(a)e^{S-ca}\), after the compensating \(e^{\alpha_i b}\) factors.

Finally (R91), integrated against the positive packet with \(s=q_*\) in (R95), contributes at most \(CB\operatorname{poly}(a)e^{S-(\pi/10)b}\). Its actual-source replacement has already been included above. These uniform gaps justify absorbing all exponential errors into \(CB e^SX^{-3}\). This proves (R94), with additive error even if \(L_\lambda(F)=0\).

The same retained packet estimates give a uniform source normalization

\[
\|r\|^2=\frac{A^2e^{2S}D_\kappa}{2\lambda X}(1+o(1)),
\tag{R96}
\]

where the \(o(1)\) is independent of \(F,N,B\), since it concerns only the prescribed source.

#### Exact scalar annihilation with quantitative error

Now impose \(M(F)=\sum_i c_i/\alpha_i=0\). Choose the fixed auxiliary \(H(t)=e^{-(5\pi/4)t}\). Its rate may coincide with a rate of \(F\); no independence is needed for this correction.

Let \(d_F(a)=\langle g,f_H(F)\rangle\). From (R90), (R91), and \(|(b+t)^{-1/2}-b^{-1/2}|\le t/(2b^{3/2})\), one obtains

\[
|d_F(a)|\le CB b^{-3/2},
\qquad
d_H(a)=\frac{b^{-1/2}}{5\pi/4}(1+O(b^{-1})).
\tag{R97}
\]

The exponential error is bounded by \(CBb^{-1/2}e^{-(\pi/10)b}\) and absorbed. Thus \(d_H(a)\ne0\) for every sufficiently large absolute \(X\), and

\[
\theta=\frac{d_F(a)}{d_H(a)},\qquad
|\theta|\le CB/X^2.
\]

Define the exact null \(\widetilde f=f_a(F)-\theta f_a(H)\) and \(v_a=\mathbf1_{E<b}\widetilde f\). Then

\[
\boxed{\langle g_b,v_a\rangle=0}
\tag{R98}
\]

exactly, not merely asymptotically. This holds for every finite \(F\), including the growing family chosen below. The tail moment has been canceled exactly, and both component probes have zero full moment.

The corrected profile \(F^\sharp=F-\theta H\) has coefficient sum at most \(CB\), and

\[
\big|\|F^\sharp\|_2^2-\|F\|_2^2\big|\le CB^2X^{-2},
\qquad |L_\lambda(F^\sharp)-L_\lambda(F)|\le CBX^{-2}.
\]

Apply (R92)–(R94) directly to this finite profile. The exact complementary-tail null identity and (R93) prove

\[
\begin{aligned}
\langle v_a,P_bv_a\rangle
&=\frac{D_\kappa}{X}\left[\|F\|_2^2+O(B^2\epsilon_X)\right],\\
\langle r,v_a\rangle
&=\frac{Ae^SD_\kappa}{X}\left[L_\lambda(F)+O(B\epsilon_X)\right],\\
\langle\delta,v_a\rangle
&=-\frac{Ae^SD_\kappa}{X}\left[L_\lambda(F)+O(B\epsilon_X)\right].
\end{aligned}
\tag{R99}
\]

Every constant here is absolute, independent of \(N\), rate spacing and coefficients. The looser common overlap error accommodates the mixed defect pairing. This uniform statement, rather than an extrapolated fixed-\(N\) limit, is the input to the growing-family argument.

#### Uniform coefficient estimate for the constrained Cauchy test

Choose, for \(N\ge2\),

\[
\alpha_i=\pi+\frac{\pi i}{2(N+1)},\quad
\mathsf C_{ij}=\frac1{\alpha_i+\alpha_j},\quad
v_i=\frac1{\lambda-\alpha_i},\quad m_i=\frac1{\alpha_i},
\quad A_\Sigma=\sum_i\frac1{\alpha_i}.
\]

Use exactly the constrained coefficient vector in (R82)–(R86):

\[
c_N=\mathsf C^{-1}(v-\zeta_N m),
\qquad
\zeta_N=\frac{v^T\mathsf C^{-1}m}{m^T\mathsf C^{-1}m}
=\frac{1-(-1)^N\mathscr P_N}{2\lambda A_\Sigma},
\qquad
\mathscr P_N=\prod_i\frac{\lambda+\alpha_i}{\lambda-\alpha_i}.
\tag{R100}
\]

Its real profile \(F_N\) satisfies \(M(F_N)=0\), and, writing \(h_N=\|F_N\|_2^2\),

\[
L_\lambda(F_N)=h_N>0,\qquad
2\lambda h_N
=\mathscr P_N^2-1-
\frac{[1-(-1)^N\mathscr P_N]^2}{\lambda A_\Sigma}.
\tag{R101}
\]

These are exact finite algebraic identities, not numerical matrix inversions.

Here is a bound on \(B_N=\sum_i|c_{N,i}|\) uniform in \(\kappa,N\). Set

\[
t_i=\frac{\prod_k(\alpha_i+\alpha_k)}
{\prod_{k\ne i}|\alpha_i-\alpha_k|}.
\]

The Cauchy inverse cofactor formula gives \(|(\mathsf C^{-1})_{ij}|=t_i t_j/(\alpha_i+\alpha_j)\). For spacing \(\Delta=\pi/[2(N+1)]\),

\[
t_i\le
\frac{3\pi[6(N+1)]^{N-1}}{(i-1)!(N-i)!},
\quad
\sum_i t_i
\le\frac{3\pi[12(N+1)]^{N-1}}{(N-1)!}
\le3\pi(36e)^{N-1}.
\tag{R102}
\]

The last inequality uses \((N-1)!\ge[(N-1)/e]^{N-1}\) and \((N+1)/(N-1)\le3\). Therefore

\[
\sum_{i,j}|(\mathsf C^{-1})_{ij}|
\le\frac1{2\pi}\left(\sum_i t_i\right)^2
\le C(36e)^{2N}.
\]

Since \(20\sqrt2\,\pi\le\lambda\le40\pi\), each factor in \(\mathscr P_N\) is below two, while \(\lambda A_\Sigma\ge(40\sqrt2/3)N\). Hence \(|\zeta_N|\le C2^N\), and the entries of \(v,m\) are uniformly bounded. It follows that

\[
\boxed{
B_N\le C[2(36e)^2]^N\le C K_*^N,\qquad K_*=2^{15}.}
\tag{R103}
\]

For the last inequality it suffices to use \(e<3\), giving \(2(36e)^2<23328<32768=K_*\). The constant \(C\) is absolute; it has no hidden rate-spacing dependence.

The retained exact lower certificate is, with \(\rho=41/39\),

\[
2\lambda h_N
\ge\left(1-\frac{3}{10\sqrt2\,N}\right)\rho^{2N}-1.
\tag{R104}
\]

Thus, for all \(N\) above an absolute \(N_0\),

\[
2\lambda h_N\ge\tfrac12\rho^{2N},
\qquad h_N\ge c_0>0
\tag{R105}
\]

uniformly in \(\kappa\). This lower norm bound suffices; no condition-number estimate is used in the analytic errors.

#### Growing family and error propagation

Now choose the actual cutoff-dependent integer

\[
N(a)=\left\lfloor\frac{\log a}{16\log K_*}\right\rfloor.
\tag{R106}
\]

For sufficiently large \(a\), \(N(a)\ge N_0\). Equation (R103) gives \(B_N\le Ca^{1/16}\). Since \(\epsilon_X=X^{-1/2}\log(2X)=O(a^{-1/4}\log(2a))\), all errors in (R99) obey the explicit uniform bounds

\[
B_N^2\epsilon_X=O(a^{-1/8}\log(2a))\to0,\qquad
B_N\epsilon_X=O(a^{-3/16}\log(2a))\to0.
\tag{R107}
\]

The exact annihilation correction also satisfies \(|\theta|\le Ca^{-15/16}\). In particular it uses an admitted finite probe at every \(a\), and its smallness is now quantitative rather than a fixed-family assertion.

By (R105), the errors in (R99) are \(o(h_N)\), uniformly in \(\kappa\). The source normalization (R96) has its own uniform relative error independent of the test. Thus both variational quotients, using the same \(v_a\), are at least

\[
(1-o(1))\,2\lambda h_N.
\tag{R108}
\]

This statement remains valid for arbitrary complex scalar subtractions because (R98) annihilates their contribution exactly. It applies separately to \(r-\eta g_b\) and \(\delta-\eta g_b\), with the denominator \(\langle v_a,P_bv_a\rangle\) unchanged. The denominator is positive for large \(a\) by (R99) and (R105), and also by strict positivity of \(P_b\).

Finally, since \(N(a)\ge\log a/(16\log K_*)-1\),

\[
\rho^{2N(a)}
\ge\rho^{-2}a^{\log\rho/(8\log K_*)}.
\]

Combining (R105)–(R108) proves (R88)–(R89), uniformly in the cutoff ratio and the scalar subtraction. Every use of growing \(N\) follows the proved coefficient and analytic error bounds; no fixed-\(N\) asymptotic has been interchanged with this choice.

The claimed rate concerns the prescribed original source squared norm. It includes its scalar-compatible inverse source wherever that coefficient is defined, without bounding the coefficient. Independently growing reserves change the source and remain outside the theorem. The following Laguerre construction strengthens this power bound beyond every polynomial. Both results are inverse-energy lower bounds, with no divergence upper bound or sign conclusion for the solved continuum.

### Laguerre thermal amplification

The same prescribed preprocessed censored-pair source admits a stronger lower bound than (R88). No independently growing reserve is added. Retain

\[
a=\frac{100K_{\mathrm{seed}}}{31},\qquad
X=\sqrt a,\qquad b=\kappa a,\qquad
\frac1{400}\le\kappa\le\frac1{200},\qquad
r=\rho_L,\qquad \delta=(P_b-I)r,
\]

and define

\[
C_X=\frac{\kappa^{-1/4}}X,\qquad
\Xi(a)=\sqrt{\frac{X}{\log(2X)}}.
\]

There are constants \(c>0\) and \(a_0<\infty\), independent of \(\kappa\), such that every allowed \(a\ge a_0\) satisfies

\[
\boxed{
\inf_{\eta\in\mathbb C}\frac{J_b(r-\eta g_b)}{\|r\|^2}
\ge c\exp\!\bigl(2\log(33/31)\Xi(a)\bigr),\qquad
\inf_{\eta\in\mathbb C}\frac{J_b(\delta-\eta g_b)}{\|r\|^2}
\ge c\exp\!\bigl(2\log(33/31)\Xi(a)\bigr).}
\tag{R109}
\]

The normalization is the original source's ordinary squared norm. The second assertion concerns subtraction from the defect itself; the defect of \(r-\eta g_b\) is instead \(\delta-\eta(P_b-I)g_b\). Equation (R109) excludes every polynomial upper bound for these normalized inverse energies, including the actual threshold-compatible source wherever its scalar coefficient is defined. It supplies neither an inverse-energy upper bound nor a continuum sign. The proof uses a positive upper bound for the test's Gram energy; no asymptotic equality for that energy is required at the final degree.

#### Laguerre profile and source transform

Fix \(\alpha=5\pi/4\), and set

\[
L_n(x)=\sum_{k=0}^n\binom nk\frac{(-x)^k}{k!},\qquad
\ell_n(t)=\sqrt{2\alpha}\,e^{-\alpha t}L_n(2\alpha t),\qquad
F_n=\ell_n+\ell_{n+1}.
\tag{R110}
\]

Rodrigues' formula \(L_n(x)=e^x\partial_x^n(e^{-x}x^n)/n!\) follows by the product rule. Integrating by parts \(n\) times gives orthogonality against polynomials of degree below \(n\), with weight \(e^{-x}dx\), and

\[
\int_0^\infty e^{-x}L_n(x)x^n dx=(-1)^n n!.
\]

The leading coefficient of \(L_n\) is \((-1)^n/n!\), so its squared norm is one. Thus the \(\ell_n\) are real orthonormal in \(L^2(0,\infty)\), and \(\|F_n\|_2^2=2\).

Termwise integration of the finite polynomial gives, for \(\Re z>-\alpha\),

\[
\int_0^\infty e^{-zt}\ell_n(t)dt
=\sqrt{2\alpha}\frac{(z-\alpha)^n}{(z+\alpha)^{n+1}}.
\tag{R111}
\]

Consequently \(M(F_n)=\int_0^\infty F_n(t)dt=0\). On the backward axis, all coefficients of \(L_n(-2\alpha t)\) are nonnegative, so \(F_n(-t)>0\) for \(t\ge0\). With the actual-source constants \(S=4\pi a\sqrt\kappa\), \(A=(1-e^{-2\pi\sqrt\kappa})^2/2\), \(\lambda=2\pi/\sqrt\kappa\), and \(\gamma=\pi/(2\kappa^{3/2})\), its positive source functional is

\[
\mathcal L_n(\lambda):=\int_0^\infty e^{-\lambda t}F_n(-t)dt
=\frac{\sqrt{2\alpha}}{\lambda-\alpha}(1+\rho_\lambda)\rho_\lambda^n,
\qquad
\rho_\lambda=\frac{\lambda+\alpha}{\lambda-\alpha}\ge\frac{33}{31}.
\tag{R112}
\]

This is another finite polynomial integral. The last inequality uses \(\lambda\le40\pi\); its prefactor is bounded above and below by positive constants uniformly in \(\kappa\).

The coefficient formula also verifies

\[
xL_n(x)=(2n+1)L_n(x)-(n+1)L_{n+1}(x)-nL_{n-1}(x).
\tag{R113}
\]

Iteration shows \(\|t^k\ell_n\|_2\le C_k(n+1)^k\) for every fixed integer \(k\ge0\). To obtain absolute moments, use Cauchy–Schwarz with the scaled factor \((1+t/(n+1))^{-2}\), whose integral is \(n+1\). The other factor has norm

\[
\bigl\|t^k(1+t/(n+1))F_n\bigr\|_2\le C_k(n+1)^k.
\]

It follows that

\[
\int_0^\infty t^k|F_n(t)|dt\le C_k(n+1)^{k+1/2},\qquad
\int_0^\infty t|F_n(t)|^2dt\le C(n+1).
\tag{R114}
\]

These constants do not depend on the exponentially large polynomial coefficient sum. For complementary regions, the elementary bound

\[
|L_n(x)|\le\sum_{k=0}^n\frac{(n|x|)^k}{(k!)^2}
\le e^{2\sqrt{n|x|}}
\tag{R115}
\]

suffices. Compare each term with the \(2k\)-th term of the exponential, using \(\binom{2k}{k}\le4^k\). In particular, \(|F_n(t)|\le C e^{C(n+1)}e^{-\alpha t/2}\) for \(t\ge0\).

For \(k=0,1,2\), positivity on the backward axis and differentiation of (R112) give

\[
\int_0^\infty t^k e^{-\lambda t}F_n(-t)dt
\le C_k(n+1)^k\mathcal L_n(\lambda).
\tag{R116}
\]

The first two derivatives of \(\log\mathcal L_n\) are \(O(n+1)\) on a fixed slightly larger positive \(\lambda\) interval. Thus these bounds are uniform in the prescribed cutoff ratio and remain relative bounds for the positive backward profile.

#### Analytic thermal height and its full domain

Hold \(a,b,\kappa\) and the positive periodized Gaussian \(p_a(x)\) in (R70) fixed while differentiating the thermal rate \(\beta\). Its Fourier coefficients are \(W_j=e^{-\gamma j^2/a}\). Complexify only the explicit thermal formulas to \(|\beta-\alpha|\le\varrho=\pi/50\). Put

\[
y=\frac\beta{2\pi}=u+iv,\qquad
Y=\frac{y}{x^2+y^2},\qquad x_S=-\frac{x}{x^2+y^2},\qquad |x|\le\frac12.
\]

The following estimate even holds for any real center in \([\pi,3\pi/2]\). On that larger set, \(u\in[49/100,76/100]\) and \(|v|\le1/100\). The exact identity \(Y\pm ix_S=1/(y\pm ix)\) gives

\[
\Re Y-|\Im x_S|
=\min_\pm\Re\frac1{y\pm ix}
=\frac{u}{u^2+(|v|+|x|)^2}\ge\frac9{10}.
\tag{R117}
\]

To check the last inequality, replace \(|v|+|x|\) by \(51/100\). The function \(u/(u^2+(51/100)^2)\) has a single maximum, so its minimum on the given interval is an endpoint value; both \(4900/5002\) and \(7600/8377\) exceed \(9/10\). For every physical \(|j|\le E\), including equality,

\[
\left|e^{-2\pi YE+2\pi ijx_S}\right|
\le e^{-2\pi E(\Re Y-|\Im x_S|)}
\le e^{-(9\pi/5)E}.
\]

This retains the complex angular factor at the spin edge. The principal square roots of \(y,Y\), and \(1/\sqrt y\), are analytic and uniformly bounded on a neighborhood of the disk, with their arguments in the right half-plane.

Use the same analytic formula for \(u_{y,j}\) as in (R51), and \(\tau_a(y)=u_{y,0}(0)\). Keep the balancing height \(y_*=4/5\) real. Since its transformed height is at least \(80/89\),

\[
|\tau_a(y_*)|\ge\sqrt{80/89}-\sqrt{4/5}>0.
\]

The normalized balanced base map is

\[
\mathfrak f_{a,j}(E;\beta)
=\frac{e^{\beta b}}{\sqrt y}u_{y,j}(E)
-\frac{e^{\beta b}\tau_a(y)}{\sqrt y\,\tau_a(y_*)}u_{y_*,j}(E)
=W_j e^{-\beta(E-b)}+h_{a,j}(E;\beta).
\tag{R118}
\]

All its normalization and balancing factors are differentiated below. The scalar value at zero vanishes identically on the complex disk. Set \(q=8\pi/5\). The transformed varying-height terms have the stronger decay from (R117); the original balancing term decays at rate \(q\), and its transformed term decays faster. Hence

\[
|h_{a,j}(E;\beta)|\le C e^{(\alpha+\varrho)b}e^{-qE},\qquad
|\partial_\beta^k h_{a,j}(E;\alpha)|
\le Ck!\varrho^{-k}e^{(\alpha+\varrho)b}e^{-qE}.
\tag{R119}
\]

The second estimate is Cauchy's inequality on the fixed disk. Its constants are independent of the physical energy, spin, cutoff ratio and derivative order.

Freeze the coefficients of the finite operator at the real \(\alpha\), and define

\[
\mathcal D_n=
\sqrt{2\alpha}\sum_{k=0}^n\binom nk\frac{(2\alpha)^k}{k!}
\left.\partial_\beta^k\right|_{\beta=\alpha},\qquad
f_n=(\mathcal D_n+\mathcal D_{n+1})\mathfrak f_a.
\tag{R120}
\]

Neither the displayed \((2\alpha)^k\) nor the external square root is differentiated. The direct term in (R118) gives \(W_jF_n(E-b)\). The Cauchy factorial cancels the factorial in (R120), and the remaining binomial sum is \((1+2\alpha/\varrho)^n\le151^n\). Since \(q-\alpha-\varrho\ge2\pi/25\),

\[
f_{n,j}(E)=W_jF_n(E-b)+h_{n,j}(E),\qquad
|h_{n,j}(b+t)|
\le C151^{n+1}e^{-(2\pi/25)b}e^{-qt},\quad t\ge0.
\tag{R121}
\]

Before shifting energy, the bound is \(C151^{n+1}e^{(\alpha+\varrho)b}e^{-qE}\). Cauchy's estimate on the full base map also gives \(\sup|f_{n,L}|\le C151^{n+1}e^{(\alpha+\varrho)b}\). Because \(b\ge a/400\), the faster-tail factor is at most \(\exp((n+1)\log151-\pi a/5000+C)\). It retains a fixed exponential loss whenever \(n=o(a)\).

Here is the domain justification for the exact null identities. Let \(\mathcal Z\) be the intersection of the full ordinary Hilbert space with the absolute mass, first-spin and half-energy moment domains, with the sum of these four norms. On the complex disk the base map is bounded by

\[
|\mathfrak f_{a,j}(E;\beta)|\le C e^{(\alpha+\varrho)b}e^{-p_0E},\qquad p_0=49\pi/50>0.
\]

At the scalar origin its exact zero improves this to \(C e^{(\alpha+\varrho)b}E\) for \(0\le E\le1\), by bounded energy derivatives. At nonzero spin \(m=|j|\), writing \(E=m+t\) gives \(w_j(E)^{-1}\le(mt)^{-1/2}\). These common majorants are integrable in all four norms, including the spin sum, and with every fixed additional polynomial weight. They justify holomorphy in \(\mathcal Z\), contour differentiation and all finite thermal jets. For a tail beginning at any real \(b\), the estimate \(\int_d^\infty t^{-1/2}e^{-p_0t}dt\le Ce^{-p_0d}\) makes the bounds uniform in the distance from \(b\) to an integer. No endpoint distribution is introduced.

For real \(\beta\) near \(\alpha\), the canonical modular identity (R53), with its canceled scalar atom, gives \(P\mathfrak f_a(\beta)=0\), zero full \(g\)-moment and zero scalar value at the origin. These identities can be differentiated at the real point under ordinary absolutely convergent integrals. For fixed output, the kernel term is a bounded functional of the first-spin and half-energy moments by the global joint bound; its direct coordinate is analytic by (R118). Thus

\[
P f_n=0,\qquad \langle g,f_n\rangle=0,\qquad f_{n,0}(0)=0.
\tag{R122}
\]

The vectors are real and even in spin. All full and restricted quadratic forms are ordinary absolutely convergent forms; compact approximation in \(\mathcal Z\) preserves positivity and the complementary-tail identities. Complex heights were used only to estimate derivatives of explicit formulas. No modularity at a nonphysical complex point or formal continued spectral feature is assumed.

#### Cancellation of the complete collapsed tail kernel

Take \(1\le n\le\Xi(a)\). Every fixed polynomial times \(\exp(Cn-ca)\) is uniformly smaller than any fixed inverse power of \(a\) in this range. For the high restriction, first trim to \(b\le E\le2b\), \(|j|\le b/2\). The omitted spin and energy regions have exponential loss by (R115), the Gaussian weight and (R121). The scalar tail is away from zero. Every nonzero-spin endpoint is bounded after \(E=|j|+t\) by \((|j|t)^{-1/2}\), as in (N30)–(N31), so all omitted polynomial moments have this uniform exponential loss, including every newly opened spin.

On the retained physical rectangle,

\[
|w_j(E)^{-1}-b^{-1}|
\le C\left[(E-b)b^{-2}+j^2b^{-3}\right].
\]

Use (R114) and Gaussian spin moments to replace the ordinary tail measure by \(b^{-1}W_jF_n(E-b)dE\). With weight \(1+|j|/X+\sqrt E/X\), its total-variation error and principal moments satisfy

\[
\begin{aligned}
\text{weighted error}&\le C(n+1)^{3/2}X^{-3},\\
\text{absolute mass}&\le C(n+1)^{1/2}X^{-1},\\
\text{first-spin and half-energy moments}&\le C(n+1)^{1/2},\\
\text{absolute excess-energy moment}&\le C(n+1)^{3/2}X^{-1}.
\end{aligned}
\tag{R123}
\]

The error's first-spin and half-energy moments are at most \(C(n+1)^{3/2}X^{-2}\). Exponentially small complementary terms have been absorbed with a threshold independent of the chosen degree in this range.

The full joint bound \(|Q_{jJ}(e,E)|\le C(|jJ|+\sqrt{eE})\) controls the omitted regions and gives a two-tail replacement error \(C(n+1)^2X^{-2}\). Both retained energies can then move to \(b\) while remaining in central physical sectors. The full energy derivative is \(O(\log(2X))\), uniformly there. In the exact cosine series, the continued zeroth term has zero energy derivative, each phase derivative is \(O(1/c)\), and its sine is bounded by \(\min(1,Cb/c)\). The trivial bound \(|S(j,J;c)|\le c\) therefore reduces the derivative sum to \(C\sum_{c\ge1}c^{-1}\min(1,Cb/c)=O(\log(2X))\). The rank term has bounded derivative on the same central region. Equation (R123) makes the cost of collapsing both energies at most \(C(n+1)^2X^{-2}\log(2X)\).

After this collapse, extend each tail integral from \(0\le t\le b\) to \(0\le t<\infty\), keeping the finite spin restriction \(|j|\le b/2\). Equation (R115) controls the extension by \(\operatorname{poly}(a,n)e^{Cn-ca}\). Each resulting signed spin mass vanishes exactly:

\[
\frac{W_j}{b}\int_0^\infty F_n(t)dt=0.
\tag{R124}
\]

Thus the complete collapsed kernel pairing is zero, including its continued zeroth term, every denominator and the rank term. There is no phase approximation or extension to unphysical spin pairs. The ordinary tail squared norm is \(2C_X+O((n+1)X^{-3})\), by the squared moment in (R114) and the reciprocal-weight expansion. Consequently

\[
\mathcal B_P(f_{n,H},f_{n,H})
=2C_X+O\!\left((n+1)^2X^{-2}\log(2X)\right).
\tag{R125}
\]

For one actual-source variable, first use its retained weighted Gaussian replacement on \(b/2\le e\le b\), \(|j|\le e/2\). Its absolute mass and first deficit moment are \(O(e^S/X)\), and its first-spin and half-energy moments are \(O(e^S)\). The weighted replacement, the tail replacement and both energy collapses now cost \(Ce^S(n+1)^{3/2}X^{-2}\log(2X)\). The tail's spin and energy restrictions are independent, so (R124) kills the entire remaining mixed pairing for every collapsed source coordinate, even if the source deficit integral depends on its spin. Hence

\[
|\mathcal B_R(r,f_{n,H})|
\le Ce^S(n+1)^{3/2}X^{-2}\log(2X).
\tag{R126}
\]

All physical spins and the full kernel remain included. These estimates use exact zero signed mass before any arithmetic phase reduction.

#### Relative overlap with the exact source

The actual-to-positive-vacuum-packet total-variation error is at most \(\operatorname{poly}(a)e^{S/2}\). Its pairing with the full low jet costs at most

\[
\operatorname{poly}(a)\exp\!\left(Cn+S/2+(\alpha+\varrho)b\right).
\]

The uniform gap \(S/2-(\alpha+\varrho)b\ge ca\) makes this negligible relative to \(e^SC_X\mathcal L_n(\lambda)\), uniformly for \(n\le\Xi(a)\).

On the central physical packet, the pointwise ordinary-density Gaussian error retained in (R94) is

\[
\frac{Ce^S}{ba}e^{-\lambda t-\gamma j^2/a}
(1+t^2+j^4/a^2),\qquad t=b-E.
\]

Multiplication by the positive \(W_jF_n(-t)\), Gaussian spin summation and (R116) bound its integral by \(Ce^SC_X\mathcal L_n(\lambda)(n+1)^2/a\). The main Gaussian sum gives \(C_X\). To control complementary regions, (R115) gives \(F_n(-t)\le C\exp(\alpha t+C\sqrt{(n+1)t})\). Absorb its square-root term into half of \((\lambda-\alpha)t\); the remaining factor is only \(e^{Cn}\), with a fixed loss on the energy complement. The independent Gaussian spin loss handles \(|j|>E/2\) when \(E\ge b/2\).

The exact packet has the explicit nonsingular envelope proved after (R95): its null factor obeys \(0\le D_a(v)\le4\pi^2v e^{2\pi\sqrt{av}}\), and therefore \(q_j^{[1]}(E)/w_j(E)\le32\pi^4E e^{\Phi(E,j)}\), where \(\Phi=2\pi\sqrt a(\sqrt{E+j}+\sqrt{E-j})\). The global concavity inequality (R95) controls the exact complementary packet for rates \(\alpha\) and \(q\), including the scalar origin and both spin edges. The faster jet remainder (R121) contributes only \(\operatorname{poly}(a)e^{S+Cn-ca}\). These facts prove the uniform relative overlap

\[
\langle r,f_{n,L}\rangle
=Ae^SC_X\mathcal L_n(\lambda)
\left[1+O((n+1)^2/a)+o(1)\right].
\tag{R127}
\]

The additional error is exponentially small uniformly in the specified degree range. The source norm remains \(\|r\|^2=A^2e^{2S}C_X/(2\lambda)(1+o(1))\), uniformly in \(\kappa\).

#### Exact scalar correction and inverse-energy lower bound

Define the signed scalar high moment \(d_n=\langle g,f_{n,H}\rangle\). Since \(M(F_n)=0\), it satisfies

\[
|d_n|
\le C(n+1)^{3/2}b^{-3/2}+e^{Cn-cb}.
\tag{R128}
\]

Use \(|(b+t)^{-1/2}-b^{-1/2}|\le t/(2b^{3/2})\), (R114) and (R121). Choose \(H(t)=e^{-\alpha t}\), with the fixed-height exact null \(f(H)\). Its high half-moment is \(d_H=b^{-1/2}\alpha^{-1}(1+O(b^{-1}))\), so it is nonzero for large \(a\). Set

\[
\theta=\frac{d_n}{d_H},\qquad
v=\mathbf1_{E<b}\bigl[f_n-\theta f(H)\bigr],\qquad
|\theta|\le C(n+1)^{3/2}/b,\qquad
\langle g_b,v\rangle=0.
\tag{R129}
\]

The last equality is exact: both full vectors have zero total half-moment, and their tail moments have been canceled before restricting to the low band.

Only a crude fixed-\(H\) estimate is needed to bound the corrected Gram energy. Its high tail has ordinary squared norm \(O(X^{-1})\) and first-spin and half-energy moments \(O(1)\), so the global joint kernel bound gives \(0\le\mathcal B_P(f_H(H),f_H(H))\le C\). Meanwhile (R125) gives \(0\le\mathcal B_P(f_{n,H},f_{n,H})\le CC_X\), because \((n+1)^2\log(2X)/X\) is bounded throughout \(n\le\Xi(a)\). Positive Gram Cauchy–Schwarz bounds the correction by \(C(|\theta|\sqrt{C_X}+\theta^2)\). Relative to \(C_X\) it is at most

\[
C\left[\frac{(n+1)^{3/2}}{X^{3/2}}+\frac{(n+1)^3}{X^3}\right]
=O\!\left(X^{-3/4}\log(2X)^{-3/4}
+X^{-3/2}\log(2X)^{-3/2}\right)\longrightarrow0.
\]

The exact complementary-tail identity therefore gives

\[
0<\langle v,P_bv\rangle\le CC_X.
\tag{R130}
\]

Its strict positivity follows from finite-band strict positivity once the nonzero overlap below shows \(v\ne0\). There is no assertion that the left side is asymptotic to \(2C_X\) at the final degree.

The normalized mixed error (R126) is \(O((n+1)^{3/2}\log(2X)/X)=O(X^{-1/4}\log(2X)^{1/4})\to0\). Subtracting \(\theta\) times the fixed-\(H\) source overlap changes (R127) by \(O(|\theta|e^SC_X)\), negligible against its positive \(\mathcal L_n\). The actual-source first-spin and half-energy moments are \(O(e^S)\), so the same crude joint bound gives \(|\mathcal B_R(r,f_H(H))|\le Ce^S\). Its corrected contribution divided by \(e^SC_X\) is \(O(|\theta|X)=O((n+1)^{3/2}/X)\to0\). Thus no fixed-\(H\) arithmetic estimate is required. The exact disjoint-block null identity yields

\[
\langle r,v\rangle=Ae^SC_X\mathcal L_n(\lambda)(1+o(1)),\qquad
\langle\delta,v\rangle=-Ae^SC_X\mathcal L_n(\lambda)(1+o(1)).
\tag{R131}
\]

All errors are uniform in \(\kappa\) and \(1\le n\le\Xi(a)\). In particular the source overlap is nonzero for sufficiently large \(a\). For every complex \(\eta\), (R129) removes its contribution exactly before the positive-inverse variational inequality. Using (R130) and the original source norm, both normalized variational lower quotients are at least

\[
c\mathcal L_n(\lambda)^2\ge c'\rho_\lambda^{2n}.
\tag{R132}
\]

Now choose \(n=\lfloor\Xi(a)\rfloor\), after proving every uniform estimate. Since \(\rho_\lambda\ge33/31\) and \(n\ge\Xi(a)-1\), the floor costs only a fixed factor and (R132) proves (R109). For each fixed \(0<\sigma<1/4\), one also has \(\Xi(a)/a^\sigma\to\infty\); hence the theorem implies a lower bound \(c_\sigma e^{c_\sigma a^\sigma}\) after a possibly \(\sigma\)-dependent charge threshold.

This excludes every polynomial upper bound for the prescribed source's normalized inverse energy, even after arbitrary scalar subtraction. It is a direct source estimate, independent of any inference from the norm of the full inverse. The result gives no sharp growth order, actual-source upper estimate, threshold quotient bound or exterior continuum sign. The complete discrete positive-integer torus class remains unresolved. The following linear-degree construction strengthens this subexponential lower bound to a positive exponential rate.

### Exponential actual-source amplification

The same prescribed preprocessed censored-pair source has a positive exponential lower rate for its normalized inverse energies. No independently growing reserve is added. The following proof uses the exact positive packet and polynomial Gram control; it does not extrapolate a small-degree Gaussian asymptotic.

#### Statement and source input

Put

\[
\kappa_-:=1/400\le\kappa\le1/200=: \kappa_+,
\quad a=100K_{\rm seed}/31\longrightarrow\infty,
\quad b=\kappa a,\quad X=\sqrt a,
\quad r=\rho_L,\quad \delta=(P_b-I)r.
\]

Let \(J_b(u)=\langle u,P_b^{-1}u\rangle\), where \(P_b\) is the strictly positive full-spin Gram compression, and let \(g_b\) have scalar coordinate \(\sqrt E\). Fix

\[
\varepsilon=10^{-6},\qquad n=\lfloor\varepsilon a\rfloor,
\qquad N=n+1,\qquad h=\log(33/31),\qquad
\beta_*=h-160\pi\varepsilon>h/2>0.
\tag{R133}
\]

For all sufficiently large allowed \(a\), uniformly in \(\kappa\), the result is

\[
\min\left\{
\inf_{\eta\in\mathbb C}\frac{J_b(r-\eta g_b)}{\|r\|^2},
\inf_{\eta\in\mathbb C}\frac{J_b(\delta-\eta g_b)}{\|r\|^2}
\right\}
\ge \frac{c\,a^{-3/2}}{n+1}\exp(2\beta_*n).
\tag{R134}
\]

In particular, the lower limit of the logarithm divided by \(a\), even after taking the infimum over the displayed cutoff interval, is at least \(2\varepsilon\beta_*>0\) for each inverse energy. This excludes every subexponential upper bound for the normalized actual-source inverse energies, including arbitrary complex scalar subtraction. The normalization is always the original source's ordinary squared norm. The second vector is the defect itself minus \(\eta g_b\), not the defect of a shifted source. No inverse upper estimate, sharp growth rate or continuum sign is asserted.

The retained source facts used here are ordinary-measure facts, not continued spectral evaluations. Set

\[
S=4\pi a\sqrt\kappa,\quad
A=(1-e^{-2\pi\sqrt\kappa})^2/2,\quad
\lambda=2\pi/\sqrt\kappa,\quad
\gamma=\pi/(2\kappa^{3/2}),\quad W_j=e^{-\gamma j^2/a}.
\]

The full source squared norm obeys

\[
\|r\|^2=\frac{A^2\kappa^{-1/4}}{2\lambda\sqrt a}
 e^{2S}(1+o(1)),
\tag{R135}
\]

uniformly in \(\kappa\). Its absolute first-spin and half-energy moments are at most \(Ce^S\). The difference between its actual primary measure and the exact positive denominator-one vacuum packet on the low band has total variation at most \(Ca^L e^{S/2}\), with a fixed \(L\). The packet numerator and its ordinary-density envelope are

\[
q_j^{[1]}(E)=2D_a(E+j)D_a(E-j),\quad
D_a(v)=\cosh(2\pi\sqrt{av})-\cosh(2\pi\sqrt{(a-2)v}),
\]

\[
0\le \frac{q_j^{[1]}(E)}{w_j(E)}
\le32\pi^4E\exp\Phi(E,j),\quad
\Phi(E,j)=2\pi\sqrt a(\sqrt{E+j}+\sqrt{E-j}).
\tag{R136}
\]

Here \(E\ge|j|\), \(w_0(E)=E\), and \(w_j(E)=\sqrt{E^2-j^2}\). The envelope is finite at both physical edges and the scalar origin because the exact vacuum-null factors remove their apparent singularities. The retained global concavity bound, for \(0\le s\le q:=8\pi/5\), is

\[
\Phi(E,j)-sE
\le S-sb-(\lambda-s)(b-E)-\gamma j^2/a,
\qquad |j|\le E\le b.
\tag{R137}
\]

These are the source estimates proved in (R25), (R38)–(R39) and (R94)–(R96). The full real reciprocal kernel satisfies

\[
|R_{jJ}(e,E)|\le C\bigl(|jJ|+\sqrt{eE}\bigr),
\qquad R=Q+12gg^*,
\tag{R138}
\]

with the same bound for \(Q\); this is used only under absolutely convergent ordinary integrals.

#### Linear degree is admitted by the exact thermal jet

Fix \(\alpha=5\pi/4\), and retain

\[
\ell_n(t)=\sqrt{2\alpha}e^{-\alpha t}L_n(2\alpha t),\qquad
F_n(t)=\ell_n(t)+\ell_{n+1}(t).
\]

The retained recurrence, orthogonality and scaled Cauchy inequality give, for all finite \(n\),

\[
\|F_n\|_2^2=2,\qquad
\int_0^\infty t^k|F_n(t)|dt\le C_kN^{k+1/2},\qquad
|F_n(t)|\le C e^{4N}e^{-\alpha t/2}\quad(t\ge0).
\tag{R139}
\]

The last inequality follows directly from \(|L_n(x)|\le e^{2\sqrt{n|x|}}\) and \(2\sqrt{2\alpha Nt}\le\alpha t/2+4N\). Every coefficient of \(F_n(-t)\) after the positive exponential is positive, so \(F_n(-t)>0\) for \(t\ge0\).

For completeness the exact vector is the differentiated balanced thermal null. The angular Gaussian is held fixed. For complex rate \(z\) near \(\alpha\), put \(y=z/(2\pi)\), let \(u_y\) be the Gaussian average of the ordinary thermal value at \(x+iy\) minus its \(S\)-image, and let \(\tau_a(y)=u_{y,0}(0)\). With \(y_*=4/5\), define

\[
\mathfrak f_j(E;z)=\frac{e^{zb}}{\sqrt y}u_{y,j}(E)
-\frac{e^{zb}\tau_a(y)}{\sqrt y\,\tau_a(y_*)}u_{y_*,j}(E).
\]

Apply the finite operator

\[
\mathcal D_n=\sqrt{2\alpha}\sum_{k=0}^n\binom nk
\frac{(2\alpha)^k}{k!}\left.\partial_z^k\right|_{z=\alpha},
\qquad f_n=(\mathcal D_n+\mathcal D_{n+1})\mathfrak f.
\]

Every derivative acts on the normalization and balancing coefficients as well. All finite jets satisfy

\[
Pf_n=0,\quad \langle g,f_n\rangle=0,\quad f_{n,0}(0)=0,
\qquad f_{n,j}(E)=W_jF_n(E-b)+h_{n,j}(E).
\tag{R140}
\]

These are ordinary full-spin identities. Their scalar origin is \(O_{a,n}(E)\), all physical spin edges are integrable, and every polynomial absolute moment is finite. Equations (R117)–(R122) give the full domain and differentiation proof. In particular the assertion holds for every finite degree before any degree estimate: no \(n=o(a)\) hypothesis is needed for the exact identities.

The explicit disk radius \(\varrho=\pi/50\) gives the quantitative estimates

\[
|h_{n,j}(b+t)|\le C151^N e^{-(2\pi/25)b}e^{-qt},\quad t\ge0,
\]

\[
|h_{n,j}(E)|\le C151^N e^{(\alpha+\varrho)b-qE},
\qquad \sup|f_{n,L}|\le C151^N e^{(\alpha+\varrho)b}.
\tag{R141}
\]

The complex angular factor is essential for these uniform estimates: writing \(y=u+iv\), \(Y=y/(x^2+y^2)\), \(x_S=-x/(x^2+y^2)\), one has \(\Re Y-|\Im x_S|=u/[u^2+(|v|+|x|)^2]\ge9/10\) on the fixed disk and \(|x|\le1/2\). Thus every physical \(|j|\le E\), including its edge, has transformed modulus at most \(e^{-9\pi E/5}\). The scalar cancellation makes the common majorant integrable at zero. This justifies the same Cauchy bound and ordinary domain for linear degree.

The fixed choice in (R133) gives explicit exponential margins. For \(n\ge1\), \(N\le2\varepsilon a\), and

\[
N\log151-\pi a/5000\le-\pi a/10000.
\tag{R142}
\]

Indeed \(\log151<6\), \(\pi>3\), and \(12\varepsilon<\pi/10000\). The positive-tail envelope and its square also retain margins against the outer-spin Gaussian: \(16\varepsilon<\pi/640\). All fixed polynomial factors can be absorbed by reducing these positive margins. These are numerical inequalities between fixed constants, not a passage from a fixed-degree asymptotic to a moving degree.

#### A polynomial full-tail Gram bound

This paragraph supplies the physical endpoint estimate used in the full tail. For a nonzero spin \(m=|j|\), write \(E=m+u\). Then \(1/w_j(E)\le(mu)^{-1/2}\). For a tail beginning at any real \(b\), let \(d=(b-m)_+\). For fixed positive \(p\),

\[
\int_d^\infty u^{-1/2}e^{-pu}du\le C_pe^{-pd}.
\tag{R143}
\]

After multiplication by \(e^{-p(m-b)}\), the result is bounded by a constant when \(m\le b\), and decays exponentially in \(m-b\) when \(m>b\). Fixed polynomial weights in \(E,m\) add only fixed polynomial factors. The scalar tail is bounded directly using \(E\ge b\). Consequently all these tail bounds are uniform as \(b\) crosses an integer; no inverse distance from \(b\) to the next spin is introduced.

First retain \(|j|\le b/2\), with all \(E\ge b\). On this sector \(w_j(E)^{-1}\le C/E\le C/b\) and \(\sqrt E/w_j(E)\le C/\sqrt b\). Gaussian spin moments and (R139) give

\[
\|f_{n,H}\|^2\le C/X+\text{exponentially small},
\quad
\sum_j\int_b^\infty |f_{n,j}|d\mu_j\le C\sqrt N/X,
\]

\[
\sum_j\int_b^\infty |j|\,|f_{n,j}|d\mu_j
+\sum_j\int_b^\infty \sqrt E\,|f_{n,j}|d\mu_j
\le C\sqrt N.
\tag{R144}
\]

The displayed integrals always have the physical lower limit \(\max(b,|j|)\). To include the omitted spins, use (R139), (R143), and split one half of the Gaussian off at \(|j|>b/2\). Since

\[
\gamma b^2/(8a)=\pi\sqrt\kappa\,a/16\ge\pi a/320,
\]

every fixed polynomial moment from this region is at most \(\operatorname{poly}(a)e^{4N-\pi a/320}\); for the ordinary squared norm, the analogous bound is at most \(\operatorname{poly}(a)e^{8N-\pi a/320}\). The remaining half Gaussian handles all polynomial spin sums. Equation (R142) and the second explicit margin after it make both exponentially small. The faster remainder in (R141) has no Gaussian spin factor, but (R143) and exponential energy decay bound every required spin sum by a polynomial times \(151^Ne^{-(2\pi/25)b}\), again exponentially small by (R142). This proves (R144) for the complete tail. No energy collapse, arithmetic estimate or asymptotic Gram equality is used.

The global joint bound (R138) therefore gives

\[
0\le\mathcal B_P(f_{n,H},f_{n,H})\le C N.
\tag{R145}
\]

All full and restricted forms are absolutely convergent. Compact approximation preserves their positivity; the exact null identity gives the complementary equality with the low Gram form.

#### A positive scalar lower bound for the exact source overlap

For \(E\in[b/2,b]\), put \(u=2\pi\sqrt{aE}\), \(v=2\pi\sqrt{(a-2)E}\). Then

\[
D_a(E)=\frac{e^u}{2}(1-e^{v-u})(1-e^{-u-v}).
\]

The difference \(u-v\) is at least \(2\pi\sqrt{E/a}\ge2\pi\sqrt{\kappa_-/2}>0\), and \(u+v\) tends uniformly to infinity. Thus \(D_a(E)\ge c e^u\), and the scalar packet density satisfies

\[
\frac{q_0^{[1]}(b-t)}{b-t}
\ge\frac c a\exp\!\left(S-\lambda t-16000\pi t^2/a\right),
\qquad 0\le t\le b/2.
\tag{R146}
\]

Here \(\sqrt{1-z}\ge1-z/2-z^2/2\) on \([0,1/2]\) gives \(4\pi\sqrt{a(b-t)}\ge S-\lambda t-2\pi\kappa^{-3/2}t^2/a\), and \(2\pi\kappa^{-3/2}\le16000\pi\).

The exact backward Laplace integral is

\[
\mathcal L_n(\lambda)=\int_0^\infty e^{-\lambda t}F_n(-t)dt
=\frac{2\sqrt{2\alpha}\lambda}{(\lambda-\alpha)^2}
\left(\frac{\lambda+\alpha}{\lambda-\alpha}\right)^n.
\tag{R147}
\]

This is the finite polynomial identity, with no saddle approximation. For the positive probability density proportional to \(e^{-\lambda t}F_n(-t)\), its mean is

\[
-\partial_\lambda\log\mathcal L_n
=\frac2{\lambda-\alpha}-\frac1\lambda
+\frac{2\alpha n}{\lambda^2-\alpha^2}\le\frac{N}{40}.
\tag{R148}
\]

Indeed \(\lambda\ge20\sqrt2\pi>88\), \(\alpha<4\), \(2/84<1/40\), and \(8/(88^2-16)<1/40\). Markov's inequality shows that \(T=N/20\) retains at least half the integral in (R147). Since \(N\le2\varepsilon a\) and \(\varepsilon\le5\kappa_-\), this interval lies inside \([0,b/2]\). Its Cardy loss is at most

\[
16000\pi T^2/a=40\pi N^2/a\le160\pi\varepsilon n.
\]

The ratio in (R147) is at least \(33/31\), and its prefactor is uniformly positive. Therefore (R146)–(R148) give

\[
\int_0^b \frac{q_0^{[1]}(E)}{E}F_n(E-b)dE
\ge \frac{c e^S}{a}\exp(\beta_*n).
\tag{R149}
\]

The order of the positivity argument matters. First pair the exact positive packet with the positive direct profile \(W_jF_n(E-b)\). Discard every other spin and every scalar point outside this interval. Only after obtaining (R149) subtract the signed thermal remainder and the actual-to-packet error. This uses no sign assumption on the actual preprocessed source or on an inverse operator.

The error from the actual-to-packet replacement is bounded, by (R141), by \(\operatorname{poly}(a)151^N e^{S/2+(\alpha+\varrho)b}\). Uniformly in \(\kappa\), \(S/2-(\alpha+\varrho)b\ge a/4\): for example use \(2\pi\sqrt\kappa\ge\pi/10\) and \((\alpha+\varrho)\kappa\le127\pi/20000\). Together with \(N\log151\le12\varepsilon a\), this gives a fixed loss below \(e^S\). The remainder paired with the positive packet is, by (R136)–(R137), at most

\[
\operatorname{poly}(a)151^N
\exp\bigl(S-(q-\alpha-\varrho)b\bigr)
\le \operatorname{poly}(a)e^{S-\pi a/10000}.
\]

The loose inequality \(q-\alpha-\varrho\ge2\pi/25\) suffices. Every physical spin edge and the scalar origin use the nonsingular exact packet envelope (R136); the Gaussian spin sum in (R137) and \(\lambda>q\) control the remaining integral. No relative Gaussian approximation is used against the growing polynomial. These error bounds are negligible compared with (R149). Consequently

\[
\langle r,f_{n,L}\rangle\ge \frac{c e^S}{a}\exp(\beta_*n).
\tag{R150}
\]

#### Exact scalar correction and the defect

Let \(f(H)\) be the fixed balanced thermal null whose direct profile is \(H(t)=e^{-\alpha t}\). Define the signed high scalar moments \(d_n=\langle g,f_{n,H}\rangle\), \(d_H=\langle g,f_H(H)\rangle\). Since \((b+t)^{-1/2}\le b^{-1/2}\), (R139) and the exponentially small scalar remainder imply

\[
|d_n|\le C\sqrt{N/b},\qquad
d_H=b^{-1/2}\alpha^{-1}(1+O(b^{-1})),\qquad
\theta=d_n/d_H,\quad |\theta|\le C\sqrt N.
\tag{R151}
\]

Only this coarse polynomial correction is needed; neither the zero integral of \(F_n\) nor a stronger Stieltjes estimate is used. Set

\[
\widetilde f=f_n-\theta f(H),\qquad
v=\widetilde f_L.
\]

Both full vectors have zero total \(g\)-moment and are exact nulls. Their high moments cancel at the actual finite cutoff. Hence

\[
\langle g_b,v\rangle=0\quad\hbox{exactly},\qquad
\langle v,P_bv\rangle=\mathcal B_P(\widetilde f_H,\widetilde f_H)
\le C N.
\tag{R152}
\]

For the last inequality use (R145), \(\mathcal B_P(f_H(H),f_H(H))\le C\), and positive Gram Cauchy–Schwarz. The corrected tail's first-spin and half-energy moments are at most \(C\sqrt N\). Therefore the actual source moments and (R138) give

\[
|\mathcal B_R(r,\widetilde f_H)|\le Ce^S\sqrt N.
\tag{R153}
\]

The fixed-height source overlap is bounded by \(e^S\) times a fixed polynomial in \(a\). One may use retained (R94), which gives the stronger \(O(e^S/X)\), or prove the polynomial bound directly: the fixed direct profile has \(e^{\alpha(b-E)}\), so (R136)–(R137) supply the positive gap \(\lambda-\alpha\); its balancing remainder uses \(q\); and its actual-to-packet error has the same fixed charge gap just used for (R150). Thus \(\theta\langle r,f_L(H)\rangle\) is exponentially smaller than (R150).

It follows that

\[
\langle r,v\rangle\ge \frac{c e^S}{a}e^{\beta_*n},\qquad
|\langle\delta,v\rangle|\ge\frac{c e^S}{a}e^{\beta_*n}.
\tag{R154}
\]

For the second bound use the exact disjoint-block null identity: \(\langle\delta,v\rangle=-\langle r,v\rangle-\mathcal B_R(r,\widetilde f_H)\). The polynomial mixed bound (R153) is negligible. In particular \(v\ne0\), so strict positivity of \(P_b\) makes the denominator in (R152) strictly positive.

For every complex \(\eta\), the exact scalar orthogonality removes its pairing with \(v\). Apply the positive-inverse variational inequality separately to \(r-\eta g_b\) and \(\delta-\eta g_b\), and use (R135), (R152), (R154). The resulting lower bound is

\[
\frac{c e^{2S}a^{-2}e^{2\beta_*n}}
 {N\,e^{2S}a^{-1/2}}
=\frac{c a^{-3/2}}{n+1}e^{2\beta_*n},
\]

uniformly in \(\eta,\kappa\). This proves (R134). Finally \(h\ge2/33\), \(\pi<4\), and \(160\pi\varepsilon<1/33\) prove the positivity asserted in (R133). Since \(n/a\to\varepsilon\), the stated lower logarithmic rate follows. The coefficient is not optimized.

The argument uses an explicit linearly growing finite thermal jet, a polynomial full-tail Gram upper bound, and a positive exact scalar packet lower bound. It does not infer actual-source amplification from generic inverse conditioning. It provides neither an upper growth rate nor a continuum sign and does not resolve the complete torus-class conjecture.

#### Ordinary inverse-vector norm

There is also a polynomial upper bound for the positive operator itself, which transfers the new inverse-energy lower bound to an ordinary inverse-vector lower bound. This is not a bound on the inverse. For \(b\ge1\), define full-band vectors \(u_j(E)=|j|\) and \(v_j(E)=\sqrt E\). In particular \(u_0=0\). Both belong to \(\mathcal H_b\), including the scalar origin. Their exact squared norms are

\[
\|u\|^2=2\sum_{1\le m<b}m^2\operatorname{arcosh}(b/m)\le Cb^3,
\qquad
\|v\|^2=b+2\sum_{1\le m<b}\sqrt{b^2-m^2}\le Cb^2.
\tag{R155}
\]

For the first bound use \(\operatorname{arcosh}t\le\log(2t)\le2t\) for \(t\ge1\), followed by \(\sum_{m<b}m\le Cb^2\). The second follows by bounding each summand by \(b\). Both formulas include every opened spin and stay uniform at integer cutoffs. The scalar contribution to the second norm is exactly \(\int_0^b E\,dE/E=b\), whereas it is zero for the first.

The pointwise joint bound (R138) dominates the absolute kernel action by \(C[u\langle u,|f|\rangle+v\langle v,|f|\rangle]\). Cauchy–Schwarz consequently gives

\[
\|P_b\|\le1+C(\|u\|^2+\|v\|^2)
\le1+C(b^3+b^2).
\tag{R156}
\]

These rank-two comparison vectors are Hilbert vectors; no unbounded scalar mass functional is being used. For any \(s\in\mathcal H_b\), put \(w=P_b^{-1}s\). Then \(J_b(s)=\langle w,P_bw\rangle\le\|P_b\|\|w\|^2\). Since \(b=\kappa a\), the main theorem yields

\[
\min\left\{
\inf_{\eta\in\mathbb C}\frac{\|P_b^{-1}(r-\eta g_b)\|^2}{\|r\|^2},
\inf_{\eta\in\mathbb C}\frac{\|P_b^{-1}(\delta-\eta g_b)\|^2}{\|r\|^2}
\right\}
\ge\frac{c a^{-9/2}}{n+1}e^{2\beta_*n}.
\tag{R157}
\]

Both ordinary squared-norm ratios therefore have lower logarithmic rate at least \(2\varepsilon\beta_*>0\), uniformly in the cutoff ratio. The inference explicitly uses the polynomial upper bound for \(P_b\); an inverse-energy lower bound alone would not justify it. It supplies no pointwise or exterior sign. The following quantitative compression argument gives the complementary upper bound for both full inverse norms.

### Exponential inverse upper bound

#### Statement and norm domain

There is an absolute finite constant \(C\) such that, for every real \(b\ge1\),

\[
\|P_b^{-1}\|_{\mathcal H_b\to\mathcal H_b}\le e^{Cb}.
\tag{R158}
\]

The same upper bound, after enlarging \(C\), holds for \(A_b^{-1}= (I+K_b)^{-1}\). The constant is not optimized or numerically certified. This theorem gives a full Hilbert-space upper bound. The later [finite-measure transfer](#finite-measure-inverse) gives a total-variation inverse bound as well. Neither controls the scalar compatibility quotient near zeros of its denominator.

Use

\[
\mathcal H_b=\bigoplus_{|j|<b}L^2((|j|,b),d\mu_j),
\quad d\mu_0=de/e,\quad d\mu_j=de/\sqrt{e^2-j^2},
\]

\[
P_b=I+R_b,\qquad R_b=K_b+12|g_b\rangle\langle g_b|,
\quad(g_b)_0(e)=\sqrt e.
\]

The retained strict-compression theorem gives positivity and invertibility at every finite band. The present proof quantifies its coercivity. The retained joint bound is

\[
|Q_{jJ}(e,E)|\le C(|jJ|+\sqrt{eE})
\tag{R159}
\]

for physical real energies, and also bounds the full rank-corrected kernel \(R\) after enlarging \(C\). Rank-two Hilbert comparison gives

\[
\|P_B\|\le1+C(B^3+B^2)\le C B^3,\qquad B\ge1.
\tag{R160}
\]

Indeed the comparison vectors \(|j|\) and \(\sqrt e\) have squared norms \(2\sum_{1\le j<B}j^2\operatorname{arcosh}(B/j)=O(B^3)\) and \(B+2\sum_{1\le j<B}\sqrt{B^2-j^2}=O(B^2)\). Their scalar components are respectively zero and \(\sqrt e\), so no scalar mass functional is used. These are the estimates proved in (R155)–(R156).

#### A fixed-disk propagation estimate

We use the following elementary one-variable lemma. If \(F\) is holomorphic on \(|z|<1000\) and \(|F|\le M\) there, then

\[
\sup_{0\le x\le1}|F(x)|
\le14 M^{2/3}
\left(\int_{\sqrt2}^{\sqrt3}|F(x)|^2dx\right)^{1/6}.
\tag{R161}
\]

The right side is \(14M^{2/3}\|F\|_{L^2(I)}^{1/3}\), where \(I=[\sqrt2,\sqrt3]\). Zero values of either norm are interpreted by continuity; \(M=0\) gives \(F=0\), and observation norm zero forces the same conclusion.

A self-contained polynomial proof is as follows. Shift the standard Legendre basis from \([-1,1]\) to \(I\). The target \([0,1]\) maps into \([-10,10]\). Its normalized basis has exponential evaluation bounds, yielding for a polynomial \(p\) of degree at most \(N\)

\[
\sup_{[0,1]}|p|\le2\cdot42^N\|p\|_{L^2(I)}.
\tag{R162}
\]

Here are the normalization and coefficient details. Put \(\ell=\sqrt3-\sqrt2>1/4\) and \(t(x)=(2x-\sqrt2-\sqrt3)/\ell\). On the target interval \(|t(x)|\le5+2\sqrt6<10\). Rodrigues' definition

\[
P_k(t)=\frac{1}{2^k k!}\frac{d^k}{dt^k}(t^2-1)^k
\]

and \(k\) integrations by parts give orthogonality against lower-degree polynomials and squared norm \(2/(2k+1)\). To check the norm, the leading coefficient is \((2k)!/[2^k(k!)^2]\), while \(\int_{-1}^1(1-t^2)^kdt=2^{2k+1}(k!)^2/(2k+1)!\), obtained from its elementary integration-by-parts recurrence. The polynomial recurrence

\[
(k+1)P_{k+1}=(2k+1)tP_k-kP_{k-1},\qquad P_0=1,\quad P_1=t,
\]

gives \(|P_k(t)|\le21^k\) on \(|t|\le10\): the induction step is bounded by \(20\cdot21^k+21^{k-1}\le21^{k+1}\). Thus the shifted orthonormal basis \(\phi_k(x)=\sqrt{(2k+1)/\ell}\,P_k(t(x))\) has

\[
\sup_{[0,1]}\left(\sum_{k=0}^N|\phi_k(x)|^2\right)^{1/2}
\le \ell^{-1/2}(N+1)21^N\le2\cdot42^N.
\]

Expanding a complex polynomial in this basis and applying Cauchy–Schwarz proves (R162). The inequality \(N+1\le2^N\) also holds at \(N=0\).

For the Taylor coefficients, Cauchy's inequality on circles of radius \(r<1000\), followed by \(r\uparrow1000\), gives \(|a_k|\le M1000^{-k}\), without any boundary regularity assumption. Taylor truncation at zero therefore has remainder at most \(2M500^{-(N+1)}\) on \(|z|\le2\). Its observation norm is at most that supremum because \(|I|<1\). Combining this with (R162) gives

\[
\sup_{[0,1]}|F|
\le2\cdot42^N\delta+M(42/500)^N,
\qquad \delta=\|F\|_{L^2(I)}.
\tag{R163}
\]

Choose \(N=\lfloor\log(M/\delta)/\log500\rfloor\) when \(0<\delta<M\). Put \(\theta=\log(500/42)/\log500\). The first term in (R163) is at most \(2M(\delta/M)^\theta\), and the floor makes the second at most \((500/42)M(\delta/M)^\theta\). Thus the prefactor is at most \(2+500/42<14\). Since \(500^2>42^3\), one has \(\theta>1/3\); weakening to \(1/3\) gives (R161). If \(\delta\ge M\), the trivial target bound suffices. If \(\delta=0\), let \(N\to\infty\) in (R163). There is no unquantified analytic-continuation step.

#### Full complex-energy bound in the correct input domain

Fix \(b\ge1\), \(f\in\mathcal H_b\), \(\|f\|=1\), and let \(m=\langle g_b,f\rangle\), so \(|m|\le\sqrt b\). For each old spin \(|j|<b\), define

\[
F_j(z)=\sum_{|J|<b}\int_{|J|}^b
 Q_{jJ}(b z^2,E)f_J(E)d\mu_J(E)
+12\mathbf1_{j=0}\sqrt b\,z\,m.
\tag{R164}
\]

On positive real \(z\), this is the complete induced Gram output at energy \(e=bz^2\). Outside the physical spin cone only its entire kernel formula is used; no positivity is asserted there.

For a fixed radius \(R\), the entire cosine factors in the exact kernel have squared arguments bounded by \(C_RbE/s^2\). Using \(|\cos u\cos v-1|\le C(|u|^2+|v|^2)e^{|u|+|v|}\), \(|S(j,J;s)|/s\le1\), \(|j|<b\), and \(E\le b\), the normally convergent higher-order sum is bounded by

\[
C_R bE\sum_{s\ge1}s^{-2}e^{C_Rb/s}
\le C_RbE e^{C_Rb},\qquad |z|\le R.
\tag{R165}
\]

The continued zeroth term is bounded by \(C|jJ|\le CbE\), including its exact zero when either spin is scalar. Hence (R165), with a changed constant, bounds the entire full \(Q\) kernel. Crucially it contains the factor \(E\), even in the scalar input.

The Hilbert moment needed to integrate it is finite:

\[
\sum_{|J|<b}\int_{|J|}^b E|f_J(E)|d\mu_J(E)
\le\left(\sum_{|J|<b}\int_{|J|}^bE^2d\mu_J(E)\right)^{1/2}
\le Cb^{3/2}.
\tag{R166}
\]

The scalar contribution inside the square root is \(b^2/2\); each nonzero-spin integral is at most \(b\int_{|J|}^b E\,dE/w_J(E)=b\sqrt{b^2-J^2}\le b^2\). The finite spin sum proves the bound, uniformly at integer cutoffs. Thus (R164) defines an entire function by local normal domination, and

\[
\sup_{|z|\le R}|F_j(z)|
\le C_R b^{5/2}e^{C_Rb}+12bR.
\tag{R167}
\]

This proves the complex bound directly on the full Hilbert input domain, without assuming finite unweighted scalar mass.

For nonzero spins set \(H_j=F_j\). The scalar identity \(Q_{0J}(0,E)=0\) implies \(F_0(0)=0\); set \(H_0(z)=F_0(z)/z\), continued analytically at zero. On \(|z|\le1000\), the maximum principle applied to this quotient and (R167) on the boundary gives the same type of bound. Consequently one absolute finite constant \(C_1\) gives

\[
\sup_{|z|\le1000}|H_j(z)|\le M_b:=e^{C_1b},
\qquad |j|<b,\quad b\ge1.
\tag{R168}
\]

The scalar square-root term in the Gram kernel is exactly why one divides by \(z\). No separate recovery of the scalar moment through an unstable endpoint limit is necessary.

#### Exterior observation from positivity

Write \(q=\langle f,P_bf\rangle\), and extend \(f\) by zero to \(\mathcal H_{3b}\). Compression consistency preserves this quadratic form. Positivity and (R160) imply

\[
\|P_{3b}f\|^2
\le\|P_{3b}\|\langle f,P_{3b}f\rangle
\le Cb^3 q.
\tag{R169}
\]

For every old spin on \(2b<e<3b\), the direct vector vanishes and this output is \(F_j(\sqrt{e/b})\). If \(e=bx^2\), \(x\in I\), its physical ordinary weight obeys

\[
\frac{de}{w_j(e)}
=\frac{2bx\,dx}{\sqrt{b^2x^4-j^2}}
\ge\frac{2\,dx}{x}\ge\frac{2\,dx}{\sqrt3}.
\tag{R170}
\]

For \(j=0\), the first expression is exactly \(2dx/x\). On the same interval \(|H_0|=|F_0|/x\le|F_0|/\sqrt2\). Discarding the other nonnegative output norms in (R169) therefore gives

\[
\sum_{|j|<b}\|H_j\|_{L^2(I)}^2\le Cb^3 q.
\tag{R171}
\]

The observed interval is common to every old spin and stays physically interior; no division by a small endpoint distance occurs.

#### Return to the low band and coercivity

Apply (R161), (R168), (R171) to each component. Their common bound is

\[
\sup_{x\in[0,1]}|H_j(x)|
\le C e^{(2C_1/3)b} b^{1/2}q^{1/6}.
\tag{R172}
\]

The nonzero-spin low interval corresponds to \(\sqrt{|j|/b}<x<1\), a subset of the target. Its total ordinary mass is \(\operatorname{arcosh}(b/|j|)\le\log(2b)\). For the scalar output,

\[
\int_0^b |F_0(\sqrt{e/b})|^2\frac{de}{e}
=2\int_0^1 x|H_0(x)|^2dx
\le\sup_{[0,1]}|H_0|^2.
\tag{R173}
\]

Thus the scalar singular measure is fully controlled, and summing the at most \(2b+1\) components yields

\[
\|R_bf\|\le C b\sqrt{\log(2b)}\,e^{(2C_1/3)b}q^{1/6}
\le e^{C_2b}q^{1/6}.
\tag{R174}
\]

Meanwhile \(\|P_bf\|\le Cb^{3/2}\sqrt q\), by the same positive-operator inequality as in (R169). If \(q\le1\), the identity \(f=P_bf-R_bf\), (R174), and \(\sqrt q\le q^{1/6}\) give

\[
1\le\bigl(Cb^{3/2}+e^{C_2b}\bigr)q^{1/6}
\le e^{C_3b}q^{1/6}.
\tag{R175}
\]

Hence \(q\ge e^{-6C_3b}\). If \(q>1\), the same lower bound is immediate. Homogeneity proves

\[
\langle f,P_bf\rangle\ge e^{-Cb}\|f\|^2
\tag{R176}
\]

for every Hilbert vector and every real \(b\ge1\). This proves (R158). All constants are uniform in the spin set and at integer openings. The proof is a quantitative form of compression plus analyticity, with its complex norm and propagation constants explicitly controlled.

#### Indefinite inverse and actual-source consequence

On \(g_b^\perp\), the operator \(A_b=P_b-12|g_b\rangle\langle g_b|\) has quadratic form at least \(e^{-Cb}\). The codimension-one min–max principle therefore allows at most one spectral value below this lower bound. The retained inertia theorem gives exactly one negative eigenvalue for every \(b\ge1/4\), so all positive spectral values are at least \(e^{-Cb}\).

Its negative eigenvalue is bounded away from zero uniformly for \(b\ge1\). Extend the fixed scalar test from cutoff \(1/4\), whose \(A\) quadratic quotient is strictly negative, to every larger band. This yields an absolute \(\gamma_0>0\) with the lowest eigenvalue at most \(-\gamma_0\). Consequently

\[
\|A_b^{-1}\|\le\max\{\gamma_0^{-1},e^{Cb}\}\le e^{C'b},\qquad b\ge1.
\tag{R177}
\]

No constant-response denominator enters this corollary.

For arbitrary input \(s\in\mathcal H_b\), the upper bounds give

\[
J_b(s)\le e^{Cb}\|s\|^2,
\qquad \|P_b^{-1}s\|^2\le e^{2Cb}\|s\|^2.
\tag{R178}
\]

At \(b=\kappa a\) in the prescribed compact interval, these give exponential-in-\(a\) upper bounds for the actual unshifted source \(r\). They also bound the unshifted defect on the original source scale, because \(\|\delta\|\le(\|P_b\|+1)\|r\|\le Cb^3\|r\|\), and its polynomial factor is absorbed into the exponential. For infima over scalar subtraction, an upper bound follows by choosing \(\eta=0\). Together with the retained positive exponential lower rates, the corresponding original-source-normalized infima lie between exponentials with positive finite rates. This identifies exponential growth order, not a sharp rate.

The upper bounds in (R178) normalize each arbitrary input by its own norm. They do not give an upper bound uniform over arbitrary \(\eta\) relative to the original \(\|r\|^2\), and they do not bound the actual threshold-compatible scalar coefficient near a zero of its denominator. No pointwise or exterior continuum sign follows.

### Quantitative threshold mass

The Hilbert inverse upper bound also controls the actual compatibility numerator. The proof first constructs a bounded threshold-mass functional on the kernel output, retaining the scalar origin and all spin endpoints. It then uses the prescribed source and its exact atom preprocessing.

#### Domain and input estimate

Use the retained real reciprocal kernel and conventions

\[
\mathcal H_b=\bigoplus_{|j|<b}L^2((|j|,b),d\mu_j),\qquad
d\mu_0=de/e,\quad d\mu_j=de/\sqrt{e^2-j^2},
\]

\[
P_b=I+R_b,\qquad R=Q+12gg^*,\qquad
g_0(e)=\sqrt e,\quad g_j=0\ (j\ne0),
\]

\[
c_0=-1,\quad c_j=2d(|j|)\ (j\ne0),\qquad
\mathfrak a_b(s)=\sum_{|j|<b}c_j\int_{|j|}^b s_j(e)d\mu_j(e).
\tag{R179}
\]

Here \(d(n)\) is the positive-divisor count and the inner product is antilinear in its first argument. The mass functional is defined on the absolute weighted mass domain

\[
\mathcal Y_b=\left\{s:\ \|s\|_{\mathcal Y_b}:=
\sum_{|j|<b}|c_j|\int_{|j|}^b|s_j(e)|d\mu_j(e)<\infty\right\}.
\tag{R180}
\]

The intersection \(\mathcal H_b\cap\mathcal Y_b\) is equipped with the sum norm \(\|s\|+\|s\|_{\mathcal Y_b}\). No bound for \(\mathfrak a_b\) on \(\mathcal H_b\) is assumed. All estimates below hold for every real \(b\ge1\). Write \(L_b=\log(2+b)\).

The refined compact-input estimate (F5) in the [cutoff-response note](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#complete-compact-kernel-estimate), applied to a unit point mass at \((E,J)\), gives

\[
|Q_{jJ}(e,E)|\le C L_b\sqrt{eE},
\qquad 0<E\le b,\quad |J|\le E,\quad |j|\le e.
\tag{R181}
\]

The scalar output does not need \(L_b\). The pointwise estimate therefore also holds for \(R\), with a changed absolute constant. This is valid at physical nonzero-spin edges by continuity. For \(f\in\mathcal H_b\), its half-energy moment is finite even if its scalar total variation is infinite:

\[
\sum_J\int\sqrt E\,|f_J(E)|d\mu_J(E)
\le\|v_b\|\|f\|\le Cb\|f\|,\qquad (v_b)_J(E)=\sqrt E.
\tag{R182}
\]

Indeed \(\|v_b\|^2=b+2\sum_{1\le m<b}\sqrt{b^2-m^2}\le Cb^2\), including the scalar contribution \(b\).

#### Explicit bounded row for the mass of the kernel output

The weighted output integral of \(\sqrt e\) obeys

\[
\begin{aligned}
W_b&:=\sum_{|j|<b}|c_j|\int_{|j|}^b\sqrt e\,d\mu_j(e)\\
&=2\sqrt b+4\sum_{1\le m<b}d(m)
\int_m^b\frac{\sqrt e\,de}{\sqrt{e^2-m^2}}
\le Cb^{3/2}L_b.
\end{aligned}
\tag{R183}
\]

For each nonzero spin, \(\sqrt e/\sqrt{e^2-m^2}\le(e-m)^{-1/2}\), so that its integral is at most \(2\sqrt{b-m}\le2\sqrt b\). Also \(\sum_{1\le m<b}d(m)\le b(1+\log b)\), by counting divisor pairs and summing \(b/d\). Thus (R183) is uniform as \(b\) crosses an integer and uses no reciprocal distance to the next spin threshold.

Define the real row

\[
t_{b,J}(E)=\sum_{|j|<b}c_j
\int_{|j|}^b R_{jJ}(e,E)d\mu_j(e).
\tag{R184}
\]

Equations (R181) and (R183) prove absolute convergence, and

\[
|t_{b,J}(E)|\le Cb^{3/2}L_b^2\sqrt E,
\qquad
\|t_b\|_{\mathcal H_b}\le Cb^{5/2}L_b^2.
\tag{R185}
\]

Moreover Tonelli applied to the absolute kernel bound, followed by (R182), gives directly for every \(f\in\mathcal H_b\)

\[
\|R_bf\|_{\mathcal Y_b}
\le Cb^{5/2}L_b^2\|f\|,
\qquad
\mathfrak a_b(R_bf)=\langle t_b,f\rangle.
\tag{R186}
\]

The second identity uses the reality of the kernel and coefficients. It is valid for complex \(f\). This constructs a Hilbert representative for the composition \(\mathfrak a_bR_b\), not for \(\mathfrak a_b\) itself. One can equivalently truncate the scalar input away from zero and pass to the limit in (R182) and (R186). No finite unweighted scalar input mass is needed.

The rank-one contribution in (R184) is exactly

\[
t_b^{\rm rank}=12\mathfrak a_b(g_b)g_b
=-24\sqrt b\,g_b,\qquad
\|t_b^{\rm rank}\|=24b.
\tag{R187}
\]

#### Scalar refinement and endpoint structure

For scalar output the continued zeroth term vanishes. In the exact cosine sum, let \(u_s=(2\pi/s)\sqrt{e(E+J)}\), \(v_s=(2\pi/s)\sqrt{e(E-J)}\). These arguments are real for physical input. Using \(|\cos u\cos v-1|\le(u^2+v^2)/2\), \(|S(0,J;s)|/s\le1\), and the outer factor two in the exact kernel gives the global bound

\[
|Q_{0J}(e,E)|\le C_0 eE,\qquad
C_0=8\pi^2\zeta(2),\quad e\ge0,\quad E\ge|J|.
\tag{R188}
\]

The input-energy vector \(E\) belongs to \(\mathcal H_b\), with squared norm at most \(Cb^3\): the scalar integral is \(b^2/2\), and each nonzero-spin integral is bounded by \(b\sqrt{b^2-J^2}\le b^2\). Hence

\[
|(K_bf)_0(e)|\le C b^{3/2}e\|f\|,
\qquad
(R_bf)_0(e)=12\sqrt e\langle g_b,f\rangle
+O(b^{3/2}e\|f\|).
\tag{R189}
\]

This quantifies the scalar-origin mass domain. At each nonzero spin the kernel output is continuous up to its physical edge by dominated convergence in (R181)–(R182), and its reference weight has only the integrable square-root singularity used in (R183).

Reciprocity in (R188) also gives \(|Q_{j0}(e,E)|\le C_0 eE\). Consequently the scalar component of the bounded row itself has the more precise form

\[
t_{b,0}(E)=-24\sqrt b\sqrt E+O(b^2L_b E).
\tag{R190}
\]

To verify the error, integrate \(e\) against the absolute output mass weights: \(\int_0^b e\,de/e=b\) and \(\int_m^b e\,de/\sqrt{e^2-m^2}=\sqrt{b^2-m^2}\le b\). The divisor sum used in (R183) then gives \(Cb^2L_b\). In particular \(t_b\) has no forbidden nonzero scalar constant at zero.

#### Response equation

Let \(s\in\mathcal H_b\cap\mathcal Y_b\), and put \(x=P_b^{-1}s\). The exact response equation and (R186) imply

\[
x=s-R_bx\in\mathcal Y_b,
\qquad
\mathfrak a_b(x)=\mathfrak a_b(s)-\langle t_b,P_b^{-1}s\rangle.
\tag{R191}
\]

Thus the retained full Hilbert inverse upper bound gives

\[
|\mathfrak a_b(P_b^{-1}s)|
\le |\mathfrak a_b(s)|
+Cb^{5/2}L_b^2e^{C b}\|s\|.
\tag{R192}
\]

The same reasoning controls the absolute weighted mass of the response by replacing \(|\mathfrak a_b(s)|\) with \(\|s\|_{\mathcal Y_b}\). Together with the Hilbert inverse bound, this proves that \(P_b^{-1}\) is bounded on \(\mathcal H_b\cap\mathcal Y_b\) with its sum norm, by \(e^{C b}\) after enlarging \(C\). This estimate uses the sum norm; the [finite-measure theorem](#finite-measure-inverse) below proves a bound in total variation alone by another application of kernel smoothing. If \(s_0(e)=O(e)\), then (R189) yields \(x_0(e)=-12\langle g_b,x\rangle\sqrt e+O_{b,s}(e)\). For \(s=g_b\), the admitted \(O(\sqrt e)\) source gives the analogous finite mass domain and the upper bound

\[
|H_b|=|\mathfrak a_b(P_b^{-1}g_b)|
\le2\sqrt b+Cb^3L_b^2e^{Cb}\le e^{C'b}.
\tag{R193}
\]

This is only an upper bound for \(H_b\); it makes no nonvanishing claim.

#### Actual preprocessing and numerator

Take the prescribed source at

\[
a=100K/31,\quad K\in\mathbb Z_{>0},\qquad
b=\kappa a,\quad 1/400\le\kappa\le1/200,\quad
S_a=4\pi a\sqrt\kappa.
\tag{R194}
\]

The source \(r=\rho_L\) is the continuum after subtracting the full Poincaré completions of every prescribed low positive-energy theta atom. The retained actual-source estimates (R38)–(R39) and (R135) give, uniformly in this cutoff interval,

\[
m_0(r\,d\mu)\le Ce^{S_a}/\sqrt a,\quad
m_1(r\,d\mu)\le Ce^{S_a},\quad
\|r\|\le Ce^{S_a}a^{-1/4},
\tag{R195}
\]

where \(m_1=\sum_j\int|j|\,|r_j|d\mu_j\). These are estimates for the actual signed source. Their proof includes its exponentially accurate replacement by the positive exact vacuum packet, the signed preprocessing remainder \(Ca^L e^{S_a/2}\), and the scalar and nonzero-spin physical endpoints. No positive-packet sign is assumed for \(r\). Since \(d(m)\le m\) for every positive integer,

\[
\|r\|_{\mathcal Y_b}\le m_0(r\,d\mu)+2m_1(r\,d\mu)
\le Ce^{S_a}.
\tag{R196}
\]

For completeness the threshold datum has an independent polynomial bound with the actual atom subtraction included. Let \(\nu^{\rm at}\) be the positive measure of all removed theta atoms with their original multiplicities. The exact bookkeeping from (F9)–(F11) in the [actual threshold-compatible correction](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#the-actual-threshold-compatible-correction) is

\[
D=4d(K)-\sum_J c_J\int d\nu_J^{\rm at}(E).
\tag{R197}
\]

The vacuum threshold \(-6\) and the threshold of \(6\Theta\) cancel; the censored pair contributes \(4d(K)\), and its direct energies \(a/100\) lie above the entire cutoff interval. The fixed theta has energy \((m^2+n^2)/2\), spin \(mn\), and multiplicity six per lattice pair in \(6\Theta\). The number of lattice pairs with \(0<m^2+n^2<2b\) is \(O(b)\), including multiplicity and every nonzero-spin edge atom. Thus \(\|\nu^{\rm at}\|_{\rm TV}\le Cb\). For all such input spins, \(|c_J|\le4\sqrt b\), using \(d(n)\le2\sqrt n\), with the scalar coefficient bounded by one. Equation (R197) implies

\[
|D|\le C\bigl(\sqrt a+b^{3/2}\bigr)\le Ca^{3/2}.
\tag{R198}
\]

Any convention at an atom exactly equal to the cutoff satisfies the same counting bound; no jump size is omitted. Combining (R192), (R195), (R196) and (R198), and absorbing fixed polynomial factors into an exponential, proves for all sufficiently large allowed \(a\)

\[
\boxed{
|\mathfrak a_b(P_b^{-1}\rho_L)|+|D|\le e^{Ca},
\qquad 1/400\le\kappa\le1/200.
}
\tag{R199}
\]

The constant is finite and independent of \(a\), \(\kappa\), spin openings, and the finitely many atom-preprocessing changes at a given charge. In particular (R199) holds even when \(H_b=0\). At every admitted cutoff with \(H_b\ne0\), it yields exactly

\[
|\lambda_b|=
\left|\frac{\mathfrak a_b(P_b^{-1}\rho_L)-D}{H_b}\right|
\le\frac{e^{Ca}}{|H_b|}.
\tag{R200}
\]

A choice with \(|H_b|\ge e^{-Ca}\) would therefore suffice for an exponential upper bound on the actual compatibility coefficient. Separation at that scale remains open. It is sufficient rather than necessary: cancellation in the actual numerator could also control the quotient. The later [quantitative selection theorem](#quantitative-denominator-selection) proves the weaker selected bound \(|H_{b_a}|\ge\exp[-Ca^5\log(2+a)]\), and hence the actual coefficient upper (R250). No sign of the solved continuum follows from the numerator estimate itself.

### Finite-measure inverse

Both full compact-band inverse operators have exponential growth order in ordinary total variation and in divisor-weighted total variation. The proof transfers the Hilbert inverse through the kernel smoothing map; it does not assign an atomic Gram quadratic form. Scalar threshold atoms at zero remain separate.

Fix real \(b\ge1\). Let \(\mathcal M_b\) consist of finite complex measures in the finitely many spin channels \(|j|<b\), supported on \(\{(E,j):0<E<b,\ |j|\le E\}\), with norm \(\|\nu\|_{\rm TV}=\sum_j\|\nu_j\|_{\rm TV}\). Thus nonzero-spin atoms at \(E=|j|\) are included. The operator's induced part is absolutely continuous and has no atom in any channel. The same proof also allows the closed upper-endpoint convention \(E\le b\); in that convention a channel \(|j|=b\) at an integer cutoff can contain its edge atom, although it has no continuous interval.

Define the measure operator \(\mathcal R_b\) by its ordinary density

\[
d(\mathcal R_b\nu)_j(e)=
\left[\sum_J\int R_{jJ}(e,E)d\nu_J(E)\right]d\mu_j(e),
\qquad |j|<e<b.
\tag{R201}
\]

An endpoint convention at \(e=b\) does not affect this density. The numerator in square brackets will also be written \(R_b\nu\). Put \(L_b=\log(2+b)\). Equations (R181) and (R188) give the all-spin physical bound and scalar refinement

\[
|R_{jJ}(e,E)|\le C L_b\sqrt{eE},\qquad
|Q_{0J}(e,E)|\le8\pi^2\zeta(2)eE.
\tag{R202}
\]

Thus \(\mathcal R_b\nu\) has finite scalar mass even if the input measure accumulates at zero. Every nonzero-spin endpoint singularity in \(d\mu_j\) is integrable. The relevant norms follow directly from

\[
\sum_J\int\sqrt E\,d|\nu_J|\le\sqrt b\|\nu\|_{\rm TV},\qquad
\|v_b\|_{\mathcal H_b}\le Cb,\qquad
\sum_{|j|<b}\int_{|j|}^b\sqrt e\,d\mu_j(e)\le Cb^{3/2},
\quad(v_b)_j(e)=\sqrt e.
\tag{R203}
\]

The last sum uses \(2\sqrt b\) in the scalar channel and at most \(2\sqrt b\) in each of \(O(b)\) nonzero channels. In particular

\[
\|R_b\nu\|_{\mathcal H_b}\le Cb^{3/2}L_b\|\nu\|_{\rm TV},\quad
\|\mathcal R_b\nu\|_{\rm TV}\le Cb^2L_b\|\nu\|_{\rm TV}.
\tag{R204}
\]

For a Hilbert vector \(f\), the same bounds apply to its induced output without requiring \(f\,d\mu\) itself to have finite mass: Cauchy--Schwarz gives \(\sum\int\sqrt E|f_J|d\mu_J\le Cb\|f\|\). Hence

\[
\|\mathcal R_b f\|_{\rm TV}\le Cb^{5/2}L_b\|f\|_{\mathcal H_b}.
\tag{R205}
\]

Here \(\mathcal R_b f\) means the induced measure whose numerator is the Hilbert operator \(R_bf\), a consistent convention on the intersection. All these estimates use absolute kernel bounds, so Fubini and dominated convergence apply to arbitrary finite complex measures. They are uniform at every integer spin opening.

Let \(P_{b,H}=I+R_b\) be the retained Hilbert compression, with \(\|P_{b,H}^{-1}\|\le e^{Cb}\). Given arbitrary \(\nu\in\mathcal M_b\), set

\[
u=P_{b,H}^{-1}R_b\nu.
\tag{R206}
\]

Equation \(u=R_b\nu-R_bu\), together with (R204)--(R205), proves that \(u\,d\mu\) is an ordinary finite measure. Its norm satisfies

\[
\|u\,d\mu\|_{\rm TV}
\le Cb^2L_b\|\nu\|_{\rm TV}
+Cb^4L_b^2e^{Cb}\|\nu\|_{\rm TV}.
\tag{R207}
\]

Define \(P_{b,M}=I+\mathcal R_b\) on \(\mathcal M_b\). The measure

\[
P_{b,M}^{-1}\nu:=\nu-u\,d\mu
\tag{R208}
\]

is a right inverse: the Hilbert equality \(u+R_bu=R_b\nu\) is an equality of finite measures by (R204)--(R207), so \(P_{b,M}(\nu-u\,d\mu)=\nu\). It is also the unique solution. If \(P_{b,M}\nu=0\), then \(\nu=-\mathcal R_b\nu\) is an ordinary density whose numerator lies in \(\mathcal H_b\) by (R204). Its Hilbert equation is \(P_{b,H}f=0\), and hence \(\nu=0\). Thus, after absorbing polynomial factors for \(b\ge1\),

\[
\boxed{\|P_{b,M}^{-1}\|_{\mathcal M_b\to\mathcal M_b}\le e^{C'b}.}
\tag{R209}
\]

The solution keeps the entire singular part of the input unchanged and adds an ordinary density. This includes atoms at positive nonzero-spin edges, singular continuous input, and atoms at the upper cutoff if that endpoint convention is chosen. Scalar threshold atoms at zero remain outside the space and the theorem.

The same argument applies to \(A_{b,M}=I+\mathcal K_b\), with \(Q\) in place of \(R\). The bounds (R202)--(R205) hold for \(Q\), and \(A_{b,H}^{-1}\) has the same exponential upper for \(b\ge1\). Therefore

\[
\boxed{\|A_{b,M}^{-1}\|_{\mathcal M_b\to\mathcal M_b}\le e^{C'b}.}
\tag{R210}
\]

For the divisor-weighted measure norm \(\|\nu\|_c=\sum_j|c_j|\|\nu_j\|_{\rm TV}\), where \(c_0=-1\) and \(c_j=2d(|j|)\), one has

\[
\|\nu\|_{\rm TV}\le\|\nu\|_c\le4\sqrt b\|\nu\|_{\rm TV},\qquad b\ge1.
\tag{R211}
\]

This follows from \(1\le|c_j|\le4\sqrt b\), including scalar spin zero and every allowed nonzero spin. Consequently (R209)--(R210) imply exponential upper bounds in this weighted norm as well.

#### Transfer of the full inverse lower rate

Let \(B_{b,H}\) be either \(P_{b,H}\) or \(A_{b,H}\), and use the corresponding measure operator \(B_{b,M}\). Both choices of \(B_{b,H}\) are bounded self-adjoint compact perturbations of the identity on \(\mathcal H_b\). For all sufficiently large \(b\), the retained full inverse lower rate implies \(\|B_{b,H}^{-1}\|>1\). Thus the spectral distance from zero is attained at an eigenvalue \(\theta_b\) with

\[
0<|\theta_b|<1,\qquad
|\theta_b|^{-1}=\|B_{b,H}^{-1}\|.
\tag{R212}
\]

Indeed the spectrum is a compact subset of the real line, excludes zero by invertibility, and has only the essential point one. Any spectral point of modulus below one is therefore a discrete eigenvalue of finite multiplicity. For \(P\) it is positive; for \(A\) its sign need not be chosen in advance. The norm of the self-adjoint inverse is exactly the reciprocal distance from zero.

Take a nonzero Hilbert eigenvector \(f_b\) for \(\theta_b\). If \(K_b^{B}=B_{b,H}-I\), then

\[
f_b=(\theta_b-1)^{-1}K_b^{B}f_b.
\tag{R213}
\]

The denominator is nonzero by (R212). The already proved Hilbert-to-mass bound, for either \(R\) or \(Q\), makes \(f_b\,d\mu\) an ordinary finite-mass measure and also gives finite divisor-weighted variation. Its scalar density numerator is \(O(\sqrt E)\) for \(P\), and \(O(E)\) for \(A\); nonzero-spin endpoints are continuous with integrable reference weights. By consistency of the kernel, it is also a measure eigenvector with exactly the same eigenvalue. Therefore for either the ordinary or the divisor-weighted measure norm,

\[
\|B_{b,M}^{-1}\|
\ge\frac{\|B_{b,M}^{-1}(f_b\,d\mu)\|}{\|f_b\,d\mu\|}
=|\theta_b|^{-1}
=\|B_{b,H}^{-1}\|.
\tag{R214}
\]

No comparison of the Hilbert and measure norm of the eigenvector is needed; homogeneity gives the exact eigenvalue quotient in each norm. Combining (R209)--(R211), (R214), and the retained Hilbert lower rate proves

\[
\boxed{
\liminf_{b\to\infty}\frac1b\log\|P_{b,M}^{-1}\|\ge4\pi,
\qquad
\liminf_{b\to\infty}\frac1b\log\|A_{b,M}^{-1}\|\ge4\pi,
\qquad
\|P_{b,M}^{-1}\|,\|A_{b,M}^{-1}\|\le e^{Cb}\quad(b\ge1).
}
\tag{R215}
\]

Both inverse norms therefore have exponential growth order on the full finite-measure space, in both of its stated norms. The same lower follows already on its absolutely continuous subspace, because the eigenvectors in (R213) are ordinary densities. There is no optimized or sharp rate assertion. These are norm bounds, not positivity-preservation statements. No Gram quadratic form for arbitrary atomic input was required or asserted.

For an input in the original Hilbert-and-mass intersection, uniqueness makes the measure inverse agree with the Hilbert inverse. For the actual threshold-compatible source, these upper bounds use its own measure norm, including the coefficient multiplying \(g_b\). They do not bound that coefficient relative to the original unshifted source. The existing actual-numerator estimate is consistent with this strengthening, but no denominator lower follows from the measure inverse. The separate [quantitative selection theorem](#quantitative-denominator-selection) supplies a weaker selected-cutoff bound for the actual quotient. A uniform bound \(e^{Ca}\) still requires stronger denominator control or additional cancellation in its numerator. The full-operator lower in (R215) does not by itself transfer the earlier actual-source Hilbert-norm lower to an actual-source total-variation lower. The [projected source equation](#actual-absolute-moment-amplification) below supplies that additional transfer. The solved continuum's pointwise sign and the full torus spectrum conditions remain unresolved.

### Actual absolute-moment amplification

The projected response equation gives a source-specific transfer from the retained Hilbert inverse-vector lower bound to absolute moments. Take the prescribed source at \(a=100K/31\), \(K\in\mathbb Z_{>0}\), and \(b=\kappa a\), \(1/400\le\kappa\le\kappa_+=1/200\), for sufficiently large allowed charges. All estimates are uniform over this cutoff interval.

Write \(m_{1/2}(f)=\sum_J\int\sqrt E\,|f_J(E)|d\mu_J(E)\). This is finite for every \(f\in\mathcal H_b\), since the comparison vector \(v_J(E)=\sqrt E\) has norm at most \(Cb\). The complete physical kernel satisfies \(|R_{jJ}(e,E)|\le C\log(2+b)\sqrt{eE}\). Therefore, with \(L_b=\log(2+b)\),

\[
\|R_bf\|_{\mathcal H_b}\le CbL_bm_{1/2}(f),
\qquad |\langle g_b,f\rangle|\le m_{1/2}(f).
\tag{R216}
\]

The first inequality follows by taking the ordinary Hilbert norm of the pointwise bound \(|R_bf(e,j)|\le CL_b\sqrt e\,m_{1/2}(f)\); no unweighted mass assumption is needed. The second uses only the scalar sector and the exact \(g_0=\sqrt E\).

For any \(s\in\mathcal H_b\), any complex \(\eta\), and \(f=P_b^{-1}(s-\eta g_b)\), let \(\Pi\) be the ordinary orthogonal projection onto \(g_b^\perp\). Since \(\Pi f=\Pi s-\Pi R_bf\), \(\|g_b\|=\sqrt b\), and \(\|f\|\le\|\Pi f\|+|\langle g_b,f\rangle|/\sqrt b\), one has

\[
\boxed{\|f\|_{\mathcal H_b}
\le\|s\|_{\mathcal H_b}+(CbL_b+b^{-1/2})m_{1/2}(f).}
\tag{R217}
\]

This removes \(\eta\) before taking any absolute bound. For \(b\ge1\), the parenthesized constant is at most \(C'bL_b\).

Let \(r=\rho_L\), \(\delta=(P_b-I)r\), \(n=\lfloor\varepsilon a\rfloor\), \(N=n+1\), \(\varepsilon=10^{-6}\), and \(\beta_* =\log(33/31)-160\pi\varepsilon>0\). The retained vector theorem gives, uniformly for both \(s=r\) and \(s=\delta\), and every complex \(\eta\),

\[
\|P_b^{-1}(s-\eta g_b)\|^2
\ge c_*\frac{a^{-9/2}}{N}e^{2\beta_*n}\|r\|^2.
\tag{R218}
\]

Also \(\|s\|\le Cb^3\|r\|\) for either source at \(b\ge1\), after changing the constant. The exponential square root of (R218) eventually exceeds twice this polynomial bound, uniformly over the cutoff interval and \(\eta\). Applying (R217), using \(b\le\kappa_+a\) and \(L_b\le\log(2+a)\), yields

\[
\boxed{
\min_{s\in\{r,\delta\}}\inf_{\eta\in\mathbb C}
\frac{m_{1/2}(P_b^{-1}(s-\eta g_b))^2}{\|r\|_{\mathcal H_b}^2}
\ge c_*\frac{a^{-13/2}}{N\log^2(2+a)}e^{2\beta_*n}.}
\tag{R219}
\]

These response vectors have finite ordinary mass: the actual source and its defect lie in \(\mathcal H_b\cap\mathcal Y_b\), as does \(g_b\), and the admitted response equation preserves that mass domain. The full finite-measure inverse theorem also gives this conclusion. Since their support lies below \(b\),

\[
m_{1/2}(f)\le\sqrt b\,\|f\,d\mu\|_{\rm TV}.
\]

Consequently

\[
\boxed{
\min_{s\in\{r,\delta\}}\inf_{\eta\in\mathbb C}
\frac{\|(P_b^{-1}(s-\eta g_b))d\mu\|_{\rm TV}^2}{\|r\|_{\mathcal H_b}^2}
\ge c_*\frac{a^{-15/2}}{N\log^2(2+a)}e^{2\beta_*n}.}
\tag{R220}
\]

Each of the four displayed normalized infima has lower logarithmic rate at least \(2\varepsilon\beta_*>0\). Their normalization is the original unshifted source's squared Hilbert norm, not the mass of a shifted source or the squared norm of the defect. The same statements apply to the unshifted responses by taking \(\eta=0\). For \(s=r\), taking \(\eta=\lambda_b\) gives the actual compatible response; the shifted defect is a separate test quantity.

For completeness these infima also have exponential upper bounds on that same scale. For the half-energy moment choose \(\eta=0\), use \(m_{1/2}(f)\le Cb\|f\|\), the full inverse upper, and \(\|\delta\|\le Cb^3\|r\|\). For ordinary mass, the mixed-domain bound gives

\[
\|(P_b^{-1}s)d\mu\|_{\rm TV}
\le\|s\,d\mu\|_{\rm TV}+Cb^{5/2}L_be^{Cb}\|s\|.
\tag{R221}
\]

The retained actual source satisfies \(\|r\,d\mu\|_{\rm TV}\le Ce^{S_a}/\sqrt a\) and \(\|r\|\asymp e^{S_a}a^{-1/4}\). The defect has \(\|\delta\,d\mu\|_{\rm TV}\le Cb^{5/2}L_b\|r\|\) by (R205). Thus the right side of (R221) is at most \(e^{Ca}\|r\|\) for each unshifted source. Both unshifted responses and all four infima therefore have exponential growth order in their stated normalized squared quantities. No upper bound uniform in arbitrary \(\eta\) on this original-source scale is asserted.

For the actual restored measure \(\nu^{\rm at}+f\,d\mu\), its atomic and continuous parts are mutually singular. Hence its total variation and half-energy variation are at least the corresponding values for \(f\,d\mu\); the actual lower bounds apply with the mandatory low atoms restored as well. These are absolute moments. These moment estimates supply no sign for the signed central arithmetic coefficient, no pointwise continuum sign, and no bound for the actual threshold denominator. An upper estimate for a specified compatible source retains its actual coefficient; the following selection theorem bounds that coefficient at selected proportional cutoffs.

### Quantitative denominator selection

The nonzero-germ argument in Theorem 3 can be made quantitative. There is an absolute constant \(C\) such that for every integer \(N\ge1\) one can choose

\[
b_N\in[N+3/8,N+5/8],\qquad
|H_{b_N}|\ge
\exp\!\left[-C(N+1)^5\log(N+3)\right].
\tag{R222}
\]

This is a statement about the full physical compression at a selected cutoff. It gives neither a sign nor nonvanishing at every cutoff. The proof below keeps the canonical continued zeroth term, all denominator terms and the ordinary scalar mass functional. Its complex continuation is used only to select a real physical cutoff.

**Fixed-spin domain.** Put \(B=N+1\), \(q=2N+1\), and use the connected domain

\[
\Omega_N=\{b:\Im b>0,\ |b|<10B\}
\cup D(0,1/2)\cup D(N+1/2,3/8).
\tag{R223}
\]

For \(1\le n\le N\), the branch \(L_n(b)=\operatorname{arcosh}(b/n)\) which is positive on real \(b>n\) extends holomorphically to this domain. In the upper half-plane it has positive real part and imaginary part in \((0,\pi)\). Its continuation into the origin disk has \(L_n(0)=i\pi/2\). The target disk lies strictly to the right of every positive branch point. Neither disk contains a point \(\pm n\), and their local branches agree with the upper branch on the overlaps. Uniformly on this single-valued domain,

\[
|\Re L_n(b)|\le\log(22B/n),\qquad
|\Im L_n(b)|\le2\pi.
\tag{R224}
\]

Indeed \(e^{L_n}\) and \(e^{-L_n}\) are the roots of \(w^2-2(b/n)w+1=0\), each of modulus at most \(2|b|/n+1\le22B/n\). This proves the real-part bound without choosing which root is larger. In the origin disk, \(L_n=i\pi/2-i\arcsin(b/n)\), with \(|b/n|<1/2\), bounds the imaginary part explicitly. The upper branch and the ordinary principal branch on the target disk give the other cases.

On the fixed space \(\mathscr H_N=\bigoplus_{|j|\le N}L^2([0,1],dx)\), take

\[
e=bx^2,\quad f_0(bx^2)=xF_0(x),\qquad
e_j(x;b)=|j|\cosh(xL_{|j|}(b)),\quad
f_j(e_j(x;b))=F_j(x)\quad(j\ne0).
\tag{R225}
\]

For real \(b>N\), the scalar measure becomes \(2dx/x\), and the other measures become \(L_{|j|}dx\). The fixed-space operator is \(\mathscr P_N=I+\mathscr K_N\), with ordinary \(dy\)-kernels

\[
\begin{aligned}
\mathscr K_{00}(x,y;b)
&=\frac{2Q_{00}(bx^2,by^2)}x+24by,\\
\mathscr K_{0J}(x,y;b)
&=\frac{L_{|J|}(b)Q_{0J}(bx^2,e_J(y;b))}x
&& (J\ne0),\\
\mathscr K_{j0}(x,y;b)
&=2Q_{j0}(e_j(x;b),by^2)
&& (j\ne0),\\
\mathscr K_{jJ}(x,y;b)
&=L_{|J|}(b)Q_{jJ}(e_j(x;b),e_J(y;b))
&& (jJ\ne0).
\end{aligned}
\tag{R226}
\]

The exact scalar identities \(Q_{0J}(0,E)=Q_{j0}(e,0)=0\) hold at complex energies as well. The divided scalar-output kernels are therefore entire in \(x\). The rank term is exactly \(24by\): the original \(12\sqrt{eE}\), scalar input factor two and scalar output division by \(x\) give this value. No conjugation of \(b\) occurs in these formulas.

Define the column \(G\) and row \(\mathscr A_N\) by

\[
G_0=1,\quad G_j=0\ (j\ne0),\qquad
\mathscr A_N(b)F=-2\int_0^1F_0(x)dx
+2\sum_{0<|j|\le N}d(|j|)L_{|j|}(b)\int_0^1F_j(x)dx.
\tag{R227}
\]

Here \(\|G\|=1\), \(\mathscr A_N\) is holomorphic, and \(\|\mathscr A_N\|\le CB\log(2+B)\), using \(d(n)\le2\sqrt n\) and (R224). On the physical side, \(G\) represents \(g_b/\sqrt b\), and \(\mathscr A_N\) is precisely the ordinary threshold functional under (R225).

**Complex kernel and trace-class growth.** The complete kernel is

\[
\begin{split}
Q_{jJ}(e,E)
={}&2\mathbf1_{jJ\ne0}Z_{j,J}(1/2)\\
&+2\sum_{s\ge1}\frac{S(j,J;s)}s
\left[
\cos\!\left(\frac{2\pi\sqrt{(e+j)(E+J)}}s\right)
\cos\!\left(\frac{2\pi\sqrt{(e-j)(E-J)}}s\right)-1
\right].
\end{split}
\tag{R228}
\]

Each cosine means its even entire power series, so there is no square-root branch in (R228). The continued zeroth term is real and energy independent, vanishes on either scalar axis, and obeys \(|Z_{j,J}(1/2)|\le C|jJ|\), as used in (R165). The elementary bounds \(|S(j,J;s)|/s\le1\) and

\[
|\cos u\cos v-1|
\le C(|u|^2+|v|^2)e^{|u|+|v|}
\tag{R229}
\]

control the full infinite sum, without a denominator truncation.

Set \(\rho_N=1+1/\log(100B)\). For \(b\in\Omega_N\), real \(y\in[0,1]\) and complex \(|x|\le\rho_N\), (R224) gives

\[
\begin{aligned}
|e_J(y;b)|&\le |J|e^{|\Re L_{|J|}|}\le CB,\\
|e_j(x;b)|&\le |j|e^{\rho_N|L_{|j|}|}
\le C|j|(22B/|j|)^{\rho_N}\le CB.
\end{aligned}
\tag{R230}
\]

The final inequality uses \((22B/|j|)^{1/\log(100B)}\le e\); the bounded imaginary part of \(L\) contributes only an absolute constant. Scalar energies satisfy the same bound. The squared cosine arguments in (R228) are consequently at most \(CB^2/s^2\) in modulus. Equation (R229) sums them absolutely to at most \(CB^2e^{CB}\). This proves locally normal convergence jointly in \(b\) and complex output coordinate, uniformly in real input coordinate. The scalar quotient is bounded on its output circle by division by \(\rho_N>1\), and inside by the maximum principle. Including the input lengths, the rank term and harmless polynomial factors yields

\[
\max_{j,J}\sup_{b\in\Omega_N,\ |x|\le\rho_N,\ 0\le y\le1}
|\mathscr K_{jJ}(x,y;b)|\le e^{CB}.
\tag{R231}
\]

Expand the output variable as \(\mathscr K_{jJ}(x,y;b)=\sum_{m\ge0}x^ma_{jJ,m}(y;b)\). Cauchy's estimate gives \(|a_{jJ,m}|\le e^{CB}\rho_N^{-m}\). For each fixed \(j,m\), this coefficient row is a linear functional on \(\mathscr H_N\) of norm at most \(\sqrt q e^{CB}\rho_N^{-m}\). Its output vector, \(x^m\) in channel \(j\), has norm at most one. The resulting rank-one series converges locally normally in trace norm. Its terms are holomorphic in \(b\), so \(\mathscr K_N\) is a holomorphic trace-class family, including every scalar corner.

Let \(\mathscr K_N^{[m]}\) retain degrees zero through \(m\). Then

\[
\begin{aligned}
\operatorname{rank}\mathscr K_N^{[m]}&\le q(m+1),\\
\|\mathscr K_N-\mathscr K_N^{[m]}\|
&\le\frac{q e^{CB}}{\rho_N-1}\rho_N^{-m}
\le e^{C'B}\rho_N^{-m},\\
s_{q(m+1)+1}(\mathscr K_N)&\le e^{C'B}\rho_N^{-m},
\qquad \|\mathscr K_N\|\le e^{C'B}.
\end{aligned}
\tag{R232}
\]

The singular-value inequality follows by approximation with that finite-rank operator. Writing \(A=e^{C'B}\) and \(\tau=\log\rho_N\ge c/\log(100B)\), grouping singular values into blocks of length \(q\) gives

\[
\begin{split}
\sum_{k\ge1}\log(1+s_k(\mathscr K_N))
&\le Cq\sum_{m\ge0}\log(1+Ae^{-m\tau})\\
&\le Cq\frac{(1+\log(1+A))^2}{\tau}
\le CB^3\log(2+B).
\end{split}
\tag{R233}
\]

To justify the middle inequality, split the sum at \(m=\lceil\log(1+A)/\tau\rceil\). Each earlier term is at most \(\log(1+A)\); the later terms are bounded by the geometric series using \(\log(1+t)\le t\) and \(1-e^{-\tau}\ge c\tau\). The first singular-value block changes only the absolute constant. Thus the estimate remains uniform as the output circle shrinks towards the unit circle with \(N\).

**The bordered determinant.** Define

\[
\Delta_N(b)=\det_{\mathscr H_N}\mathscr P_N(b),\qquad
\mathcal F_N(b)=
\det_{\mathbb C\oplus\mathscr H_N}
\begin{pmatrix}
0&-\mathscr A_N(b)\\
G&\mathscr P_N(b)
\end{pmatrix}.
\tag{R234}
\]

The second matrix differs from identity by the trace-class matrix \(\left(\begin{smallmatrix}-1&-\mathscr A_N\\G&\mathscr K_N\end{smallmatrix}\right)\). Replacing \(\mathscr K_N\) by \(\mathscr K_N^{[m]}\) gives rank at most \(q(m+1)+2\le(q+2)(m+1)\), the same tail error and an operator-norm bound \(e^{CB}\). Thus (R233) holds for this border as well. For a trace-class operator \(T\), the exterior-power determinant expansion gives

\[
|\det(I+T)|\le\prod_{k\ge1}(1+s_k(T)).
\tag{R235}
\]

Indeed \(|\operatorname{tr}(\bigwedge^mT)|\le\|\bigwedge^mT\|_1\), the latter is the elementary symmetric sum of the singular values, and summing over \(m\) yields (R235). The same expansion converges locally normally for a trace-norm-holomorphic family, proving holomorphy of both determinants. We have therefore shown

\[
\sup_{b\in\Omega_N}\max\{\,|\Delta_N(b)|,|\mathcal F_N(b)|\,\}
\le\exp\!\left[CB^3\log(2+B)\right].
\tag{R236}
\]

The ordinary determinant facts used here are recorded in Folkmar Bornemann, [*On the Numerical Evaluation of Fredholm Determinants*](https://arxiv.org/pdf/0804.2543v2), Section 3, printed page 10: the product (3.1), trace-norm finite-rank limit (3.2), exterior-power expansion (3.4), multiplication formula (3.5) and following invertibility characterization. The inspected PDF displays both the v2 stamp of 24 June 2008 and a manuscript date of 26 November 2024; it was checked on 13 September 2026. The argument uses these Section 3 facts, with its singular-value and holomorphic bounds proved above.

**Initial value and physical identification.** At \(b=0\), the scalar and mixed scalar blocks in (R226) vanish. The nonzero-spin part is \(iT_N\), where

\[
(T_N)_{jJ}(x,y)=\frac\pi2
Q_{jJ}\bigl(|j|\cos(\pi x/2),|J|\cos(\pi y/2)\bigr),\qquad
\mathscr P_N(0)=I\oplus(I+iT_N).
\tag{R237}
\]

The real coefficients and reciprocity make \(T_N\) self-adjoint, and the preceding argument makes it trace class. Hence \(|\Delta_N(0)|=\prod_\ell\sqrt{1+\theta_\ell(T_N)^2}\ge1\). Also \(\mathscr P_N(0)^{-1}G=G\) and \(\mathscr A_N(0)G=-2\). Whenever \(\mathscr P_N\) is invertible, the Schur identity gives

\[
\mathcal F_N
=\Delta_N\mathscr A_N\mathscr P_N^{-1}G,\qquad
\mathcal F_N(0)=-2\Delta_N(0),\qquad
|\mathcal F_N(0)|\ge2.
\tag{R238}
\]

For the sign and the infinite-dimensional domain, multiply the border in (R234) on the left by \(\left(\begin{smallmatrix}1&\mathscr A_N\mathscr P_N^{-1}\\0&I\end{smallmatrix}\right)\). Its finite-rank addition to identity has square zero and determinant one. The product is triangular, with diagonal blocks \(\mathscr A_N\mathscr P_N^{-1}G\) and \(\mathscr P_N\). Ordinary Fredholm multiplicativity proves (R238), without an infinite-dimensional adjugate.

The following physical identities are restricted to real \(b\in\Omega_N\) with \(b>N\), which includes the entire target interval \([N+3/8,N+5/8]\). Equation (R225) is then a continuous injection into the physical Hilbert principal compression on spins \(|j|\le N\). The scalar squared norm is \(2\int_0^1x|F_0(x)|^2dx\le2\|F_0\|_2^2\); the other squared norms are \(L_{|j|}(b)\|F_j\|_2^2\). A null vector of \(\mathscr P_N\) therefore maps to a null vector of a strictly positive physical compression and must be zero. Since \(I+\mathscr K_N\) has Fredholm index zero, it is invertible. Its solution to \(G\) is continuous by the smoothing equation; its scalar physical coordinate is \(x\) times a continuous function and has finite ordinary mass. The equation and threshold functional thus agree with their original physical definitions. In particular,

\[
\frac{\mathcal F_N(b)}{\Delta_N(b)}
=\frac{d_b^{(N)}}{\sqrt b}\quad(b>N),\qquad
H_b=\sqrt b\frac{\mathcal F_N(b)}{\Delta_N(b)}
\quad(N<b<N+1).
\tag{R239}
\]

Here \(d_b^{(N)}\) is the principal-compression denominator of Theorem 3. On the last interval its spin set is the entire physical spin set. Only injection, smoothing and Fredholm invertibility were needed; no bounded inverse of the coordinate embedding onto the larger physical space is assumed.

**Quantitative propagation.** The required complex-analysis estimate is elementary. If \(F\) is holomorphic on \(\{\Im z>0,|z|<10B\}\cup D(0,1/4)\cup D(N+1/2,1/4)\), has \(|F|\le M\) there with \(M\ge2\), and \(|F(0)|\ge1\), then

\[
\max_{x\in I_N}|F(x)|\ge M^{-768\pi B^2},
\qquad I_N=[N+3/8,N+5/8].
\tag{R240}
\]

To prove this, take

\[
a_0=i/32,\qquad r_0=1/128,\qquad r_1=1/16,
\qquad r_2=1/8,
\qquad m(r)=\max_{|z-a_0|\le r}|F(z)|.
\tag{R241}
\]

The largest closed disk lies strictly inside \(D(0,1/4)\), and the disk of radius \(r_1\) contains zero. The annular maximum principle for \(\log|F|\) gives

\[
\log m(r_1)\le\tfrac14\log m(r_0)+\tfrac34\log m(r_2).
\tag{R242}
\]

The coefficients are \(\log(r_2/r_1)/\log(r_2/r_0)=1/4\) and its complement. One obtains the inequality by subtracting the harmonic affine function of \(\log|z-a_0|\) with the two boundary maximum values and applying the subharmonic maximum principle. The case \(m(r_0)=0\) would force \(F\equiv0\). Since \(m(r_1)\ge1\) and \(m(r_2)\le M\), there is a point \(z_0=x_0+iy_0\) with

\[
|F(z_0)|\ge M^{-3},\qquad
y_0\ge3/128,\qquad |z_0|\le5/128.
\tag{R243}
\]

In the upper halfdisk \(U=\{\Im z>0,|z|<4B\}\), let \(\ell=1/4\), \(t_+=N+5/8\), and define

\[
u(z)=\frac1\pi\int_{I_N}\frac{\Im z}{|z-t|^2}\,dt,
\qquad
w(z)=u(z)-\frac{\ell\Im z}{\pi(4B-t_+)^2}.
\tag{R244}
\]

Both functions are harmonic. The Poisson integral \(u\) lies between zero and one, tends to one on the interior of \(I_N\), and tends to zero on the rest of the real boundary outside its two endpoints. At those endpoints its upper limit is at most one. On the semicircle, \(|z-t|\ge4B-t_+\), so \(w\le0\).

Put \(\epsilon=\max_{I_N}|F|>0\) and \(L=\log(M/\epsilon)\ge0\). The bounded-above subharmonic function \(\log(|F|/M)+Lw\) has nonpositive boundary upper limits on \(U\). On \(I_N\) this follows from holomorphic continuation through that interval and the bound \(\epsilon\), including its endpoints. Elsewhere on the real diameter it uses only \(|F|\le M\) inside the domain and \(w\to0\). On the semicircle it uses \(w\le0\). Thus even omitted real-axis branch points require no continuation across the diameter. The maximum principle gives

\[
\log|F(z)|\le\log M-w(z)\log(M/\epsilon)
\quad(z\in U).
\tag{R245}
\]

For the point (R243), every \(t\in I_N\) obeys \(|z_0-t|\le N+85/128\le B\), while \(4B-t_+\ge3B\). Consequently

\[
w(z_0)\ge\frac{\ell y_0}\pi
\left(\frac1{B^2}-\frac1{9B^2}\right)
=\frac{2y_0}{9\pi B^2}
\ge\frac1{192\pi B^2}.
\tag{R246}
\]

Equations (R243) and (R245) imply \(w(z_0)L\le4\log M\). Hence

\[
L\le768\pi B^2\log M,\qquad
\log\epsilon\ge(1-768\pi B^2)\log M
\ge-768\pi B^2\log M,
\tag{R247}
\]

which proves (R240). The proof used a single bounded holomorphic function on the connected stated domain, rather than unrelated analytic germs or a meromorphic quotient.

Apply (R240) to \(\mathcal F_N\), using (R236), (R238), and the smaller disks contained in (R223). Compactness of \(I_N\) supplies a point \(b_N\) where its maximum is attained. There

\[
|\mathcal F_N(b_N)|\ge
\exp[-CB^5\log(2+B)],\qquad
|H_{b_N}|=
\sqrt{b_N}\frac{|\mathcal F_N(b_N)|}{|\Delta_N(b_N)|}
\ge\exp[-C'B^5\log(2+B)].
\tag{R248}
\]

The physical denominator \(\Delta_N(b_N)\) is nonzero by (R239), and its upper bound is enough for this inequality. This proves (R222) with \(2+B=N+3\). No lower bound on the complex determinant away from the physical interval, and no zero-free complex quotient, entered the proof.

**Actual-source coefficient.** For every sufficiently large allowed charge parameter \(a\), choose

\[
N_a=\left\lfloor\frac{3a}{800}\right\rfloor,
\qquad b_a=b_{N_a},\qquad
\left|b_a-\frac{3a}{800}\right|\le\frac58,
\qquad \frac{b_a}{a}\longrightarrow\frac3{800}.
\tag{R249}
\]

Then \(b_a\in[a/400,a/200]\) for all sufficiently large \(a\), and it stays strictly between adjacent spin openings. Use the prescribed preprocessing at this selected cutoff, with the same retained ordinary low-atom convention as in (R197)–(R199). Those estimates hold uniformly throughout the entire cutoff interval and keep both the actual source and its scalar threshold datum. Equations (R199), (R200) and (R222) therefore give

\[
\boxed{
H_{b_a}\ne0,\qquad
|\lambda_{b_a}|
=\left|
\frac{\mathfrak a_{b_a}(P_{b_a}^{-1}r_{b_a})-D_{b_a}}
{H_{b_a}}
\right|
\le\exp\!\left[Ca^5\log(2+a)\right].}
\tag{R250}
\]

Here \(r_{b_a}\) is the actual preprocessed source, including the original vacuum, spinning pair and prescribed theta contribution. No independent reserve is introduced. The selection is available for every sufficiently large allowed charge, rather than only a subsequence of such charges, but its cutoff need not be a fixed exact multiple of \(a\). The theorem does not control \(\lambda_b\) at every proportional cutoff, and the stronger bound \(e^{Ca}\) remains open. Denominator separation is a sufficient mechanism for (R250); possible cancellation in the actual numerator could still give a stronger result. Combining the selected coefficient with an independently proved exterior estimate is legitimate, but neither complex continuation nor positive compression gives the sign of the remaining finite continuum interval. The full torus-class discreteness and integrality requirements remain separate.


## Scope and verification

The subsequent [cutoff-response note](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md) derives exact finite transfer and boundary evolution for the actual threshold-compatible source, including integer-spin openings and low-atom jumps. Its generally nonsymmetric kernel has mixed signs. Fixed-source Gram energy controls a sum of squared responses and does not supply a positive continuum flow.

The operator results isolate the remaining issue for a proportional positive gap. The rank-one formula (3) isolates the indefinite part of \(A_b\), and no large cutoff is exceptional. Theorem 3 permits choosing a proportional cutoff with nonzero constant-response denominator. Equations (R222)–(R248) strengthen that existence result to a quantitative lower bound at a selected cutoff in each integer interval, without a denominator sign. The fixed-window estimate (N24) gives lower logarithmic growth rate at least \(4\pi\) for both \(\|P_b^{-1}\|\) and \(\|A_b^{-1}\|\), excluding every subexponential upper bound for either full Hilbert inverse. For the actual vacuum and spinning-pair source, (R48) now proves \(J_b(\rho_L)=\|\rho_L\|^2+J_b((P_b-I)\rho_L)+o(\|\rho_L\|^2)\). The thermal null tests now show that both inverse energies divided by \(\|\rho_L\|^2\) diverge, excluding an approximation of the inverse by the identity at this scale. Equation (R68) further shows that subtraction of any scalar multiple of \(g_b\) from the actual inverse source preserves divergence relative to the original \(\|\rho_L\|^2\). This includes the exact threshold-compatible coefficient wherever its denominator is nonzero. Equation (R134) strengthens the earlier Laguerre bound (R109) to a positive lower logarithmic rate at least \(2\varepsilon\beta_*\) in \(a\), including arbitrary complex scalar subtraction from either the inverse source or the defect itself, uniformly in the prescribed cutoff ratio. Equation (R157) gives the same lower rate for the ordinary squared norms of their positive-Gram inverse vectors, using the proved polynomial upper bound for \(P_b\). Every subexponential upper bound for these ratios to the original source squared norm is therefore excluded. Equations (R158) and (R177) now bound both full Hilbert inverses by \(e^{Cb}\). Equation (R178) gives exponential upper bounds for arbitrary inputs normalized by their own norms; combined with (R134) and (R157), it fixes exponential growth order for the unshifted actual source and defect on the original-source scale, and for the corresponding scalar-subtraction infima. The finite-measure transfer (R201)–(R215) also establishes exponential growth order for both full inverses in ordinary and divisor-weighted total variation. Its inverse formula preserves the entire singular part of each positive-energy input, while its lower bound uses a regular Hilbert eigenvector; no positivity of atomic Gram forms or of the inverse is inferred. The projected response inequality (R217) supplies a separate actual-source transfer. Equations (R219)–(R221) give exponential growth order for the unshifted source and defect inverse vectors and their scalar-subtraction infima in squared half-energy variation and squared total variation, normalized by the original source squared Hilbert norm. These lower bounds apply to the compatible source and to the actual measure with its removed atoms restored; the upper bound on that original-source scale is only for unshifted responses and infima, and an upper for a specified compatible response still retains its scalar coefficient. The mixed Hilbert and absolute-mass estimate (R186)–(R192) now transfers the inverse bound to the complete actual compatibility numerator. Equation (R199) bounds that numerator uniformly by \(e^{Ca}\), with the original positive-energy theta preprocessing and threshold datum retained, even when \(H_b=0\). Equations (R249)–(R250) now select \(b_a/a\to3/800\) and bound the actual coefficient by \(\exp[Ca^5\log(2+a)]\), with the full prescribed preprocessing retained, for every sufficiently large allowed charge. The [actual exterior theorem](../../../modular-bootstrap-conjecture-d-lean-2/input/source/common/cutoff-response.md#actual-large-output-response) then gives all-spin positivity for \(e\ge Ca^9\log^2(2+a)\). This controls a remote tail, leaving the continuum between the chosen gap and that threshold unresolved. The stronger coefficient bound \(e^{Ca}\), a bound at every proportional cutoff, and possible actual numerator cancellation remain open; a direct sign argument on the intervening interval remains a separate route. Quadratic positivity supplies no pointwise sign for that solution or for the exterior continuum. The full torus-class discreteness and integrality requirements remain separate as well.

The full-spin constant-response proof was independently reconstructed and reviewed, including its regular Banach domain, real reciprocal kernel on reversed energy intervals, common imaginary integration weight, nonzero continued germ and triangular operator at each integer opening. The lead independently accepted the complete derivation, and a separate review accepted its full integration into this note. The exact parameterized point-pair identity, scalar endpoint continuation, spectral test domain, constant residue and strict-compression argument were independently reconstructed and accepted. The scalar cutoff bracket was independently checked from its cosine inequalities. The explicit Mellin null seed and its lift by ordinary incomplete Eisenstein summation were separately derived and reviewed in full, including the all-spin residual bound. The author read and checked both complete derivations before combining them. A final independent review accepted the complete combined file, including every-spin conditioning and all domain qualifications; it corrected the large-order Bessel estimate to state an additive error relative to its amplitude, without asserting relative control at cosine zeros. The lead independently read and accepted the complete note. After the constant-response addition, the scoped artifact check verified 11 input hashes, one Markdown file, eight relative links, seven Python syntax parses and 13 JSON parses. A separate check verified all seven heading anchors and found no trailing whitespace. No numerical spectral or positivity truncation is used.

The actual-source Riesz argument and full formal feature calculation were independently reconstructed and accepted before integration. The lead and a separate reviewer accepted the complete retained (R1)–(R22), including the self-contained Hecke proof, branch choice, frozen-preprocessing limit, entire input continuation, separate scalar threshold and defect-energy identity. The reviewer also checked the scalar first-action proof supplying (R22). A final scope correction confines the global obstruction to the actual-source factor; the exterior-column factor requires its own estimate. The scoped check passed 11 input hashes, one Markdown file, 15 relative links, eight Python syntax parses and fourteen JSON parses. Both added heading links, all 67 unique equation tags, display spacing and whitespace passed. No new numerical experiment or operator-norm estimate is used.

The complementary-tail Gram identity and actual-source overlap (N18)–(N23) were independently rederived in full. Review corrected the tail-vector domain and the asymptotic equality symbol in the source coefficient. Within (N18)–(N23), the improved scalar-null conditioning result applies to the positive compression; that one source test provides only a lower bound below the ordinary squared source-norm scale, with no upper bound on amplification or the dual defect.

The microscopic actual-source proof and scalar norm corollary were independently reconstructed and accepted before integration. The lead accepted the complete temporary argument, and a separate reviewer accepted the retained (R23)–(R35), including residue-class normalization, the full denominator tail, the actual-source replacement, both scalar endpoint bounds, fixed-window limit order and the distinction between scalar and full-source norms. The scoped check passed 11 input hashes, one Markdown file, 18 relative links, eight Python syntax parses and fourteen JSON parses. All 86 equation tags are unique; display spacing and whitespace passed. No new numerical experiment or inverse-energy upper bound is claimed.

The full-source Gram Rayleigh proof was independently reconstructed before integration. The lead and a separate reviewer accepted the complete retained (R36)–(R49), including the two-measure weighted variation error, both energy collapses, full-spin phase reduction, global reciprocal-sum dependence, original and grouped absolute convergence, exact integer resonance and separate scalar row. The review also checked the retained central arithmetic estimate and corrected the defect handoff to stay inside the low band. The scoped check passed 11 input hashes, one Markdown file, 22 relative links, eight Python syntax parses and fourteen JSON parses. All four added heading links and all 100 unique equation tags passed, as did display spacing, heading nesting and whitespace. The inverse conclusion is the actual-source criterion (R48) and lower bound (R49); no upper bound for its dual defect energy or continuum sign is claimed.

The thermal null proof received independent reconstructions of its scalar-axis cancellation, full-spin modular identity and complementary-tail Gram equality. The lead and separate reviewers checked the actual overlap using the exponentially accurate packet replacement and the pointwise Gaussian error with its thermal weight. The tail and mixed estimates were independently derived with the stricter spin cutoff before energy collapse and the complete logarithm-cubed higher sum. Full integration review by the lead and two reviewers accepted (R50)–(R67), including the fixed finite-span quantifier, uniform cutoff-ratio limit, Cauchy determinant certificate and updated scope handoffs. Final wording consistently compares inverse energies with the source's squared norm. The scoped check passed 11 input hashes, one Markdown file, 22 relative links, eight Python syntax parses and fourteen JSON parses. All 118 equation tags are unique; equation references, display spacing, heading nesting and whitespace passed. Equations (R50)–(R67) establish divergent actual-source amplification without a rate or exterior-continuum sign; the scalar-subtraction extension uses additional exact orthogonality.

The scalar-subtraction proof and its constrained Cauchy certificate were independently reconstructed and accepted in full before integration. Review checked the exact scalar tail moment, finite-cutoff annihilation, bounded perturbation within a fixed thermal basis, the algebraic mass constraint, both real and complex subtraction coefficients and uniformity over the cutoff-ratio interval. The retained (R68)–(R87) explicitly distinguish subtraction from the defect itself from the defect of a shifted source. A separate reviewer accepted the complete retained proof, its opening and scope handoffs, and the uniform fixed-basis argument. Review corrected the dependency range in (R73) to include the mixed estimate (R57). The scoped check passed 11 input hashes, one Markdown file, 23 relative links, eight Python syntax parses and fourteen JSON parses. Both added heading links, all 138 unique equation tags, equation references, display spacing, heading nesting and whitespace passed. The result preserves divergence after arbitrary scalar subtraction, relative to the original actual source squared norm, without a charge-dependent rate or exterior-continuum sign.

The fixed angular-window proof was independently reconstructed and accepted before integration. The lead and a separate reviewer accepted the complete retained (N24)–(N35) and all changed scope statements, including the full thermal crossing formula, exact scalar threshold cancellation, ordinary moment domain, uniform integer-opening estimates, complementary-tail identity and two-dimensional min–max argument for the indefinite inverse. The fixed-height limit is taken before the supremum over heights; no uniform endpoint prefactor is claimed. The scoped check passed 11 input hashes, one Markdown file, 23 relative links, eight Python syntax parses and fourteen JSON parses. All 150 equation tags are unique; equation references, the new heading anchor, display spacing, heading nesting and whitespace passed. Both full Hilbert inverse norms have lower logarithmic growth rate at least \(4\pi\), without a source-specific growth rate, total-variation norm bound or exterior-continuum sign conclusion.

The quantitative source proof was independently reconstructed before integration. The lead and a separate reviewer accepted the complete retained (R88)–(R108) and all changed opening, handoff and scope statements. Review checked the entrywise Cauchy inverse bound, the constrained coefficient sum, the uniform thermal and physical-edge estimates, the exact scalar correction, and the nonasymptotic errors before choosing the growing number of rates. The actual-to-packet replacement and explicit vacuum-null endpoint inequality received independent checks. The document check passed all 171 unique equation tags and their internal references, 26 relative links, 19 relative heading links, display spacing, heading nesting and whitespace. No temporary dependency remains in the proof, and no code or numerical artifact was added. The result is the uniform power lower bound (R88), including arbitrary real or complex scalar subtraction from the source or defect itself; it gives neither an inverse-energy upper bound nor a solved-continuum sign.

The Laguerre thermal proof and its complex-height domain estimate were independently reconstructed and accepted before integration. The lead and two separate reviewers accepted the complete retained (R109)–(R132) and all changed opening, handoff and scope statements. The proof includes the scaled absolute moments, complex angular factor at every physical spin edge, ordinary scalar-origin domain, full differentiated balancing coefficient, complete collapsed-kernel mass cancellation and coarse fixed-height correction. Review clarified the ordinary squared norm and the signed scalar moment used for exact cancellation. The scoped check passed 11 input hashes, one Markdown file, 23 relative links, eight Python syntax parses and fourteen JSON parses. Both added heading links, all 195 unique equation tags and their internal references, all 342 display pairs, heading nesting and whitespace passed. No temporary dependency, code or numerical artifact was added. The degree is chosen only after the uniform estimates, and its final Gram denominator uses a positive upper bound. Equation (R109) excludes every polynomial upper bound for the normalized actual-source inverse energies after arbitrary complex scalar subtraction, without a sharp growth order, inverse-energy upper bound or exterior-continuum sign.

The linear-degree Laguerre proof and its complete high-tail domain lemma were independently reconstructed and accepted before integration, including the ordinary inverse-vector corollary. The lead and a separate reviewer accepted the complete retained (R133)–(R157), its source dependencies, and all changed opening, handoff and scope statements. Review checked the fixed linear-degree margins, every physical spin edge, the positive exact scalar packet before signed replacement, its truncated tilted integral, the coarse signed scalar correction and the full mixed defect pairing. The ordinary inverse-vector conclusion separately uses Hilbert comparison vectors at the scalar origin and integer cutoffs to bound \(P_b\). The scoped check passed 11 input hashes, one Markdown file, 23 relative links, eight Python syntax parses and fourteen JSON parses. Both added heading links, all 220 unique equation tags and their internal references, all 381 display pairs, heading nesting and whitespace passed. No temporary dependency, code or numerical artifact was added. The result is a positive lower logarithmic rate for both actual-source inverse energies and ordinary squared inverse-vector norms, uniformly in the cutoff ratio and after arbitrary complex scalar subtraction, normalized by the original source squared norm. No upper growth rate, sharpness or exterior-continuum sign is claimed.

The quantitative compression upper bound and its full polynomial propagation lemma were independently reconstructed and accepted by the lead before integration. A separate reviewer accepted the complete retained (R158)–(R178) and all changed opening, handoff and scope statements. The proof includes the Rodrigues normalization, fixed-disk Taylor propagation, scalar input energy factor, analytic square-root-energy quotient, larger-band positive observation and every low-band endpoint weight. Review separately checked the indefinite codimension-one argument and the distinction between upper bounds normalized by a shifted input's own norm and bounds on the original-source scale after taking an infimum. The scoped check passed 11 input hashes, one Markdown file, 23 relative links, eight Python syntax parses and fourteen JSON parses. All three added heading links, all 241 unique equation tags and their internal references, all 407 display pairs, heading nesting and whitespace passed. No temporary dependency, external observability theorem, code or numerical artifact was added. The full Hilbert inverse norms, the actual unshifted source and defect quantities, and their scalar-subtraction infima now have exponential growth order. The constants are not sharp. This inverse theorem alone does not control the actual scalar compatibility coefficient or exterior-continuum sign; the later denominator-selection theorem supplies a selected-cutoff coefficient bound.

The quantitative threshold-mass proof was independently reconstructed and accepted before integration. The lead accepted the complete source derivation, and a separate reviewer accepted the complete retained (R179)–(R200) and all changed opening and scope statements. Review checked the absolute divisor-weighted output norm, exact scalar rank row, ordinary scalar and spin-edge domain, complex pairing convention, mixed-norm inverse bound, full signed source moments and prescribed theta preprocessing. The scoped check passed 11 input hashes, one Markdown file, 25 relative links, eight Python syntax parses and fourteen JSON parses. All six added heading links, all 263 unique equation tags and their internal references, all 431 display pairs, heading nesting and whitespace passed. No temporary dependency, numerical artifact or new external theorem was added. The result bounds the actual numerator at every cutoff in the prescribed interval, including denominator zeros. A denominator lower bound is sufficient for an actual coefficient upper, while possible actual numerator cancellation remains separate; neither that bound nor a continuum sign is asserted.

The finite-measure inverse transfer was independently reconstructed and accepted before integration. The lead and separate reviewers checked both operators, both measure norms, ordinary and closed upper-endpoint conventions, scalar-zero exclusion, arbitrary singular components and the discrete-eigenvector lower bound. A separate reviewer accepted the complete retained (R201)–(R215) and all changed opening and scope statements. Review verified the measure-to-Hilbert map, response mass domain, two-sided inverse, singular-part preservation and exact eigenvalue quotient in each Banach norm. No actual compatibility-coefficient upper or actual-source total-variation lower is inferred from the full-operator norm theorem by itself; the following projected response proof supplies the latter additional inference.

The projected actual-source mass proof was independently reconstructed and accepted before integration, including exact removal of arbitrary complex scalar forcing, both source and defect domains, the original-source squared Hilbert normalization, upper bounds obtained at zero scalar subtraction and restored-atom variation. A separate reviewer accepted the complete retained (R216)–(R221) and gave final combined acceptance of (R179)–(R221) and every changed opening, handoff and scope statement. The scoped check passed 11 input hashes, one Markdown file, 25 relative links, eight Python syntax parses and fourteen JSON parses. All eleven added heading links, all 284 unique equation tags and their internal references, all 453 display pairs, heading nesting and whitespace passed. No temporary dependency, numerical artifact or new external theorem was added. The theorem gives actual absolute-moment amplification without a signed arithmetic coefficient, pointwise continuum sign or denominator bound; upper bounds on the original-source scale concern unshifted quantities and scalar-subtraction infima.

The quantitative denominator-selection proof was independently reconstructed and accepted before integration, including the fixed-spin branches, scalar coordinate, full complex kernel, trace-class Taylor series, bordered determinant, nonzero initial value and explicit upper-halfdisk barrier. The lead and a separate reviewer accepted the complete retained (R222)–(R250) and every changed opening, handoff and scope statement, including the ordinary physical identification, prescribed preprocessing, varying cutoff ratio and actual coefficient bound. The determinant source was directly inspected at the cited Section 3 equations, with both displayed version dates recorded. The scoped check passed 11 input hashes, one Markdown file, 27 relative links, eight Python syntax parses and fourteen JSON parses. All fourteen added heading links, all 313 unique equation tags and their internal references, all 482 display pairs, heading nesting and whitespace passed. No temporary dependency, numerical truncation or numerical artifact was added. The result selects one quantitatively nonzero denominator in each stated integer interval and bounds the actual quotient for every sufficiently large allowed charge along the specified selection. It supplies neither a denominator sign nor a coefficient bound at every proportional cutoff; the stronger exponential coefficient bound, intervening continuum positivity and full discrete integer objective remain open.
