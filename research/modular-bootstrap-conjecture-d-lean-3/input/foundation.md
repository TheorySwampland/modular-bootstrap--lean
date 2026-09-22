# Analytic foundations: mathematical handoff

Inherited from lean-2. These conventions support the existing marker construction; the new target and its energy notation are specified in [theorem.md](theorem.md). In particular, the fixed-gap threshold case needs its own bridge to these positive-energy inputs.

This note describes the analytic inputs and conventions of the [marker construction](construction.md). The [source map](source-map.md) locates its default source D and the reference arguments from X and C. Formalization progress is recorded in [STATE.md](../work/STATE.md).

## F0. Physical objects and ordinary measures

Input coordinates are (E,J), output coordinates (e,j); J,j are integers. Physical positive-energy inputs satisfy E>0 and E≥|J|. Use

\[
w_0(e)=e,\quad w_j(e)=\sqrt{e^2-j^2}\ (j\ne0),\qquad
 d\omega_j=\mathbf1_{e>|j|}\,de/w_j(e).
\]

A numerator q represents the ordinary density measure q dω, not q de. The scalar origin is absent from dω and its threshold atom is tracked separately. Nonzero-spin edges have integrable singularities but no reference-measure atom.

Use almost-everywhere equalities for densities and actual measure equalities for atoms.

Write μ[u]=u dω only when ordinary L¹ integrability has been proved. A vector in the scalar L²(de/e) space is not automatically in L¹(de/e). Compact seeds are finite signed measures; the full spectrum generally has infinite total mass, though every thermal tilt is finite.

Define

\[
g_j(e)=\mathbf1_{j=0}\sqrt e,\quad
m_g(\sigma)=\int g\,d\sigma,\quad
\mathfrak a(\sigma)=\sum_J c_J\sigma_J(\mathbb R),\quad
c_0=-1,\quad c_J=2d(|J|)\ (J\ne0).
\]

The divisor-weighted norm is ‖σ‖_c=∑_J|c_J|‖σ_J‖_TV. For a Hilbert numerator, m_g(f) means the inner product ⟨g,f⟩, linear in f.

For B≥1 the default open low band is L_B={0<E<B, |J|≤E}, and

\[
H_B=\bigoplus_{|j|<B}L^2((|j|,B),d\omega_j).
\]

Restriction and zero extension give compatible compressions. Scalar threshold atoms and edge atoms are not Hilbert vectors. Equivalent ambient-space representations are acceptable; differentiability in the cutoff parameter is not required.

## F1. Canonical point seeds and the entire part of the kernel

For Γ=PSL(2,ℤ), with translation subgroup Γ∞, initially define for Re s>1

\[
P_{E,J}(\tau;s)=\sum_{\Gamma_\infty\backslash\Gamma}
(\Im\gamma\tau)^s e^{-2\pi E\Im\gamma\tau+2\pi iJ\Re\gamma\tau}.
\]

The needed result is the regular continuation at s=1/2, smooth modularity, and the complete ordinary Fourier–Laplace output. D uses the fixed-point seed result of Keller–Maloney. X, `app:poincare-continuation`, gives an outgoing-resolvent proof.

At fixed J,

\[
P_{E,J}-P_{0,J}=\sum_\gamma y_\gamma^s e^{2\pi iJx_\gamma}(e^{-2\pi E y_\gamma}-1).
\]

The gained factor yγ yields local normal convergence for Re s>0 and E,τ in compact sets. It gives entire E dependence and a local O(1+E) bound for real E≥0. Fixed-parameter existence does not itself prove this uniformity.

Let

\[
S(j,J;\ell)=\sum_{d\in(\mathbb Z/\ell\mathbb Z)^\times}e^{2\pi i(jd+Jd^{-1})/\ell},\qquad
\mathcal Z_{j,J}(s)=\sum_{\ell\ge1}S(j,J;\ell)\ell^{-2s}.
\]

The denominator-one phase is 1. Distinguish the real physical kernel Q_phys from its entire-energy formula Q_hol. Define `cosRoot(z)=∑ᵣ(−1)ʳzʳ/(2r)!`; for fixed spins,

\[
Q^{hol}_{jJ}(e,E)=2\mathbf1_{jJ\ne0}\mathcal Z_{j,J}(1/2)
+2\sum_{\ell\ge1}\frac{S(j,J;\ell)}\ell
\left[\operatorname{cosRoot}\!\left(\frac{4\pi^2(E+J)(e+j)}{\ell^2}\right)
\operatorname{cosRoot}\!\left(\frac{4\pi^2(E-J)(e-j)}{\ell^2}\right)-1\right].
\]

On physical real inputs Q_hol agrees, after the usual real-to-complex embedding, with Q_phys, whose factors are the familiar cosines of real square roots. Prove this agreement. The product-minus-one is summed intact. The O(ℓ⁻²) bracket and |S|≤ℓ give local normal convergence; separately summing its −1 is invalid.

The source derives the kernel by primitive lower-row cosets, a Fourier unfolding, and a two-dimensional Gaussian integral. The zero-order term is continued separately: it supplies the nonzero-spin central term and the scalar threshold c_Jδ₀. The induced part has no nonzero-edge atoms. Four negative-energy vacuum seeds use Q_hol; the physical real-cosine bound does not apply to those seeds.

## F2. A sufficient weak joint arithmetic bound

Only the following bound is needed for the default route:

\[
|\mathcal Z_{j,J}(1/2)|\le C|jJ|\quad(jJ\ne0),\qquad
|R^{phys}_{jJ}(e,E)|\le C(|jJ|+\sqrt{eE}),
\quad R^{phys}=Q^{phys}+12g\otimes g.
\]

The higher kernel uses ∑ℓ min(1,eE/ℓ²)≤C√(eE). Scalar rows and columns retain their stronger O(e) and O(E) vanishing for integrability.

D obtains the arithmetic estimate from A=P_{1,1}. Subtract the direct, scalar and normally convergent higher-order parts. The remaining j-th Fourier coefficient is

\[
2\mathcal Z_{j,1}(1/2)\sqrt y\,K_0(2\pi|j|y),\quad
K_0(t)=\int_1^\infty e^{-tv}(v^2-1)^{-1/2}\,dv.
\]

An elementary bound c t⁻¹/²e⁻ᵗ≤K₀(t)≤C t⁻¹/²e⁻ᵗ first establishes thermal convergence from bounded Fourier coefficients at a fixed height. Only then use cusp growth A(x+iY)=2√Y+O(Y⁻¹/²) and fundamental-domain reduction to bound A(x+iy) by Cy⁻¹/². Comparing at y=1/|j| gives C|j|. Reversing these steps risks circular convergence reasoning.

Selberg's finite divisor identity gives

\[
\mathcal Z_{m,n}(s)=\sum_{d\mid(m,n)}d^{1-2s}\mathcal Z_{1,mn/d^2}(s).
\]

Continue this finite identity from its convergent half-plane to obtain the joint bound. Xi's additive-character proof and X's prime-power/CRT proof are alternative sources. The stronger estimate in X uses theta and is not necessary here.

## F3. Finite seed superposition and the constant/atom distinction

For an ordinary finite physical seed σ of bounded energy, with no atom at zero, define

\[
\mathcal C_R(\sigma)=\int P_{E,J}(\tau;1/2)\,d\sigma+12m_g(\sigma)/\sqrt2.
\]

The required full output is

\[
\sigma+(R^{phys}\sigma)d\omega+\mathfrak a(\sigma)\delta_{(0,0)}.
\]

Compact-input uniform bounds and ordinary Fubini justify this superposition at each positive temperature. The direct input is σ itself; no Bochner integral of E↦δ_E in total-variation norm is needed. Endpoints can carry direct atoms, never invented induced atoms.

The normalization

\[
\sqrt y\int_0^\infty E^{-1/2}e^{-2\pi yE}\,dE=1/\sqrt2
\]

explains the rank-one density correction. A zero-energy atom instead transforms to √y. These must remain distinct throughout the formal types.

The four vacuum seeds (−a,0), (1−a,1), (1−a,−1), (2−a,0), with coefficients 1,−1,−1,1, retain the prescribed unit vacuum and give threshold −6. Their other output is the ordinary continuum in the physical cone.

## F4. Spatial positivity and its substantive analytic dependency

Use

\[
u(z,w)=|z-w|^2/(4yy'),\quad k_s(u)=\tfrac14(1+u)^{-s},\quad A_s(z,w)=\sum_\gamma k_s(u(z,\gamma w)).
\]

Its Fourier–Laplace decomposition uses the **same s** as P:

\[
A_s=C_s(y')^s\sum_J e^{-2\pi iJx'}\int_{|J|}^\infty
(E^2-J^2)^{s-1}e^{-2\pi Ey'}P_{E,J}(z;s)\,dE,
\quad C_s=2^{2s-1}\pi^{2s}/\Gamma(s)^2.
\]

Two Gamma integrals fix C₁/₂=1. In the pretrace formula the multiplier is

\[
h_s(r)=\pi\Gamma(s-1/2+ir)\Gamma(s-1/2-ir)/\Gamma(s)^2.
\]

The constant contribution is 3/(s−1), hence −6 at the target. Nonconstant real spectral parameters have multiplier π/(r sinh πr)>0. The source excludes unwanted complementary cusp terms using zero horizontal mean, the circle Poincaré inequality and inversion of the strip outside the fundamental domain; it obtains λ≥3π²/2. The scattering coefficient excludes the relevant residual poles.

Continuation and domination are essential. D uses the convergent A₃ diagonal spectral sum, a Beta-integral bound on h_s/h₃, and E(z,1/2+ir)=O(r) to cancel the continuous multiplier's 1/(ε²+r²) singularity near zero. The resulting spatial kernel A₁/₂+6 is positive semidefinite on finite point tests.

Possible implementations are a matching formal pretrace theorem, or the specialized spectral/resolvent development in X (`app:spectral-resolution`, `app:poincare-continuation`). The latter includes substantial self-adjoint, cusp-gluing and elliptic-analysis work. “Internally proved in the manuscript” does not mean “already implemented in Lean.” This dependency cannot be replaced by a hidden `SpatialPositivity` input in the primary result.

## F5. Finite Laplace differences and controlled density

Divide the spatial positive kernel by √(yy'). Fourier projection and the height difference between (k+1)/(2π) and (k+2)/(2π) give tests

\[
f_{j,k}(E)=e^{-(k+1)E}(1-e^{-E}).
\]

The input difference regularizes the scalar endpoint; the output difference cancels the threshold atom. The spatial +6 gives exactly +12g⊗g. Establish the identity in the convergent region and prove domination after the differences before continuing to 1/2. Positive kernels remain positive under these finite linear tests.

Thus the actual identity-plus-R quadratic form is nonnegative on finite-spin tests ψ(E)p_j(e⁻ᴱ), where ψ=e⁻ᴱ(1−e⁻ᴱ). D proves their density in

\[
X_S=\bigoplus_{j\in S}L^2((|j|,\infty),(1+E)^4d\omega_j),
\]

for finite S. The quadratic form is continuous there by the weak kernel bound and weighted Cauchy–Schwarz. The measure ψ²(1+E)⁴dω is finite; t=e⁻ᴱ puts it on a compact interval, where continuous functions and polynomials are dense. Multiplication by ψ identifies the relevant L² spaces. Low-band zero extensions lie in X_S.

X's `app:laplace-positivity` instead approximates compact smooth tests with controlled L² and weighted L¹ errors. Either route is sufficient. Both must control the scalar origin and approximation tails; an arbitrary inverse Laplace transform has not been asserted to preserve positivity.

The output is Re⟨f,P_Bf⟩≥0 for P_B=I+R_B on the actual complex Hilbert space. Self-adjointness makes the imaginary part zero.

## F6. Holomorphic response, coercivity, and inverse

The fixed-disk propagation lemma in D says: if F is holomorphic near |z|≤16384 and bounded by A>0, then

\[
\sup_{[0,1]}|F|\le100\sqrt{A\delta},\qquad
\delta=\|F\|_{L^2([\sqrt2,\sqrt3])}.
\]

It follows from Chebyshev extrapolation, derivative estimates and a Taylor remainder; balance 64ᴺδ and A64⁻ᴺ. X supplies an alternative disk and exponent. Use one complete set of constants consistently, not a mixture.

For unit f∈H_b set q=Re⟨f,P_bf⟩. Zero-extend to 4b. Positive-form Cauchy–Schwarz and the kernel bound give ‖P₄ᵦf‖≤Cb³/²√q. Outside b this observes R_phys f.

Define a **holomorphic response**, rather than composing the physical square root globally:

\[
\mathcal F^{hol}_{b,j}(z)=\sum_J\int Q^{hol}_{jJ}(|j|+bz^2,E)f_J(E)d\omega_J(E)
+12\mathbf1_{j=0}\sqrt b\,z\,m_g(f).
\]

For real t>0 this agrees with (R_phys f)_j(|j|+bt²). At t=0 use a separately established continuous limit where needed. On all real t, the physical scalar square root would be √b|t|; **there is no claimed agreement at negative t and no identity √(bz²)=√b z on ℂ**.

For j=0 divide the holomorphic response by z with its removable value; for j≠0 leave it unchanged. Normal convergence of Q_hol bounds these functions by e^(Cb) on the fixed disk. The observation interval [√2,√3] corresponds to energies between b and 4b. Propagation gives ‖R_bf‖≤e^(Cb)q¹/⁴. The equation f=P_bf−R_bf then yields

\[
\operatorname{Re}\langle f,P_bf\rangle\ge e^{-Cb}\|f\|^2.
\]

No inverse has been used in this argument. Constants cover all physical spins and spin openings.

One inverse construction is Neumann's series. Let m_b=e⁻ᶜᵇ, choose L_b≥max(1,m_b,‖P_b‖), and set A_b=I−P_b/L_b. Positive-form Cauchy–Schwarz gives

\[
\|A_bf\|^2\le(1-m_b/L_b)\|f\|^2
\le(1-m_b/(2L_b))^2\|f\|^2.
\]

Hence P_b⁻¹=L_b⁻¹∑ᵣA_bʳ in operator norm, and coercivity gives ‖P_b⁻¹‖≤1/m_b. The real kernel ensures conjugation commutes with the inverse. A less costly available Lax–Milgram interface is also acceptable if its real/complex compatibility is actually proved.

## F7. Ordinary mass after smoothing

For compact ν with E≤B, put rν=(R_physν)|L_B. Sufficient weak estimates are

\[
\|r_\nu\|_{H_B}\le CB^{5/2}\|\nu\|_{TV},\quad
\|\mu[r_\nu]\|_{TV}\le CB^3\|\nu\|_{TV},\quad
\|\mu[R_Bf]\|_{TV}\le CB^{7/2}\|f\|_{H_B}.
\]

For u=P_B⁻¹rν, the identity u=rν−R_Bu proves ordinary L¹ integrability and ‖μ[u]‖_c≤e^(CB)‖ν‖TV. The same argument works for an initial right-hand side already known to lie in L¹∩H_B. Edge atoms enter through their smoothed columns, not as Hilbert vectors. Fixed enlarged input support E≤3B only changes constants.

These are the needed interfaces; a general inverse theorem on all finite measures is optional infrastructure.

## F8. Typed continuous threshold anchor

For a physical input p=(E,J), define

\[
u_p^{phys}=P_B^{-1}(R^{phys}_{L_B,p}),\qquad
\zeta_B^{phys}(E,J)=c_J-\mathfrak a(\mu[u_p^{phys}]).
\]

The symbol u_p is a Hilbert numerator, not ν. For scalar input introduce the separate holomorphic column and response

\[
r_B^{hol}(z)_j(e)=Q^{hol}_{j0}(e,Bz^2)+12\mathbf1_{j=0}\sqrt e\sqrt B\,z,
\quad U_B^{hol}(z)=P_B^{-1}r_B^{hol}(z),
\]

\[
\zeta_B^{hol}(z)=-1-\mathfrak a(\mu[U_B^{hol}(z)]).
\]

Their ordinary L¹ analyticity follows from U=r−R_BU and the bounded smoothing map H_B→L¹; the mass functional is not applied as a bounded functional on all H_B. For t>0, ζ_hol(t)=ζ_phys(Bt²,0); at zero ζ_hol(0)=−1 by its definition. The holomorphic function is bounded by e^(CB) on the propagation disk, giving

\[
I_B=\int_{2B}^{3B}\zeta_B^{phys}(E,0)^2\,dE/E\ge e^{-CB}>0.
\]

Use distinct names for the numerator and the ordinary measure:

\[
\psi^{num}_{B,j}(E)=\mathbf1_{j=0}\mathbf1_{[2B,3B]}(E)\zeta_B^{phys}(E,0)/I_B,
\qquad \Psi_B=\mu[\psi_B^{num}],
\]

\[
v_B=P_B^{-1}[(R^{phys}\Psi_B)|_{L_B}],\qquad
\theta_B=\Psi_B-\mu[v_B].
\]

Ordinary Fubini and the defining equations yield

\[
\mathfrak a(\theta_B)=1,\qquad
[\theta_B+(R^{phys}\theta_B)d\omega]_{L_B}=0.
\]

The ordinary mass, half-energy variation and direct numerator bounds are e^(CB). The anchor is signed and atomless; it is not a positive spectral reserve. Its exterior output includes the direct density ψ_num on [2B,3B]. These typed objects are the input to the [construction](construction.md).
