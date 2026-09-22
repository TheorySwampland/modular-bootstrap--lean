# Counterexample construction: mathematical handoff

Inherited from lean-2. This note describes the implemented baseline, not a completed proof of the new [Theorem 2.2 target](theorem.md). Its integer parameter schedule and marker-at-cutoff initialization may be adapted; the fixed-gap and zero-threshold cases are outstanding work.

This note describes the [marker-and-integer-layer construction](source/marker.md), from local repair to the limiting spectrum. The [foundation note](foundation.md) supplies its analytic inputs and typed notation; the [source map](source-map.md) distinguishes the detailed reference proofs. Formalization progress is recorded in [STATE.md](../work/STATE.md).

## C1. Exact local repair

Fix input spin J. Let ν be a finite real signed measure supported on [L,V], with 0<L, |J|≤L<V<B. In the coordinate x=√(E−|J|), require vanishing moments through k≥1:

\[
\int x^r\,d\nu=0\quad(0\le r\le k).
\]

Zero mass gives a(ν)=0. For J=0 the first moment gives m_g(ν)=0; for other spins it is zero by definition. With the actual inverse and anchor, set

\[
u_{\nu,B}=P_B^{-1}[(R^{phys}\nu)|_{L_B}],\quad
\mu_{\nu,B}=\mu[u_{\nu,B}],\quad
\sigma_{\nu,B}=\nu-\mu_{\nu,B}+\mathfrak a(\mu_{\nu,B})\theta_B,
\quad \mathcal D_B(\nu)=\mathcal C_R(\sigma_{\nu,B}).
\]

Here u_{ν,B} is a Hilbert numerator and μ_{ν,B} an ordinary measure. From u+R_Bu=R_Bν, the complete low-band output is exactly ν. The threshold is zero, the vacuum unchanged, and the exterior has only continuous output. All seed support lies in the physical cone below 3B.

For e>B define the anchor's full exterior numerator

\[
A_B(j,e)=(R^{phys}\theta_B)_j(e)+\psi^{num}_{B,j}(e).
\]

For physical E=|J|+x² and u_E=P_B⁻¹R_phys(L_B,(E,J)), the exterior response kernel is

\[
\mathcal K^{phys}_{B,jJ}(e,x)=R^{phys}_{jJ}(e,E)
-(R^{phys}\mu[u_E])_j(e)+\mathfrak a(\mu[u_E])A_B(j,e).
\]

Its integral against νˣ is the exterior numerator of D_Bν. The ψ_num term is direct output and must not be omitted.

A holomorphic input extension uses Q_hol(e,|J|+z²), and replaces the scalar rank input √E by z only in the scalar input channel. This defines a separate K_hol that agrees with K_phys for nonnegative real x (with endpoint limits when needed). It is not a globally holomorphic composition of physical square roots. The same actual inverse and ordinary L¹ maps are used on its columns.

## C2. Moment cancellation and two exterior estimates

If νˣ is supported in an interval of length d centred at x₀, has zero moments through k, and F is holomorphic near |z−x₀|≤r with bound A, then, for θ=d/(2r)<1,

\[
\left|\int F\,d\nu^x\right|\le\|\nu\|_{TV}A\frac{\theta^{k+1}}{1-\theta}.
\]

Integrate away the Taylor polynomial and use Cauchy estimates on its remainder. Centre changes use finite binomial identities. Positivity of ν is not needed.

The inequality |Im√(z²+2m)|≤|Im z| for m≥0 bounds the entire cosine factors without asserting a globally analytic square-root branch. A disk of radius r produces output growth at most exp(4πr√e). Combining this with the fixed inverse, L¹ smoothing and full anchor output yields two sufficient estimates, uniformly over physical output spins, for some fixed polynomial degree p:

\[
|q_{D_B\nu,j}(e)|\le C\|\nu\|_{TV}(1+a+B+e)^p\rho^{-k}
 e^{CB+\gamma\sqrt{aB}+\gamma\sqrt{ae}},\quad e>B.
\]

This is the initial-cell estimate with r=η√a/2, γ=2πη, and ρ=η√a/d≥2. For every short cell with 1/2≤V−L≤1, d≤1, choose r=1 instead:

\[
|q_{D_B\nu,j}(e)|\le C\|\nu\|_{TV}(1+B+e)^p2^{-k}
 e^{CB+C_1\sqrt e},\quad e>B.
\]

Both estimates are needed: an initial small-energy restriction cannot be carried into an unbounded tail. Polynomial losses may be weakened as long as the later strict exponential budgets and order of constants remain valid.

## C3. Nonnegative polynomials and signed moments

For I=[u,u+d]⊂[0,∞), d>0, p≥0 on I, deg p≤k, put r=k+1. The default sufficient bounds are

\[
\|p'\|_\infty\le4r^3\|p\|_\infty/d,\qquad
\|p\|_\infty\le16r^3d^{-1}\int_Ip,
\]

\[
\int_Ix^2p(x)dx\ge\frac{d^2}{8192r^6}\int_Ip,
\qquad \operatorname{Var}_I(p)\le\frac{64r^6}{d}\int_Ip.
\]

Chebyshev coefficients give the derivative bound; integrating beside a maximum gives the second. Removing a left interval of length d/(64r³) loses at most one quarter of the integral and proves the x² bound. The derivative estimate also gives a Lipschitz constant, so summing over ordered partitions proves the variation estimate without derivative-root counting.

If an ordinary signed density satisfies f(x)≥Ax²−B, with A,B≥0, then

\[
\mathcal L(p)\ge\left(\frac{Ad^2}{8192r^6}-B\right)\int_Ip.
\]

A positive bracket gives strict finite-moment positivity and a variation reserve equal to that bracket times d/(64r⁶). This does not assert pointwise positivity of f. If variation is implemented as ∫|p′| rather than total variation, prove the relation needed by the quadrature theorem.

## C4. Exactly the prescribed number of unit nodes

The finite-dimensional goal is: on a nondegenerate compact interval I, a linear functional L on degree≤k polynomials has N=L(1)∈ℕ, N>0, is strictly positive on nonzero nonnegative polynomials, and satisfies

\[
L(p)\ge\beta\operatorname{Var}_I(p)\quad(p\ge0),\qquad \beta>1/2.
\]

Then there are x_i∈I for i∈Fin N with ∑ᵢp(x_i)=L(p) through degree k. Repeated nodes are allowed; arbitrary positive real quadrature weights do not meet this goal.

Two source routes are available. **Kane's interval specialization** represents the normalized moments by a positive probability measure on the moment curve's compact convex hull. Finite-dimensional separation and Carathéodory justify that representation. For the interval path, Kγ≤N/β, so Kane's prescribed-count condition N>Kγ/2 applies with exactly N nodes. A formal theorem with this scope may be reused; otherwise the specialized argument must be implemented.

**The English expansion's quantile/fixed-point route** gives a self-contained alternative. Put v(x)=(x,…,xᵏ), a*=L(v)/N, and C=conv(v(I)). Supporting-hyperplane margins place a* in its interior and a ball

\[
D=\{z:\|z-a_*\|_*\le r/N\},\quad 1/2<r<\beta,\quad
\|w\|_* =\sup_{u\ne0}|u\cdot w|/\operatorname{Var}(u\cdot v)
\]

inside that interior. For each z, minimize log∫exp(θ·v)−θ·z. Interior margins imply coercivity; the covariance Hessian is strictly positive. The unique minimizer depends continuously on z and supplies a strictly positive density with moments z. Its midpoint quantiles give a continuous approximate moment map Q_N with ‖Q_N(z)−z‖_*≤1/(2N). Brouwer applied to z↦a*+z−Q_N(z) gives exact moments.

This route replaces a design theorem with continuous minimizers, exponential densities and quantiles; it is not automatically cheaper. Search actual Lean support before choosing. The source-inspected Brouwer candidate supplies only its fixed-point step. No need to implement both routes or to develop node-selection continuity outside a proof that genuinely uses it. The construction itself needs only classical choice of a qualifying tuple.

## C5. Marker reference and vacuum estimates

Take a≥100 and 2≤b<a/100. The open low band excludes the marker δ_b=δ_(b,0). Define

\[
f_b=-[q_a^v+R^{phys}\delta_b]_{L_b},\quad
\mu_b=\mu[P_b^{-1}f_b],\quad t_b=7-\mathfrak a(\mu_b),
\]

\[
F^{ref}_{a,b}=F_{MWK}+\mathcal C_R(\delta_b+\mu_b+t_b\theta_b).
\]

The scalar right-hand side has O(e) and O(√e) terms, hence belongs to H_b and ordinary L¹. Smoothing proves the needed L¹ property of its inverse. The low continuum cancels exactly; the threshold calculation is

\[
-6-1+\mathfrak a(\mu_b)+7-\mathfrak a(\mu_b)=0.
\]

The 7 includes the marker seed's own −1 threshold. Apart from the marker the reference is a possibly signed density. There is no nonvacuum mass below b. The lattice theta function is absent; the continuous threshold anchor θ_b remains.

The denominator-one vacuum term is

\[
q^{(1)}_{a,j}(e)=2D_a(e+j)D_a(e-j),\quad
D_a(t)=\cosh(2\pi\sqrt{at})-\cosh(2\pi\sqrt{(a-2)t}).
\]

The exact four-term factorization keeps null subtractions. For a≥100,

\[
\frac{2\pi^4}{625}(e^2-j^2)e^{8\sqrt{ae}}\le q^{(1)}_{a,j}(e)\le2e^{4\pi\sqrt{ae}},
\]

\[
|q^v_{a,j}(e)-q^{(1)}_{a,j}(e)|\le Cae\,e^{2\pi\sqrt{ae}}\quad(e\ge\max(1,|j|)).
\]

The source uses elementary sinh bounds and inequalities for √(e+j)+√(e−j). The vanishing factor e²−j² must remain at spin edges. The denominator≥2 remainder uses the full product-minus-one and the weak central bound.

Set H_a(e)=exp(7√ae). Inverse and anchor estimates bound the reference correction by poly(a,b,e)exp(4π√ab+Cb). Choose a sufficiently large integer R₀>3 before the final ratio b/a. For fixed b/a and sufficiently large a,

\[
|q^{ref}_{a,b,j}(e)-q^{(1)}_{a,j}(e)|\le H_a(e)/2\quad(e\ge T=R_0b)
\]

uniformly in all physical spins. The finitely many rows |j|≤T are pointwise positive beyond T+1. Their combined negative variation obeys log(2+N_−)≤C_N√ab+O(log a). Absolute mass through W is bounded by a fixed polynomial times exp(4π√aW)+exp(4π√ab+Cb). No assertion is made that all high-spin edge densities are positive.

## C6. Ordered constants and integer parameters

Fix analytic constants and η=1/100, so 2γ=4πη<7. Choose R₀, then an integer R≥16R₀ with C_N/√R≤1, then the tail integer K. Finally choose a sufficiently large fixed integer s and set

\[
M=Rs^2>100,\quad a=Mn,\quad b=n,\quad U=Rn,\quad T=R_0n,
\quad k_{init}=Rsn=\sqrt{aU}.
\]

Only n subsequently increases. Thus b/a=1/M and U/a=1/s²; no rounding is needed for k_init. With B₀=2U+4, the initial approximation parameter satisfies ρ*≥ηs/√2 and B₀/k_init≤6/s. The gain log(ηs/√2) can dominate the fixed losses. Tail K is chosen using only U≤a and therefore need not depend on the later small ratio.

These existential choices must be instantiated with proved inequalities. A record of “good parameters” is useful internally only if its nonemptiness is proved. No decimal parameter certificate is required.

## C7. Finite initial cells

For |j|≤T, process only the continuum on [L_j,V], where L_j=max(b,|j|) and V∈[U,U+1]. In the x coordinate, the upper half has length≥√V/4, E≥V/4, and E−|j|≥cV. Its ordinary density is at least cV⁻¹/²exp(4√aV).

For p≥0 of degree≤k, let S be its upper-half maximum. Chebyshev extrapolation gives sup_Ip≤C6ᵏS; the upper integral is at least c√V(k+1)⁻³S. The derivative/partition variation estimate gives

\[
L_{j,V}(p)\ge S[c(k+1)^{-3}e^{4\sqrt{aV}}-CN_-6^k].
\]

For k=k_init, the negative term has exponent at most (1+log6)k+O(log a), while the positive term has exponent at least 4k−O(log a). Strict positivity and a reserve

\[
\beta_a\ge c(k+1)^{-6}e^{(4-\log6)k}\to\infty
\]

hold uniformly over all initial rows and allowed endpoints. The mass on [U,U+1] is positive and exceeds one, so continuity of the endpoint integral supplies an endpoint with positive integer total mass N_j. Use C4 for N_j unit nodes Q_j.

For ν_j=Q_j−μ_ref,j restricted to that cell,

\[
\|\nu_j\|_{TV}\le N_j+|\mu_{ref,j}|([L_j,V_j])\le2|\mu_{ref,j}|([L_j,V_j]).
\]

The bound 2N_j would be invalid for signed input. All initial repairs use B₀, so they preserve the marker and other initial cells. C2 divided by H gives a bound ‖ν_j‖ poly(a,B₀)e^(CB₀)ρ*⁻ᵏ. Since log‖ν_j‖≤Ck+CU+O(log a), choose s and then n₀ so the sum over the O(a) initial rows is at most H/8. Every remaining unprocessed region is above T.

## C8. Uniform tail moments

Assume |q_current−q¹|≤H on unprocessed energies. For every spin, L≥T, |j|≤L, and 1/2≤V−L≤1, the x-interval length satisfies

\[
1/(4\sqrt{L+1})\le d\le1,\qquad
\frac{d\mu_j^x}{dx}=\frac{2q_j(|j|+x^2)}{\sqrt{x^2+2|j|}}.
\]

Including the spin-opening endpoint, its lower bound is

\[
f(x)\ge c\sqrt L\,x^2e^{8\sqrt{aL}}-CL^{-1/2}e^{7\sqrt{a(L+1)}}.
\]

C3 gives

\[
L(p)\ge\frac1{\sqrt{L+1}}
\left[\frac{ce^{8\sqrt{aL}}}{(k+1)^6}-Ce^{7\sqrt{a(L+1)}}\right]\int_Ip.
\]

In integer layer m≤L<m+1 use k_m=K(a+m+1). Then K(a+L)≤k_m and k_m+1≤2(K+1)(a+L). For L≥10 the exponential difference is at least √aL/2; the function √aL/2−6log(a+L) increases in L for a>12. At L=T=(R₀/M)a it tends to infinity. A single n₀ therefore supplies all-spin, all-layer positivity, with

\[
\beta_{a,L}\ge\frac{ce^{8\sqrt{aL}}}{(L+1)(k_m+1)^{12}},\qquad
\inf_{L\ge T}\beta_{a,L}\to\infty.
\]

This is uniform at unbounded L, not just L=O(a). On the final half interval E−|j|≥1/2, so the density is positive and its mass exceeds one. Select an integer-mass endpoint, then the exact unit-node tuple. The residual has log(2+‖ν‖TV)≤C(a+L).

All repairs in this layer use the integer cutoff B_m=U+m+4. Since V<m+2<B_m≤a+L+4, C2 divided by H is at most exp(C(a+m+1)−k_m log2). Choose K large enough to make it at most

\[
\epsilon_m=\frac1{512(2m+1)(m+1)(m+2)}.
\]

The inverse budget grows only logarithmically in m. This choice precedes s and the final fixed margin.

## C9. Finite slots, invariants, and telescoping

Initialize front(j)=V_j for |j|≤T and front(j)=|j| otherwise. For each natural layer m≥T traverse j=−m,…,m with two slots per row. A slot does nothing if its current front L≥m+1. Otherwise use C8 and make exactly one update

\[
F_{new}=F_{old}+D_{B_m}(\nu),\qquad front(j)=V.
\]

The low-band output of that modular correction already is the desired replacement; adding ν a second time would be an error.

At the beginning of layer m, front(j)≥max(m,|j|). Each execution advances by at least 1/2, so two slots raise that row to m+1. Unvisited rows |j|>m already meet that bound. This proves the layer invariant by natural-number induction, with only 4m+2 predetermined slots per layer.

Keep all existing atoms separate from the subtracted continuum. Current and earlier tail nodes lie below m+2; initial nodes are at most U+1 and the marker is b. They all lie below B_m. The exact repair therefore preserves them and every cleared region, irrespective of the order of fronts within a layer.

The error invariant applies only to the unprocessed continuum. Cleared regions have zero density and need not satisfy |q−q¹|≤H. The total budget is the finite telescoping identity

\[
(4m+2)\epsilon_m=\frac1{256}\left(\frac1{m+1}-\frac1{m+2}\right).
\]

The tail sum is at most 1/256. Together with H/2 from the reference and H/8 from initial repairs it is 161H/256<H, closing the moment-existence induction. Each finite step is genuinely defined before any infinite limit is taken.

## C10. Thermal convergence and the actual counterexample

Define

\[
d\Lambda_{a,j}(e)=(q^{(1)}_{a,j}(e)+H_a(e))\mathbf1_{e\ge\max(T,|j|)}d\omega_j(e).
\]

For fixed a and every t>0, ∑ⱼ∫e⁻ᵗᵉdΛ<∞. Completing a square absorbs exp(C√ae) into exp(te/2). The remaining edge integrals and spin sum can be bounded directly, or with e=|j|cosh u and a Gaussian bound; a full Bessel theory is not necessary.

For each short cell I, its unit measure Q stays in I and has the same positive integer mass as the signed input. Hence

\[
\|Q-\mu_{current}|_I\|_t\le(1+e^t)\int_I e^{-tE}d\Lambda_{a,j},\qquad
\|Q\|_t\le e^t\int_Ie^{-tE}d\Lambda_{a,j}.
\]

Cell interiors in a row are disjoint; shared endpoints have no continuum mass. Direct residuals and all new nodes are thermally summable. The complete exterior outputs are summable by the slot budgets; initial repairs are finite in number. Sum complete modular outputs, not an uncontrolled infinite sum of bare seeds or separated constants.

After layer m all energies below m+1 are permanently atomic. Layer-m nodes satisfy m≤E<m+2. Thus the marker, a finite initial block, and a countable disjoint union of finite layer blocks give a locally finite unit-node spectrum. Prove its transform equals the limit of the complete modular functions. Thermal convergence supplies the pointwise convergence needed at τ,Sτ,Tτ, and also the compact-uniform bound if useful.

Eta nonvanishing and its S/T transformation convert the reduced limit to the original character partition function. Every node satisfies E≥b and E≥|J|; its h,hbar are therefore at least a/2>0. The vacuum remains unique, thresholds remain zero, and regrouping coincident coordinates gives positive integer multiplicities.

The marker (b,0) remains, so Δ₁=a+b=(M+1)n. The final inequality in [statement.md](statement.md) and unbounded c_n refute the original uniform D. The actual instance must connect every analytic, moment, recurrence and convergence result to this one spectrum and function.
