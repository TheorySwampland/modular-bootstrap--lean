# The cutoff response

Date: 13 September 2026. Scope: the [low-band kernel](low-band-kernel.md) and the threshold-compatible limiting source of the continuous reference construction. This note derives exact finite-cutoff and differential identities for the remaining exterior continuum, uniform first-action estimates through the Gaussian output-spin range \(|j|\le L\sqrt a\), and a quantitative all-spin positive tail for the actual proportional-cutoff repair. At selected proportional cutoffs, its sufficient onset is \(Ca^9\log^2(2+a)\). Scalar threshold atoms remain separate throughout.

The positive Gram energy has a boundary derivative equal to a sum of squares. The actual threshold-compatible response instead evolves through a generally nonsymmetric kernel. Its scalar and nonzero-spin couplings have opposite signs already near a zero cutoff. A separate fixed-source corollary proves negative scalar continuum when the anchor is taken sufficiently remote and the cutoff is then sufficiently small. At proportional cutoff, an exponentially accurate exact vacuum packet reduces the first kernel action to a continued denominator and spin sum. The full scalar-output action is strictly negative on fixed macroscopic positive scalar intervals, with an explicit leading term, which cancels in the rank-one-corrected Gram kernel. On fixed macroscopic energy intervals, the complete rank-one-corrected first action is smaller than the packet scale by \(O_L(a^{-1/4}\log a)\), uniformly for every integer output spin \(|j|\le L\sqrt a\). The ratio \(P_b\rho_L/\rho_L\) approaches one uniformly on each fixed boundary strip in that spin range. The sign in the proportional boundary region remains unresolved. The [large-output estimate](#actual-large-output-response) below gives a positive tail for the actual repair, with its threshold coefficient explicit; no resolution of Conjecture C follows.

The subsequent [full-spin thermal null test](low-band-kernel.md#thermal-null-test-and-actual-source-amplification) proves that the actual source's inverse energy and its dual defect energy both diverge relative to its ordinary squared norm at proportional cutoff. The [linear-degree thermal theorem](low-band-kernel.md#exponential-actual-source-amplification) proves positive exponential lower rates for the inverse-energy ratio and ordinary inverse-vector squared-norm ratio, even after arbitrary scalar threshold subtraction. The [quantitative compression theorem](low-band-kernel.md#exponential-inverse-upper-bound) now bounds both full inverse norms by \(e^{Cb}\). This establishes exponential growth order for the unshifted actual source and defect, and for the scalar-subtraction infima. The arbitrary-input upper bound uses the shifted input's own norm. The [quantitative positive tail](#quantitative-positive-tail) has a sufficient onset \(C_3a+C_4a^{-1}\log^2(2+|H_b|^{-1})\) at every admitted cutoff, using the actual compatibility-numerator bound. The [selected-cutoff corollary](#selected-cutoff-positive-tail) supplies \(|H_b|\ge\exp[-Ca^5\log(2+a)]\) at one prescribed selection for each sufficiently large allowed charge, giving the polynomial onset above. An unconditional \(O(a)\) onset and the continuum sign between the cutoff and the proved tail remain unresolved; numerator cancellation may make the coefficient-dependent onset smaller.

The later [linear-window theorem](#a-linear-window-for-actual-positivity) proves that global nonnegativity of this actual continuum is equivalent to checking every spin only on \(b<e\le C_0a\), at every admitted proportional cutoff. A quantitative mixed-sign theorem for the universal scalar forcing direction makes positivity on a fixed multiple of the band force \(|\lambda_b|\le e^{Ca}\); the preceding coefficient-dependent tail then covers the omitted energies. The finite-window premise, and an unconditional linear positive-tail onset, remain unproved.

The [small-cutoff calibration](#small-cutoff-calibration) extends the actual estimates to every admitted \(1\le b<a/100\). Positivity on a fixed multiple of the band forces \(\log(2+|\lambda|+\mathcal U_a)\le A\sqrt{ab}+Bb+C\log a\), with absolute constants as \(b/a\) decreases. The actual continuum then retains at least half its positive baseline above \(R_*b\), so global positivity is equivalent to the sign check on \(b<e\le R_*b\). Ordinary continuum masses on every finite interval have an upper bound with the same type of exponential rate. This theorem leaves the sign premise and the lower mass required for integer quadrature unproved.

The [uniform-doubling proposition](#uniform-doubling-of-the-actual-continuum) proves that this actual limiting continuum, conditional on its finite-window nonnegativity, has one finite doubling constant across all spins and unit cells. The remote tail has a bound of the form \(Ce^{Ca}\); analytic zeros handle the compact region. The total compact-region constant and the local quadrature capacity remain uncontrolled, so this regularity result does not establish an integer completion.

## Setting and exact finite increment

Use the exact canonical kernel \(Q\) of the linked low-band note. Write \(R(z,p)=Q(z,p)+12g(z)g(p)\), with \(z=(e,j)\), \(g(e,0)=\sqrt e\), and \(g(e,j)=0\) otherwise. The reference weights are \(w_0(e)=e\), \(w_j(e)=\sqrt{e^2-j^2}\) for \(j\ne0\), and \(d\mu_j(e)=de/w_j(e)\). The band \(L_b\) consists of the intervals \((|j|,b)\), \(|j|<b\), and \(\mathcal H_b=L^2(L_b,d\mu)\). Thus \(P_b=I+R_{LL}\) is strictly positive on \(\mathcal H_b\). Unless stated otherwise, sources are real. They are fixed global functions on an interval of cutoffs containing neither a spin birth nor an atom-preprocessing change. They are smooth up to nonzero-spin edges and are \(O(\sqrt e)\) in the scalar coordinate at zero. This includes the actual analytic source and an added modular constant.

For a fixed source \(r\), define

\[
x_{r,b}=P_b^{-1}r_L,\qquad
\eta_{r,b}(z)=r(z)-R_{zL}x_{r,b},
\qquad
S_b(z,p)=R(z,p)-R_{zL}P_b^{-1}R_{Lp}.
\tag{S1}
\]

The source residual restricted inside the band is exactly \(x_{r,b}\). The kernel \(S_b\) is real symmetric. It has no identity delta; the exterior Schur complement includes that identity.

For \(B>b\), let \(N=L_B\setminus L_b\), including any newly born spin sectors. Block elimination gives

\[
W_{b,B}=I_N+S_b|_{N\times N}>0,
\qquad
x_{r,B}|_N=W_{b,B}^{-1}\eta_{r,b}|_N,
\]

\[
x_{r,B}|_{L_b}=x_{r,b}-P_b^{-1}R_{LN}W_{b,B}^{-1}\eta_{r,b}|_N.
\tag{S2}
\]

Consequently, with \(J_r(b)=\langle r_L,P_b^{-1}r_L\rangle\),

\[
J_r(B)-J_r(b)
=\langle\eta_{r,b}|_N,W_{b,B}^{-1}\eta_{r,b}|_N\rangle\ge0.
\tag{S3}
\]

This is a positive quadratic Schur identity, not a pointwise sign of \(\eta\). For complex sources its polarized form is obtained by replacing the square with the corresponding sesquilinear pairing.

## Noninteger shape derivative

Let \(b\) lie strictly between consecutive integers and put \(p_j=(b,j)\), \(|j|<b\). The new reference mass in sector \(j\) over \((b,b+\delta)\) is \(\delta/w_j(b)+O(\delta^2)\). On this short band \(S_b\) is bounded and smooth, so \(W_{b,b+\delta}^{-1}=I+O(\delta)\). Equations (S2) and (S3) therefore give

\[
\frac{dJ_r}{db}=\sum_{|j|<b}\frac{|\eta_{r,b}(p_j)|^2}{w_j(b)},
\tag{S4}
\]

\[
\partial_bx_{r,b}(t)=-\sum_{|j|<b}\frac{(P_b^{-1}R_{Lp_j})(t)\eta_{r,b}(p_j)}{w_j(b)},
\]

\[
\partial_b\eta_{r,b}(z)=-\sum_{|j|<b}\frac{S_b(z,p_j)\eta_{r,b}(p_j)}{w_j(b)}.
\tag{S5}
\]

Here \(z\) is a fixed exterior point, and the formula is valid as long as it stays exterior. A derivative along \(z=(b,j)\) additionally includes the ordinary energy derivative. The kernel satisfies

\[
\partial_b S_b(z,p)=-\sum_{|j|<b}\frac{S_b(z,p_j)S_b(p_j,p)}{w_j(b)}.
\tag{S6}
\]

Although (S6) is negative semidefinite as a kernel derivative, the positive object is \(I+S_b\) on an exterior band. The kernel \(S_b\) by itself need not be positive or have any prescribed pointwise sign.

The short-band estimates prove the formulas in Hilbert norm on the old band and locally uniformly for exterior points. They also hold in mass variation for the response columns: \(R_b\) maps \(\mathcal H_b\) boundedly to finite mass variation, with scalar output \(O(\sqrt e)\). Thus \(P_b^{-1}R_{Lp}=R_{Lp}-R_bP_b^{-1}R_{Lp}\) has uniformly finite mass variation on compact parameter sets. This observation is needed below; the scalar mass functional is not bounded on all of \(\mathcal H_b\).

## Threshold-compatible flow

Let \(c_0=-1\) and \(c_j=2d(|j|)\) for \(j\ne0\), where \(d(n)\) is the divisor count, so

\[
\mathfrak a_b(f)=\sum_{|j|<b}c_j\int_{|j|}^b f_j(e)\,d\mu_j(e).
\]

Define the dual residual, for any positive-energy point \(p=(E,J)\), by

\[
\zeta_b(p)=c_J-\mathfrak a_b(P_b^{-1}R_{Lp}).
\tag{S7}
\]

Every mass pairing here is finite by the response-column statement above. The scalar coordinate of \(\zeta_b\) tends to \(-1\) as its energy tends to zero; \(\zeta_b\) is therefore generally outside the Hilbert space. No Hilbert Riesz representative for \(\mathfrak a_b\) is asserted.

Applying \(\mathfrak a_b\) to (S5), including the moving-boundary mass, gives

\[
\frac d{db}\mathfrak a_b(x_{r,b})
=\sum_{|j|<b}\frac{\zeta_b(p_j)\eta_{r,b}(p_j)}{w_j(b)}.
\tag{S8}
\]

Now take the fixed preprocessed source \(\rho\) and threshold coefficient \(D\). Put

\[
x=P_b^{-1}\rho_L,\quad y=P_b^{-1}g_L,\quad
H_b=\mathfrak a_b(y)\ne0,\quad
\lambda_b=\frac{\mathfrak a_b(x)-D}{H_b}.
\]

The accepted large-anchor limit has \(u=-x+\lambda_b y\) and exterior numerator

\[
q_b(z)=\eta_{\rho,b}(z)-\lambda_b\eta_{g,b}(z).
\tag{S9}
\]

In particular \(q_b(p_j)=-u_j(b^-)\). Exact differentiation gives

\[
\lambda_b'=\frac1{H_b}\sum_{|j|<b}\frac{\zeta_b(p_j)q_b(p_j)}{w_j(b)},
\tag{S10}
\]

\[
\boxed{\partial_bq_b(z)
=-\sum_{|j|<b}\frac{T_b(z,p_j)q_b(p_j)}{w_j(b)},\qquad
T_b(z,p)=S_b(z,p)+\frac{\eta_{g,b}(z)\zeta_b(p)}{H_b}.}
\tag{S11}
\]

The rank-one addition in \(T_b\) generally destroys symmetry. If \(D\) were explicitly varied while the source stayed fixed, (S10) acquires \(-D'/H_b\); source variations have their own linear terms. Neither is silently included in (S11).

For fixed \(\lambda\), the positive energy associated with \(r=\rho-\lambda g\) has derivative \(\sum_j q_b(p_j)^2/w_j(b)\). Along the actual \(\lambda_b\), however,

\[
\frac d{db}\langle x-\lambda_by,P_b(x-\lambda_by)\rangle
=\sum_{|j|<b}\frac{q_b(p_j)^2}{w_j(b)}
-2\lambda_b'\langle g_b,x-\lambda_by\rangle.
\tag{S12}
\]

There is no sign on the additional term. The scalar threshold constraint uses \(\mathfrak a_b\), whereas the forcing direction of the limiting anchor is \(g_b\). They are different functionals. Thus this actual solution is not a Lagrange-multiplier solution for minimizing the Gram quadratic form subject to scalar threshold mass.

That attempted constrained minimization is additionally degenerate in this Hilbert topology. Consider the real functional \(\mathcal F_b(f)=\frac12\langle f,P_bf\rangle-\langle r_b,f\rangle\), whose unique unconstrained optimizer is \(P_b^{-1}r_b\). Smooth scalar functions supported in annuli \(\delta_n<e<\epsilon_n\), with \(\epsilon_n\downarrow0\) and \(\log(\epsilon_n/\delta_n)\to\infty\), can have any prescribed fixed mass \(\mathfrak a_b(f_n)=m\) but \(\|f_n\|_{\mathcal H_b}\to0\). Normalize an approximately constant function on the logarithmic interval by its logarithmic length. Since \(P_b\) is bounded, its quadratic cost also tends to zero. Adding these functions to a regular unconstrained optimizer enforces the prescribed mass with arbitrarily small change in \(\mathcal F_b\). Unless that optimizer already has the desired mass, the constrained infimum equals the unconstrained minimum and is not attained. This explains precisely why a closed Hilbert-space threshold constraint cannot be inferred from positivity of \(P_b\).

### Exact threshold increment

The actual response also has an exact finite-band formula. Retain \(N=L_B\setminus L_b\) and \(W=I_N+S_b|_{N\times N}>0\). Both \(H_b\) and \(H_B\) are assumed nonzero. All pairings over \(N\) use its reference measure. Because \(b>0\), this new band has finite reference mass, even when new integer-spin sectors enter.

The threshold equation on the larger band is the bordered system

\[
P_B f_B+\lambda_B g_B=\rho_B,\qquad \mathfrak a_B(f_B)=D,
\qquad f_B=-u_B.
\]

Eliminating the old band gives

\[
f_B|_{L_b}=x-P_b^{-1}R_{LN}f_B|_N-\lambda_B y,
\qquad
\lambda_B=\lambda_b+H_b^{-1}\langle\zeta_b|_N,f_B|_N\rangle_N.
\]

The remaining new-band equation is therefore

\[
\boxed{f_B|_N=(I_N+T_b|_{N\times N})^{-1}q_b|_N.}
\tag{S20}
\]

The displayed inverse exists: applying the ordinary positive Schur calculation to the source \(g\) gives

\[
H_B=H_b+\langle\zeta_b|_N,W^{-1}\eta_{g,b}|_N\rangle_N.
\]

The rank-one inverse formula for \(W+\eta_{g,b}|_N\otimes\zeta_b|_N/H_b\) is consequently nonsingular exactly when \(H_B\ne0\). This argument uses neither symmetry nor positivity of \(I+T_b\).

Explicitly,

\[
(I_N+T_b|_{N\times N})^{-1}
=W^{-1}-\frac{W^{-1}\eta_{g,b}|_N\otimes(\zeta_b|_N W^{-1})}{H_B},
\]

where the right factor denotes the indicated integration row. Every such row is bounded on the new band; its contribution from the old scalar endpoint is controlled by the response-column mass estimate.

For fixed exterior points beyond the larger band, substitution gives

\[
\boxed{q_B(z)=q_b(z)-T_{b,zN}(I_N+T_b|_{N\times N})^{-1}q_b|_N.}
\tag{S21}
\]

The kernel obeys the companion elimination identity

\[
T_B(z,p)=T_b(z,p)-T_{b,zN}(I_N+T_b|_{N\times N})^{-1}T_{b,Np}.
\tag{S22}
\]

To prove (S22), apply (S21) to the fixed source \(r(z)=R(z,p)\) and threshold datum \(D=c_J\), where \(p=(E,J)\). Then \(\lambda_b=-\zeta_b(p)/H_b\) and its residual is exactly \(T_b(z,p)\). Its differential form is particularly simple:

\[
\partial_b T_b(z,p)=-\sum_{|j|<b}\frac{T_b(z,p_j)T_b(p_j,p)}{w_j(b)}.
\tag{S23}
\]

To verify the sign and ordering directly, (S8) for a column source gives \(\partial_b\zeta_b(p)=-\sum_j\zeta_b(p_j)S_b(p_j,p)/w_j(b)\), while \(H_b'=\sum_j\zeta_b(p_j)\eta_{g,b}(p_j)/w_j(b)\). Combining these with (S5) and (S6) in the derivative of \(T_b=S_b+\eta_g\otimes\zeta/H_b\) gives precisely (S23). The product is ordered as written; it is not a square of a symmetric kernel. Equations (S20)--(S23) retain the actual source and the threshold constraint throughout.

## Spin birth

Let \(n\ge1\) be an integer and assume the fixed sources have no preprocessing jump there. Let \(\tau=\pm n\), \(p_\tau=(n,\tau)\), and

\[
m_\delta=\int_n^{n+\delta}\frac{de}{\sqrt{e^2-n^2}}
=\operatorname{arcosh}(1+\delta/n)
=\sqrt{2\delta/n}+O(\delta^{3/2}).
\]

At \(b=n\), define exterior residuals and columns at \(p_\tau\) by their continuous weighted-edge limits. The newly born rows have mass \(m_\delta\); the old rows gain only \(O(\delta)\) mass. Exact block elimination gives

\[
J_r(n+\delta)-J_r(n)
=m_\delta\sum_{\tau=\pm n}|\eta_{r,n}(p_\tau)|^2+O(\delta),
\tag{S13}
\]

\[
x_{r,n+\delta}|_{L_n}-x_{r,n}
=-m_\delta\sum_{\tau=\pm n}\eta_{r,n}(p_\tau)P_n^{-1}R_{Lp_\tau}+O_{\mathcal H_n}(\delta).
\]

The error in the last equation also tends to zero at order \(\delta\) in mass variation, by the response-column property. Therefore, if \(H_n\ne0\),

\[
\lambda_{n+\delta}-\lambda_n
=\frac{m_\delta}{H_n}\sum_{\tau=\pm n}\zeta_n(p_\tau)q_n(p_\tau)+O(\delta),
\]

\[
q_{n+\delta}(z)-q_n(z)
=-m_\delta\sum_{\tau=\pm n}T_n(z,p_\tau)q_n(p_\tau)+O(\delta).
\tag{S14}
\]

Hence the positive source energy is continuous at an integer cutoff, but can have a right derivative diverging like \((b-n)^{-1/2}\). The exact leading term still contains squares only. The response itself is continuous, with the stated square-root increment. The scalar endpoint \(b=0\) is different: its reference measure is infinite near zero, but the admitted source \(O(\sqrt e)\) and the scalar zeros in \(R\) make all of the small-band estimates below finite.

### Second-order opening

The next term distinguishes the old-strip contribution from the coupling of the two new spins. Put

\[
v_\tau=\eta_{r,n}(p_\tau),\qquad
M_{\tau\kappa}=S_n(p_\tau,p_\kappa),\qquad
D_n=\sum_{|j|<n}\frac{|x_{r,n,j}(n)|^2}{w_j(n)}.
\]

Then

\[
J_r(n+\delta)=J_r(n)+\sqrt{\frac{2\delta}{n}}\|v\|^2
+\delta\left(D_n-\frac2n v^*Mv\right)+O(\delta^{3/2}).
\tag{S24}
\]

Indeed the zeroth inverse term in (S3) contributes \(m_\delta\|v\|^2+\delta D_n+O(\delta^{3/2})\). The part of the first inverse correction involving two new spins is \(-m_\delta^2v^*Mv\); its mixed old/new terms are \(O(\delta^{3/2})\). The norm of the new-band integral operator is \(O(\sqrt\delta)\), while the squared source norm there is \(O(\sqrt\delta)\), so the remaining inverse terms are \(O(\delta^{3/2})\).

Uniformly on the new interval, the solution is

\[
x_{r,n+\delta,\tau}(e)=v_\tau-\sqrt{\frac{2\delta}{n}}\sum_{\kappa=\pm n}M_{\tau\kappa}v_\kappa+O(\delta).
\]

Inserting this expansion in (S4), instead of differentiating an uncontrolled remainder, gives

\[
J_r'(n+\delta)=\frac{\|v\|^2}{\sqrt{2n\delta}}+D_n-\frac2n v^*Mv+O(\sqrt\delta).
\tag{S25}
\]

The left derivative is \(D_n\). If both incoming residuals vanish, the function is differentiable at \(n\), with that derivative. These formulas count both spin orientations without assuming parity.

### Scalar zero endpoint

There is no universal square-root opening at \(b=0\). For example, write \(\kappa=8\pi^2\zeta(2)/\zeta(3)\). The exact scalar kernel has \(Q_{00}(e,E)=-\kappa eE+O(e^2E^2)\), hence \(\|K_b\|=O(b^2)\). The rank-one term has norm \(12b\).

For the capacity source \(r=g\), exact rank-one inversion followed by the first \(K_b\) correction gives

\[
C(b):=\langle g_b,P_b^{-1}g_b\rangle
=b-12b^2+\left(144+\frac{4\kappa}{9}\right)b^3+O(b^4).
\tag{S26}
\]

The rank-one expression is \(b/(1+12b)\), and the first kernel correction is \((4\kappa/9)b^3/(1+12b)^2\), since \(\langle e,g_b\rangle=(2/3)b^{3/2}\). The next resolvent correction and the higher scalar-kernel terms contribute \(O(b^5)\). Thus \(C'_+(0)=1\). For an ordinary smooth scalar source \(r_0(e)=Ae+O(e^2)\), the same bounds instead give \(J_r(b)=|A|^2b^2/2+O(b^3)\), so \(J_r'(0)=0\). These weighted endpoint estimates supply the needed replacement for a finite-reference-mass argument at zero.

## Explicit preprocessing jump

Suppose a positive known uncensored atom of multiplicity \(m\) at \(p=(E_0,J)\) is crossed. At \(b=E_0\), the left limit has not removed this atom. Removing its full Poincaré completion changes the continuum and threshold data by

\[
\rho^+=\rho^--mQ_{\cdot p},\qquad D^+=D^--mc_J.
\]

The operator and \(H_b\) remain fixed at this limiting cutoff. Since \(Q_{Lp}=R_{Lp}-12g(p)g_L\), exact substitution gives

\[
\lambda^+-\lambda^-=m\frac{\zeta_b(p)}{H_b}+12mg(p),
\]

\[
\boxed{q_b^+(z)-q_b^-(z)=-mT_b(z,p).}
\tag{S15}
\]

This is a jump of the continuous numerator away from the crossed direct atom. The atom itself is removed exactly. Multiple atoms at the same energy are summed. At a simultaneous spin birth, apply this explicit source jump first at \(b=n\), then (S14) to the resulting source. Thus no smooth-cutoff formula conceals a change of the mandatory atom subtraction.

## Small-band signs of the actual flow kernel

For \(0<b<1\) only the scalar input sector is present. Write \(h(e)=e\) in this paragraph. On compact positive exterior energy sets, Taylor expansion of the exact scalar-input kernel gives

\[
Q_{j0}(e,E)=L_j(e)E+O_{e,j}(E^2),
\]

\[
L_0(e)=-\frac{8\pi^2\zeta(2)}{\zeta(3)}e,
\qquad L_j(e)=-\frac{8\pi^2\sigma_{-2}(|j|)}{\zeta(3)}e\quad(j\ne0).
\tag{S16}
\]

The coefficient follows by expanding both cosines to first order in \(E\) and using the absolutely convergent Ramanujan sum identity at exponent three. This includes a fixed nonzero-spin edge \(e=|j|\).

Treat \(I+12|g_b\rangle\langle g_b|\) exactly and \(Q_b\) as a perturbation of norm \(O(b^2)\). The required scalar quantities satisfy

\[
y(e)=\frac{\sqrt e}{1+12b}+O(e b^{3/2})+O(\sqrt e\,b^3),
\qquad H_b=-\frac{2\sqrt b}{1+12b}+O(b^{5/2}).
\tag{S17}
\]

One way to obtain the weighted pointwise remainder is to use \(|Q_{00}(e,E)|\le C eE\) and the equation for \(y\); its scalar correction is bounded by \(e\int|y(E)|dE=O(e b^{3/2})\), followed by the explicit rank-one inverse. In particular \(H_b<0\) for sufficiently small \(b\).

For the actual moving boundary column \(p=(b,0)\),

\[
\boxed{T_b((e,0),(b,0))=\frac{\sqrt e}{2\sqrt b}+O_e(b)>0,}
\tag{S18}
\]

and, for every fixed \(j\ne0\), \(e\ge|j|\),

\[
\boxed{T_b((e,j),(b,0))=\frac23L_j(e)b+O_{e,j}(b^2)<0.}
\tag{S19}
\]

To see the cancellation in (S18), first set \(Q=0\). Then \(\eta_g(e)=\sqrt e/(1+12b)\), \(S(e,b)=12\sqrt{eb}/(1+12b)\), \(H_b=-2\sqrt b/(1+12b)\), and \(\zeta_b(b)=-1+24b/(1+12b)\). Their two rank-one terms cancel exactly, leaving \(\sqrt e/(2\sqrt b)\). Restoring \(Q\) changes the direct boundary kernel by \(O_e(b)\), \(\eta_g(e)\) by \(O_e(b^{3/2})\), and the threshold quotient by the corresponding integrable perturbations in (S17); the resulting total error is \(O_e(b)\).

For (S19), \(g(e,j)=0\), and (S16)--(S17) give \(\eta_{g,b}(e,j)=-(2/3)L_j(e)b^{3/2}+O(b^{5/2})\), while \(S_b((e,j),(b,0))=L_j(e)b+O(b^2)\) and \(\zeta_b(b)/H_b=1/(2\sqrt b)+O(\sqrt b)\). Hence the rank-one threshold term removes exactly one third of the leading boundary kernel. This is a fixed-spin statement, not a uniform assertion for spins growing as \(b\downarrow0\).

Thus the off-diagonal scalar entries of the flow generator \(-T_b\) are negative already near zero, while its couplings into each fixed nonzero-spin edge are positive. A cooperative, positivity-preserving cutoff-flow argument is not supported by this kernel. These signs do not show that the actual repaired continuum becomes negative; the actual source can still have special cancellations. They identify the missing sign issue more precisely than a squared energy derivative.

### Fixed-source remote-anchor limit

There is a more specific negative conclusion for one order of limits. Fix the baseline, including its central charge, with scalar threshold mass \(D>0\), scalar continuum numerator \(\rho_0(e)=r_1e+O(e^2)\) near zero, and no nonthreshold atom in some neighborhood of zero. These hypotheses hold for the explicit censored-pair baseline. For sufficiently small \(b\), no atom preprocessing is needed. At each fixed such \(b\), first take the remote-anchor limit \(M\to\infty\) defining (S9). Only then let \(b\downarrow0\).

Rank-one inversion and \(\|Q_b\|=O(b^2)\) give

\[
\mathfrak a_b(P_b^{-1}\rho_L)=-r_1b+O(b^2),\qquad
H_b=-2\sqrt b+O(b^{3/2}),\qquad
\lambda_b=\frac{D}{2\sqrt b}+O(\sqrt b).
\tag{S27}
\]

Uniformly on each fixed compact scalar interval \(I\subset(0,\infty)\), the same estimates give \(\eta_{\rho,b}(e,0)=\rho_0(e)+O_I(b^{3/2})\) and \(\eta_{g,b}(e,0)=\sqrt e+O_I(b)\). Therefore

\[
\boxed{q_b(e,0)=\rho_0(e)-\frac{D\sqrt e}{2\sqrt b}+O_I(\sqrt b),\qquad e\in I.}
\tag{S28}
\]

This numerator is negative throughout \(I\) for sufficiently small \(b\). All constants here may depend on the fixed baseline; the limit is not uniform as the central charge grows. A positive constant modular addition cancels from (S9), so it does not alter this limiting conclusion.

The negativity also persists for sufficiently remote finite anchors at any one of these fixed small cutoffs. On a compact scalar exterior interval, the canonical [large-input limit](gapped-continuous-reference.md#large-scalar-input) is locally uniform: \(Q_{00}(e,M)/\sqrt M\to-12\sqrt e\), obtained from the scalar kernel's \(q(eM)/\sqrt{eM}\to-12\) limit. The solved low seed converges in finite variation at that fixed cutoff, and its compact input support makes the induced numerator converge uniformly on the interval. Thus the finite-anchor numerator inherits a strictly negative interval once \(M\) is sufficiently large. This says nothing about anchors scaled with the cutoff, such as \(M=2b\) in the [positive fixed-cutoff construction](gapped-continuous-reference.md#positive-fixed-cutoff-construction), or about cutoffs proportional to the central charge. It shows that optimizing the finite anchor can matter even when the exact remote-anchor limit is available.

## Actual proportional-cutoff source

Take \(b=\kappa a\), with fixed \(\kappa\in[1/400,1/200]\), and \(a=100K/31\to\infty\). Preprocess the finitely many theta atoms below \(b\) as in the [reference construction](gapped-continuous-reference.md#exact-signed-cancellation). The censored pair lies above the band. Put

\[
A_\kappa=\frac12(1-e^{-2\pi\sqrt\kappa})^2,
\quad S_a=4\pi a\sqrt\kappa,
\quad \lambda_\kappa=\frac{2\pi}{\sqrt\kappa},
\quad \gamma_\kappa=\frac{\pi}{2\kappa^{3/2}}.
\]

For bounded \(t\ge0\) and \(j/\sqrt a\), the actual weighted continuum source obeys

\[
q_{a,j}(b-t)
=A_\kappa e^{S_a}
\exp\!\left[-\lambda_\kappa t-\gamma_\kappa\frac{j^2}{a}\right]
\bigl(1+o(1)\bigr),
\tag{P1}
\]

uniformly on such scaled compact sets. Equivalently, the error is relative \(o(1)\) there because the displayed Gaussian is bounded away from zero on each fixed compact set.

To verify the source rather than infer it from an operator norm, its dominant term is the exact vacuum denominator-one numerator

\[
2D_a(e+j)D_a(e-j),\qquad
D_a(v)=\cosh(2\pi\sqrt{av})-\cosh(2\pi\sqrt{(a-2)v}).
\]

For \(e=\kappa a-t\), \(j=O(\sqrt a)\), each difference of the two hyperbolic arguments tends to \(2\pi\sqrt\kappa\), and

\[
2\pi\sqrt a(\sqrt{e+j}+\sqrt{e-j})
=S_a-\lambda_\kappa t-\gamma_\kappa j^2/a+o(1).
\]

This proves the coefficient and exponent in (P1). The vacuum denominator tail has at most half the leading exponential rate; the pair has at most \(\sqrt{0.3}\) times that rate. The complete continued constants and the finitely preprocessed theta completions grow only polynomially in the parameters, apart from these smaller rates. For the theta correction, there are \(O(b)\) low atoms, each input has \(|J|,E\le b\), and the joint arithmetic estimate (8) of that construction gives polynomial bounds on both Hilbert norm and total variation. The low scalar threshold coefficient \(D\) is also polynomial in \(a,b\).

Here are the bounds needed to justify integration of the limiting packet. Concavity and the even Taylor series give

\[
\sqrt{e+j}+\sqrt{e-j}\le2\sqrt e-\frac{j^2}{4e^{3/2}},
\]

and hence, for \(e\le b\),

\[
2\pi\sqrt a(\sqrt{e+j}+\sqrt{e-j})
\le S_a-\lambda_\kappa(b-e)-\gamma_\kappa j^2/a.
\]

On \(e\ge b/2\), \(|j|\le e/2\), the weight is uniformly comparable to \(1/b\), so this is an integrable Gaussian domination after scaling \(j\) by \(\sqrt a\). The complementary region has an exponential loss in \(a\); its nonzero-spin endpoint weights have total mass \(O(b)\). At the scalar endpoint, the vacuum-plus-pair contribution obeys \(q_0(e)=O(ae\exp(4\pi\sqrt{ae}))\), which cancels the scalar weight singularity. The preprocessed theta contribution is treated separately: \(|Q_{0J}(e,E)|\le CeE\) follows from the quadratic cosine bound, and the sum of its input energies is \(O(b^2)\), so its scalar numerator is \(O(b^2e)\). Its Hilbert norm and total variation therefore retain the polynomial bound used above. Thus dominated Riemann summation and integration give

\[
\begin{aligned}
\|\rho_L\|_{\mathcal H_b}^2
&\sim\frac{A_\kappa^2\kappa^{1/4}}{4\pi\sqrt a}e^{2S_a},\\
\|\rho_L\|_{\mathrm{TV}}
&\sim\frac{A_\kappa\kappa^{1/4}}{\sqrt2\pi\sqrt a}e^{S_a},\\
\langle g_b,\rho_L\rangle
&\sim\frac{A_\kappa}{2\pi\sqrt a}e^{S_a}.
\end{aligned}
\tag{P2}
\]

In the Hilbert expression, \(\rho_L\) denotes its weighted coordinates; in the total-variation expression it denotes its measure. For example, the first line uses the energy integral \(1/(2\lambda_\kappa)\), the spin sum asymptotic \(\sqrt{\pi a/(2\gamma_\kappa)}\), and the weight \(1/b\). The total-variation line uses the corresponding unsquared integrals. The scalar pairing uses only \(j=0\).

Since \(\|g_b\|^2=b\),

\[
\frac{\langle g_b,\rho_L\rangle}
{\|g_b\|\,\|\rho_L\|_{\mathcal H_b}}
\sim\frac1{\sqrt\pi}\kappa^{-5/8}a^{-3/4}\longrightarrow0.
\tag{P3}
\]

Thus the leading part of the actual source is a thin energy strip with a positive Gaussian spin profile; it is not asymptotically parallel to the scalar vector. Its energy width \(\sqrt\kappa/(2\pi)\) stays fixed as \(a\) grows. In particular its scalar low mass divided by the scalar density at \(b\) tends to that positive width; the fixed-cutoff endpoint gain of order \(a^{-1/2}\) does not persist.

These are estimates for the actual unprojected input to (S9) and (S20), with all low spin sectors included. They do not control the inverse acting on that packet, its threshold quotient, or its exterior response at proportional cutoff. In particular, the vanishing normalized scalar correlation (P3) cannot be substituted for a statement about \(P_b^{-1}\rho_L\).

## First kernel action

Keep the preceding baseline sequence and preprocessing, with \(b=\kappa a\). The estimates in this section are uniform when \(\kappa\) ranges over a fixed compact subinterval of \((0,1/100)\), including \([1/400,1/200]\). The first action below means \(q_{K\nu,j}(e)=\sum_J\int Q_{jJ}(e,E)\,d\nu_J(E)\), with the full induced kernel and arbitrary physical output \(e\ge|j|\). It does not apply a low-band inverse. Write \(q_J(E)=w_J(E)\rho_J(E)\), with \(w_0(E)=E\); scalar threshold atoms remain separate.

### Exact packet

Using the vacuum-null difference \(D_a\) already defined above, the vacuum denominator-one contribution is exactly

\[
q^{[1]}_J(E)=2D_a(E+J)D_a(E-J),\qquad |J|\le E\le b.
\tag{A1}
\]

Use its exact density

\[
d\nu^{[1]}_J(E)=\frac{q^{[1]}_J(E)}{\sqrt{E^2-J^2}}\,dE.
\tag{A2}
\]

The extension at the scalar origin is integrable. At a nonzero input edge the numerator vanishes linearly, so the density vanishes as the square root of the distance from that edge.

Let \(\nu_a\) be the actual low continuum source after low-atom preprocessing. For some fixed integer \(L\), uniformly over the specified \(\kappa\) interval,

\[
\|\nu_a-\nu^{[1]}\|_{\mathrm{TV}}
\le C a^L\exp(2\pi a\sqrt\kappa).
\tag{A3}
\]

Here and below the claim concerns sufficiently large \(a\) on the baseline sequence. The exact power \(L\) is immaterial; its existence follows from the following explicit bounds.

For vacuum denominators \(c\ge2\), the higher-order numerator is bounded by a fixed multiple of

\[
\frac{aE}{c^2}
\exp\!\left(\frac{2\pi\sqrt a}{c}
 [\sqrt{E+J}+\sqrt{E-J}]\right)
\le \frac{aE}{c^2}\exp(2\pi\sqrt{aE}).
\tag{A4}
\]

The continued zeroth terms are polynomial by the [joint zeta bound](gapped-continuous-reference.md#joint-arithmetic-estimate). Summing (A4), dividing by the input edge weight, and integrating over the finitely many \(|J|\le b\) costs only a power of \(a\). At scalar energy zero the higher-order numerator has the factor \(E\), so no logarithmic divergence occurs.

The censored pair has a sharper bound than the deliberately looser two-square-root bound used in the [positive-baseline proof](gapped-continuous-reference.md#positive-censored-pair). With \(m=.3a\), \(n=.32a\), each orientation contains exactly one hyperbolic factor:

\[
\cosh\!\left(\frac{2\pi}{c}\sqrt{m(E+J)}\right)
\cos\!\left(\frac{2\pi}{c}\sqrt{n(E-J)}\right),
\tag{A5}
\]

or its reflection. The absolute value of the product minus one is at most

\[
\frac{C aE}{c^2}
\exp\!\left(\frac{2\pi}{c}\sqrt{m(E+|J|)}\right)
\le \frac{C aE}{c^2}
\exp\!\left(\frac{2\pi a}{c}\sqrt{.6\kappa}\right).
\tag{A6}
\]

Indeed, write the product minus one as \((\cosh x-1)\cos y+(\cos y-1)\), and use \(\cosh x-1\le Cx^2e^x\) and \(|\cos y-1|\le Cy^2\). This controls the full pair denominator sum, not just its central-spin value. Its rate \(2\pi\sqrt{.6\kappa}\) is strictly below the vacuum remainder rate \(2\pi\sqrt\kappa\). Its zeroth terms and the finitely many low-theta preprocessing terms are polynomial, again using the joint bound and the polynomial number, masses and labels of these atoms. The direct censored atoms have \(E_0=.01a>b\) and are not part of the low source.

If the output obeys \(0\le e\le C_1a\), \(|j|\le e\), then the full continued kernel satisfies

\[
\sup_{E\le b,\ |J|\le E}|Q_{jJ}(e,E)|\le C_2a^2.
\]

Consequently its first induced numerator action obeys the controlled reduction

\[
\left|q_{K\nu_a,j}(e)-q_{K\nu^{[1]},j}(e)\right|
\le Ca^{L+2}\exp(2\pi a\sqrt\kappa).
\tag{A7}
\]

This includes the output-edge continuous extension. It is a statement about the full continued kernel; the zeroth sum has not been dropped.

### Gaussian remainder

For bounded \(t\ge0\) and bounded \(z=J/\sqrt a\), direct expansion of (A1) gives

\[
q^{[1]}_J(b-t)
=A_\kappa e^{4\pi a\sqrt\kappa}
 e^{-\lambda_\kappa t-\gamma_\kappa J^2/a}
 [1+O(a^{-1})],
\tag{A8}
\]

with the constants of (P1).

Equation (A8) sharpens the local packet approximation used for the nonoscillatory masses and norms in (P2). It cannot be substituted into a Fourier integral whose result is exponentially below \(e^{4\pi a\sqrt\kappa}\): its relative algebraic error is then larger than the proposed answer. An exponentially accurate steepest-descent argument must start from (A1), or control the entire analytic remainder on the relevant complex contour. No such replacement is made below.

### Denominator continuation and spin sum

For an auxiliary parameter \(\epsilon\), initially \(\Re\epsilon>1/2\), define

\[
Q^{\epsilon}_{jJ}(e,E)
=2\sum_{c\ge1}\frac{S(j,J;c)}{c^{1+2\epsilon}}
 \cos\!\left(\frac{2\pi}{c}\sqrt{(E+J)(e+j)}\right)
 \cos\!\left(\frac{2\pi}{c}\sqrt{(E-J)(e-j)}\right).
\tag{A9}
\]

This is an auxiliary analytic family of kernels. There is no assertion that it equals the original primary inverse at a shifted Poincaré parameter. Splitting the cosine product into one and its difference from one gives

\[
Q^{\epsilon}_{jJ}
=2Z_{j,J}(\tfrac12+\epsilon)
+2\sum_{c\ge1}\frac{S(j,J;c)}{c^{1+2\epsilon}}
  [\cos\cos-1].
\tag{A10}
\]

The second term continues normally to \(\Re\epsilon>-1/2\), and the first is regular at zero in the accepted prescription. At \(\epsilon=0\), (A10) is exactly the continuous numerator kernel, including the continued zeroth coefficient. For zero indices its continued zeroth coefficient vanishes; scalar threshold atoms still remain separate.

Set

\[
X=\sqrt{E+J},\quad Y=\sqrt{E-J},\quad
R=\sqrt{2b},\quad u=e+j,\quad v=e-j.
\]

Then

\[
E=\tfrac12(X^2+Y^2),\quad J=\tfrac12(X^2-Y^2),
\quad dE\,dJ=2XY\,dX\,dY,
\]

and the continuous-spin extension of the density in (A2), integrated against \(dJ\), becomes

\[
4D_a(X^2)D_a(Y^2)\,dX\,dY.
\tag{A11}
\]

For \(c\ge1\) and an integer \(N\) coprime to \(c\), put

\[
\begin{aligned}
I_{c,N}(u,v)={}&
\int_{X,Y\ge0,\ X^2+Y^2\le2b}
D_a(X^2)D_a(Y^2)\\
&\quad\times\cos(2\pi X\sqrt u/c)
\cos(2\pi Y\sqrt v/c)
\exp\!\left(\frac{i\pi N}{c}(X^2-Y^2)\right)
\,dX\,dY.
\end{aligned}
\tag{A12}
\]

Spin Poisson summation and expansion of the Kloosterman sum give the exact representation

\[
\boxed{
q_{K\nu^{[1]},j}(e)
=8\,\operatorname{AC}_{\epsilon=0}\!\left[
\sum_{c\ge1}c^{-1-2\epsilon}
\sum_{\substack{N\in\mathbb Z\\(N,c)=1}}
e^{2\pi i jN^{-1}/c}I_{c,N}(u,v)\right].}
\tag{A13}
\]

For \(c=1\), all integers \(N\), including zero, occur and the inverse residue phase is one. At other denominators zero does not occur. The inner sum is taken before continuation of the outer sum.

For clarity, in the Kloosterman sum let \(r=d^{-1}\bmod c\). The integer-spin comb with multiplier \(e^{2\pi irJ/c}\) becomes the Fourier sum with frequencies \(n+r/c\), and hence \(N=cn+r\). This gives the phase and the coprimality in (A13). The factor eight is the product of the kernel factor two and the transformed density factor four in (A11).

For each fixed \(c,a,e,j\), this Poisson identity can be justified by ordinary absolutely convergent Fourier series. Integrating the input density over \(E\in[|J|,b]\), with the smooth cosine factors, gives a compactly supported function of the continuous variable \(J\). It is \(O((b-|J|)^{3/2})\) at the two outer endpoints. At zero its possible nonsmooth term is \(O(J^2\log|J|)\). Thus its second weak derivative is integrable and its Fourier coefficients are \(O((1+|n|)^{-2})\). The outer sum is first defined in the absolutely convergent half-plane through (A9). This argument does not license exchanging the analytically continued outer sum with an asymptotic expansion.

### Growing denominator

Take \(e=j=\sigma a\), with \(\sigma\) near \(\kappa\). Physical outputs require \(j=\sigma a\in\mathbb Z\); for example, \(j=\lceil\kappa a\rceil\) gives \(\sigma=j/a\to\kappa\). The formulas for an individual integral \(I_{c,N}\) also define a continuous auxiliary expression in \(\sigma\). Accordingly, the specialization \(\sigma=\kappa\) is either this auxiliary comparison or a subsequence with integer \(\kappa a\). At the central input point \(E=b,J=0\), the derivative in input spin of the nontrivial output cosine phase is

\[
\frac{\pi}{c}\sqrt{\frac{2\sigma}{\kappa}}
=\frac{2\pi}{c}\alpha,
\qquad \alpha=\sqrt{\frac{\sigma}{2\kappa}}.
\tag{A14}
\]

After spin Poisson summation, the combined local frequencies are

\[
\frac{2\pi}{c}(N\pm\alpha).
\tag{A15}
\]

In particular, at \(\sigma=\kappa\), \(\alpha=1/\sqrt2\). The \(N=1\) channel exists for every positive denominator. Its local mismatch is \((1-1/\sqrt2)/c\), tending to zero as \(c\to\infty\). Consequently, this mismatch does not provide a denominator-independent exponential suppression. Even at \(c=1\), the \(N=1\) mismatch is smaller than the \(N=0\) mismatch; the latter is not automatically the leading Poisson channel.

This is a concrete issue with a proposed fixed-denominator approximation, not a proof of a negative exterior density. The residue factor \(e^{2\pi i jN^{-1}/c}\), the continued zeroth term, and growing denominators may cancel. Equation (A13) retains all three.

### Bessel channel

The single channel \(c=1,N=0\) has a closed form preserving exponential accuracy. Define

\[
A=2\pi\sqrt a,\quad A'=2\pi\sqrt{a-2},\quad
B=2\pi\sqrt{2\sigma a},\quad R=\sqrt{2\kappa a},
\]

and

\[
L(p,q)=\sqrt{(p+iB)^2+q^2}
\]

with the branch of positive real part. The disk Fourier–Laplace identity gives

\[
8I_{1,0}(2\sigma a,0)
=4\pi R\,\Re
\sum_{p,q\in\{A,A'\}}\varepsilon_p\varepsilon_q
\frac{I_1(RL(p,q))}{L(p,q)},
\qquad \varepsilon_A=1,\quad\varepsilon_{A'}=-1.
\tag{A16}
\]

Indeed, the quadrant integral of \(\cosh(pX)\cosh(qY)\cos(BX)\) is one quarter of the full-disk integral of \(e^{pX+qY}\cos(BX)\), hence equals \((\pi R/2)\Re[I_1(RL)/L]\).

Put

\[
\ell=\sqrt{2-2\sigma+2i\sqrt{2\sigma}},\qquad
z=2\pi\sqrt{2\kappa}\,\ell,
\]

\[
\delta_1=\frac{2\pi\sqrt{2\kappa}(1+i\sqrt{2\sigma})}{\ell},
\qquad
\delta_2=\frac{2\pi\sqrt{2\kappa}}{\ell},
\qquad H=(1-e^{-\delta_1})(1-e^{-\delta_2}).
\]

The four arguments in (A16) obey \(RL(A,A)=az\), \(RL(A',A)=az-\delta_1+O(a^{-1})\), \(RL(A,A')=az-\delta_2+O(a^{-1})\), and \(RL(A',A')=az-\delta_1-\delta_2+O(a^{-1})\). Thus the two vacuum-null shifts produce the factor \(H\). Their arguments remain in a closed sector \( |\arg w|\le\pi/2-\varepsilon\) for some fixed \(\varepsilon>0\). The standard large-argument expansion of the entire Bessel function ([NIST DLMF 10.40.1](https://dlmf.nist.gov/10.40#E1), inspected 12 September 2026), uniformly on compact positive \(\kappa,\sigma\) ranges here, gives

\[
8I_{1,0}(2\sigma a,0)
=a^{-1/2}\Re\!\left[
\frac{2\sqrt{2\kappa}\,H}{\ell\sqrt{2\pi z}}e^{az}
\right]
+O\!\left(a^{-3/2}e^{a\Re z}\right).
\tag{A17}
\]

The error is an absolute envelope estimate; it is not relative near zeros of the displayed real part. At \(\sigma=\kappa\),

\[
\Re z=4\pi\sqrt\kappa
\sqrt{\frac{1-\kappa+\sqrt{1+\kappa^2}}2},
\qquad
\Im z=2\pi\sqrt{2\kappa}
\sqrt{-1+\kappa+\sqrt{1+\kappa^2}}.
\tag{A18}
\]

This individual channel has an oscillatory sign and an exponential envelope only slightly below the source rate \(4\pi\sqrt\kappa\). Equations (A15) and (A13) prevent using its sign as the full first-action sign. The coefficient in (A17) includes the kernel's factor two; it simplifies to \((2\kappa)^{1/4}\ell^{-3/2}H/\pi\).

Equations (A3) and (A7) reduce the actual first-action problem, with exponentially controlled error, to a completely explicit exact vacuum packet. Equation (A13) treats the full spin sum and the continued zeroth term together, and (A16)–(A18) provide an exact and controlled example of the resulting oscillatory transform. At the growing-spin edge \(e=j\sim b\), what remains is a uniform asymptotic evaluation or a bound controlling the cancellations in the coprime \((c,N)\) sum after continuation. Neither the local Gaussian nor a fixed-denominator calculation supplies that bound. The following sections control the full scalar-output action and give a vanishing normalized bound for the rank-one-corrected action uniformly through \(|j|\le L\sqrt a\) on fixed macroscopic output-energy intervals. The sign of \(P_b^{-1}\rho_L\), its threshold-corrected exterior response, and the proportional-gap construction remain open in this calculation.

## Full scalar first action

The scalar output admits a direct estimate of the full continued sum. Its leading term comes from the scalar input and cancels exactly in the rank-one-corrected kernel \(R\). All nonzero input spins are included in the error below.

### Scalar kernel

For integer input spin \(J\), define the even function

\[
\mathcal R_J(t)=\sum_{c\ge1}\frac{c_c(J)}c[\cos(t/c)-1],
\tag{B1}
\]

where \(c_c(J)\) is the Ramanujan sum. This series is absolutely convergent: \(|c_c(J)|\le c\), and the cosine difference is \(O(t^2/c^2)\). The exact canonical zeroth coefficient is zero when either spin index is zero. Thus the full scalar-output kernel is

\[
Q_{0J}(e,E)=\mathcal R_J(t_+)+\mathcal R_J(t_-),\qquad
 t_\pm=2\pi\sqrt e\,[\sqrt{E+J}\pm\sqrt{E-J}].
\tag{B2}
\]

This follows directly from twice the cosine-product identity. All input energies obey \(E\ge|J|\), and scalar threshold atoms remain separate.

For \(J\ne0\), use \(c_c(J)=\sum_{d\mid(c,J)}d\mu(c/d)\). Since there are only finitely many divisors of \(J\), absolute convergence permits reindexing:

\[
\mathcal R_J(t)=\sum_{d\mid |J|}\sum_{k\ge1}\frac{\mu(k)}k
 [\cos(t/(dk))-1].
\tag{B3}
\]

For \(x=|t|/d\), the terms \(k\le\max(1,x)\) are bounded by a harmonic sum, and the remaining terms by \(x^2\sum k^{-3}\). Consequently

\[
|\mathcal R_J(t)|\le C\sum_{d\mid|J|}\log(2+|t|/d)
\le C d(|J|)\log(2+|t|).
\tag{B4}
\]

For \(J=0\), the coefficient is \(c_c(0)=\phi(c)\). The identity \(\phi(c)/c=\sum_{d\mid c}\mu(d)/d\) gives

\[
A(X):=\sum_{c\le X}\frac{\phi(c)}c
=\frac{6}{\pi^2}X+O(\log(2+X)).
\tag{B5}
\]

Indeed, exchange the finite divisor sum and replace \(\lfloor X/d\rfloor\) by \(X/d+O(1)\). The error is a harmonic sum, while the tail of \(\sum\mu(d)/d^2=1/\zeta(2)\) contributes \(O(1)\).

Put \(f_t(x)=\cos(t/x)-1\). For \(t\ge1\), split the sum and its comparison integral at \(X=\sqrt t\). The two initial pieces are \(O(X)\), since \(\phi(c)/c\le1\) and \(|f_t|\le2\). On the tail, Stieltjes integration using (B5), \(|f'_t(x)|\le t/x^2\), and the vanishing boundary term at infinity gives an error

\[
O\!\left(\log(2+X)+t\int_X^\infty\frac{\log(2+x)}{x^2}\,dx\right)
=O(\sqrt t\log(2+t)).
\]

Finally,

\[
\frac6{\pi^2}\int_0^\infty[\cos(t/x)-1]dx
=\frac{6t}{\pi^2}\int_0^\infty\frac{\cos u-1}{u^2}du
=-\frac{3t}{\pi}.
\]

The last integral follows by integration by parts and the Abel evaluation \(\int_0^\infty e^{-su}\sin u\,du/u=\arctan(1/s)\). For \(0\le t\le1\), the quadratic cosine bound directly gives \(\mathcal R_0(t)=O(t^2)\), which supplies the same stated error. Hence

\[
\mathcal R_0(t)=-\frac{3|t|}{\pi}
+O\!\left(\sqrt{|t|}\log(2+|t|)\right).
\tag{B6}
\]

In particular, (B2) at \(J=0\) has \(t_+=4\pi\sqrt{eE}\), \(t_-=0\), so

\[
Q_{00}(e,E)=-12\sqrt{eE}
+O\!\left((eE)^{1/4}\log(2+eE)\right).
\tag{B7}
\]

All constants in (B4), (B6), and (B7) are absolute.

### Packet estimate

Keep the preceding notation and baseline sequence: \(a=100K/31\to\infty\), \(b=\kappa a\), \(\kappa\in[1/400,1/200]\),

\[
S_a=4\pi a\sqrt\kappa,\qquad
A_\kappa=\tfrac12(1-e^{-2\pi\sqrt\kappa})^2.
\]

Let \(\nu_a\) be the actual low continuum source after subtracting the complete Poincaré completions of the prescribed low theta atoms. Retain its exact scalar moment

\[
m_a=\int_0^b\sqrt E\,d\nu_{a,0}(E)=\langle g_b,\rho_L\rangle.
\tag{B8}
\]

The positive exact vacuum packet is (A1)–(A2), and (A3) gives

\[
\|\nu_a-\nu^{[1]}\|_{\rm TV}
\le C a^L e^{S_a/2}.
\tag{B9}
\]

We record the weighted bound needed to avoid a generic \(a^\epsilon\) divisor loss. On the central region \(E\ge b/2\), \(|J|\le E/2\), the concavity estimate from (P1) and the weight \(\sqrt{E^2-J^2}\asymp a\) imply

\[
\nu^{[1]}_J\{E\ge b/2,\ |J|\le E/2\}
\le \frac{C e^{S_a}}a e^{-\gamma J^2/a}
\tag{B10}
\]

with fixed \(\gamma>0\), uniformly in \(\kappa\). The energy factor is integrable because the numerator is bounded by \(C e^{S_a-\lambda(b-E)-\gamma J^2/a}\), with fixed \(\lambda>0\).

The complementary region has total variation at most a polynomial in \(a\) times \(e^{S_a-\delta a}\), for fixed \(\delta>0\). For \(E<b/2\), this follows from the rate \(4\pi\sqrt{aE}\le S_a/\sqrt2\). For \(E\ge b/2\), \(|J|>E/2\), the quadratic spin loss in the concavity inequality is at least a fixed multiple of \(a\). The endpoint weights cost only a polynomial. More explicitly, the mean-value theorem gives \(D_a(x)\le Cx e^{2\pi\sqrt{ax}}\), so the packet density is bounded by a fixed multiple of \(\sqrt{E^2-J^2}\) times the exponential. This is integrable even at the scalar origin and every nonzero-spin edge.

The elementary divisor bound \(\sum_{n\le X}d(n)\le X(1+\log X)\), followed by partial summation or dyadic decomposition, gives

\[
\sum_{n\ge1}d(n)e^{-\gamma n^2/a}
=O(\sqrt a\log(2+a)).
\tag{B11}
\]

Combining (B10), (B11), and the exponentially smaller complement therefore yields

\[
\sum_{J\ne0}d(|J|)\|\nu^{[1]}_J\|_{\rm TV}
\le C\frac{e^{S_a}}{\sqrt a}\log(2+a),
\qquad
\|\nu^{[1]}_0\|_{\rm TV}\le C\frac{e^{S_a}}a.
\tag{B12}
\]

### Actual first action

Fix \(\eta_1>0\) and take \(0\le e\le\eta_1a\). Since \(|t_\pm|\le C a\), (B2), (B4), and (B12) bound all nonzero input spins together by

\[
\left|\sum_{J\ne0}\int Q_{0J}(e,E)d\nu^{[1]}_J(E)\right|
\le C\frac{e^{S_a}}{\sqrt a}[\log(2+a)]^2.
\tag{B13}
\]

For the scalar input, (B7) and \(E\le b\) give

\[
\left|\int Q_{00}(e,E)d\nu^{[1]}_0(E)
+12\sqrt e\int\sqrt E\,d\nu^{[1]}_0(E)\right|
\le C\frac{e^{S_a}}{\sqrt a}\log(2+a).
\tag{B14}
\]

This includes all scalar input energies, not only the central strip. The actual-source replacement is exponentially negligible: on these input/output ranges, (B4) and the crude divisor bound make every scalar-output kernel coefficient polynomial in \(a\), and \(\sqrt{eE}=O(a)\). Thus (B9) changes the left-hand sides of (B13)–(B14), combined with the exact moment in (B8), by at most \(C a^{L+2}e^{S_a/2}\).

Consequently the actual full canonical first action satisfies

\[
\boxed{
q_{K\nu_a,0}(e)=-12\sqrt e\,m_a
+O\!\left(\frac{e^{S_a}}{\sqrt a}[\log(2+a)]^2\right),
\qquad 0\le e\le\eta_1a.
}
\tag{B15}
\]

The constants may depend on \(\eta_1\) and the fixed compact \(\kappa\) interval, but not on the output energy or the allowed large \(a\). The scalar threshold atom is excluded from both sides.

The retained source moment (P2) states \(m_a\sim A_\kappa e^{S_a}/(2\pi\sqrt a)\). Therefore, for \(\eta\) in any compact subinterval of \((0,\infty)\),

\[
\boxed{
\frac{q_{K\nu_a,0}(\eta a)}{e^{S_a}}
\longrightarrow-\frac{6A_\kappa\sqrt\eta}{\pi}.
}
\tag{B16}
\]

The convergence is uniform on such output intervals. Thus the actual full first action is strictly negative on every fixed macroscopic scalar interval for sufficiently large \(a\). Choosing \(\eta\ge\kappa\) makes the output exterior to the canceled band. In particular, the full \(K\)-action cannot obey a fixed exponential improvement over \(e^{S_a}\) uniformly even in this scalar sector.

The rank-one-corrected kernel \(R=K+12|g\rangle\langle g|\) instead obeys

\[
\boxed{
q_{R\nu_a,0}(e)
=O\!\left(\frac{e^{S_a}}{\sqrt a}[\log(2+a)]^2\right),
\qquad 0\le e\le\eta_1a.
}
\tag{B17}
\]

This is a uniform all-denominator cancellation in one application of the actual Gram kernel. In the fixed scalar boundary strip \(e=b-t\), with bounded \(t\ge0\), (P1) and (B17) also give \((P_b\rho_L)_0(e)/\rho_{L,0}(e)\to1\) uniformly in weighted coordinates, using the continuous boundary value at \(t=0\). It gives no estimate for \(P_b^{-1}\rho_L\), the threshold quotient, or the exterior continuum after solving the low-band equation. In particular, a sign for the first \(K\)-action cannot be used as the sign of that solved response. The physical nonzero-spin edge \(e=j\sim b\) remains unresolved.

### Scalar-anchor consequence

Kernel reciprocity and (B2), (B4), (B7) also give, for each fixed \(j\ne0\),

\[
Q_{j0}(e,M)=O_j(\log(2+Me)),\qquad
Q_{00}(e,M)=-12\sqrt{eM}
+O((eM)^{1/4}\log(2+eM)).
\tag{B18}
\]

On any fixed compact output-energy interval in the corresponding physical sector, division by \(\sqrt M\) supplies respective large-anchor errors \(O_j(M^{-1/2}\log M)\) and \(O(M^{-1/4}\log M)\). These are explicit local rates for the existing large-scalar-input limit; no numerical anchor threshold is inferred.

## Full first action at fixed nonzero output spin

The full first action on the actual low continuum source is \(O_j(e^{S_a}a^{-1/4})\) at every fixed nonzero output spin, uniformly on compact macroscopic energy intervals. The proof below includes all input spins, every denominator and the continued zeroth coefficient. The output spin is fixed before the large-central-charge limit.

### Statement and reduction

Let \(a=100K/31\to\infty\), \(b=\kappa a\), and \(\kappa\in[1/400,1/200]\). Retain \(S_a,A_\kappa,\lambda_\kappa,\gamma_\kappa\) from (P1), and the actual low measure \(\nu_a\). Fix \(j\in\mathbb Z\setminus\{0\}\) and \(0<\eta_0<\eta_1<\infty\). Then, uniformly for \(\eta_0a\le e\le\eta_1a\),

\[
q_{K\nu_a,j}(e)=O_{j,\eta_0,\eta_1}(e^{S_a}a^{-1/4}).
\tag{C1}
\]

For sufficiently large \(a\), all these outputs are physical. The implicit constant is uniform in the stated compact \(\kappa\) interval. Since the rank-one term has only scalar output, (C1) is also the bound for \(q_{R\nu_a,j}\), where \(R=K+12|g\rangle\langle g|\).

Put

\[
X=\sqrt a,\quad W(s)=e^{-\gamma_\kappa s^2},\quad
M_a=\frac{A_\kappa e^{S_a}}{b\lambda_\kappa}
=\frac{A_\kappa e^{S_a}}{2\pi\sqrt\kappa\,a},
\quad T=4\pi\sqrt{be},\quad \alpha=\sqrt{e/b}.
\tag{C2}
\]

First we justify a polynomially accurate Gaussian reduction. This is different from using a local Gaussian to infer an exponentially canceled Fourier integral.

On \(\Omega_a=\{b/2\le E\le b,\ |J|\le E/2\}\), write \(t=b-E\), \(z=J/\sqrt a\), and introduce the measure

\[
d\nu^G_J(E)=\frac{A_\kappa e^{S_a}}b
 e^{-\lambda_\kappa t-\gamma_\kappa J^2/a}\,dE,
\qquad (E,J)\in\Omega_a,
\]

extended by zero elsewhere. Then

\[
\|\nu_a-\nu^G\|_{\rm TV}=O(e^{S_a}a^{-3/2}).
\tag{C3}
\]

Here is an explicit domination proving (C3). On \(\Omega_a\), the exact vacuum packet from (A1)–(A2) differs from this model density by at most

\[
\frac{C e^{S_a}}{ba}
 e^{-\lambda_\kappa t-\gamma_\kappa z^2}(1+t^2+z^4).
\]

Indeed, expand \(2\pi\sqrt a[\sqrt{b-t+J}+\sqrt{b-t-J}]\). Relative to \(S_a-\lambda_\kappa t-\gamma_\kappa z^2\), its remainder is nonpositive, and its magnitude is bounded by \(C(t^2+tz^2+z^4)/a\). Thus \(|e^{\rm remainder}-1|\) is bounded by the same polynomial divided by \(a\). The product of the two vacuum-null factors has relative error bounded by \(C(1+t+z^2)/a\): the linear \(J/a\) terms cancel between the \(E+J\) and \(E-J\) factors, leaving the even quadratic term. The relative error of \(b/\sqrt{E^2-J^2}\) obeys the same bound. To see that the discarded negative hyperbolic exponential is harmless, use the exact identity

\[
D_a(v)=\tfrac12e^{2\pi\sqrt{av}}
(1-e^{-2\pi(\sqrt a-\sqrt{a-2})\sqrt v})
(1-e^{-2\pi(\sqrt a+\sqrt{a-2})\sqrt v}).
\]

Here \(v=E\pm J\ge b/4\), so its last factor is \(1+O(e^{-\delta a})\), uniformly. Integrating the displayed error in \(t\) and summing its Gaussian polynomial in \(J/\sqrt a\) gives \(O(e^{S_a}a^{-3/2})\). The complement of \(\Omega_a\) has polynomial times \(e^{S_a-\delta a}\) variation by the same endpoint bounds used in (B10)–(B12). Finally (A3) changes the exact packet to \(\nu_a\) by polynomial times \(e^{S_a/2}\), which is smaller than the claimed error.

On the physical low input band, the accepted joint zeta and higher-order kernel bounds give \(|Q_{jJ}(e,E)|\le C_j a\). Thus (C3) changes the first action by \(O_j(e^{S_a}/\sqrt a)\). On \(\Omega_a\), termwise differentiation of the normally convergent higher-order series also gives

\[
|\partial_E Q_{jJ}(e,E)|
\le C_j\sum_{c\ge1}\frac1c\min(1,a/c)
\le C_j\log(2+a).
\tag{C4}
\]

For this estimate, each phase derivative is \(O(1/c)\), and its sine is bounded by \(\min(1,Ca/c)\). The zeroth coefficient is independent of \(E\). Consequently replacing \(E\) by \(b\) in the action against \(\nu^G\) costs \(O_j(e^{S_a}\log(2+a)/\sqrt a)\). Its integrated mass in a fixed spin is \(M_aW(J/X)\), up to exponentially small errors: for \(|J|\le b/4\) the missing energy tail starts at \(t=b/2\), and larger \(|J|\) already have an exponential Gaussian loss.

At \(E=b\), the two cosine-product phases are

\[
p_\pm(J)=2\pi[\sqrt{(b+J)(e+j)}\pm\sqrt{(b-J)(e-j)}].
\]

A first-order expansion of the square roots, with its quadratic remainder, yields

\[
|p_+(J)-T|+
|p_-(J)-(2\pi\alpha J+2\pi j/\alpha)|
\le C_j(1+J^2/a),\qquad |J|\le b/2.
\tag{C5}
\]

For real \(P,Q\), the elementary Kloosterman bound and the mean-value theorem give

\[
\sum_{c\ge1}\frac{|S(j,J;c)|}c
|\cos(P/c)-\cos(Q/c)|
\le C|P-Q|[1+\log(2+|P|+|Q|)].
\]

Split at \(c=\max(1,|P|+|Q|)\); on the tail the sine contributes another factor \((|P|+|Q|)/c\). Since all phases in (C5) are \(O_j(a)\), the Gaussian average of their error costs another \(O_j(e^{S_a}\log(2+a)/\sqrt a)\). After this linearization, the Gaussian can be extended over every integer \(J\): the model kernel is bounded by a constant times \(|jJ|+T+|2\pi\alpha J+2\pi j/\alpha|\), so its added tail has exponential loss.

We have therefore established the exact full-action reduction

\[
q_{K\nu_a,j}(e)
=M_a\left[2\sum_{J\ne0}Z_{j,J}(1/2)W(J/X)
+H_j(X,T,\alpha)\right]
+O_j\!\left(\frac{e^{S_a}\log(2+a)}{\sqrt a}\right),
\tag{C6}
\]

where

\[
H_j=\sum_{J\in\mathbb Z}W(J/X)
\sum_{c\ge1}\frac{S(j,J;c)}c
\left[\cos(T/c)+\cos((2\pi\alpha J+2\pi j/\alpha)/c)-2\right].
\]

The higher-order sum is absolutely convergent, including after summation against the Gaussian. The continued zeroth coefficient is displayed separately, not dropped.

### Central coefficient

The smoothly weighted continued central coefficient satisfies

\[
\left|\sum_{J\ne0}Z_{j,J}(1/2)W(J/X)\right|\le C_{j,W}X^{3/2}.
\tag{C7}
\]

Let \(F_j=\mathcal P_{|j|,j}\) be the smooth auxiliary completion of the [fixed-input estimate](spinning-seed-route.md#fixed-input-spin-estimate). Its cusp bound and modular reduction imply \(\sup_x|F_j(x+i/N)|\le C_j\sqrt N\) for \(N\ge1\). Its exact nonzero Fourier coefficient is

\[
\widehat F_j(n;y)
=\mathbf1_{n=j}\sqrt y e^{-2\pi|j|y}
+2\sqrt y Z_{n,j}(1/2)K_0(2\pi|n|y)+H_{n,j}(y),
\tag{C8}
\]

with \(H_{n,j}\) the complete higher-order inverse, \(\sqrt y\int_{|n|}^\infty Q^{(\ge1)}_{n,j}(E,|j|)e^{-2\pi yE}dE/\sqrt{E^2-n^2}\). The bound \(|Q^{(\ge1)}_{n,j}|\le C_j\sqrt E\) gives \(|H_{n,j}(1/N)|\le C_j\) whenever \(N/2\le|n|\le2N\), by setting \(E=Nt\).

Choose a smooth annular partition \(\sum_{N=1,2,4,\ldots}\chi(|n|/N)=1\) for every \(n\ne0\), with \(\chi\) supported on \([1/2,2]\). Put

\[
m_{N,X}(\xi)=\frac{\chi(|\xi|)W(N\xi/X)}{K_0(2\pi|\xi|)},\qquad
P_{N,X}(x)=\sum_n m_{N,X}(n/N)e^{-2\pi inx}.
\]

For every \(L>0\), Poisson summation and two integrations by parts give

\[
\|P_{N,X}\|_{L^1(\mathbb R/\mathbb Z)}
+\|m_{N,X}\|_\infty
\le C_{W,L}(1+N/X)^{-L}.
\tag{C9}
\]

Division by \(K_0\) occurs only on a fixed annulus, where it is positive and smooth. The inverse Fourier \(L^1\) norm is bounded by \(C(\|m\|_1+\|m''\|_1)\); the Schwartz seminorms give the stated decay. The multiplier's zero Fourier mode is exactly zero, so scalar threshold and continuum terms do not enter (C8).

Pairing (C8) with this multiplier gives an \(O_j(\sqrt N)\) auxiliary-function term, an \(O_j(N)\) complete higher-order remainder, and an \(O(N^{-1/2})\) direct-seed term, each with the same decay in \(N/X\). Undoing \(2/\sqrt N\), and using zeta reciprocity, gives

\[
\left|\sum_{n\ne0}Z_{j,n}(1/2)\chi(|n|/N)W(n/X)\right|
\le C_{j,W,L}N^{3/2}(1+N/X)^{-L}.
\tag{C10}
\]

The dyadic sum is \(O(X^{3/2})\) for \(L>3/2\), proving (C7). All regrouping is allowed by the accepted pointwise estimate \(Z_{j,n}=O_j(|n|)\) and Schwartz decay. The full higher-order auxiliary remainder is the source of the \(X^{3/2}\) loss; the argument does not assume a conjectural central zeta estimate.

### Reciprocal higher-order sum

Write \(e(x)=e^{2\pi i x}\), and use

\[
S(j,J;c)=\sum_{r\bmod c}^{*}e\!\left(\frac{j\bar r+Jr}{c}\right),
\]

with the usual value \(S(j,J;1)=1\). Fix a nonzero integer \(j\), \(\gamma>0\), \(0<\alpha _0\leq\alpha _1<\infty\), and \(C_T<\infty\). Suppose \(X\geq2\), \(\alpha\in[\alpha _0,\alpha _1]\), \(V=2\pi/\alpha\), and \(|T|\leq C_TX^2\). Then

\[
\begin{split}
H_j(X,T,\alpha)
={}&\sum_{J\in\mathbb Z}e^{-\gamma J^2/X^2}
\sum_{c\geq1}\frac{S(j,J;c)}c\\
&\quad\times\left[
\cos(T/c)+\cos\!\left(\frac{2\pi\alpha J+Vj}{c}\right)-2
\right]
=O_{j,\gamma,\alpha _0,\alpha _1,C_T}\!\left(X\log^2(2X)\right).
\end{split}
\tag{C11}
\]

The original double sum is absolutely convergent. The estimate is uniform in the displayed \(T,\alpha\) ranges, including values where \(\alpha\) is an integer. In particular, it applies when \(T\asymp X^2\).

#### Absolute convergence and Poisson identity

The elementary bounds \(|S(j,J;c)|/c\leq1\) and

\[
|\cos z-1|\leq \min(2,z^2/2)
\]

show that the sum of the absolute values of the summands at fixed \(J\) is at most

\[
C\bigl(1+|T|+|J|+|j|\bigr).
\]

Its Gaussian-weighted sum over \(J\) is finite. This argument remains valid if the finite sum defining \(S\) is expanded before taking absolute values.

Set \(\beta=\pi^2/\gamma\) and \(C_\gamma=\sqrt{\pi/\gamma}\). At each fixed denominator, Gaussian Poisson summation gives

\[
\sum_{J\in\mathbb Z}e^{-\gamma J^2/X^2}e(\xi J)
=C_\gamma X\sum_{k\in\mathbb Z}e^{-\beta X^2(k+\xi)^2}.
\tag{C12}
\]

Apply this to the three frequencies and put \(n=ck+r\). Then

\[
H_j=C_\gamma X(A+B),
\tag{C13}
\]

where

\[
A=\sum_{c\geq1}\frac1c
\sum_{\substack{n\in\mathbb Z\\(n,c)=1}}
e(j\bar n/c)e^{-\beta X^2n^2/c^2}
\bigl(\cos(T/c)-1\bigr)
\tag{C14}
\]

and

\[
\begin{split}
B={}&\sum_{c\geq1}\frac1c
\sum_{\substack{n\in\mathbb Z\\(n,c)=1}}e(j\bar n/c)h_{n,c},\\
h_{n,c}={}&\frac12e^{iVj/c}e^{-\beta X^2(n+\alpha)^2/c^2}
+\frac12e^{-iVj/c}e^{-\beta X^2(n-\alpha)^2/c^2}
-e^{-\beta X^2n^2/c^2}.
\end{split}
\tag{C15}
\]

These identities initially hold with a finite denominator cutoff. In (C14), the terms with \(n\ne0\) are absolutely summable because

\[
\sum_{n\ne0}e^{-\beta X^2n^2/c^2}\leq C_\beta c/X
\]

and \(\sum_c|\cos(T/c)-1|<\infty\). The proof below shows absolute summability in (C15) with the three terms grouped as the single bracket \(h_{n,c}\). Thus both cutoff limits in (C13) exist and can be rearranged as used below. The term \(n=0\) occurs only for \(c=1\), and contributes \(O(1)\) to each of \(A,B\). It will henceforth be omitted.

#### Reciprocity and the oscillatory branch

Fix \(n\ne0\), put \(q=|n|\), \(L=Xq\), and \(\kappa_n=2\pi j/n\). For \((n,c)=1\), elementary modular-inverse reciprocity gives

\[
e(j\bar n/c)=e(-j\bar c/n)e(j/(nc)).
\tag{C16}
\]

Here a modular inverse of \(c\) modulo \(|n|\) can be used in the signed denominator \(n\). Define, for positive integers \(c\),

\[
w_n(c)=\mathbf1_{(c,q)=1}e(-j\bar c/n),
\qquad
\mu_n=\frac{c_q(j)}q.
\tag{C17}
\]

The sequence \(w_n\) has period \(q\); its mean is \(\mu_n\), since inversion permutes the reduced residue classes and the Ramanujan sum \(c_q(j)\) is real. This includes \(q=1\), with the modular phase understood as one. Consequently

\[
\left|\sum_{1\leq c\leq y}w_n(c)-\mu_n y\right|\leq2q
\qquad(y\geq0).
\tag{C18}
\]

Also, at fixed nonzero \(j\),

\[
|c_q(j)|\leq\sum_{d\mid(q,j)}d\leq\sigma_1(|j|).
\tag{C19}
\]

The \(n\)-summand of \(A\) is \(\sum_{c\geq1}w_n(c)f_n(c)\), where

\[
f_n(c)=\frac1c e^{i\kappa_n/c}e^{-\beta L^2/c^2}
\bigl(\cos(T/c)-1\bigr).
\]

This smooth function vanishes at both endpoints of \((0,\infty)\), and its derivative is integrable. Partial summation using (C18) therefore gives

\[
\sum_{c\geq1}w_n(c)f_n(c)
=\mu_n I_n+O\!\left(q\int_0^\infty|f_n'(c)|\,dc\right),
\qquad I_n=\int_0^\infty f_n(c)\,dc.
\tag{C20}
\]

For the main term, use \(u=L/c\), \(r=|T|/L\), and \(\omega=\kappa_n/L\):

\[
I_n=\int_0^\infty e^{-\beta u^2}e^{i\omega u}
\bigl(\cos(ru)-1\bigr)\frac{du}{u}.
\]

The elementary split at \(u=1/r\) and \(u=1\), when \(r\geq1\), shows

\[
|I_n|\leq C_\beta
\begin{cases}
r^2,&0\leq r\leq1,\\
1+\log r,&r\geq1.
\end{cases}
\tag{C21}
\]

For \(r\leq1\), simply use \(|\cos(ru)-1|\leq r^2u^2/2\). Since \(r\leq C_TX/q\), (C19) and a split at \(q=C_0X\), with fixed \(C_0\geq\max(1,C_T)\), imply

\[
\begin{split}
\sum_{n\ne0}|\mu_n I_n|
&\leq C_j\sum_{q\leq C_0X}\frac{1+\log(C_0X/q)}q
+C_jX^2\sum_{q>C_0X}\frac1{q^3}\\
&=O_j\!\left(\log^2(2X)\right).
\end{split}
\tag{C22}
\]

In this and subsequent \(O_j\) notation, dependence on the fixed parameters in (C11) is suppressed.

For the discrepancy term, the same substitution gives exactly

\[
\int_0^\infty|f_n'(c)|\,dc
=\frac1L\int_0^\infty
\left|\frac{d}{du}\left[
ue^{-\beta u^2}e^{i\omega u}(\cos(ru)-1)
\right]\right|du.
\tag{C23}
\]

Differentiation of \(ue^{-\beta u^2}\) contributes at most \(C\min(r^2,1)\). Differentiation of the cosine contributes at most \(C\min(r^2,r)\), using \(|\sin(ru)|\leq\min(ru,1)\). Differentiation of the phase contributes at most \(C|\omega|\min(r^2,1)\). Since \(|\omega|=2\pi|j|/(Xq^2)\leq\pi|j|\), these bounds imply

\[
\int_0^\infty|f_n'(c)|\,dc
\leq\frac{C_j}{Xq}\min(r^2,r).
\tag{C24}
\]

The function \(s\mapsto\min(s^2,s)\) is increasing for \(s\geq0\). Hence

\[
\begin{split}
\sum_{n\ne0}q\int_0^\infty|f_n'(c)|\,dc
&\leq\frac{C_j}{X}\sum_{q\geq1}
\min\left(\frac{C_T^2X^2}{q^2},\frac{C_TX}{q}\right)\\
&=O_j\!\left(\log(2X)\right).
\end{split}
\tag{C25}
\]

Combining (C20), (C22), and (C25), and restoring the bounded \(n=0\) term, proves

\[
A=O_j\!\left(\log^2(2X)\right).
\tag{C26}
\]

#### Symmetric shifted branch

Choose a fixed integer \(N_0>2\alpha_1\). For the finitely many nonzero integers \(|n|\leq N_0\), the trivial bound is \(|h_{n,c}|\leq2\). Write \(\vartheta=Vj/c\) and \(G_\pm=e^{-\beta X^2(n\pm\alpha)^2/c^2}\), \(G_0=e^{-\beta X^2n^2/c^2}\). The cancellation can also be expressed as

\[
h_{n,c}=\frac12\left[e^{i\vartheta}(G_+-1)
+e^{-i\vartheta}(G_--1)\right]
-(G_0-1)+(\cos\vartheta-1).
\]

Using \(1-e^{-z}\leq z\) for \(z\geq0\) and \(1-\cos\vartheta\leq\vartheta^2/2\) gives

\[
|h_{n,c}|\leq C_j\min(1,X^2/c^2),
\qquad
\sum_{c\geq1}\frac{|h_{n,c}|}c
=O_j\!\left(\log(2X)\right).
\tag{C27}
\]

This bound is uniform in \(\alpha\), even if \(n+\alpha=0\) or \(n-\alpha=0\). In particular, no integral down to \(c=0\) is substituted for a resonant denominator sum.

For \(q=|n|>N_0\), set

\[
L=Xq,\qquad u=L/c,\qquad\delta=\alpha/n,
\qquad\theta=\frac{Vj}{Xq},
\]

and define

\[
F(\tau,u)=\exp\left[-\beta u^2(1+\tau\delta)^2+i\tau\theta u\right].
\]

Then \(h_{n,c}=[F(1,u)+F(-1,u)]/2-F(0,u)\). The exact second-difference identity is

\[
h_{n,c}=\frac12\int_{-1}^1(1-|\tau|)F_{\tau\tau}(\tau,u)\,d\tau,
\]

where

\[
F_{\tau\tau}=
\left\{\left[-2\beta\delta u^2(1+\tau\delta)+i\theta u\right]^2
-2\beta\delta^2u^2\right\}F.
\]

Because \(|\delta|<1/2\), \(|\delta|\leq C/q\), and \(|\theta|\leq C_j/q\), it follows that

\[
|h_{n,c}|\leq\frac{C_j}{q^2}\Psi(L/c),
\qquad
\Psi(u)=(u^2+u^4)e^{-\beta u^2/4}.
\tag{C28}
\]

The following elementary bound is uniform for \(L\geq1\):

\[
\sum_{c\geq1}\frac1c\Psi(L/c)\leq C_\beta.
\tag{C29}
\]

Indeed, for \(c>L\), use \(\Psi(L/c)\leq C(L/c)^2\) and sum \(L^2c^{-3}\). For \(c\leq L\), split into dyadic blocks \(2^k\leq L/c<2^{k+1}\). Each nonempty block has bounded harmonic mass \(\sum1/c\), while the supremum of \(\Psi\) on that block is summable over \(k\geq0\) because of Gaussian decay. Thus (C28) and (C29) imply

\[
\sum_{|n|>N_0}\sum_{c\geq1}\frac{|h_{n,c}|}c
\leq C_j\sum_{|n|>N_0}\frac1{n^2}=O_j(1).
\tag{C30}
\]

The coprimality restriction and phase in (C15) only decrease this absolute upper bound. Together with (C27) and the bounded \(n=0,c=1\) term, this proves

\[
B=O_j\!\left(\log(2X)\right)
\tag{C31}
\]

and establishes the asserted absolute convergence of the grouped Poisson sum. Finally, (C13), (C26), and (C31) yield (C11).

### Consequence

Equations (C6), (C7), and (C11), with \(M_a\asymp e^{S_a}/a\), give

\[
q_{K\nu_a,j}(e)
=O_j(e^{S_a}a^{-1/4})
+O_j(e^{S_a}a^{-1/2}[\log(2+a)]^2)
=O_j(e^{S_a}a^{-1/4}),
\tag{C32}
\]

which proves (C1). For a fixed boundary-strip width \(T_0\), (P1) gives \(\rho_{L,j}(b-t)\ge c_{j,T_0}e^{S_a}\) in weighted coordinates, uniformly for \(0\le t\le T_0\). Since \(P_b\rho_L=\rho_L+R_{LL}\rho_L\),

\[
\frac{(P_b\rho_L)_j(b-t)}{\rho_{L,j}(b-t)}
=1+O_{j,T_0}(a^{-1/4}),\qquad 0\le t\le T_0,
\tag{C33}
\]

using the continuous boundary value at \(t=0\). Together with the scalar result (B17), this gives the same conclusion on every fixed finite set of output spins.

The constants in (C1)–(C33) may depend on the chosen fixed nonzero spin. The following section extends the first-action and boundary-strip estimates uniformly through \(|j|\le L\sqrt a\). These first-action estimates alone do not control the full defect in Hilbert norm, the inverse response or its threshold quotient. The later [selected-cutoff corollary](#selected-cutoff-positive-tail) bounds the actual quotient and supplies a positive tail. The physical edge \(e=j\sim\kappa a\) and the sign of the solved continuum between the cutoff and that tail remain unresolved.

## Full first action through the Gaussian spin range

The rank-one-corrected first action is uniformly smaller than the packet scale throughout \(|j|\le L\sqrt a\), for each fixed \(L\). More precisely, fix \(L>0\), \(0<\eta_0<\eta_1<\infty\), \(\kappa\in[1/400,1/200]\), \(a=100K/31\to\infty\), and \(b=\kappa a\). For the actual low continuum \(\nu_a\), after subtracting the complete Poincaré completions of the prescribed low theta atoms, one has

\[
\boxed{
|q_{K\nu_a,j}(e)|=|q_{R\nu_a,j}(e)|
\le C_L e^{S_a}a^{-1/4}\log(2+a),
\quad 1\le |j|\le L\sqrt a,
\quad \eta_0a\le e\le\eta_1a.
}
\tag{D1}
\]

Output spins are integers. Constants may also depend on the fixed energy and \(\kappa\) intervals. The scalar output of \(R=K+12gg^*\) satisfies the stronger bound (B17), so the bound in (D1) holds for the rank-one-corrected defect on the full range \(|j|\le L\sqrt a\). All input spins, all denominators and the continued zeroth coefficient are retained. The scalar threshold atom remains separate. The result concerns one action on the actual source, before applying an inverse.

### Uniform actual-source reduction

Put \(X=\sqrt a\), retain the packet constants from (P1), and set

\[
S_a=4\pi a\sqrt\kappa,\qquad
W_\kappa(s)=e^{-\gamma_\kappa s^2},\qquad
M_a=\frac{A_\kappa e^{S_a}}{b\lambda_\kappa}
=\frac{A_\kappa e^{S_a}}{2\pi\sqrt\kappa\,X^2}.
\tag{D2}
\]

For every integer \(j\) with \(1\le |j|\le LX\), and every \(\eta_0a\le e\le\eta_1a\), put

\[
T=4\pi\sqrt{be},\qquad \alpha=\sqrt{e/b},\qquad
\mathcal Z_j(X)=\sum_{J\ne0}Z_{j,J}(1/2)W_\kappa(J/X).
\]

Then the actual full first action satisfies

\[
q_{K\nu_a,j}(e)
=M_a[2\mathcal Z_j(X)+H_j(X,T,\alpha)]
+O_L\!\left(e^{S_a}\frac{\log(2X)}X\right),
\tag{D3}
\]

uniformly in all the stated variables. The suppressed constants may depend on the fixed energy and \(\kappa\) intervals. Here \(H_j\) is the complete absolutely convergent Gaussian higher-kernel sum in (C6) and (C11). Since \(j\ne0\), this is also the action of the rank-one-corrected kernel \(R\).

#### Weighted Gaussian approximation

Let \(\Omega_a=\{b/2\le E\le b,\ |J|\le E/2\}\), write \(t=b-E\), \(z=J/X\), and use the Gaussian measure from (C3):

\[
d\nu^G_J(E)=\frac{A_\kappa e^{S_a}}b
 e^{-\lambda_\kappa t-\gamma_\kappa J^2/X^2}\,dE
\quad\text{on }\Omega_a,
\]

extended by zero elsewhere. The strengthened error is

\[
\boxed{
\sum_J(1+|J|/X)\|\nu_{a,J}-\nu^G_J\|_{\rm TV}
\le C e^{S_a}X^{-3}.
}
\tag{D4}
\]

The proof of (C3) supplies, on \(\Omega_a\), the pointwise density error bound

\[
\frac{C e^{S_a}}{bX^2}
 e^{-\lambda_\kappa t-\gamma_\kappa z^2}(1+t^2+z^4).
\]

Multiplying by \(1+|z|\) still leaves an integrable Gaussian polynomial. The spin sum has size \(O(X)\), and the energy integral has size \(O(1)\), so the resulting variation is \(O(e^{S_a}X^{-3})\). The null-factor estimate here is for their product: the odd linear terms in \(J/a\) cancel between the two orientations. The endpoint and theta remainders from (C3) remain exponentially smaller even after the additional weight: all actual low input spins obey \(|J|\le b\), hence \(1+|J|/X\le1+\kappa X\). This proves (D4) without changing a global pointwise estimate into a moment estimate without justification.

The accepted full-kernel bound gives, uniformly on the physical input/output ranges,

\[
|Q_{jJ}(e,E)|\le C(|jJ|+\sqrt{eE})
\le C_LX^2(1+|J|/X).
\tag{D5}
\]

Therefore (D4) changes the actual first action by \(O_L(e^{S_a}/X)\). This is precisely where the weighted input-spin moment is needed: replacing \(|jJ|\) by the worst-case bound \(|j|b\) would lose a power of \(X\).

#### Uniform energy collapse and phase reduction

For sufficiently large \(a\), depending only on the fixed parameter bounds, \(e\ge2|j|\) throughout the output range. On \(\Omega_a\), also \(E\ge2|J|\). Thus the ratios

\[
\frac{e\pm j}{E\pm J}
\]

are bounded above and below by positive constants independent of the growing spin. The same remains true when \(E\) is increased to \(b\), keeping \(J\) fixed. Each differentiated cosine phase in the exact kernel is therefore \(O(1/c)\), and its sine is bounded by \(\min(1,CX^2/c)\). The normally convergent series gives

\[
|\partial_E Q_{jJ}(e,E)|
\le C\sum_{c\ge1}\frac1c\min(1,X^2/c)
\le C\log(2X).
\tag{D6}
\]

The continued zeroth coefficient is independent of energy. Since \(\int t\,d\nu^G=O(e^{S_a}/X)\), (D6) permits collapsing the input energy to \(b\) at cost \(O(e^{S_a}\log(2X)/X)\), uniformly in \(j\). The collapsed mass in spin \(J\) is \(M_aW_\kappa(J/X)\), up to the same exponentially small tails already identified in (C6). Even multiplication by \(|jJ|\), with \(|j|\le LX\), leaves these tails negligible.

At input energy \(b\), write

\[
p_\pm(J)=2\pi[\sqrt{(b+J)(e+j)}\pm\sqrt{(b-J)(e-j)}].
\]

For \(|J|\le b/2\), a Taylor expansion of \(\sqrt{(1+u)(1+v)}\), uniformly on \(|u|,|v|\le1/2\), gives

\[
\boxed{
|p_+(J)-T|+
|p_-(J)-(2\pi\alpha J+2\pi j/\alpha)|
\le C\frac{J^2+j^2}{a}.
}
\tag{D7}
\]

Indeed, the linear part is \(1+(u+v)/2\), with remainder \(O(u^2+v^2)\); use \(u=J/b\), \(v=j/e\), and \(\sqrt{be}\asymp a\). This proves (D7) without a fixed-spin Taylor constant. On the stated spin range, its Gaussian average is bounded by a constant depending only on \(L\).

The full-denominator cosine-difference bound from (C5),

\[
\sum_{c\ge1}\frac{|S(j,J;c)|}{c}
|\cos(P/c)-\cos(Q/c)|
\le C|P-Q|[1+\log(2+|P|+|Q|)],
\]

has an absolute constant. All phases in (D7) are \(O(X^2)\) on the truncated input range. Since

\[
\sum_J W_\kappa(J/X)\frac{J^2+j^2}{a}
\le C_L X,
\]

the phase reduction costs \(O_L(e^{S_a}\log(2X)/X)\). The resulting model has only real cosine phases for every integer \(J\), and its kernel is bounded by

\[
C\bigl(|jJ|+|T|+|2\pi\alpha J+2\pi j/\alpha|\bigr).
\]

Thus extending the Gaussian over \(|J|>b/2\) also has exponentially small error, uniformly for \(|j|\le LX\). The zeroth coefficient was never changed in this phase reduction. These estimates prove (D3).

### Uniform reciprocal sum

The reciprocal proof (C12)–(C31) extends uniformly to growing output spins. Fix \(C_*>0\), \(C_T\ge0\), and compact positive intervals for \(\gamma\) and \(\alpha\). With the notation of (C11), including \(V=2\pi/\alpha\), the full higher sum satisfies

\[
|H_j(X,T,\alpha)|\le C Xd(|j|)\log^2(2X),
\qquad X\ge2,\quad 1\le|j|\le C_*X,
\quad |T|\le C_TX^2.
\tag{D8}
\]

Here is a complete account of the changes in that proof. The Gaussian Poisson identities (C12)–(C15), the coprimality convention, and the bounded \(n=0,c=1\) term are unchanged. Absolute convergence before Poisson summation follows from the majorant \(C(1+|T|+|J|+|j|)e^{-\gamma J^2/X^2}\), since the finite Kloosterman sum can first be expanded and \(|S(j,J;c)|/c\le1\). The oscillatory branch after Poisson summation is absolutely summable as in (C14); convergence of the grouped shifted branch is checked below.

For \(n\ne0\), put \(q=|n|\). The signed reciprocity identity (C16), the mean \(c_q(j)/q\), and the discrepancy bound \(2q\) in (C18) are independent of \(j\). In the mean estimate (C22), retain the finite divisor formula rather than the fixed-spin bound (C19):

\[
\begin{aligned}
|c_q(j)|&\le\sum_{d\mid(q,|j|)}d,\\
\sum_{n\ne0}|\mu_n I_n|
&\le C\sum_{q\ge1}\frac1q
\sum_{d\mid(q,|j|)}d\,\Phi(C_TX/q)\\
&=C\sum_{d\mid|j|}\sum_{k\ge1}\frac1k
\Phi(C_TX/(dk))
\le C d(|j|)\log^2(2X),
\end{aligned}
\tag{D9}
\]

where \(\Phi(r)=r^2\) for \(r\le1\) and \(\Phi(r)=1+\log r\) for \(r\ge1\). To check the last step, for \(Y\le1\) the inner sum \(\sum k^{-1}\Phi(Y/k)\) equals \(Y^2\zeta(3)\). For \(Y>1\), its portion \(k\le Y\) is bounded by \(\sum_{k\le Y}k^{-1}[1+\log(Y/k)]=O(\log^2(2+Y))\), and its tail is \(Y^2\sum_{k>Y}k^{-3}=O(1)\). This gives the stated bound uniformly for \(Y=C_TX/d\).

For the discrepancy term, use exactly the scaled derivative in (C24), now observing

\[
|\omega|=\frac{2\pi|j|}{Xq^2}\le\frac{2\pi C_*}{q^2},
\qquad
\int_0^\infty|f_n'(c)|\,dc
\le\frac C{Xq}\min(r^2,r),
\qquad r=\frac{|T|}{Xq}.
\tag{D10}
\]

Indeed differentiation of \(ue^{-\beta u^2}\), the cosine, and \(e^{i\omega u}\) in (C24) contributes at most \(C\min(r^2,1)\), \(C\min(r^2,r)\), and \(C|\omega|\min(r^2,1)\), respectively. These give (D10) with no fixed-spin constant. Multiplying by the discrepancy \(2q\) and summing gives \(CX^{-1}\sum_{q\ge1}\min((C_TX/q)^2,C_TX/q)=O(\log(2X))\), by the split at a fixed multiple of \(X\) used in (C25).

For the shifted branch, choose a fixed integer \(N_0>2\alpha_1\). For \(0<|n|\le N_0\), write \(\vartheta=Vj/c\), \(G_\pm=e^{-\beta X^2(n\pm\alpha)^2/c^2}\), and \(G_0=e^{-\beta X^2n^2/c^2}\). The exact grouping is

\[
h_{n,c}=\tfrac12[e^{i\vartheta}(G_+-1)
+e^{-i\vartheta}(G_--1)]-(G_0-1)+(\cos\vartheta-1).
\]

Since \(j^2\le C_*^2X^2\), the quadratic bounds for all four differences give \(|h_{n,c}|\le C\min(1,X^2/c^2)\). Hence each such index contributes \(O(\log(2X))\) to \(\sum_{c\ge1}|h_{n,c}|/c\). This includes exact resonances \(n\pm\alpha=0\) and retains the discrete lower limit \(c=1\).

For \(q=|n|>N_0\), set \(u=Xq/c\), \(\delta=\alpha/n\), and \(\theta=Vj/(Xq)\) in the exact second-difference identity preceding (C28). Then

\[
|\delta|\le\alpha_1/q<1/2,\qquad
|\theta|\le\frac{2\pi C_*}{\alpha_0q},\qquad
|h_{n,c}|\le Cq^{-2}(u^2+u^4)e^{-\beta_0u^2/4},
\quad \beta_0=\pi^2/\gamma_1.
\tag{D11}
\]

The explicit derivative \(F_{\tau\tau}\) used there proves this inequality, because both \(\delta\) and \(\theta\) are bounded by a fixed constant times \(q^{-1}\). The elementary dyadic estimate (C29) gives \(\sum_c c^{-1}(u^2+u^4)e^{-\beta_0u^2/4}\le C\), independently of \(Xq\). Thus the entire large-index shifted branch is absolutely bounded by \(C\sum_{q>N_0}q^{-2}\). Combining it with the finite indices and \(n=0,c=1\), one has

\[
A=O(d(|j|)\log^2(2X)+\log(2X)),\qquad
B=O(\log(2X)).
\tag{D12}
\]

The factor \(C_\gamma X\) in (C13) proves (D8). This audit covers both signs of \(n\), all denominators, the continued central coefficient's separate status, and every occurrence of growing \(j\) in the earlier proof.

### Auxiliary Weil remainder

#### Source and normalization

The primary research source [Blomer–Man, *Bounds for Kloosterman sums on GL(n)*, arXiv:2208.01295v2, 23 November 2023, page 1, equations (1.1)–(1.2)](https://arxiv.org/pdf/2208.01295v2) was directly inspected on 12 September 2026. Its equation (1.1) allows both parameters to be arbitrary integers and every positive integer modulus. Equation (1.2) states the classical Weil bound, complemented by Salié for powerful moduli:

\[
|S(m,m';c)|\le \tau(c)c^{1/2}(m,m',c)^{1/2}.
\tag{D13}
\]

The paper uses the phase \(e((md+m'\bar d)/c)\). The repository uses \(e((n\bar r+r)/c)\) for \(S(n,1;c)\); substituting \(d=\bar r\) identifies the conventions exactly. Since \((n,1,c)=1\),

\[
|S(n,1;c)|\le\tau(c)\sqrt c
\]

holds with no dependence on the sign or size of the integer \(n\). The modulus-one convention \(S(n,1;1)=1\) satisfies the same bound. This is a proven finite exponential-sum estimate, not a conjectural estimate at the central continuation parameter of a Kloosterman zeta function.

#### Complete higher-order numerator

Let \(E\ge |n|\) be the physical output energy, with \(n\in\mathbb Z\). For the input seed `(1,1)`, one of the two square roots in the exact cosine product is zero. The complete higher-order numerator is consequently

\[
Q^{(\ge1)}_{n,1}(E,1)
=2\sum_{c\ge1}\frac{S(n,1;c)}c
\left[\cos\!\left(\frac{2\pi\sqrt{2(E+n)}}c\right)-1\right].
\tag{D14}
\]

In particular, the subtraction of one and the factor two are retained. The continued zeroth coefficient is separate and is not included in (D14). Every argument is real, including for negative \(n\), because \(E+n\ge0\). At the negative-spin edge \(E=-n\), the complete expression vanishes exactly.

Using (D13), \(|\cos u-1|\le\min(2,u^2/2)\), and \(0\le E+n\le2E\), one obtains

\[
\left|Q^{(\ge1)}_{n,1}(E,1)\right|
\le C\sum_{c\ge1}\tau(c)c^{-1/2}
\min(1,E/c^2).
\tag{D15}
\]

The constants are absolute. For each fixed output \(E\), the original series and the majorant are absolutely convergent. Thus this step concerns the full summed bracket, not a finite denominator truncation or termwise continuation of a divergent series.

Here are elementary weighted divisor bounds sufficient to sum (D15). For \(Y\ge1\),

\[
D(Y):=\sum_{c\le Y}\tau(c)
=\sum_{d\le Y}\lfloor Y/d\rfloor
\le Y(1+\log Y).
\]

Partial summation for the first estimate and a dyadic split for the second give

\[
\sum_{c\le Y}\tau(c)c^{-1/2}
\le C Y^{1/2}\log(2+Y),
\qquad
\sum_{c>Y}\tau(c)c^{-5/2}
\le C Y^{-3/2}\log(2+Y).
\]

Indeed, the first sum is bounded by \(D(Y)Y^{-1/2}+\tfrac12\int_1^Y D(t)t^{-3/2}dt\). On the tail block \(2^kY<c\le2^{k+1}Y\), the second sum is at most \((2^kY)^{-5/2}D(2^{k+1}Y)\), and the resulting geometric-logarithmic series converges.

For \(E\ge1\), split (D15) at \(Y=\sqrt E\). Both pieces have size \(O(E^{1/4}\log(2+E))\). For \(0\le E\le1\), the quadratic estimate directly gives \(O(E)\), since \(\sum_c\tau(c)c^{-5/2}<\infty\). Therefore

\[
\boxed{
\left|Q^{(\ge1)}_{n,1}(E,1)\right|
\le C
\begin{cases}
E,&0\le E\le1,\\
E^{1/4}\log(2+E),&E\ge1,
\end{cases}
\qquad n\in\mathbb Z,\ E\ge|n|.}
\tag{D16}
\]

In particular the coarser bound \(C E^{1/4}\log(2+E)\) is valid throughout the physical region. The estimate is uniform in both signs and all sizes of \(n\); no fixed-output-spin constant is needed. The small-energy region only has scalar output, except its integer endpoints. More precisely, the same proof can use \(E+n\) in place of \(E\), preserving the exact negative-edge zero.

#### Annular Fourier remainder

Retain precisely the higher-order term in (C8):

\[
H_{n,1}(y)=\sqrt y\int_{|n|}^{\infty}
Q^{(\ge1)}_{n,1}(E,1)
\frac{e^{-2\pi yE}}{\sqrt{E^2-n^2}}dE,
\qquad n\ne0.
\]

For \(N\ge1\) and \(N/2\le|n|\le2N\), let \(v=|n|/N\in[1/2,2]\) and set \(E=Nt\). Since the nonempty annulus has \(|n|\ge1\), (D16) gives

\[
|H_{n,1}(1/N)|
\le C N^{-1/4}\int_v^\infty
\frac{t^{1/4}\log(2+Nt)e^{-2\pi t}}
{\sqrt{t^2-v^2}}dt.
\]

For \(N\ge1\), \(\log(2+Nt)\le\log(2+N)+\log(1+t)\). The remaining integrals, with either weight \(1\) or \(\log(1+t)\), are bounded uniformly for \(v\in[1/2,2]\): on \([v,v+1]\), the only singularity is bounded by a constant times \((t-v)^{-1/2}\); on \([v+1,\infty)\), the denominator is bounded below by \(t/\sqrt3\), and the exponential makes the integral finite. Hence

\[
\boxed{
|H_{n,1}(1/N)|\le C N^{-1/4}\log(2+N),
\qquad N/2\le|n|\le2N.}
\tag{D17}
\]

This uniform estimate includes positive and negative output indices and their lower integration endpoints. No scalar threshold or direct-seed term has been merged into \(H\). The central term remains exactly \(2\sqrt y Z_{n,1}(1/2)K_0(2\pi|n|y)\) in (C8).

### Central sum on arithmetic progressions

Fix \(s>1\), put \(q=1/(2s)\), and let \(W\) be Schwartz on the real line. In this subsection, \(\mathcal Z_j(X)\) denotes the weighted central sum with \(W\) in place of \(W_\kappa\). For \(X\ge1\) and every nonzero integer \(j\), one has

\[
\boxed{
\left|\sum_{J\ne0}Z_{j,J}(1/2)W(J/X)\right|
\le C_{s,W}\left[X|j|^{1-q}
+X^{5/4}|j|^{1/4}\log(2+|j|X)\right].
}
\tag{D18}
\]

In particular, for \(1\le|j|\le L X\), this is \(O_{s,W,L}(X^{2-q}+X^{3/2}\log(2+X))=O_{s,W,L}(X^{2-q})\). Constants can be uniform when the Gaussian parameter in \(W(t)=e^{-\gamma t^2}\) lies in a fixed compact subset of \((0,\infty)\).

#### Positive modular majorant

Let \(F_1=\mathcal P_{1,1}\) be the accepted smooth canonical auxiliary completion. The existing fixed-input proof gives \(|F_1(x+iy)|\le C\sqrt y\) on the standard fundamental domain, with its compact lower part absorbed in the constant. This bound includes its original scalar threshold and every continued Fourier coefficient.

Use the positive, absolutely convergent Eisenstein series

\[
\mathcal E_s(z)=\sum_{\Gamma_\infty\backslash\Gamma}(\Im\gamma z)^s,
\qquad s>1.
\]

On the standard domain, \(\mathcal E_s(z)\ge y^s\). Therefore modularity gives everywhere

\[
|F_1(z)|\le C\mathcal E_s(z)^q.
\tag{D19}
\]

The orbit sum also gives \(\mathcal E_s(x+iy)=y^s+O_s(y^{1-s})\) for \(y\ge1\), uniformly in \(x\). Indeed its terms with lower-left entry \(c\ne0\) are bounded by the unrestricted lattice sum \(y^s\sum_d[(cx+d)^2+c^2y^2]^{-s}\ll_s c^{1-2s}y^{1-s}\); summing over \(c\ge1\) converges for \(s>1\). Thus \(\mathcal E_s\ll_s y^s\) on the fundamental domain. Modular reduction to height \(Y\) has either \(Y=y\) or \(Y\le1/y\), so

\[
\mathcal E_s(x+iy)\le C_s\max(y,y^{-1})^s.
\tag{D20}
\]

#### Finite rational-shift average

For an integer \(m\ge1\), define

\[
(A_m f)(z)=\frac1m\sum_{r=0}^{m-1}f(z+r/m),
\quad
(T_m f)(z)=\frac1{\sqrt m}\sum_{ad=m}\sum_{r=0}^{d-1}f((az+r)/d).
\]

In these conventions,

\[
T_m\mathcal E_s=m^{s-1/2}\sigma_{1-2s}(m)\mathcal E_s.
\tag{D21}
\]

Here is a normalization check and proof. The finite determinant-\(m\) correspondence preserves modularity and commutes with the invariant Laplacian. The \(y^s\) coefficient of its action on the Eisenstein series is \(m^{-1/2}\sum_{ad=m}d(a/d)^s=m^{s-1/2}\sum_{d\mid m}d^{1-2s}\). Subtracting this coefficient times \(\mathcal E_s\) leaves a smooth modular Laplace eigenfunction, of eigenvalue \(s(1-s)<0\), that is \(O_{m,s}(y^{1-s})\) at the cusp, with the same differentiated decay. It lies in \(L^2\) and has finite Dirichlet energy. Integration by parts on a truncated fundamental domain, whose cusp boundary term tends to zero, would give its nonnegative Dirichlet energy equal to \(s(1-s)\) times its squared norm. Hence it vanishes. This proves (D21) without assuming a Fourier eigenvalue convention.

The \(a=1,d=m\) part of \(T_m\mathcal E_s(mz)\) is \(\sqrt m A_m\mathcal E_s(z)\). Positivity of every other term therefore implies

\[
A_m\mathcal E_s(z)
\le m^{s-1}\sigma_{1-2s}(m)\mathcal E_s(mz).
\tag{D22}
\]

Since \(\sigma_{1-2s}(m)\le\zeta(2s-1)\), Jensen's inequality applied to (D19) and (D22), followed by (D20), gives, whenever \(N\ge m/2\),

\[
\boxed{
\sup_x(A_m|F_1|)(x+i/N)
\le C_s\sqrt N\,m^{-q}.}
\tag{D23}
\]

For clarity, \(m/N\le2\), so \(\max(m/N,N/m)\le4N/m\). The right side before applying the power \(q\) is consequently at most \(C_s m^{s-1}(N/m)^s=C_sN^s/m\). This proof concerns a finite positive average at every fixed \(m,N\); no equidistribution theorem or passage to a growing horocycle is used.

#### Annular arithmetic progression

Fix \(m\ge1\) and \(Y>0\). We first prove

\[
\boxed{
\left|\sum_{\substack{n\ne0\\m\mid n}}Z_{1,n}(1/2)W(n/Y)\right|
\le C_{s,W}\left[
Ym^{-q}+\frac{Y^{5/4}}m\log(2+Y)\right].}
\tag{D24}
\]

Use the smooth annular partition from the retained central-coefficient proof: \(\sum_{N=1,2,4,\ldots}\chi(|n|/N)=1\) for \(n\ne0\), with \(\chi\) supported on \([1/2,2]\). Write

\[
M_{N,Y}(\xi)=\frac{\chi(|\xi|)W(N\xi/Y)}{K_0(2\pi|\xi|)},
\qquad
P_{N,Y}(x)=\sum_n M_{N,Y}(n/N)e^{-2\pi i n x}.
\]

For every fixed \(B>0\), the existing Poisson and two-derivative bound gives

\[
\|P_{N,Y}\|_{L^1(\mathbb R/\mathbb Z)}+
\|M_{N,Y}\|_\infty
\le C_{W,B}(1+N/Y)^{-B}.
\tag{D25}
\]

The reciprocal Bessel multiplier is evaluated only on the fixed annulus. To select \(m\mid n\), replace \(P_{N,Y}\) by \(A_mP_{N,Y}\). Pairing that multiplier with \(F_1(x+i/N)\), or moving the finite average to \(F_1\), yields an absolute bound

\[
C_{s,W,B}\sqrt N m^{-q}(1+N/Y)^{-B}
\tag{D26}
\]

by (D23) and (D25). If the annulus contains any nonzero multiple of \(m\), it necessarily has \(N\ge m/2\); otherwise its entire contribution vanishes. The zero Fourier mode of the multiplier is zero, so the scalar threshold and scalar continuum are annihilated exactly.

The exact nonzero Fourier coefficient is

\[
\widehat F_1(n;1/N)
=\mathbf1_{n=1}N^{-1/2}e^{-2\pi/N}
+2N^{-1/2}Z_{n,1}(1/2)K_0(2\pi|n|/N)
+H_{n,1}(1/N).
\tag{D27}
\]

The full Weil remainder bound (D17) proves

\[
|H_{n,1}(1/N)|\le C N^{-1/4}\log(2+N),
\qquad N/2\le|n|\le2N.
\tag{D28}
\]

It uses \(|S(n,1;c)|\le d(c)\sqrt c\) for every signed integer \(n\), all positive denominators, and the entire normally convergent higher bracket. It neither bounds nor discards the central term in (D27).

There are at most \(C N/m\) selected nonzero frequencies in the annulus. Thus their weighted higher remainder has absolute value at most \(C_{W,B}N^{3/4}m^{-1}\log(2+N)(1+N/Y)^{-B}\). The direct term is bounded by \(C_{W,B}N^{-1/2}(1+N/Y)^{-B}\), and can occur only if \(m=1\). Undoing \(2N^{-1/2}\) in (D27) and using \(Z_{n,1}=Z_{1,n}\) therefore gives

\[
\left|\sum_{\substack{n\ne0\\m\mid n}}Z_{1,n}(1/2)\chi(|n|/N)W(n/Y)\right|
\le C_{s,W,B}
\left[Nm^{-q}+\frac{N^{5/4}}m\log(2+N)\right]
(1+N/Y)^{-B}.
\tag{D29}
\]

The displayed auxiliary term absorbs the direct term when it occurs. Summing over dyadic \(N\ge1\), with \(B>2\), proves (D24). For \(Y\ge1\), split at \(N=Y\). For \(0<Y<1\), use \((1+N/Y)^{-B}\le(Y/N)^B\), obtaining bounds \(CY^B\), which are bounded by the stated \(Y\) and \(Y^{5/4}\) terms. All original weighted sums are absolutely convergent by the accepted pointwise bound \(Z_{1,n}=O(|n|)\), so annular decompositions are legitimate.

#### Selberg transfer

The exact finite divisor identity proved in the [joint arithmetic estimate](gapped-continuous-reference.md#joint-arithmetic-estimate) gives, at the canonical parameter,

\[
Z_{j,J}(1/2)=\sum_{d\mid(j,J)}Z_{1,jJ/d^2}(1/2).
\tag{D30}
\]

Take first \(j>0\). In the term indexed by \(d\mid j\), write \(J=dk\), \(m=j/d\), \(n=mk\), and \(Y=jX/d^2\). Then \(J/X=n/Y\), so (D24) applies. Summing its bounds over the finite divisor set gives

\[
\begin{aligned}
\sum_{d\mid j}Ym^{-q}
&=Xj^{1-q}\sum_{d\mid j}d^{q-2}
\le\zeta(2-q)Xj^{1-q},\\
\sum_{d\mid j}\frac{Y^{5/4}}m\log(2+Y)
&\le X^{5/4}j^{1/4}\log(2+jX)
\sum_{d\mid j}d^{-3/2}\\
&\le\zeta(3/2)X^{5/4}j^{1/4}\log(2+jX).
\end{aligned}
\tag{D31}
\]

This proves (D18) for positive \(j\). For negative \(j\), use \(Z_{-j,J}=Z_{j,-J}\) and replace \(W(t)\) by \(W(-t)\), whose relevant seminorms are the same. This is an arithmetic symmetry of the kernel, not an assumption on a physical spectrum. In the present application the Gaussian is even anyway.

#### Quantitative approach to the Eisenstein pole

The dependence on \(s\) can be made explicit. Put \(s=1+\epsilon\), \(0<\epsilon\le1\). The bound for \(F_1\) in (D19) has an absolute constant independent of \(s\): on the fundamental domain it only uses \(|F_1|\le C\sqrt y\) and \(\mathcal E_s\ge y^s\). The unrestricted lattice estimate proving (D20) has bounded Gamma/integral constants throughout \(1\le s\le2\); its only divergent sum is

\[
\sum_{c\ge1}c^{1-2s}=\zeta(1+2\epsilon)
\le1+(2\epsilon)^{-1}.
\]

The same estimate bounds \(\sigma_{1-2s}(m)\). Thus (D22) and (D20), before Jensen's power, give \(A_m\mathcal E_s\le C\epsilon^{-2}N^s/m\) for \(N\ge m/2\). Raising this to \(q=1/(2s)\) yields

\[
\sup_x A_m|F_1|(x+i/N)
\le C\epsilon^{-1/s}\sqrt N m^{-1/(2s)}
\le C\epsilon^{-1}\sqrt N m^{-1/(2s)}.
\tag{D32}
\]

All remaining constants in (D25)–(D31) are uniform for \(q\in[1/4,1/2)\): the multiplier estimate is independent of \(s\), the dyadic powers are fixed, and \(\zeta(2-q)\le\zeta(3/2)\). The proof consequently gives

\[
|\mathcal Z_j(X)|\le C_W\left[
\epsilon^{-1}X|j|^{1-1/(2(1+\epsilon))}
+X^{5/4}|j|^{1/4}\log(2+|j|X)\right].
\tag{D33}
\]

Choose \(\epsilon=1/\log(2+|j|X)\), which lies in \((0,1]\) for \(X\ge1\), \(|j|\ge1\). Since \(\epsilon\log|j|\le1\), the factor

\[
|j|^{1-1/(2(1+\epsilon))}
=\sqrt{|j|}\exp\!\left(\frac{\epsilon\log|j|}{2(1+\epsilon)}\right)
\le e^{1/2}\sqrt{|j|}.
\]

Therefore

\[
\boxed{
|\mathcal Z_j(X)|\le C_W\left[X\sqrt{|j|}
+X^{5/4}|j|^{1/4}\right]\log(2+|j|X).
}
\tag{D34}
\]

In particular \(\sup_{1\le|j|\le LX}|\mathcal Z_j(X)|\le C_{W,L}X^{3/2}\log(2+X)\). The Eisenstein parameter is always strictly greater than one; no value of the divergent series at its pole is substituted.

### Full action and boundary consequence

Combining the actual-source reduction (D3) and the complete higher estimate (D8) gives

\[
e^{-S_a}q_{R\nu_a,j}(e)
=\frac{A_\kappa}{\pi\sqrt\kappa\,X^2}\mathcal Z_j(X)
+O_L\!\left(\frac{d(|j|)\log^2(2X)}X\right),
\qquad 1\le |j|\le LX.
\tag{D35}
\]

The central quantity is independent of the macroscopic output energy \(e\). By (D34), it is \(O_L(X^{3/2}\log(2X))\), uniformly for the compact Gaussian parameter range generated by \(\kappa\).

The elementary bound \(d(n)\le C n^{1/4}\) suffices to absorb the higher term. Write \(n=\prod p^{r_p}\). For \(p\ge17\), \(r+1\le2^r\le p^{r/4}\). For each of the finitely many primes \(p<17\), \(\sup_{r\ge0}(r+1)p^{-r/4}<\infty\). Multiplying these finite constants proves the divisor bound. Therefore

\[
\frac{d(|j|)\log^2(2X)}X
\le C_LX^{-3/4}\log^2(2X)
\le C'_LX^{-1/2}\log(2X),
\tag{D36}
\]

since \(X^{-1/4}\log(2X)\) is bounded for \(X\ge2\). Equations (D34)–(D36) prove (D1). The scalar defect is \(O(e^{S_a}X^{-1}\log^2(2X))\) by (B17), and is absorbed in the same final bound. No conjectural estimate for a central Kloosterman zeta coefficient is used: the central estimate follows from positive Hecke averaging of the fixed smooth auxiliary completion, the finite-modulus Weil estimate for its normally convergent higher remainder, and the exact Selberg identity.

For every fixed boundary-strip width \(T_0\), (P1) is uniform on \(|j|\le L\sqrt a\), \(0\le t\le T_0\), and gives

\[
\rho_{L,j}(b-t)
=A_\kappa e^{S_a}e^{-\lambda_\kappa t-\gamma_\kappa j^2/a}
(1+o(1))\ge c_{L,T_0}e^{S_a}
\]

in weighted coordinates, for all sufficiently large \(a\). Choose the fixed macroscopic output-energy interval in (D1) to contain these strips uniformly in \(\kappa\). Since \(P_b\rho_L=\rho_L+R_{LL}\rho_L\),

\[
\boxed{
\sup_{\substack{|j|\le L\sqrt a\\0\le t\le T_0}}
\left|\frac{(P_b\rho_L)_j(b-t)}{\rho_{L,j}(b-t)}-1\right|
\le C_{L,T_0}a^{-1/4}\log(2+a)\longrightarrow0.
}
\tag{D37}
\]

Output spins in this supremum are integers, the scalar sector uses its separate rank-one cancellation, and \(t=0\) means the continuous boundary value. In particular, \(P_b\rho_L\) is positive on each such boundary strip for all sufficiently large \(a\).

This first-action estimate and positive boundary strip do not control the complete defect in Hilbert norm, \(P_b^{-1}\rho_L\), the threshold quotient, the physical edge \(e=|j|\asymp a\), or the solved exterior continuum. Microscopic scalar output lies outside the macroscopic energy range, and can retain the [separately established negative defect](low-band-kernel.md#microscopic-scalar-scale). No positive proportional-gap construction, discrete integer spectrum, or resolution of Conjecture C follows from (D1)–(D37).

## Positive thermal observable of the actual exterior

The exact threshold-compatible response admits a positive weighted observable whose value can be computed without estimating the inverse. This subsection concerns the prescribed preprocessed source at \(b=\kappa a\), \(\kappa\in[1/400,1/200]\), \(a=100K/31\to\infty\), with no independently growing reserve and with \(H_b\ne0\). The resulting weighted integral is positive. This is a diagnostic of the actual exterior response, not a proof that its continuum is pointwise positive.

### Exact response identity

At one fixed admitted cutoff, retain (S9) and write

\[
s=\rho-\lambda_b g,\qquad x=P_b^{-1}s_L,
\qquad q_H=s_H-R_{HL}x,\qquad R=Q+12gg^*.
\tag{E1}
\]

Let \(f\) be an ordinary exponentially decaying real full-spin thermal crossing null with scalar coordinate \(f_0(E)=O(E)\), \(Pf=0\) and \(\langle g,f\rangle=0\). Pairings use \(dE/w_j(E)\), retaining every physical endpoint \(E\ge|j|\). The null equation on the low band is \(P_bf_L+R_{LH}f_H=0\). Symmetry and the equation for \(x\) give

\[
\begin{aligned}
\langle f_H,q_H\rangle
&=\langle f_H,s_H\rangle-\langle R_{LH}f_H,x\rangle\\
&=\langle f_H,s_H\rangle+\langle P_bf_L,x\rangle\\
&=\langle f_H,s_H\rangle+\langle f_L,s_L\rangle
=\langle f,\rho\rangle.
\end{aligned}
\tag{E2}
\]

The last equality uses the full zero \(g\)-moment. This linear response identity is independent of the magnitude or sign of \(\lambda_b\).

The finite signed direct-seed list \((m_i,p_i)\) in equations (R19)–(R20) of the [exact source identity](low-band-kernel.md#exact-source-identity) satisfies \(\rho(z)=\sum_i m_iQ(z,p_i)\). Apply the signed spatial crossing functional defining \(f\) to the canonical completion of one seed \(p=(E,J)\). Its direct term, scalar threshold atom and ordinary continuum give

\[
\langle f,Q(\cdot,p)\rangle=-f(p)-c_Jf_0(0)=-f(p),
\qquad c_0=-1,\quad c_J=2d(|J|)\ (J\ne0).
\]

Thus the actual exterior continuum satisfies the exact finite formula

\[
\boxed{\langle f_H,q_H\rangle=-\sum_i m_i f(p_i).}
\tag{E3}
\]

The list consists of the vacuum four null rows, the two censored-pair rows, and negatives of the preprocessed low positive-energy theta atoms. The original threshold mass \(+6\) multiplies \(f_0(0)=0\). The original theta function has no continuum. Its surviving exterior atoms can instead be included in the observable: their evaluations cancel the preprocessing contribution because the full theta atom sum has zero crossing evaluation. The censored-pair direct atoms remain separate unless also included explicitly.

All exchanges in (E2)–(E3) are ordinary absolute integrals. At each fixed \(a,b\), the actual continuum has at most \(\exp(C_a\sqrt E)\) growth times polynomial factors, while \(f\) decays exponentially in \(E\), uniformly in spin. The compact correction contributes at most polynomial exterior growth with fixed finite coefficients, by the full joint bound \(|Q_{jJ}(e,E)|\le C(|jJ|+\sqrt{eE})\). At scalar zero the tested canonical output is \(O(E)\), and \(f_0=O(E)\). Nonzero-spin square-root endpoints are integrable. The scalar mass domain of \(x\) follows from its equation, as in (S7)–(S9); no bounded mass functional on the full Hilbert space is assumed. These estimates also justify the mixed form in (E2). For a censored input, (E3) follows from its actual canonical modular completion and ordinary thermal expansion, not from interchanging the pairing with a divergent spectral continuation.

### Positive test on the exterior cone

Fix \(y\in(1/2,3/4)\), put \(y_*=4/5\), and fix

\[
0<h<\beta-\alpha,\qquad \alpha=2\pi y,\quad \beta=8\pi/5.
\]

Use the positive normalized periodic Poisson kernel

\[
p_h(x)=\frac{\sinh h}{\cosh h-\cos(2\pi x)},\qquad -\tfrac12\le x\le\tfrac12,
\qquad \widehat p_h(j)=e^{-h|j|},\quad p_h(0)=\coth(h/2).
\tag{E4}
\]

The Fourier identity follows by summing \(1+2\sum_{j\ge1}e^{-hj}\cos(2\pi jx)\), an absolutely convergent geometric series. For \(S(x+iv)=x'_v+iY_v\), where \(x'_v=-x/(x^2+v^2)\) and \(Y_v=v/(x^2+v^2)\), define the exact crossing coordinates

\[
U_{v,j}(E)=\int_{-1/2}^{1/2}p_h(x)
\left[\sqrt v\,e^{-2\pi vE+2\pi ijx}
-\sqrt{Y_v(x)}e^{-2\pi Y_v(x)E+2\pi ijx'_v(x)}\right]dx.
\]

Reflection in \(x\) makes these coordinates real and even in \(j\). Let \(\tau(v)=U_{v,0}(0)\), and set

\[
f=U_y-\frac{\tau(y)}{\tau(y_*)}U_{y_*}.
\tag{E5}
\]

Every transformed height exceeds \(y_*\): for \(v\in[1/2,3/4]\) its minimum over the full period is at least \(12/13\), while for \(v=4/5\) it is \(80/89\). In particular \(\tau(y_*)<0\). The [thermal null identity](low-band-kernel.md#two-fixed-thermal-crossing-nulls), or the direct modular calculation used in (E3), gives \(f_0(0)=0\), \(Af=0\) and \(Pf=0\). Each thermal point has scalar half moment

\[
\sqrt v\int_0^\infty E^{-1/2}e^{-2\pi vE}dE=1/\sqrt2,
\]

so its crossing difference has zero \(g\)-moment. The periodic Poisson kernel is smooth, positive and bounded. The exponential energy decay, scalar zero and physical endpoint estimates therefore give the same ordinary full-spin null domain, without requiring compact angular support.

The direct Fourier transform and the uniform transformed-height bound give, on the entire physical cone,

\[
f_j(E)=\sqrt y\,e^{-\alpha E-h|j|}+\mathcal E_j(E),
\qquad |\mathcal E_j(E)|\le C_{y,h}e^{-\beta E}.
\tag{E6}
\]

Since \(|j|\le E\), the leading term is at least \(\sqrt y\,e^{-(\alpha+h)E}\). The positive gap \(\beta-\alpha-h\) consequently supplies a fixed \(B_0(y,h)\) such that

\[
\boxed{f_j(E)\ge\tfrac12\sqrt y\,e^{-\alpha E-h|j|}>0
\quad\text{for every integer }j\text{ and }E\ge\max(B_0,|j|).}
\tag{E7}
\]

This positivity is uniform through every spin edge, including \(E=|j|\). Hence \(f_H\) is strictly positive on every exterior continuum sector for all sufficiently large \(a\), uniformly in the prescribed cutoff-ratio interval. Gaussian Fourier decay would not yield (E7) from the same remainder estimate: its spin suppression is faster than the remainder envelope at the physical edge.

### Evaluation on the actual finite source

For the vacuum list, write

\[
V_f(a)=f_0(-a)-f_1(1-a)-f_{-1}(1-a)+f_0(2-a).
\]

Its value for one crossing \(U_v\), \(v=y\) or \(y_*\), is exactly

\[
\begin{aligned}
V_{U_v}(a)=\int_{-1/2}^{1/2}p_h(x)\big[&
\sqrt v\,e^{2\pi av}|1-e^{-2\pi v+2\pi ix}|^2\\
-&\sqrt{Y_v(x)}e^{2\pi aY_v(x)}
|1-e^{-2\pi Y_v(x)+2\pi ix'_v(x)}|^2\big]dx.
\end{aligned}
\tag{E8}
\]

The transformed height has its unique maximum at \(x=0\), with

\[
Y_v(x)=v^{-1}-v^{-3}x^2+O(x^4).
\]

The multiplying amplitude is smooth and strictly positive at zero. Substitution \(x=t/\sqrt a\) and one-dimensional Laplace asymptotics give

\[
V_{U_v}(a)
=-\frac{p_h(0)v}{\sqrt{2a}}
(1-e^{-2\pi/v})^2e^{2\pi a/v}(1+O(a^{-1})).
\tag{E9}
\]

The direct term has only exponential rate \(2\pi v<2\pi/v\). The coefficient follows from \(\sqrt{Y_v(0)}=v^{-1/2}\) and the Gaussian integral \(\sqrt{v^3/(2a)}\). A fixed neighborhood of zero supplies a dominating Gaussian after scaling, and its compact complement has a strict height loss. Smoothness and evenness give the stated relative remainder. Since \(y<y_*\), the balancing term in (E5) has smaller transformed-vacuum rate \(2\pi/y_*\); (E9), with \(v=y\), therefore also gives the leading asymptotic for \(V_f(a)\).

The prescribed pair has \(E_0=a/100\) and spins \(\pm K\), \(K=31a/100\). For every positive energy \(E\), the integral formula bounds \(|f_j(E)|\le C e^{-\alpha E}\) uniformly in \(j\), including censored inputs with \(|j|>E\). Its two direct evaluations are consequently \(O(e^{-\alpha a/100})\). The preprocessed theta list has \(O(a)\) entries with bounded multiplicity and \(E\ge0\), and every evaluation is bounded by a fixed constant. Its total contribution is \(O(a)\), uniformly in \(\kappa\). These errors are exponentially negligible relative to (E9). Equation (E3) proves

\[
\boxed{
\sum_j\int_{\max(b,|j|)}^\infty
f_j(E)q_{b,j}(E)\frac{dE}{w_j(E)}
=\frac{p_h(0)y}{\sqrt{2a}}
(1-e^{-2\pi/y})^2e^{2\pi a/y}
(1+O(a^{-1}))>0.}
\tag{E10}
\]

The expansion holds uniformly over all admitted \(b=\kappa a\), however small \(H_b\) is: the exact cancellation (E2) precedes the large-charge estimate. Every pairing at each finite cutoff is convergent even if the inverse coefficient is large. Adding the surviving theta atoms and the two censored direct atoms to the observable gives exactly \(-V_f(a)\), with the same leading asymptotic. This alternative bookkeeping does not change the continuum-only statement (E10).

### Diagnostic scope

The weight is strictly positive on the entire exterior cone, and its actual continuum pairing is strictly positive. It consequently gives a positive observable of the prescribed response, but cannot certify a negative continuum sector. Its exponential scale \(2\pi a/y\) is set by the transformed vacuum, far above the low-band packet exponent \(4\pi a\sqrt\kappa\). It is not a controlled approximation to a boundary-localized response.

The same conclusion holds for a fixed finite combination of distinct crossing heights in \((1/2,3/4)\), balanced at \(4/5\) with this angular kernel, whenever its slowest nonzero coefficient is positive. That smallest height controls the eventual scalar tail and has the largest transformed-vacuum rate. Choose \(h\) smaller than the gap between that direct rate and every other direct or balancing rate. Equations (E6)–(E7) then give a positive full-spin exterior tail, while (E8)–(E10) give a positive actual pairing. Charge-dependent coefficients or heights, or observables with cancellations on the Cardy energy scale, require another estimate. This fixed-test diagnostic neither settles those possibilities nor extracts a continuum sign from inverse-energy amplification.

### Scalar sign change of growing Laguerre tests

The individual adjacent Laguerre tests used for inverse-energy amplification fail the nonnegative-weight requirement for an exterior sign witness. This can be checked directly, even at degrees proportional to the charge, without estimating their actual seed pairing.

Retain the [exact thermal jets](low-band-kernel.md#analytic-thermal-height-and-its-full-domain), equations (R110)–(R122), with \(\alpha=5\pi/4\), \(b=\kappa a\), \(\kappa\in[1/400,1/200]\), and

\[
F_n(t)=\sqrt{2\alpha}e^{-\alpha t}
[L_n(2\alpha t)+L_{n+1}(2\alpha t)],\qquad N=n+1.
\]

Their scalar exterior coordinate obeys

\[
f_{n,0}(b+t)=F_n(t)+h_{n,0}(b+t),\qquad
|h_{n,0}(b+t)|\le C151^N e^{-\delta_*b}e^{-q_*t},
\quad \delta_*=2\pi/25,\quad q_*=8\pi/5.
\tag{E11}
\]

This Cauchy estimate holds for every finite nonnegative integer degree before the degree range in the inverse-energy argument is chosen. The constant is uniform in the degree, cutoff and allowed ratio.

#### Uniform scalar witnesses

For every integer \(N\ge1\), one has \(L_N(4/N)+L_{N-1}(4/N)\le-2/3\). Here is an elementary bound with no degree limit. Put \(u=1/N\); the polynomial sum is \(\sum_{k=0}^N(-1)^ka_k\), where

\[
a_k=(2-ku)\prod_{r=0}^{k-1}(1-ru)\frac{4^k}{(k!)^2}\ge0.
\]

This follows from \(\binom{N-1}{k}=(1-k/N)\binom Nk\), including its final coefficient. For \(0\le k<N\),

\[
\frac{a_{k+1}}{a_k}
=\frac{2-(k+1)u}{2-ku}(1-ku)\frac4{(k+1)^2}
\le\frac4{(k+1)^2}.
\]

The alternating tail after degree four consequently has nonpositive sum; for \(N\le4\) it is absent. The fourth partial sum, with zero coefficients above the actual degree, is

\[
\sum_{k=0}^4(-1)^ka_k
=-\frac23+\frac{4u}{9}(24u^3-32u^2+12u-7)
\le-\frac23.
\tag{E12}
\]

Indeed \(24u^3-32u^2+12u-7\le-8u^2+12u-7=-8(u-3/4)^2-5/2<0\) for \(0<u\le1\).

Both signs can be tested strictly above the cutoff. Define

\[
t_n^-=\frac2{\alpha N},\qquad t_n^+=\frac1{8\alpha N},\qquad
c_-:=\frac23\sqrt{2\alpha}e^{-2}>0.
\]

Equation (E12) gives the negative inequality below. For the positive one, replace \(4\) by \(1/4\) in the same alternating expansion. Its coefficients decrease from the first term, so its first two terms give \(L_N(1/(4N))+L_{N-1}(1/(4N))\ge2-(2-1/N)/4\ge3/2\). Thus

\[
F_n(t_n^-)\le-\frac23\sqrt{2\alpha}e^{-2/N}\le-c_-<0,
\qquad
F_n(t_n^+)\ge\frac32\sqrt{2\alpha}e^{-1/8}>0.
\tag{E13}
\]

The two excess energies are positive and of order \(1/(n+1)\), and both amplitudes stay bounded away from zero independently of the degree.

Choose a fixed

\[
0<\varepsilon<\frac{\pi}{5000\log151};
\qquad\text{for example }\quad
\varepsilon=\frac{\pi}{10000\log151}.
\]

For \(0\le n\le\varepsilon a\), (E11) gives, uniformly on all \(t\ge0\),

\[
|h_{n,0}(b+t)|
\le C151\exp\!\left[-\left(\frac\pi{5000}
-\varepsilon\log151\right)a\right].
\tag{E14}
\]

There is therefore one sufficiently large charge threshold, independent of \(n\) and \(\kappa\), after which

\[
f_{n,0}(b+t_n^+)>0,\qquad
f_{n,0}(b+t_n^-)<-c_-/2<0.
\tag{E15}
\]

These are physical scalar energies strictly above \(b\). Continuity puts each negative value inside an open negative interval. Every nonzero real rescaling still has a negative scalar value at one of the two witnesses. Hence the tests cannot be nonnegative on the full exterior cone.

#### Exact half-moment correction

The \(g\)-orthogonal correction in the inverse-energy test also preserves these signs. Its signed high scalar moment has a sharper estimate than the absolute-moment bound needed earlier. The finite polynomial Laplace transform gives, for \(s\ge0\),

\[
\widehat F_n(s)=2\sqrt{2\alpha}\,
\frac{s(s-\alpha)^n}{(s+\alpha)^{n+2}},\qquad
|\widehat F_n(s)|\le\frac{2\sqrt{2\alpha}}{\alpha^2}s.
\tag{E16}
\]

Here \(|s-\alpha|/(s+\alpha)\le1\), so the bound is independent of the degree. Use the Gamma integral \((b+t)^{-1/2}=\pi^{-1/2}\int_0^\infty s^{-1/2}e^{-(b+t)s}ds\). For each finite degree, its absolute double integral against \(F_n\) is finite because the profile is a polynomial times a decaying exponential. Fubini and (E16) imply

\[
\left|\int_0^\infty\frac{F_n(t)}{\sqrt{b+t}}dt\right|
\le\frac{2\sqrt{2\alpha}}{\alpha^2\sqrt\pi}
\int_0^\infty s^{1/2}e^{-bs}ds
=\frac{\sqrt{2\alpha}}{\alpha^2}b^{-3/2}.
\tag{E17}
\]

Only the scalar sector contributes to the full \(g\)-moment. Define the signed exact value \(d_n=\langle g,f_{n,H}\rangle\). Equation (E11) therefore gives \(|d_n|\le Cb^{-3/2}+Cb^{-1/2}151^Ne^{-\delta_*b}\). For the fixed-height exact null \(f(H)\), with principal profile \(H(t)=e^{-\alpha t}\), one has

\[
d_H:=\langle g,f_H(H)\rangle
=\alpha^{-1}b^{-1/2}(1+O(b^{-1})),\qquad
\sup_{t\ge0}|f_0(H)(b+t)|\le C.
\]

Its exact correction coefficient consequently satisfies

\[
\theta_n:=\frac{d_n}{d_H}
=O(b^{-1})+O(151^Ne^{-\delta_*b})=O(b^{-1}),
\qquad 0\le n\le\varepsilon a.
\tag{E18}
\]

The final bound is uniform in the stated range. The full corrected null \(\widetilde f_n=f_n-\theta_nf(H)\) has zero high \(g\)-moment exactly, and the same two scalar signs as (E15), after increasing the single uniform charge threshold. No sign of \(\theta_n\) is assumed.

This excludes the individual adjacent profiles, their exact thermal completions and their stated half-moment corrections as nonnegative exterior test weights throughout a fixed positive linear degree range. It does not exclude squared-polynomial profiles, combinations of degrees or larger degrees. No actual seed-pairing sign was used: a negative scalar exterior value already violates the required test condition. The same scalar argument applies to a normalized positive Poisson angular weight. Its scalar Fourier coefficient is one, and the fixed complex-height estimates use only the pointwise height bounds and unit angular mass. None of these negative test values is a claim that the repaired continuum is negative.

## Actual large-output response

The full compact correction admits a sharper arithmetic estimate after subtracting its auxiliary threshold term. This gives a uniform bound for the solved exterior continuum, including all spins, and isolates the signed inverse coefficient at a large nonzero-spin edge. Combined with the full inverse upper bound, it proves a positive tail above \(C_1a+C_2a^{-1}\log^2(2+|\lambda|)\). The actual threshold coefficient remains explicit; no bound on its size near a compatibility zero is presumed. The final corollary expresses a sufficient onset using the universal band denominator and the proved upper bound for the actual numerator.

### Bounded auxiliary and central coefficient

Use the canonical ordinary completion from the [fixed-input seed proof](spinning-seed-route.md#fixed-input-spin-estimate), (22)–(29), and the exact [theta normalization](https://github.com/TheorySwampland/modular-bootstrap/blob/main/research/modular-bootstrap-conjecture-c/work/hecke-wave-route.md#baseline). The fixed auxiliary \(A_1=\mathcal P_{1,1}\) has direct seed \(\sqrt y e^{-2\pi y+2\pi ix}\), scalar threshold coefficient \(2d(1)=2\), scalar continuum numerator \(O(e)\) at zero, and nonzero-spin higher numerator bounded by \(C\sqrt e\). These inputs hold before any uniform central arithmetic estimate.

To check the ordinary domain without circularity, subtract the direct, scalar and normally convergent higher Fourier–Laplace parts from the smooth canonical \(A_1\). At a fixed height \(t>0\), the bounded periodic residual has coefficients \(2Z_{j,1}(1/2)\sqrt tK_0(2\pi|j|t)\). The positive large-argument asymptotic of \(K_0\) first gives \(|Z_{j,1}(1/2)|\le C_t\sqrt{|j|}e^{2\pi|j|t}\). Choosing a smaller fixed \(t\) proves absolute thermal convergence at any desired height, also after derivatives. At the cusp every nonzero-spin term is exponentially small, and the bounded scalar density gives

\[
A_1(x+iy)=2\sqrt y+O(y^{-1/2})
\]

uniformly in \(x\). There is no nonconstant threshold term: every nonzero-spin output has energy at least \(|j|>0\).

The fixed theta is

\[
\Theta(x+iy)=\sqrt y\sum_{m,n\in\mathbb Z}
e^{-\pi y(m^2+n^2)+2\pi imnx}.
\]

Its sole zero-energy point is \((0,0)\), and its other energies are at least \(1/2\). Thus \(\Theta(x+iy)=\sqrt y+O(\sqrt y e^{-\pi y})\) uniformly at the cusp. It is smooth and modular: \(T\) follows from \(mn\in\mathbb Z\), while two-dimensional Gaussian Poisson summation for the matrix with diagonal entries \(y\), off-diagonal entries \(-ix\), and determinant \(x^2+y^2\) gives \(S\); the determinant factor cancels the transformation of \(\sqrt y\). Consequently

\[
G=A_1-2\Theta
\quad\hbox{is bounded on the full upper half-plane.}
\tag{F1}
\]

It is bounded on the compact part of a standard fundamental domain and tends to zero at its cusp; modularity transfers the bound globally. No quantitative spectral resolvent or unproved central zeta estimate is used. The threshold input \((1,1)\) and its ordinary domain are exactly those established in the linked seed proof.

For a nonzero integer output index \(j\), put \(k=|j|\) and \(y=1/k\). The continued constant contributes

\[
2Z_{j,1}(1/2)k^{-1/2}K_0(2\pi).
\]

The complete higher-order thermal row is bounded by the absolute integral

\[
C\int_1^\infty\frac{\sqrt v\,e^{-2\pi v}}{\sqrt{v^2-1}}\,dv.
\]

This follows from the retained bound \(|Q^{(\ge1)}_{j,1}(e,1)|\le C\sqrt e\), for both signs of \(j\). The direct Fourier row vanishes unless \(j=1\) and has modulus at most one there. The theta Fourier coefficient satisfies

\[
|\widehat\Theta_j(1/k)|
\le \frac{2d(k)}{\sqrt k}e^{-2\pi}\le4e^{-2\pi}.
\tag{F2}
\]

There are exactly \(2d(k)\) ordered signed pairs \((m,n)\) with \(mn=j\), and \((m^2+n^2)/2\ge k\). Use \(d(k)\le2\sqrt k\). Comparison in (F1), with \(K_0(2\pi)>0\), proves

\[
\boxed{|Z_{j,1}(1/2)|\le C\sqrt{|j|},\qquad j\ne0.}
\tag{F3}
\]

The constant is absolute, since the auxiliary is fixed. Its value is not made effective here.

The [signed-index Selberg identity](gapped-continuous-reference.md#joint-arithmetic-estimate), with its previously audited normalization, gives the finite meromorphic identity

\[
Z_{m,n}(z)=\sum_{d\mid\gcd(|m|,|n|)}
d^{1-2z}Z_{1,mn/d^2}(z).
\]

It follows that

\[
\boxed{|Z_{m,n}(1/2)|\le C\sqrt{|mn|}
\,\sigma_{-1}(\gcd(|m|,|n|)),\qquad mn\ne0.}
\tag{F4}
\]

At the central parameter the divisor coefficient is one; (F3) contributes \(\sqrt{|mn|}/d\) for each divisor \(d\). This is a finite meromorphic identity at its regular central value. If exactly one index is zero, the central value is zero.

### Complete compact-kernel estimate

Let \(\nu\) be a finite signed uncensored input measure supported on \(0<E\le b\), \(|J|\le E\). There are finitely many integer input spins. Atoms are allowed, including physical endpoint atoms, but no scalar threshold atom is included. Define

\[
M_s(\nu)=\sum_J\int E^s\,d|\nu_J|(E).
\]

Combine (F4), \(\sigma_{-1}(n)\le1+\log n\), \(|J|\le E\), and the retained higher bound \(|Q^{(\ge1)}_{jJ}(e,E)|\le C\sqrt{eE}\). The result, including the continued constant, is

\[
\boxed{|Q_\nu(e,j)|
\le C\sqrt e\,\log(2+b)M_{1/2}(\nu),\qquad e\ge|j|.}
\tag{F5}
\]

For \(j=0\) the logarithm can be omitted. Nonzero-spin edges mean continuous numerator limits. This improves the preceding linear-in-output-energy bound, without an inverse norm.

For a more precise edge expression, let \(m_J\) be the total mass of \(\nu_J\), including physical endpoint atoms, and put

\[
\mathcal A_j(\nu)=2\sum_{J\ne0}Z_{j,J}(1/2)m_J.
\tag{F6}
\]

At the positive edge \(e=j=k\ge1\), the exact higher term is

\[
\mathcal H_k(\nu)
=2\sum_J\sum_{c\ge1}\frac{S(k,J;c)}c
\int\left[
\cos\!\left(\frac{2\pi\sqrt{2k(E+J)}}c\right)-1
\right]d\nu_J(E),
\]

\[
Q_\nu(k,k)=\mathcal A_k(\nu)+\mathcal H_k(\nu).
\tag{F7}
\]

The entire higher denominator sum and ordinary measure integral are absolutely convergent. In particular, the subtraction of one cannot be isolated into a divergent sum.

A stronger higher estimate uses the finite-modulus Weil bound. The primary source [Blomer–Man, arXiv:2208.01295v2, 23 November 2023, page 1, (1.1)–(1.2)](https://arxiv.org/pdf/2208.01295v2) was directly reinspected on 13 September 2026. Its normalization agrees, it permits arbitrary integer indices including zero, and it gives \(|S(1,n;c)|\le\tau(c)\sqrt c\).

Put \(T=2\pi\sqrt{2k(E+J)}\). The finite-modulus identity is

\[
S(k,J;s)=\sum_{d\mid(k,J,s)}d\,
S\!\left(1,\frac{kJ}{d^2};\frac{s}{d}\right).
\]

After writing \(s=dc\), its coefficient \(d/s\) is \(1/c\), and its cosine argument is \(T/(dc)\). The Weil bound and the full bracket therefore give

\[
C\sum_{d\mid\gcd(k,|J|)}
\sum_{c\ge1}\tau(c)c^{-1/2}
\min(1,T^2/(d^2c^2)).
\]

Here \(\gcd(k,0)=k\), so the scalar input is included. For all \(U\ge0\),

\[
\sum_{c\ge1}\tau(c)c^{-1/2}\min(1,U^2/c^2)
\le CU^{1/2}\log(2+U).
\]

For \(U\ge1\), split at \(c=U\), use \(\sum_{c\le X}\tau(c)\le X(1+\log X)\), partial summation on the initial part and a dyadic tail. For \(U\le1\) the left side is at most \(CU^2\), which suffices. Thus

\[
\boxed{
|\mathcal H_k(\nu)|\le
Ck^{1/4}\sigma_{-1/2}(k)\log(2+kb)
\sum_J\int(E+J)^{1/4}d|\nu_J|(E).
}
\tag{F8}
\]

The negative output orientation replaces \(E+J\) by \(E-J\). The final moment is at most \(2^{1/4}M_{1/4}(\nu)\). For each fixed \(\delta>0\), \(\sigma_{-1/2}(k)\le C_\delta k^\delta\): bound every sufficiently large prime factor by \(p^{\delta r}\), and absorb the finitely many small-prime suprema. Consequently (F8) is \(o(\sqrt k)\) at fixed \(b\) and \(\nu\). The signed finite arithmetic mass response (F6), rather than an omitted continued constant, is the remaining possible leading compact contribution at that scale.

### The actual threshold-compatible correction

Use the prescribed [positive censored-pair baseline](gapped-continuous-reference.md#positive-censored-pair)

\[
C_a=B_a+\mathcal P_{a/100,K}+\mathcal P_{a/100,-K},\quad
a=100K/31,\quad K\in\mathbb Z_{>0},\quad b=\kappa a,\quad
\kappa_-:=1/400\le\kappa\le1/200=:\kappa_+.
\]

Let \(\nu^{\rm at}\) consist of all positive-energy low theta atoms removed in the prescribed preprocessing, with their positive original multiplicities. Let \(\rho\) be the resulting continuum source and \(D\) its threshold datum. Suppose the exact scalar denominator \(H_b\ne0\), and set

\[
f=P_b^{-1}(\rho_L-\lambda g_b),\qquad
\mathfrak a_b(f)=D,\qquad
\nu=\nu^{\rm at}+f\,d\mu.
\tag{F9}
\]

The admitted scalar mass domain is part of the existing construction. No independently growing modular reserve is added. More explicitly its equation gives

\[
f_0(E)=-\left(\lambda+12\langle g_b,f\rangle\right)\sqrt E+O(E)
\quad(E\downarrow0).
\tag{F10}
\]

The preprocessed scalar source is \(O(E)\). More precisely the scalar \(Q\)-row has Hilbert norm \(O_b(E)\): its pointwise bound is \(C_bE\) times the input energy, whose Hilbert norm is finite. Pairing with \(f\) therefore preserves \(O(E)\) without presuming finite scalar mass. The rank-one term supplies the square root. All nonzero-spin physical endpoints have integrable measure weight. Thus \(\nu\) has finite total variation and all the stated moments.

Its complete threshold coefficient is exactly

\[
D_\nu:=\sum_Jc_Jm_J=4d(K),\quad
c_0=-1,\quad c_J=2d(|J|)\ (J\ne0).
\tag{F11}
\]

The vacuum and \(6\Theta\) threshold coefficients cancel, and the censored pair contributes \(4d(K)\). Preprocessing subtracts \(\sum c_J\nu_J^{\rm at}\) from \(D\); (F9) restores it. This includes integer openings and the separately fixed atom convention.

At every exterior physical point the actual continuum numerator is

\[
q_b(e,j)=q_{C_a,j}(e)-\Lambda g(e,j)-Q_\nu(e,j),
\quad \Lambda=\lambda+12\langle g_b,f\rangle.
\tag{F12}
\]

Direct high theta and censored atoms remain separate and nonnegative; (F11) cancels the scalar threshold. The added term in \(\Lambda\) is exactly the rank-one part of \(R\); it must be retained when replacing \(R\) by \(Q\). The full \(\Lambda g\) term vanishes at every nonzero output spin.

Since \(|\langle g_b,f\rangle|\le M_{1/2}(\nu)\), choose a fixed absolute constant large enough for (F5) and the rank-one contribution, and define the finite actual amplitude

\[
\mathcal U_a=|\lambda|+C\log(2+b)M_{1/2}(\nu).
\tag{F13}
\]

The full baseline margin (24) in that construction now gives

\[
\boxed{
q_b(e,j)\ge c_*a^{-3/2}e^{\,2\pi\sqrt{0.59ae}}
-\sqrt e\,\mathcal U_a,\qquad
e\ge\max(1,b),\quad |j|\le e.
}
\tag{F14}
\]

This is a bound on the solved actual inverse correction, with every output spin, denominator and input measure retained. It does not infer a moment bound from inverse-energy amplification.

For example, suppose along an allowed sequence

\[
\limsup_{a\to\infty}a^{-1}\log(1+\mathcal U_a)\le L<\infty.
\]

For each fixed \(\sigma>\kappa_+\) satisfying \(2\pi\sqrt{0.59\sigma}>L\), all physical continuum numerators at \(e\ge\sigma a\) are positive for sufficiently large charges on that sequence. The error-to-baseline ratio decreases with \(e\) on this interval for large \(a\), so there is no missing uniformity at unbounded output. No such charge-uniform upper bound on \(\mathcal U_a\) has yet been established here; the scalar denominator may approach zero.

### Exact nonzero-spin edge

At a positive integer edge \(e=j=k>b\), the vacuum denominator-one term is exactly zero: it is \(2D_a(2k)D_a(0)\). Its interior exponential rate cannot be used at this edge. The pair's denominator-one numerator is exactly

\[
2\cosh(2\pi\sqrt{0.6ak})
+2\cos(2\pi\sqrt{0.64ak})-4.
\]

The full vacuum denominator tail is bounded by \(Cak e^{\pi\sqrt{2ak}}\); the pair tail has rate at most \(\pi\sqrt{0.6ak}\); and the continued baseline constant is polynomial. These are the [full-denominator baseline bounds](gapped-continuous-reference.md#nonzero-spin-margin), (18)–(23). Hence

\[
q_{C_a,k}(k)=e^{2\pi\sqrt{0.6ak}}
+O\!\left(ak e^{\pi\sqrt{2ak}}\right).
\tag{F15}
\]

Combining (F12) with (F6)–(F8),

\[
\boxed{
q_b(k,k)=e^{2\pi\sqrt{0.6ak}}-\mathcal A_k(\nu)+\mathcal E_{a,k},
}
\]

\[
|\mathcal E_{a,k}|\le
Cak e^{\pi\sqrt{2ak}}
+Ck^{1/4}\sigma_{-1/2}(k)\log(2+kb)M_{1/4}(\nu).
\tag{F16}
\]

The central response is exact and signed; independently,

\[
|\mathcal A_k(\nu)|
\le C\sqrt k\sum_{J\ne0}\sqrt{|J|}
\,\sigma_{-1}(\gcd(k,|J|))|m_J|
\le C\sqrt k\log(2+b)M_{1/2}(\nu).
\tag{F17}
\]

For an allowed integer sequence \(k/a\to\sigma>\kappa_+\), if the fourth-root error in (F16), divided by \(e^{2\pi\sqrt{0.6ak}}\), tends to zero, then

\[
e^{-2\pi\sqrt{0.6ak}}q_b(k,k)
=1-e^{-2\pi\sqrt{0.6ak}}\mathcal A_k(\nu)+o(1).
\tag{F18}
\]

A limiting normalized arithmetic response above one forces a negative nonzero-spin edge numerator; continuity gives an \(a\)-dependent open negative interval. A limit below one proves positive edge values. No uniform-width interval is asserted. In particular, any strict upper exponential bound on \(M_{1/2}(\nu)+M_{1/4}(\nu)\) below \(2\pi\sqrt{0.6\sigma}\) makes the complete correction negligible and gives positive edges.

The exact scalar constraint (F11) does not evaluate the distinct signed arithmetic combination (F6); the actual band equation still governs that mass vector. Neither an inverse-energy nor an ordinary inverse-vector lower bound supplies its upper bound or sign. Equations (F14) and (F16) are controlled actual-response reductions, not a resolution of the proportional boundary sign.

### Quantitative positive tail

Use the [full inverse upper theorem](low-band-kernel.md#exponential-inverse-upper-bound), (R158)–(R178): \(\|P_b^{-1}\|\le e^{Cb}\) for every real \(b\ge1\). It is an upper bound in the full Hilbert domain, not an assumption about total variation or the threshold denominator.

The exact full-spin Hilbert comparison vector \(v_J(E)=\sqrt E\) has norm at most \(Cb\), while \(\|g_b\|=\sqrt b\). There are \(O(b)\) preprocessed theta atoms, counted with multiplicity: their lattice pairs satisfy \(m^2+n^2<2b\). Consequently

\[
M_{1/2}(\nu)
\le Cb^{3/2}+Cb\|f\|
\le Cb^{3/2}+Cb e^{Cb}
\bigl(\|\rho_L\|+|\lambda|\sqrt b\bigr).
\tag{F19}
\]

The absolutely continuous and atomic parts of \(\nu\) are mutually singular. Cauchy–Schwarz therefore gives the first inequality without any inverse mass norm. Using the accepted actual-source estimate \(\|\rho_L\|\le Ce^{S_a}a^{-1/4}\), uniformly over the prescribed cutoff ratios, (F13) gives for sufficiently large allowed \(a\)

\[
\mathcal U_a\le Ca^2 e^{Cb}(e^{S_a}+|\lambda|).
\tag{F20}
\]

Polynomial and logarithmic factors have been bounded above explicitly by the displayed power of \(a\). This upper bound keeps the actual compatibility coefficient \(\lambda\); it does not bound that coefficient near a zero of \(H_b\).

There is an explicit sufficient onset in terms of the actual weighted amplitude. Put \(D_*=2\pi\sqrt{0.59}>2\). Equation (F14) proves positivity for every physical integer spin whenever

\[
e\ge E_a^{\rm tail}:=
\max\left\{1,b,
\frac4{D_*^2a}
\log^2\!\left(2+\frac{2a\mathcal U_a}{c_*}\right)\right\}.
\tag{F21}
\]

In fact the continuum numerator is then at least half its displayed positive baseline margin. To check this uniformly through unbounded output, set \(t=\sqrt{ae}\ge1\). The error-to-baseline ratio is \(c_*^{-1}a\mathcal U_a t e^{-D_*t}\). Since \(\log t\le t\le D_*t/2\), it is at most \(c_*^{-1}a\mathcal U_a e^{-D_*t/2}\). The logarithmic condition in (F21) makes this strictly less than one half. No spin cutoff is introduced.

Finally (F20), \(S_a\le4\pi\sqrt{\kappa_+}a\), and \(b\le\kappa_+a\) imply

\[
\log\!\left(2+\frac{2a\mathcal U_a}{c_*}\right)
\le C a+\log(2+|\lambda|).
\]

Thus there are absolute finite constants \(C_1,C_2\) such that the prescribed actual continuum is strictly positive at every physical output point with

\[
\boxed{
e\ge C_1a+\frac{C_2}{a}\log^2(2+|\lambda|),
\qquad j\in\mathbb Z,\quad |j|\le e.
}
\tag{F22}
\]

Increase \(C_1\) to include \(1\) and \(b\) in (F21). This statement holds at each admitted proportional cutoff \(H_b\ne0\) and each sufficiently large allowed charge, regardless of the size or sign of \(\lambda\). It includes continuous numerator limits at nonzero-spin edges and every remaining nonnegative high atom separately. The constants are not optimized or numerically certified. A charge-uniform \(O(a)\) onset follows if \(\log(2+|\lambda|)=O(a)\), but that additional control is not proved. The sign between the cutoff and (F22) remains unresolved.

The [quantitative threshold mass theorem](low-band-kernel.md#quantitative-threshold-mass) bounds the actual compatibility numerator and proves \(|\lambda_b|\le e^{Ca}|H_b|^{-1}\), uniformly in the prescribed cutoff-ratio interval at every sufficiently large allowed charge. At every admitted cutoff \(H_b\ne0\), \(e^{Ca}\ge1\) gives \(2+|\lambda_b|\le e^{Ca}(2+|H_b|^{-1})\), hence

\[
\log(2+|\lambda_b|)\le Ca+\log(2+|H_b|^{-1}).
\tag{F23}
\]

Insert (F23) in (F22) and use \((x+y)^2\le2x^2+2y^2\). After enlarging two fixed absolute constants, the prescribed actual continuum is strictly positive at every physical output with

\[
\boxed{
e\ge C_3a+\frac{C_4}{a}\log^2(2+|H_b|^{-1}),
\qquad j\in\mathbb Z,\quad |j|\le e.
}
\tag{F24}
\]

The denominator depends only on the band operator. The actual source, scalar rank term, low-atom preprocessing and every integer-spin endpoint are already included in (F22) and the numerator theorem. No bound for the scalar mass functional on the whole Hilbert space is used. If a chosen sequence of admitted cutoffs satisfies \(|H_b|\ge e^{-C_0a}\) with one fixed \(C_0\ge0\), (F24) gives a uniform \(O(a)\) sufficient onset along that sequence. This stronger exponential separation remains unproved; the following selection gives a weaker quantitative bound. Such separation is not necessary: the actual numerator may also become small, making the quotient and the earlier onset (F22) smaller. No converse is asserted, and the continuum sign in the remaining interval above \(b\) is unresolved.

### Selected-cutoff positive tail

The [quantitative denominator-selection theorem](low-band-kernel.md#quantitative-denominator-selection) supplies an absolute constant \(C\) and, for every integer \(N\ge1\), a physical cutoff depending only on the universal band operator such that

\[
\boxed{
b_N\in[N+3/8,N+5/8],\qquad
|H_{b_N}|\ge
\exp\!\left[-C(N+1)^5\log(N+3)\right]>0.
}
\tag{F25}
\]

Its two quantitative inputs are the bound \(\exp[C(N+1)^3\log(N+3)]\) for both the finite-spin Fredholm determinant \(\Delta_N\) and its bordered numerator \(\mathcal F_N\), and a propagation cost of order \((N+1)^2\) from their nonzero germ at zero to the displayed physical interval. Thus one can select a point where \(|\mathcal F_N|\ge\exp[-C(N+1)^5\log(N+3)]\). Since \(N<b<N+1\), these input spin sectors form the full physical band. The physical identity \(H_b=\sqrt b\,\mathcal F_N(b)/\Delta_N(b)\), with \(\Delta_N(b)\ne0\) and its upper bound, gives (F25) after enlarging \(C\). This division needs no determinant lower bound. The selected point can be chosen by maximizing \(|\mathcal F_N|\) on the compact interval; it is independent of the actual source and of any reserve.

For each sufficiently large allowed charge \(a=100K/31\), choose \(N=\lfloor3a/800\rfloor\) and use \(b=b_N\). Then \(|b-3a/800|\le5/8\), so \(b/a\to3/800\) and \(b/a\in[1/400,1/200]\) for all sufficiently large \(a\). The ratio may vary with the charge; the same universal \(b_N\) serves every charge with that integer \(N\). The full source estimate (F23), with the same prescribed low-theta preprocessing and no independently growing reserve, therefore gives

\[
\log(2+|H_b|^{-1})\le Ca^5\log(2+a),\qquad
\log(2+|\lambda_b|)\le C'a^5\log(2+a).
\tag{F26}
\]

Insert the first inequality in (F24). Since \(a^{-1}(a^5\log(2+a))^2=a^9\log^2(2+a)\), the lower-order term \(C_3a\) can be absorbed into a fixed constant. There is consequently an absolute finite \(C_*\) such that, at these selected cutoffs, the actual continuum satisfies

\[
\boxed{
q_{b,j}(e)>0
\quad\text{for every }j\in\mathbb Z,\quad
e\ge\max\!\left\{|j|,C_*a^9\log^2(2+a)\right\}.
}
\tag{F27}
\]

This is a statement about the actual inverse response, including the scalar compatibility coefficient, all denominators and every physical spin. It includes continuous numerator limits at nonzero-spin edges. The remaining theta and censored-pair direct atoms have nonnegative multiplicities and remain separate; the scalar threshold atom is canceled by the exact compatibility equation. Any adopted preprocessing convention for an atom at the cutoff is retained. The selection ensures an admitted response at every sufficiently large allowed charge, but gives no sign for \(H_b\) and no uniform separation at every cutoff. The constants are not optimized or numerically certified. An unconditional \(O(a)\) sufficient onset and global positivity of the gapped reference remain unresolved. The [linear-window theorem](#a-linear-window-for-actual-positivity) below nevertheless reduces the entire sign problem to \(b<e\le C_0a\), without assuming a coefficient or denominator bound. No integer discrete spectrum or resolution of Conjecture C is asserted.

## A linear window for actual positivity

There is an absolute finite constant \(C_0\) such that, for every sufficiently large allowed charge \(a=100K/31\), every \(b/a\in[1/400,1/200]\) with \(H_b\ne0\), and the prescribed actual preprocessing, exterior continuum nonnegativity is equivalent to the finite condition

\[
\boxed{
q_{b,j}(e)\ge0
\quad\text{for every }j\in\mathbb Z,\quad
\max(b,|j|)<e\le C_0a.
}
\tag{W1}
\]

The equivalent global condition replaces \(C_0a\) by infinity. Numerator limits at physical edges are included by continuity. The constant is independent of the charge, cutoff, source quotient and adopted fixed convention for an atom at the cutoff. It is not optimized or numerically certified. This is a reduction of the sign problem; (W1) itself is not proved for any unbounded charge sequence. In particular it does not assert an unconditional linear positive-tail onset at every cutoff.

The mechanism is quantitative. The universal scalar forcing direction has positive and negative mass in a fixed multiple of the cutoff. If the actual coefficient is larger than \(e^{Ca}\), one of those portions already gives a negative continuum value in that window. Otherwise (F22) supplies a linear positive tail. No lower bound for \(H_b\) is used in this dichotomy.

### A positive thermal null weight

Write \(u_b=P_b^{-1}g_b\), \(C_b=\langle g_b,u_b\rangle\), and

\[
\eta_{g,b}(e,j)=g(e,j)-R_{(e,j)L}u_b.
\tag{W2}
\]

This direction is defined at every finite cutoff, including zeros of \(H_b\). Set \(D_y=y\partial_y\), \(T_y(E)=\sqrt y e^{-2\pi yE}\), and \(x=2\pi E\). Direct differentiation gives \(D_yT_y|_1=e^{-x}(1/2-x)\) and \(D_y^3T_y|_1=e^{-x}(1/8-13x/4+9x^2/2-x^3)\). Thus the same function in every spin channel,

\[
h_j(E)=(-D_y^3+D_y/4)T_y(E)|_{y=1}
=e^{-x}x(x^2-9x/2+3),
\tag{W3}
\]

is an ordinary full-spin crossing null with zero scalar threshold value. To verify this directly, apply the odd differential operator to the thermal expansion of each canonical uncensored completion. Its values at \(iy\) and \(i/y\) agree, so the derivative at one vanishes. The direct seed contributes \(h_J(E)\), the induced continuum contributes \(Qh\) by reciprocity, and its scalar atom contributes \(c_Jh_0(0)=0\). The three derivatives are justified by ordinary thermal convergence on a neighborhood of \(y=1\), with polynomial energy factors absorbed into a decaying exponential. Hence \(h+Qh=0\).

Moreover,

\[
\langle g,h\rangle
=(2\pi)^{-1/2}\bigl[\Gamma(7/2)-(9/2)\Gamma(5/2)+3\Gamma(3/2)\bigr]=0,
\qquad Ph=0.
\tag{W4}
\]

All these pairings are absolute. The scalar coordinate of \(h\) is \(O(E)\) at zero; its other coordinates are bounded at their physical lower endpoints. For later use, the reference mass of every unit energy slab \([B,B+1]\), summed over all physical spins, is \(O(1)\), uniformly for real \(B\ge1\). One detailed bound is to write \(d=B-|j|\ge0\) for each old nonzero spin. Its edge integral is at most \(CB^{-1/2}(\sqrt{d+1}-\sqrt d)\); summing the consecutive values of \(d\) telescopes. Each of the at most two newborn spins costs \(O(B^{-1/2})\), and the scalar row costs \(O(B^{-1})\). Every polynomial energy moment of an exponentially decreasing function is consequently integrable. The scalar-input energy factor of \(Q\), or the half-energy factor of its rank term, also makes the required kernel pairings ordinary at zero.

Restrict (W4) to the low band. Since \(P_bh_L=-R_{LH}h_H\) and \(P_bu_b=g_b\), symmetry and absolute Fubini give

\[
\langle h_H,\eta_{g,b}\rangle
=\langle h_H,g_H\rangle+\langle P_bh_L,u_b\rangle
=\langle h,g\rangle=0.
\tag{W5}
\]

The largest root of the polynomial in (W3) occurs at

\[
b_{\rm th}=\frac{9+\sqrt{33}}{8\pi}<1.
\tag{W6}
\]

For \(b\ge b_{\rm th}\), \(h\) is strictly positive in every strict exterior sector. The direction \(\eta_{g,b}\) cannot vanish identically there: each nonzero-spin coordinate is entire in energy, and the scalar coordinate is entire in its square root. Analytic continuation to the old intervals would give \(\eta_g=u_b=0\), contradicting \(P_bu_b=g_b\). Therefore (W5) already proves that \(\eta_g\) takes both signs at finite strict exterior points. This statement concerns the complete spin collection; both signs in the scalar sector alone are not established.

### Quantitative mass of both signs

There are absolute constants \(L>3\) and \(K<\infty\) such that, for every real \(b\ge1\),

\[
\boxed{
m_\pm(b):=\sum_{|j|<Lb}\int_{\max(b,|j|)}^{Lb}
h_j(E)(\pm\eta_{g,b}(E,j))_+d\mu_j(E)
\ge e^{-Kb}.
}
\tag{W7}
\]

Here \(v_+=\max(v,0)\). No denominator or actual-source hypothesis enters this assertion.

First, the full inverse upper bound gives \(\|u_b\|\le e^{Cb}\sqrt b\). The full comparison vector \(v_J(E)=\sqrt E\) has \(\|v\|_{\mathcal H_b}\le Cb\): its scalar squared norm is \(b\), and each nonzero-spin squared norm is \(\sqrt{b^2-J^2}\le b\). By (F5), including the scalar rank term,

\[
|\eta_{g,b}(E,j)|\le e^{Ab}\sqrt E,
\qquad E\ge\max(b,|j|),\quad b\ge1,
\tag{W8}
\]

after enlarging an absolute \(A\). This bounds the entire output-spin range and proves absolute convergence of (W5).

For a lower bound, consider the entire function

\[
F_b(t)=\frac{\eta_{g,b}(bt^2,0)}{\sqrt b\,t}
=1-12C_b-\frac{Q_{(bt^2,0)L}u_b}{\sqrt b\,t},
\qquad F_b(0)=1-12C_b.
\tag{W9}
\]

The quotient is removable at zero because the scalar \(Q\) row is \(O(t^2)\). The [unique exceptional cutoff theorem](low-band-kernel.md#unique-exceptional-cutoff) and capacity monotonicity imply \(C_b\ge C_1>1/12\) for \(b\ge1\). Thus \(|F_b(0)|\ge\delta:=12C_1-1>0\), with \(\delta\) independent of \(b\).

The [full complex-energy bound](low-band-kernel.md#full-complex-energy-bound-in-the-correct-input-domain), (R165)–(R168), applied to \(u_b/\|u_b\|\), bounds \(|F_b|\le M_b=e^{A_1b}\) on \(|t|<1000\), after enlarging \(A_1\). That estimate includes the scalar input energy factor, all old spin edges and the complete continued zeroth terms. Dividing by \(t\) uses its removable zero and the maximum principle, as in the cited proof; it introduces no unbounded scalar mass functional.

Apply the [fixed-disk propagation estimate](low-band-kernel.md#a-fixed-disk-propagation-estimate), (R161), with \(I=[\sqrt2,\sqrt3]\). It gives

\[
\|F_b\|_{L^2(I)}\ge(\delta/14)^3M_b^{-2},
\qquad
\int_I|F_b(t)|dt\ge\frac{\|F_b\|_{L^2(I)}^2}{M_b}
\ge(\delta/14)^6M_b^{-5}.
\tag{W10}
\]

This is a quantitative use of the retained polynomial proof, rather than an unquantified identity-theorem argument. With \(E=bt^2\), the scalar absolute mass on \([2b,3b]\) is \(2\sqrt b\int_I|F_b|dt\). Also \(h(E)\ge e^{-A_2b}\) on that interval, for one absolute \(A_2\) and all \(b\ge1\). Hence

\[
\sum_j\int_{\max(b,|j|)}^\infty h_j(E)|\eta_{g,b}(E,j)|d\mu_j(E)
\ge\int_{2b}^{3b}h_0(E)|\eta_{g,b}(E,0)|\frac{dE}{E}
\ge e^{-K_0b}.
\tag{W11}
\]

Because (W5) is zero and its weight is positive, the full positive and negative masses are each at least \(\tfrac12e^{-K_0b}\). On the other hand, (W8), the unit-slab estimate and \(|h(E)|\le C(1+E)^3e^{-2\pi E}\) give the uniform tail bound

\[
\sum_j\int_{\max(Lb,|j|)}^\infty
h_j(E)|\eta_{g,b}(E,j)|d\mu_j(E)
\le C e^{Ab-\pi Lb},\qquad L\ge3.
\tag{W12}
\]

The polynomial factor has been absorbed into one half of the exponential, with an absolute constant independent of \(L,b\). Choose \(L\) once, after \(A,K_0\), so this is at most \(\tfrac14e^{-K_0b}\) for every \(b\ge1\). Subtracting that tail from each signed mass proves (W7), with a changed \(K\). The scalar observation was used only to obtain a nonzero absolute mass; its sign is not prescribed.

### Actual-source bound and coefficient constraint

Fix this \(L\), and use the exact preprocessed source \(\rho\). Its unshifted residual is

\[
\eta_{\rho,b}(e,j)=\rho(e,j)-R_{(e,j)L}P_b^{-1}\rho_L.
\tag{W13}
\]

For the four vacuum-null and two censored-pair inputs, all input energies and spins have magnitude at most \(Ca\). On \(b\le e\le Lb\), \(|j|\le e\), the squared cosine arguments in the exact continued kernel are bounded by \(C_La^2/s^2\). Its product-minus-one estimate and \(|S(j,J;s)|/s\le1\) bound the complete higher sum by \(C_La^2\sum_{s\ge1}s^{-2}e^{C_La/s}\le C_L'a^2e^{C_La}\). The continued zeroth bound \(|Z_{jJ}(1/2)|\le C|jJ|\) is polynomial and vanishes if either index is scalar. The \(O(a)\) preprocessed theta atoms contribute at most \(C_La^2\log(2+a)\) by (F5); their original theta function has no ordinary continuum. These are bounds on the actual entire-energy source, with all denominators and original multiplicities retained. Consequently \(|\rho(e,j)|\le e^{C_La}\) throughout this physical window.

The full row norm is \(\|R_{(e,j)L}\|_{\mathcal H_b}\le C\sqrt e\,b\log(2+b)\), by the comparison vector used above. The actual packet norm and inverse upper bound give \(\|P_b^{-1}\rho_L\|\le e^{Cb}\|\rho_L\|\le Ce^{Cb+S_a}a^{-1/4}\), with \(S_a=4\pi a\sqrt\kappa\). Since \(e\le Lb\) and \(\kappa\) lies in its prescribed compact interval, this proves

\[
\sup_{b\le e\le Lb,\ |j|\le e}|\eta_{\rho,b}(e,j)|\le e^{C_1'a},
\qquad
A_{a,b}:=\sum_j\int_{\max(b,|j|)}^{Lb}
h_j(E)|\eta_{\rho,b}(E,j)|d\mu_j(E)\le e^{C_2'a}.
\tag{W14}
\]

The sum is over nonempty intervals, and its second estimate follows from the unit-slab mass bound and integrability of \(h\). The scalar rank term remains inside \(R\). This argument also applies at \(H_b=0\); it estimates the source residual without the actual quotient.

Now assume the actual \(q_b=\eta_{\rho,b}-\lambda_b\eta_{g,b}\) is nonnegative on this entire window, in every spin. Integrate the inequality separately over the positive and negative sets of \(\eta_g\), with weight \(h\). Equations (W7) and (W14) give

\[
\lambda_bm_+(b)\le A_{a,b},\qquad
-\lambda_bm_-(b)\le A_{a,b},\qquad
\boxed{|\lambda_b|\le e^{C_3'a}.}
\tag{W15}
\]

In particular, \(|\lambda_b|>e^{C_3'a}\) forces a strictly negative numerator at some physical interior point with \(b<e<Lb\). A negative continuous density on an open interval cannot be repaired by the separately nonnegative high atoms. Equivalently, writing \(\mathcal N_a(b)=\mathfrak a_b(P_b^{-1}\rho_L)-D\), positivity on this window requires \(|\mathcal N_a(b)|\le e^{C_3'a}|H_b|\). This is a necessary relation between numerator and denominator, not an independent numerator lower bound or denominator separation theorem.

If (W15) holds, (F22) makes the full actual continuum strictly positive for \(e\ge\max(|j|,C_4'a)\), after increasing a fixed \(C_4'\). Choose \(C_0\ge\max(L/200,C_4')\). The finite hypothesis (W1) then includes the complete window needed for (W15), and the positive tail covers every omitted energy and spin. This proves the claimed equivalence. Integer spin openings and preprocessing energies require no continuity in the cutoff for this argument: each bound applies to the full band at the chosen cutoff, with its prescribed finite atom convention.

The selected-cutoff tail (F27) remains an unconditional sufficient onset. The present result instead proves that any actual exterior negativity, at any admitted proportional cutoff, is witnessed below \(C_0a\). It gives no numerical value for that constant, no existence of a cutoff satisfying (W1), and no discrete integer completion. The outstanding continuum task is now exactly the all-spin sign on a fixed macroscopic energy window.

## Small-cutoff calibration

The actual limiting family admits a uniform estimate as its cutoff ratio decreases. Positivity on the universal sign window controls its full correction by an exponential in \(\sqrt{ab}+b\), with a polynomial charge factor. This gives half of the original positive baseline continuum above one absolute multiple of the cutoff, and bounds ordinary continuum mass on every finite energy interval. The sign condition itself remains a hypothesis.

### Statement

There are absolute constants \(a_0,A,B,C,R_*\), with \(R_*>1\), for the following assertion. Let

\[
a=100K/31\ge a_0,\qquad K\in\mathbb Z_{>0},\qquad
1\le b<a/100,\qquad H_b\ne0.
\]

Use the actual limiting response with all prescribed low-theta preprocessing and no independently growing reserve. Let \(L>3\) be the absolute sign-window constant in the [two-sign mass theorem](#quantitative-mass-of-both-signs), (W7). Suppose its actual continuum numerator is nonnegative at every strict physical point in that window:

\[
q_{b,j}(e)\ge0\qquad
j\in\mathbb Z,\quad \max(b,|j|)<e<Lb.
\tag{T1}
\]

Then

\[
\boxed{
\log\bigl(2+|\lambda|+\mathcal U_a\bigr)
\le A\sqrt{ab}+Bb+C\log a.
}
\tag{T2}
\]

All constants are independent of \(b/a\), including as that ratio tends to zero. At every physical output above one absolute multiple of the cutoff,

\[
\boxed{
q_{b,j}(e)\ge\tfrac12 q_{C_a,j}(e)>0,
\qquad e\ge R_*b,\quad |j|\le e.
}
\tag{T3}
\]

Nonzero-spin edge values in this statement are continuous numerator limits. The original nonnegative high atoms remain separate. Increasing \(R_*\) to include \(L\), global exterior continuum nonnegativity is therefore equivalent to the finite condition

\[
q_{b,j}(e)\ge0\qquad
j\in\mathbb Z,\quad \max(b,|j|)<e\le R_*b.
\tag{T4}
\]

For every finite \(U\ge b\) and every integer \(J\), define the ordinary absolute continuum mass

\[
M_J(U)=
\int_{\max(b,|J|)}^U
\frac{|q_{b,J}(e)|}{w_J(e)}\,de,
\tag{T5}
\]

with value zero for an empty interval. Under (T1), regardless of whether the continuum is positive in the remaining interval, one has

\[
\boxed{
\log(2+M_J(U))
\le A\sqrt{aU}+BU+C\log a.
}
\tag{T6}
\]

The same bound holds for the sum of these masses over all physical spins, after enlarging the absolute constants. Constants are independent of \(U/b\), \(J\), and \(b/a\). Under (T4), these absolute masses are the ordinary positive masses.

### Normalization

The [positive censored-pair baseline](gapped-continuous-reference.md#positive-censored-pair) is

\[
C_a=F_{\rm MWK}+6\Theta
+\mathcal P_{a/100,K}+\mathcal P_{a/100,-K},
\qquad K=31a/100,
\]

where

\[
\Theta(x+iy)=\sqrt y\sum_{m,n\in\mathbb Z}
e^{-\pi y(m^2+n^2)+2\pi imnx}.
\]

The four vacuum inputs are \((-a,0),(1-a,1),(1-a,-1),(2-a,0)\), with coefficients \(1,-1,-1,1\). The two censored inputs have energy \(a/100\), spins \(\pm K\), and multiplicity one. Their direct atoms lie above \(b\) and remain nonnegative. The theta atoms have energy \((m^2+n^2)/2\), spin \(mn\), and their full original multiplicities are retained.

Use weighted continuum coordinates

\[
w_0(e)=e,\qquad w_j(e)=\sqrt{e^2-j^2}\ (j\ne0),\qquad
d\mu_j(e)=de/w_j(e),\qquad
g(e,j)=\mathbf1_{j=0}\sqrt e.
\]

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
\tag{T7}
\]

Each cosine is interpreted by its even entire series, also for the vacuum and censored inputs. In particular the square roots in this expression introduce no branch choice. Put \(R=Q+12g\otimes g\), \(P_b=I+R_{LL}\), and

\[
\mathcal H_b=\bigoplus_{|j|<b}
L^2((|j|,b),d\mu_j).
\]

The [full inverse estimate](low-band-kernel.md#exponential-inverse-upper-bound) is

\[
\|P_b^{-1}\|\le e^{C_{\rm inv}b},\qquad b\ge1,
\tag{T8}
\]

with one absolute \(C_{\rm inv}\). Neither this estimate nor the source estimate below requires \(H_b\ne0\).

Let \(\nu^{\rm at}\) be the positive measure of the preprocessed positive-energy theta atoms, with their original multiplicities. Its support is in \(0<E\le b\), depending on the fixed convention at the cutoff. Write

\[
\rho=q_{C_a}-Q_{\nu^{\rm at}},\qquad
D=4d(K)-\sum_Jc_J\nu_J^{\rm at}(\mathbb R),
\]

where \(c_0=-1\) and \(c_J=2d(|J|)\) for \(J\ne0\). Here \(\rho\) denotes the weighted continuum source, not its density relative to Lebesgue energy. The actual definition is

\[
H_b=\mathfrak a_b(P_b^{-1}g_b),\qquad
\lambda=\frac{\mathfrak a_b(P_b^{-1}\rho_L)-D}{H_b},\qquad
f=P_b^{-1}(\rho_L-\lambda g_b),\qquad
\nu=\nu^{\rm at}+f\,d\mu.
\tag{T9}
\]

The threshold functional \(\mathfrak a_b(f)=\sum_Jc_J\int f_Jd\mu_J\) is used on the admitted finite-mass response, not as a bounded functional on the entire Hilbert space. The exact equation at the scalar origin gives

\[
f_0(e)=-\left(\lambda+12\langle g_b,f\rangle\right)\sqrt e+O(e),
\]

so this response has ordinary finite scalar mass. Nonzero-spin endpoints have integrable reference weight. Consequently all the measures and moments used below are ordinary finite measures at each admitted cutoff.

The exact threshold identity and exterior formula are

\[
\sum_Jc_J\nu_J(\mathbb R)=4d(K),\qquad
q_b(e,j)=q_{C_a,j}(e)-\Lambda g(e,j)-Q_\nu(e,j),
\quad \Lambda=\lambda+12\langle g_b,f\rangle.
\tag{T10}
\]

Thus the scalar threshold is canceled. The complete rank-one coefficient \(\Lambda\), including its signed half-moment, is retained.

### Source estimate

For all six actual vacuum or pair inputs, \(|E+J|,|E-J|\le a\). At a physical output \(e\ge|j|\), the two cosine arguments in (T7) satisfy

\[
|z_+|+|z_-|\le\frac{4\pi\sqrt{ae}}s,\qquad
|z_+|^2+|z_-|^2\le\frac{8\pi^2ae}{s^2}.
\]

The elementary entire-function bound

\[
|\cos z_+\cos z_--1|
\le C(|z_+|^2+|z_-|^2)e^{|z_+|+|z_-|}
\]

together with \(|S(j,J;s)|/s\le1\) bounds the full higher denominator sum by

\[
Cae\sum_{s\ge1}s^{-2}e^{4\pi\sqrt{ae}/s}
\le Cae\,e^{4\pi\sqrt{ae}}.
\]

The joint arithmetic estimate \(|Z_{j,J}(1/2)|\le C|jJ|\) bounds the continued constants of the finite input list by \(Ca|j|\le Cae\). They vanish at scalar output. Hence the full baseline continuum, including every denominator and continued constant, obeys

\[
\boxed{|q_{C_a,j}(e)|\le Cae\,e^{4\pi\sqrt{ae}},
\qquad e\ge|j|.}
\tag{T11}
\]

For the theta preprocessing, lattice counting gives

\[
\|\nu^{\rm at}\|_{\rm TV}\le Cb,\qquad
M_{1/2}(\nu^{\rm at})\le Cb^{3/2},\qquad
M_1(\nu^{\rm at})\le Cb^2.
\tag{T12}
\]

The [complete compact-kernel estimate](#complete-compact-kernel-estimate), (F5), therefore gives

\[
|Q_{\nu^{\rm at}}(e,j)|
\le Cb^{3/2}\sqrt e\log(2+b).
\tag{T13}
\]

At the scalar origin the quadratic cosine estimate instead gives

\[
\boxed{|\rho_0(e)|
\le C\left[ae\,e^{4\pi\sqrt{ae}}+b^2e\right].}
\tag{T14}
\]

This explicitly retains the vanishing scalar energy factor. It also verifies the source hypothesis used for the ordinary response in (T9).

The full-spin comparison vectors satisfy

\[
\sum_j\int_{|j|}^b e\,d\mu_j(e)\le Cb^2,
\qquad
\sum_j\int_{|j|}^b e^2\,d\mu_j(e)\le Cb^3.
\tag{T15}
\]

Indeed the scalar integrals are \(b\) and \(b^2/2\), respectively. For nonzero spin the first is \(\sqrt{b^2-j^2}\), and the second is at most \(b\sqrt{b^2-j^2}\); summing all \(O(b)\) spins proves the bounds. This includes arbitrarily recent spin openings. Equations (T11), (T13), and (T15) yield

\[
\boxed{
\|\rho_L\|\le C\left[
ab^{3/2}e^{4\pi\sqrt{ab}}+b^{5/2}\log(2+b)
\right]
\le Cab^2e^{4\pi\sqrt{ab}}.
}
\tag{T16}
\]

The last inequality holds uniformly for \(1\le b<a/100\), after one absolute enlargement of the lower charge threshold. It uses \(\sqrt b\log(2+b)\le Ca\), not a lower bound on \(b/a\). No Gaussian packet asymptotic is used.

### Coefficient estimate

Retain the universal thermal weight and two-sign theorem (W3)–(W7):

\[
h_j(e)=e^{-x}x(x^2-9x/2+3),\qquad x=2\pi e,
\]

\[
m_\pm(b)=\sum_{|j|<Lb}\int_{\max(b,|j|)}^{Lb}
h_j(e)(\pm\eta_{g,b}(e,j))_+d\mu_j(e)
\ge e^{-K_{\rm sign}b},\qquad b\ge1.
\tag{T17}
\]

Here \(L>3\) and \(K_{\rm sign}\) are absolute, and
\(\eta_{g,b}=g-R_{HL}P_b^{-1}g_b\). The weight is strictly positive in this exterior range. Its integral against the full physical reference measure on \(e\ge1\) is bounded by an absolute constant, by the unit-slab bound in the proof of (W7).

The full row norm, including the scalar rank term, is

\[
\|R_{(e,j)L}\|\le C\sqrt e\,b\log(2+b).
\tag{T18}
\]

It follows from (F5), reciprocity, and \(\|\sqrt E\|_{\mathcal H_b}\le Cb\). Define the unshifted residual

\[
\eta_{\rho,b}(e,j)=\rho(e,j)-R_{(e,j)L}P_b^{-1}\rho_L.
\]

On \(b\le e\le Lb\), (T11)–(T13) bound the source by
\(C_L[ab e^{4\pi\sqrt{Lab}}+b^2\log(2+b)]\). Applying (T8), (T16), and (T18) to the second term gives

\[
\sup_{\substack{b\le e\le Lb\\|j|\le e}}
|\eta_{\rho,b}(e,j)|
\le C_Lab^5
\exp\!\left[4\pi\sqrt L\sqrt{ab}+C_{\rm inv}b\right].
\tag{T19}
\]

The polynomial power is deliberately loose: the inverse-row product before simplification is bounded by
\(C_Lab^{7/2}\log(2+b)e^{4\pi\sqrt{ab}+C_{\rm inv}b}\).
The full weighted absolute residual mass \(A_{a,b}\) on the sign window has the same upper bound as (T19), with another absolute constant.

Under (T1), the exact identity \(q_b=\eta_{\rho,b}-\lambda\eta_{g,b}\) implies

\[
\lambda m_+(b)\le A_{a,b},\qquad
-\lambda m_-(b)\le A_{a,b}.
\]

Thus (T17) gives

\[
|\lambda|\le Cab^5
\exp\!\left[4\pi\sqrt L\sqrt{ab}+(C_{\rm inv}+K_{\rm sign})b\right].
\tag{T20}
\]

There is no division by a lower bound for \(H_b\) in this estimate. Nonvanishing of \(H_b\) remains necessary to define the actual family in (T9).

For the actual finite measure, Cauchy–Schwarz and (T12), (T15) give

\[
M_{1/2}(\nu)
\le Cb^{3/2}+Cb\|f\|,
\qquad
\|f\|\le e^{C_{\rm inv}b}
\left(\|\rho_L\|+|\lambda|\sqrt b\right).
\tag{T21}
\]

Define \(\mathcal U_a\) exactly as in (F13), choosing its absolute constant large enough to include the full rank-one coefficient:

\[
\mathcal U_a=|\lambda|+C\log(2+b)M_{1/2}(\nu).
\tag{T22}
\]

Equations (T16), (T20), and (T21) imply

\[
\mathcal U_a\le Cab^8
\exp\!\left[4\pi\sqrt L\sqrt{ab}+(2C_{\rm inv}+K_{\rm sign})b\right].
\tag{T23}
\]

For example, the intermediate bound is
\(\|f\|\le Cab^{11/2}e^{4\pi\sqrt L\sqrt{ab}+(2C_{\rm inv}+K_{\rm sign})b}\).
Multiplication by \(b\log(2+b)\) is absorbed by \(b^8\). Taking logarithms and using \(\log b\le\log a\) proves (T2), with absolute constants.

### Reserve at a multiple of the cutoff

The full [baseline margin](gapped-continuous-reference.md#nonzero-spin-margin), (24), is

\[
q_{C_a,j}(e)\ge m_a(e):=
c_*a^{-3/2}e^{D_*\sqrt{ae}},\qquad
e\ge1,\quad |j|\le e,\qquad D_*=2\pi\sqrt{0.59}>2.
\tag{T24}
\]

It includes the scalar normalization, all denominators, the continued constants, and both nonzero-spin edge orientations. Its charge threshold and constants do not depend on \(b\). Equations (T10), (F5), and (T22) give the exact full-response error envelope

\[
|q_b(e,j)-q_{C_a,j}(e)|\le\sqrt e\,\mathcal U_a.
\tag{T25}
\]

Here the estimate retains \(12\langle g_b,f\rangle\) in \(\Lambda\); it has not replaced \(\Lambda\) by \(\lambda\).

To check the polynomial prefactor precisely, put \(t=\sqrt{ae}\). The error divided by the margin in (T24) is

\[
\frac{\sqrt e\,\mathcal U_a}{m_a(e)}
=\frac{a\mathcal U_a}{c_*}\,t\,e^{-D_*t}.
\tag{T26}
\]

For \(t\ge1\), \(\log t\le t\le D_*t/2\), so (T26) is at most
\((a\mathcal U_a/c_*)e^{-D_*t/2}\). Therefore the exact sufficient half-margin condition is

\[
\frac{D_*}{2}\sqrt{ae}
\ge\log\left(2+\frac{2a\mathcal U_a}{c_*}\right).
\tag{T27}
\]

Indeed, with \(x=a\mathcal U_a/c_*\), the resulting ratio is at most \(x/(2+2x)<1/2\). This is the argument of (F21), used directly; it never assumes \(e\ge Ca\).

By (T2), there are absolute \(A_1,B_1,C_1\) such that the right side of (T27) is at most

\[
A_1\sqrt{ab}+B_1b+C_1\log a.
\]

For every \(1\le b<a/100\),

\[
b\le\tfrac1{10}\sqrt{ab},\qquad
\frac{\log a}{\sqrt{ab}}\le\frac{\log a}{\sqrt a}\longrightarrow0.
\tag{T28}
\]

Increase one absolute charge threshold so that \(C_1\log a\le\sqrt a\). Then the right side of (T27) is at most
\((A_1+B_1/10+1)\sqrt{ab}\). Choose once

\[
R_*\ge\max\left\{L,1,
\left[\frac{2(A_1+B_1/10+2)}{D_*}\right]^2\right\}.
\tag{T29}
\]

Every \(e\ge R_*b\) satisfies (T27), uniformly in spin and in unbounded output energy. Thus the error in (T25) is less than half \(m_a(e)\). Since \(q_{C_a,j}(e)\ge m_a(e)\),

\[
q_b(e,j)\ge q_{C_a,j}(e)-\tfrac12m_a(e)
\ge\tfrac12q_{C_a,j}(e),
\]

which proves (T3). There is no transition assumption \(e\asymp a\): the proof applies at \(e=R_*b\), however small the fixed ratio \(b/a\) is, once \(b\ge1\) and \(a\ge a_0\).

If the finite condition (T4) holds, it contains (T1); (T3) covers its complement. Conversely global positivity implies (T4). This proves the stated equivalence. The same reasoning includes the full nonvacuum measure because low continuum and the scalar threshold have been canceled exactly, and every remaining direct theta or censored atom is nonnegative. It does not establish (T4).

Choosing a fixed \(0<\kappa<1/(100R_*)\) puts \(R_*b=R_*\kappa a<a/100\). Constants and the large-charge threshold in this proof remain independent of that choice, subject to \(b=\kappa a\ge1\). The reserve is a pointwise lower bound on the actual spectrum above \(R_*b\), not an additional modular component.

### Ordinary mass on a finite interval

Under (T1), combine the complete baseline upper estimate (T11) with (T25):

\[
|q_{b,J}(e)|
\le Cae\,e^{4\pi\sqrt{ae}}+\sqrt e\,\mathcal U_a,
\qquad e\ge\max(b,|J|).
\tag{T30}
\]

Fix a finite \(U\ge b\) and \(\ell=\max(b,|J|)\). If \(\ell>U\), the interval is empty and its mass is zero. For the following calculation assume \(\ell\le U\). For \(J\ne0\),

\[
\int_\ell^U\frac{e\,de}{\sqrt{e^2-J^2}}
=\sqrt{U^2-J^2}-\sqrt{\ell^2-J^2}\le U.
\tag{T31}
\]

Because \(e\ge1\), the same upper bound holds with numerator \(\sqrt e\). This includes \(\ell=|J|\): the edge singularity is integrable. For scalar output the corresponding integrals are

\[
\int_b^U\frac e e\,de=U-b\le U,
\qquad
\int_b^U\frac{\sqrt e}e\,de
=2(\sqrt U-\sqrt b)\le2U.
\tag{T32}
\]

Applying (T31)–(T32) to (T30) proves the ordinary absolute-mass estimate

\[
\boxed{
M_J(U)\le CU\left[a e^{4\pi\sqrt{aU}}+\mathcal U_a\right].
}
\tag{T33}
\]

There is no lower bound on the interval length or exclusion of a physical edge. It applies to any subinterval of \([\max(b,|J|),U]\) by monotonicity of absolute mass. In particular, no constant depends on \(U/b\).

From \(b\le U\), the coefficient estimate (T2) implies

\[
\log(2+\mathcal U_a)
\le A\sqrt{aU}+BU+C\log a.
\]

Taking logarithms in (T33), and using \(\log U\le U\), gives (T6), after enlarging the coefficient of \(U\) and the other universal constants. There are at most \(2\lfloor U\rfloor+1\le3U\) physical spins. Consequently

\[
\sum_{|J|\le U}M_J(U)
\le CU^2\left[a e^{4\pi\sqrt{aU}}+\mathcal U_a\right],
\tag{T34}
\]

and the same logarithmic form (T6) applies to the sum. Restricting to any collection of initial spins only decreases this absolute bound. Separately counting every retained theta atom with energy at most \(U\) costs \(O(U)\), and the two direct pair atoms cost at most two; the threshold atom is zero. These separate atom counts do not change the logarithmic upper bound.

The interval-mass bound includes the initial range \(b\le U\le a\) as a particular case, and also controls every later finite interval. The additional factor \(U\) in the full-spin sum (T34) costs only another \(\log U\le U\). All constants remain independent of \(U/b\) and \(b/a\). The actual condition \(H_b\ne0\) remains part of the definition; no denominator separation is inferred. Neither the sign window nor the local lower mass needed for an integer quadrature is proved here. No discrete integer spectrum or Conjecture C conclusion follows.

## Uniform doubling of the actual continuum

The actual limiting family has uniform doubling across all output spins and energies whenever its finite-window nonnegativity condition holds. The proof uses a positive comparison profile in the remote tail, including the transition from the vacuum term to the censored-pair term near a spin edge. Analyticity handles the remaining compact region. This removes a qualitative regularity hypothesis from the [moment-matched integer construction](global-integer-correction.md#moment-matched-integer-construction); it does not establish that construction's absolute local-mass condition.

### Statement and scope

Fix a sufficiently large allowed \(a=100K/31\) and \(b\in[a/400,a/200]\) with \(H_b\ne0\). Use exactly the prescribed [limiting constant-anchor family](#the-actual-threshold-compatible-correction), including its low theta preprocessing and scalar threshold cancellation. Its ordinary continuum density is \(\rho_{b,j}(e)=q_b(e,j)/w_j(e)\), with \(w_0(e)=e\) and \(w_j(e)=\sqrt{e^2-j^2}\) at nonzero spin. Assume (W1), or equivalently the resulting global exterior nonnegativity.

**Proposition.** There is a finite \(D_{a,b}\) such that the continuum measure restricted to every cell

\[
I=[L,U],\qquad L\ge\max(b,|j|),\qquad
\frac12\le U-L\le1
\tag{G1}
\]

is doubling with constant at most \(D_{a,b}\), uniformly over every integer spin and every unbounded cell location. Precisely, writing \(\nu_I=\rho_{b,j}(e)\mathbf1_I\,de\), this means

\[
\nu_I([x-2r,x+2r])\le D_{a,b}\nu_I([x-r,x+r])
\qquad(x\in I,\ r>0).
\]

The definition is unchanged by affine rescaling of the cell. The density is positive almost everywhere on its exterior support. There is also a finite \(T_{a,b}\) such that cells with \(L\ge T_{a,b}\) have doubling constant at most \(Ce^{Ca}\), with absolute \(C\). The onset retains the full actual scalar coefficient and seed measure. No effective bound on the compact-region contribution to \(D_{a,b}\), and no charge-uniform bound for that total constant, is asserted.

### Full-denominator positive comparison

Put \(j_*=|j|\), \(u=e+j_*\), \(v=e-j_*\), and

\[
\alpha=2\pi\sqrt a,\quad \beta=2\pi\sqrt{a-2},\quad
\omega=2\pi\sqrt m,\quad m=\frac{3a}{10},\quad n=\frac{8a}{25},
\]

\[
D_a(x)=\cosh(\alpha\sqrt x)-\cosh(\beta\sqrt x),
\quad V=2D_a(u)D_a(v),\quad P=2\cosh(\omega\sqrt u),
\quad W=V+P.
\tag{G2}
\]

The vacuum denominator-one numerator is \(V\). The censored pair's denominator-one numerator is exactly

\[
T_1=2\cosh(\omega\sqrt u)\cos(2\pi\sqrt{nv})
+2\cos(2\pi\sqrt{nu})\cosh(\omega\sqrt v)-4.
\tag{G3}
\]

These formulas also hold at \(j=0\). The [scalar baseline formula](gapped-continuous-reference.md#scalar-margin), (11), gives denominator-one vacuum contribution \(2D_a(e)^2\); its pair formula (13), multiplied by four, is (G3) at \(u=v=e\). The scalar continued central coefficient is zero.

The existing [full-denominator estimates](gapped-continuous-reference.md#nonzero-spin-margin), (18)–(19), give

\[
q_{C_a,j}(e)=V+T_1+\mathcal R_a(e,j),
\]

\[
|\mathcal R_a(e,j)|
\le C_a(1+e)\left[
e^{\alpha(\sqrt u+\sqrt v)/2}
+e^{\omega(\sqrt u+\sqrt v)/2}+1
\right].
\tag{G4}
\]

This includes every denominator \(s\ge2\) and the continued zeroth coefficients. The same proof covers the scalar sector: each subtracted denominator product is bounded by \(C_ae\,s^{-2}\) times its indicated exponential with the \(1/s\) factor in the exponent. Then \(|S(j,J;s)|/s\le1\) and \(\sum s^{-2}<\infty\) give (G4). The [proved fixed-input arithmetic bound](spinning-seed-route.md#fixed-input-spin-estimate) makes the remaining central term \(O_a(1+|j|)\). No conjectural uniform Kloosterman-zeta estimate is used.

Let \(\delta=1/(100a)\). On \(0\le v\le\delta\), the cosine multiplying the first term in (G3) is at least \(3/4\), while the absolute value of its second term minus four is bounded by an absolute constant. Thus

\[
\frac34P-C\le T_1\le P+C.
\tag{G5}
\]

Since \(\omega>\alpha/2\), equation (G4) is \(o(P)\), uniformly in this edge region as \(e\to\infty\) at fixed \(a\). Here \(\sqrt v\) is bounded, \(u\to\infty\), and the polynomial factor cannot close the strictly positive exponential gap. The pair denominator tail has a still smaller rate. Consequently, beyond a finite onset depending on \(a\),

\[
\frac12(V+P)\le q_{C_a,j}(e)\le2(V+P)
\qquad(0\le v\le\delta).
\tag{G6}
\]

For \(v\ge\delta\), both \(u\) and \(v\) are at least \(\delta\). The positive function \(D_a(x)e^{-\beta\sqrt x}\) has a strictly positive infimum on \([\delta,\infty)\): it is continuous and positive and tends to infinity. Hence

\[
V\ge c_a e^{\beta(\sqrt u+\sqrt v)}.
\tag{G7}
\]

The pair term and \(P\) are bounded by \(C_ae^{\omega(\sqrt u+\sqrt v)}\). For sufficiently large allowed \(a\), one has \(\beta>\max(\alpha/2,\omega)\). Therefore (G4), the complete pair term and \(P\) are all \(o(V)\), uniformly over \(v\ge\delta\) as \(e\to\infty\). The uniformity follows from \(\sqrt u+\sqrt v\ge\sqrt{2e}\). After increasing the onset, (G6) holds throughout this region as well, including the scalar sector.

The actual formula (F12) retains the exact finite measure and rank-one coefficient:

\[
q_b(e,j)=q_{C_a,j}(e)-\Lambda g(e,j)-Q_\nu(e,j),
\qquad
|\Lambda g+Q_\nu|\le\mathcal U_a\sqrt e,
\tag{G8}
\]

with \(\mathcal U_a\) from (F13). All atoms and the scalar threshold remain separate as in (F9)–(F12). Since \(W\ge P\ge e^{\omega\sqrt u}\ge e^{\omega\sqrt e}\), the error in (G8) is \(o(W)\), uniformly in every output spin at each fixed admitted \((a,b)\). There is consequently a finite \(T_{a,b}\ge\max(2,b)\) with

\[
\boxed{
\frac14W(e,j)\le q_b(e,j)\le4W(e,j)
\qquad(e\ge T_{a,b},\ |j|\le e).
}
\tag{G9}
\]

The constants are deliberately loose. This comparison retains every denominator, the continued central coefficients, \(\lambda\), its rank-one addition to \(\Lambda\), and the actual ordinary low measure. It does not infer an actual derivative estimate from a Hilbert-norm bound.

### Uniform doubling of the comparison density

At every spin, including \(j=0\), one has \(w_j(e)=\sqrt{uv}\). Define

\[
p_a=\pi(\sqrt a+\sqrt{a-2}),\qquad
r_a=\pi(\sqrt a-\sqrt{a-2}),\qquad
F_t(x)=\frac{\sinh(t\sqrt x)}{t\sqrt x},\quad F_t(0)=1.
\tag{G10}
\]

The exact difference-of-coshes factorization is

\[
D_a(x)=2p_ar_a\,xF_{p_a}(x)F_{r_a}(x).
\tag{G11}
\]

Every power-series coefficient is positive. Comparing coefficients in \(F_t'\) and \(F_t\) gives

\[
0\le F_t'(x)\le\frac{t^2}{6}F_t(x),\qquad x\ge0.
\tag{G12}
\]

Indeed the coefficient ratio at degree \(k\) is \(t^2/[2(2k+3)]\le t^2/6\). Similarly, for \(C_m(x)=\cosh(\omega\sqrt x)\), that ratio is \(\omega^2/[2(2k+1)]\), so

\[
0\le C_m'(x)\le2\pi^2m\,C_m(x).
\tag{G13}
\]

Consequently \(H_a(x)=D_a(x)/x\), continuously defined at zero, is positive and satisfies

\[
0\le(\log H_a)'(x)\le\frac{2\pi^2(a-1)}3.
\tag{G14}
\]

The two positive pieces of the ordinary comparison density are

\[
\frac V{\sqrt{uv}}=2\sqrt{uv}\,H_a(u)H_a(v),
\qquad
\frac P{\sqrt{uv}}=2u^{-1/2}v^{-1/2}C_m(u).
\tag{G15}
\]

On a unit cell with \(L\ge\max(2,j_*)\), the variable \(u\) changes by at most one and \(u\ge2\). Each density in (G15) is a power weight \(v^{1/2}\) or \(v^{-1/2}\), times a positive factor whose ratio anywhere on the cell is at most \(e^{Ca}\). This follows from (G13)–(G14); the additional power \(u^{\pm1/2}\) has ratio at most \(\sqrt{3/2}\). Therefore, on each cell, (G15) is comparable, with constants depending only on \(a\), to

\[
A_I(e-j_*)^{1/2}+B_I(e-j_*)^{-1/2},
\qquad A_I,B_I>0,
\tag{G16}
\]

without any bound on the amplitude ratio \(A_I/B_I\).

The power weights \(x^{\pm1/2}\) on the half-line are doubling with an absolute constant. Their ball masses are explicit differences of powers with exponent \(1/2\) or \(3/2\). After rescaling the radius, the ratio of doubled-ball mass to ball mass is a continuous function of center divided by radius on \([0,\infty)\), tending to two at infinity; its denominator is positive throughout. It therefore has a finite absolute supremum.

Restricting a doubling measure on the half-line to any interval preserves a bounded doubling constant. To check this directly, let \(J_r\) be the intersection with a radius-\(r\) ball centered in that interval. Its doubled-radius intersection \(J_{2r}\) has length at most twice that of \(J_r\). If \(z\) is the midpoint of \(J_r\) and \(\ell_r\) its length, then \(J_r\) is the radius-\(\ell_r/2\) ball about \(z\), whereas \(J_{2r}\) lies in the radius-\(3\ell_r/2\) ball. Two doublings of the original measure suffice. This includes intervals beginning at the edge \(x=0\).

Positive sums of weights with one common doubling constant retain that constant, independently of their coefficients. Bounded positive comparison of densities also preserves doubling. Equations (G15)–(G16) therefore give a bound \(Ce^{Ca}\) for \(W/\sqrt{uv}\) on every unit cell, uniformly in spin and cell position, including cells beginning at a spin edge. Equation (G9) transfers this bound to the actual tail density. The oscillatory pair term was not treated as separately positive outside the edge region.

### The compact region and analytic zeros

For each fixed output spin, the complete exterior numerator \(q_b(e,j)\) is real analytic on a neighborhood of every positive compact interval meeting its physical exterior. At nonzero spin, the full subtracted cosine or cosh kernel is entire in \(e\): its series converges normally on complex compact sets by the \(s^{-2}\) bound. The central coefficient is independent of \(e\), and integration against the actual compact finite measure preserves analyticity. The scalar \(g=\sqrt e\) is analytic near every positive interval, and \(b>0\) excludes its branch point. The baseline obeys the same normal-convergence argument. These facts include nonzero-spin edges: the numerator, rather than its ordinary density, extends analytically there.

The tail comparison shows that \(q_b\) is not identically zero in any spin sector. Under the global nonnegativity premise, each compact exterior interval therefore has only finitely many numerator zeros, each of finite order. Interior zeros have even order. A lower-endpoint zero may have any nonnegative integer order. Near an ordinary interior zero, division by \(w_j\) gives a positive smooth factor times \(|e-e_0|^{2r}\); near a spin edge it gives a positive smooth factor times \((e-|j|)^{r-1/2}\), with \(r\ge0\). At a cutoff \(b>|j|\), the denominator is smooth and positive. All resulting power exponents are greater than \(-1\).

Such a fixed density is uniformly doubling on all cells in a fixed compact interval. Isolate its finitely many numerator zeros and any included spin-edge endpoint in disjoint relative neighborhoods. This includes a spin edge with nonzero numerator, where the density still has exponent \(-1/2\). In each neighborhood the density is boundedly comparable to one integrable power weight; away from these zeros and edges it is bounded above and below by positive constants. The same elementary power-weight calculation gives a uniform bound for sufficiently small radii. For radii bounded below, cell lengths are at least \(1/2\), so every denominator intersection contains an interval of uniformly positive length. Its mass has a positive minimum by continuity and compactness, while numerator masses are bounded by the finite total mass of the compact region. This controls the remaining radii uniformly. No uniform bound on the number or order of these finitely many zeros is needed at fixed \((a,b)\).

Only finitely many spins meet \(e\le T_{a,b}+1\). Apply the compact argument in each and take the maximum of the finitely many constants. Cells beginning above \(T_{a,b}\) are covered by (G9)–(G16); every cell beginning below it lies in the compact region already treated. This proves the proposition, including positivity almost everywhere of the actual continuum.

The result removes existence of uniform doubling as a separate assumption for the actual limiting family once (W1) is proved. It does not prove (W1), does not control the compact-region constant \(D_{a,b}\) effectively in \(a\) or \(b\), and does not verify the absolute quadrature mass inequality involving \(C(2D_{a,b})\) in the [integer construction](global-integer-correction.md#conditional-theorem). The finite initial mass requirement remains a separate quantitative step.

## Verification

The exact Schur identity and interior derivative were independently reconstructed. A separate endpoint derivation established the integer-spin expansion through order \(\delta\), its differentiated form, the old- and new-sector solution changes, and the distinct scalar zero-endpoint behavior. The threshold mass-functional domain and its multiplier derivatives received independent checks. The lead independently checked the full temporary proof, including the explicit atom-preprocessing jump and the two small-band kernel signs, and separately reconstructed the bordered finite increment and its inverse criterion. Complete-file review accepted that transcription. The fixed-source, small-cutoff corollary and its passage to remote finite anchors were then independently checked by both the lead and the endpoint reviewer. A final prose correction distinguishes this negative small-cutoff conclusion from the unresolved proportional-cutoff regime.

The scoped artifact, local heading-link and whitespace checks passed. The initial inverse-response conclusions concern fixed finite cutoffs and the stated small-cutoff regime. Those identities alone claim no positivity-preserving inverse or uniform large-cutoff estimate. The later kernel theorem supplies an exponential inverse upper bound, and (F22) supplies a quantitative positive tail; the intervening continuum sign remains unresolved.

The proportional-cutoff packet was independently derived and then reviewed in full after integration into this note. The lead checked its exact vacuum-null coefficient and all Gaussian integrals. Final review accepted the three norm and moment constants, the scalar correlation, and the full-denominator domination after separating the polynomial theta endpoint term and restricting the positivity statement to the leading packet.

The first-action derivation received independent checks of its exponential total-variation error, auxiliary continuation, spin-Poisson regularity, coprimality phase and factor eight. The disk identity, both vacuum-null shifts and the Bessel prefactor were separately reconstructed, and the sector of the cited DLMF expansion was inspected directly. Complete-file review accepted (A1)–(A18) after integration, including the physical integer-output qualification and the distinction between an absolute channel error and a full-sum or inverse estimate. The scoped artifact, heading-link, equation-tag, display-spacing and whitespace checks passed again.

The full scalar first-action proof was independently reconstructed by the lead and a separate reviewer. Their checks covered absolute Ramanujan reindexing, the totient comparison and its coefficient, the divisor-weighted Gaussian mass, every input endpoint, and replacement of both the packet and its scalar moment by the actual preprocessed source. Complete integration review accepted (B1)–(B18), the nonzero negative scalar limit, the exact rank-one cancellation, the scalar boundary-strip consequence and the local anchor rates. The same scoped checks passed after integration. These estimates concern one action on the actual source; they do not estimate its inverse response or determine a nonzero-spin exterior sign.

The fixed-nonzero-spin theorem received independent checks of the global Gaussian variation error, the null-product cancellation, energy collapse, phase linearization and the exact central coefficient. A separate reciprocal-sum audit checked both signs of the Poisson index, the periodic mean and discrepancy, the scaled variation estimate, and absolute summability of the symmetric shifted branch at resonance. The lead read the complete durable proof, and complete-file review accepted (C1)–(C33), including the boundary-strip ratio and the fixed-output-spin quantifier. Artifact, relative-link, heading-link, equation-reference, display-spacing, heading-nesting and whitespace checks passed; no temporary proof dependency remains.

The extension through the Gaussian spin range received independent checks of the weighted source variation, uniform phase reduction and every growing-spin occurrence in the reciprocal sum. The cited finite-modulus Weil bound was inspected directly, and its full auxiliary remainder was reconstructed with both index signs. Separate reviews accepted the positive Hecke average, exact arithmetic-progression selection, Selberg transfer and explicit approach to the Eisenstein pole. The lead read the complete durable (D1)–(D37), and two independent reviewers accepted the full integration, including the one-log bound and the all-spin boundary ratio. Final wording distinguishes scalar \(K\) from its rank-one-corrected action \(R\). Scoped artifact, relative-link, equation-reference, display-spacing, heading-nesting and whitespace checks passed; all 137 equation tags are unique. No inverse response or repaired-continuum sign follows from this first-action estimate.

The actual-exterior observable was independently reconstructed and accepted before integration. The lead accepted the complete temporary proof, and a separate reviewer accepted the full durable (E1)–(E10), including the exact inverse cancellation, scalar threshold and theta-atom bookkeeping, censored thermal pairing, absolute domain, positive Poisson weight through every spin edge and transformed-vacuum coefficient. Review also checked uniformity over admitted cutoffs without a lower bound on the compatibility denominator and the fixed finite-family qualification. The scoped check passed 11 input hashes, one Markdown file, fourteen relative links, eight Python syntax parses and fourteen JSON parses. All 147 equation tags are unique; both new dependency heading links, equation references, display spacing, heading nesting and whitespace passed. The conclusion is a positive weighted observable of the actual exterior continuum, with no pointwise positivity or negative-continuum witness.

The growing adjacent-profile diagnostic was independently reconstructed before integration. The lead and a separate reviewer accepted the complete retained (E11)–(E18), including the elementary alternating-series bound, two strictly exterior scalar witnesses, uniform linear degree range, signed Laplace/Gamma half-moment estimate and exact correction. Review also verified the Poisson-window extension and the distinction between a negative test weight and a negative repaired continuum. The scoped check passed 11 input hashes, one Markdown file, fifteen relative links, eight Python syntax parses and fourteen JSON parses. All 155 equation tags are unique; the new dependency heading, equation references, display spacing, heading nesting and whitespace passed. The result is a direct limitation of these individual amplification tests as nonnegative exterior witnesses, with no claim about more general growing profiles.

The large-output proof was independently reconstructed and accepted before integration. The lead and two separate reviewers accepted the complete retained (F1)–(F22) and every changed opening and historical scope statement. Their checks included the noncircular bounded auxiliary, exact theta normalization, full signed-index arithmetic transfer, scalar-inclusive higher denominator sum, actual atom and rank-one bookkeeping, admitted scalar mass domain, and explicit threshold-dependent positive tail. The scoped check passed 11 input hashes, one Markdown file, 22 relative links, eight Python syntax parses and fourteen JSON parses. All twelve added heading links, 177 unique equation tags, 233 internal equation references, 273 display pairs, heading nesting and whitespace passed. No temporary dependency, code or numerical artifact was added. Those estimates retain the actual scalar coefficient explicitly; the later selected-cutoff corollary bounds it along its specified selection. A uniform bound at every admitted cutoff and the intervening continuum sign remain unresolved.

The denominator-tail corollary was checked against the complete actual-numerator proof, including the upper bound's original-source scope and the possible cancellation in its quotient. A separate reviewer accepted the full retained (F23)–(F24), its dependency, and every changed opening and scope statement. The scoped check passed 11 input hashes, one Markdown file, 23 relative links, eight Python syntax parses and fourteen JSON parses. All five added heading links, 179 unique equation tags, 240 internal equation references, 275 display pairs, heading nesting and whitespace passed. The sufficient denominator-dependent onset does not assert that denominator separation is necessary, and the finite interval above the cutoff remains unresolved.

The selected-cutoff corollary was independently checked against both complete denominator proofs, including the single-valued complex domain, trace-class determinant growth, nonzero bordered germ and polynomial-cost propagation. The lead and a separate reviewer accepted the full retained (F25)–(F27) and every changed opening and historical scope statement. Their checks included the varying cutoff ratio, source-independent selection, actual scalar quotient, physical spin set, atom preprocessing and the ninth-power sufficient onset. The scoped check passed 11 input hashes, one Markdown file, 24 relative links, eight Python syntax parses and fourteen JSON parses. All 182 equation tags are unique; eight added heading links, 256 internal equation references, 278 display pairs, heading nesting and whitespace passed. The selection supplies a quantitative positive tail at every sufficiently large allowed charge, with no sign conclusion for the remaining interval or global gapped reference.

The linear-window theorem was independently reconstructed and accepted by the lead and three complete proof reviewers. The full durable W1–W15 retains the ordinary all-spin thermal null, scalar capacity anchor, quantitative analytic propagation, both signs after tail removal, actual unshifted source bound, real coefficient constraint and final constant ordering. A separate source reviewer accepted the full-spin application. All 197 equation tags are unique, including W1–W15; their new references, all 293 display pairs, heading nesting and whitespace passed. The full unit check passed 11 fixed input hashes, 99 Markdown files, 932 relative links, eight Python syntax checks and fourteen JSON parses; all thirty-three added heading links passed. No new source, numerical artifact or temporary proof dependency is used. The result reduces global continuum nonnegativity to the stated finite linear window without proving that window condition.

The actual-continuum doubling proof was independently derived and checked in full before integration. The lead and a separate reviewer accepted the scalar normalization, full denominator and central-coefficient remainder, exact actual threshold correction, uniform positive tail comparison, edge power-weight mixtures and the compact analytic-zero argument. Complete durable review accepted (G1)–(G16), the opening pointer and the final scope. A further source and kernel review clarified that the compact proof isolates included spin edges even when their numerator is nonzero; the resulting integrable exponent \(-1/2\) is now explicit. Scoped checks preserved every prior proof and verification paragraph, confirmed all 213 equation tags are unique, and checked the new equation references, nineteen added display pairs, six dependency heading links and whitespace. These checks retain the fixed admitted cutoff and the full actual coefficient; they infer no effective compact-region doubling constant or absolute quadrature capacity. No new external source or numerical artifact is needed for this proof.

The small-cutoff calibration received independent source and full-proof review, and the lead accepted its complete argument before integration. Separate review accepted the extension of the ordinary mass estimate to every finite \(U\ge b\), using \(\log U\le U\) for both individual intervals and the full-spin sum. Checks retained every actual vacuum and pair input, all theta multiplicities, the scalar-origin energy factor, the full rank-one coefficient, the ordinary threshold constraint, and the nonzero-spin edge primitive. The explicit error-to-baseline ratio proves the half-baseline estimate already at \(e=R_*b\), with absolute constants as \(b/a\) decreases. The integrated (T1)–(T34), opening scope and endpoint quantifiers were checked; all prior proof and verification text was preserved. Scoped checks passed 247 unique equation tags, 362 balanced display pairs, heading structure, all 46 local file and heading links, display spacing, control-character and whitespace checks. The sign window and the lower mass needed for integer quadrature remain unproved, and no discrete integer completion is inferred.
