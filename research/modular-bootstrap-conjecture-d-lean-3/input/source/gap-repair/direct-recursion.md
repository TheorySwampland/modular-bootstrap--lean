# Direct zero-band recursion with zero scalar threshold

Date: 2026-09-16. This is an analytic extension of the project's recursive
construction, using its canonical completion, kernel, inverse, threshold
anchor, prescribed-count quadrature, and convergence lemmas as inputs.
It is not a fresh audit of those inputs, an implemented spectrum, or a
numerical parameter certificate.

The inherited analytic statements are in the
[recursive manuscript](../../../notes/recursive-torus-spectrum/recursive-torus-spectrum.tex):
the finite-measure inverse, continuous threshold anchor, exact local
completion, vacuum bounds, signed prescribed-count quadrature, and
absolute convergence of complete modular outputs. The scalar support
argument follows the mechanism of the
[truncated-support proof](../exact-levels/2026-09-15-protected-low-window/theory/truncated-reserve.md),
with its estimates rederived here for the new initial measure.

All energies e below are shifted primary energies
\(e=\Delta-a\), with \(a=(c-1)/12\). The desired physical gap parameter
is b = 0. The proof scales T and U will be independent of b.

## Proposition

For all sufficiently large real a, the following modification of the
project's deterministic recursion yields a locally finite,
thermally convergent, positive integer uncensored modular spectrum,
with a unique vacuum and

\[
d_{e=0,J=0}=0,\qquad
\Delta_1=a+\frac12,\qquad d_{e=1/2,J=0}=24.
\tag{D1}
\]

It can in particular be restricted to \(a_K=100K/31\). No explicit
numerical lower cutoff on a is claimed here.

## 1. Initialization and scalar integrability

Start with exactly

\[
F_0=F_a^{\rm base}=F_{\rm MWK}+6\Theta,
\]

and omit the initial gap-opening repair. Its origin coefficient is
\(-6+6=0\). Keep the complete positive-energy lattice measure

\[
\mathcal A_0=
6\sum_{(p,r)\ne(0,0)}
\delta_{((p^2+r^2)/2,pr)}
\]

separate from its signed continuous numerator \(\rho^{\rm vac}_{a,j}\).
Thus no lattice atom is used in a moment problem.

The scalar measure is finite near zero despite \(d\omega_0=de/e\).
One can make the project’s O(e) statement explicit. In the full kernel,
the linear coefficient of the scalar-output cosine bracket is

\[
\cos\!\left(\frac{2\pi\sqrt{(E+J)e}}m\right)
\cos\!\left(\frac{2\pi\sqrt{(E-J)e}}m\right)-1
=-\frac{4\pi^2Ee}{m^2}+O(e^2).
\]

The prefactor in Q is \(2S(0,J;m)/m\). In the four vacuum seeds,
\(S(0,0;m)=\varphi(m)\) and \(S(0,\pm1;m)=\mu(m)\).
Here \(\varphi\) is Euler's totient and \(\mu\) the Möbius function.
Their weighted input-energy sum is
\(-2(a-1)[\varphi(m)-\mu(m)]\). Consequently

\[
\rho^{\rm vac}_{a,0}(e)
=16\pi^2(a-1)\frac{\zeta(2)-1}{\zeta(3)}\,e+O_a(e^2).
\tag{D2}
\]

The coefficient sums converge absolutely; the intact cosine series
converges normally on compact energy sets. This justifies differentiating
at zero and summing the coefficient. In particular,
\(\rho^{\rm vac}_{a,0}(e)\,de/e\) has a bounded density near zero
for each fixed a. Its pushforward under \(e=\xi^2\) has density O_a(\xi).
There is no atom at zero.

Nonzero-spin edges remain integrable as in the original proof.
Hence every initial continuous cell below is an ordinary finite signed
measure in the sense required by the local repair.

## 2. Fixed proof scales and the baseline estimates

Fix

\[
T=10,\quad U=2048,\quad B_0=2U+4=4100.
\tag{D3}
\]

Process the 21 old rows \(|j|\le T\), in the original order
\(0,-1,+1,\ldots,-10,+10\). The continuous cell in row j is
\((|j|,V]\), with \(V\in[U,U+1]\); endpoint conventions do not
change this continuous measure. For scalar output this means \((0,V]\).
The common initial degree is

\[
k=\lfloor\sqrt{aU}\rfloor.
\tag{D4}
\]

Retain the leading vacuum numerator and comparison function

\[
\rho^{(1)}_{a,j}(e)=2D_a(e+j)D_a(e-j),\qquad H_a(e)=e^{7\sqrt{ae}}.
\]

The project's vacuum estimates imply, uniformly for \(e\ge T\),

\[
\frac{|\rho^{\rm vac}_{a,j}(e)-\rho^{(1)}_{a,j}(e)|}{H_a(e)}
\le Cae\,e^{-(7-2\pi)\sqrt{ae}}\longrightarrow0.
\tag{D5}
\]

The convergence is uniform in e and physical spin: with
\(z=\sqrt{ae}\), the upper bound is \(Cz^2e^{-(7-2\pi)z}\),
whose maximum on \(z\ge\sqrt{aT}\) occurs at that lower endpoint
once a is large. Choose a large enough that (D5) is at most 1/2.
In each old row the continuum is then positive for \(e\ge T+1\),
because \(e-|j|\ge1\) and the leading lower bound
\(c_*(e^2-j^2)e^{8\sqrt{ae}}\) dominates H_a.

For the full low continuum, including all signs, the same intact-kernel
bound gives

\[
\mathcal B_a:=
\sum_{|j|\le T}
\|\rho^{\rm vac}_{a,j}d\omega_j\|_{\rm TV}((|j|,T+1])
\le C_Ta\,e^{4\pi\sqrt{a(T+1)}}.
\tag{D6}
\]

For e below 1 only the scalar output occurs, with numerator bounded
by \(Ca e\,e^{4\pi\sqrt{ae}}\). Above 1, the higher-order bound
and the weak central arithmetic bound give the same bound after
enlarging C. Integration uses
\(\sum_j\int_{|j|}^{T+1}e\,d\omega_j=O((T+1)^2)\).
This also gives the full-cell bound

\[
\|\mu_j^{\rm cell}\|_{\rm TV}
\le C_Ua\,e^{4\pi\sqrt{a(U+1)}}.
\tag{D7}
\]

These bounds use no gap inverse or remote gap anchor.

## 3. Initial quadrature, with scalar nodes away from zero

Let \(m=|j|\), \(\xi=\sqrt{e-m}\), and
\(I_j=[0,\sqrt{V-m}]\). Let \(H_j\) be its upper half.
The allowed node intervals are

\[
J_0=[1,\sqrt V],\qquad
J_j=I_j\quad(j\ne0).
\tag{D8}
\]

Thus the scalar measure still includes all of \((0,V]\), but its
replacement atoms have e at least 1. Every nonzero-spin node has
e at least \(|j|\ge1\).

Since \(m\le10\ll U\), \(H_j\subset J_j\), its length is at least
\(\sqrt V/4\), and on \(H_j\)
\(e\ge V/4\), \(e-m\ge cV\). The original leading bound and (D5)
give

\[
\frac{d\mu_j^\xi}{d\xi}\ge cV^{-1/2}e^{4\sqrt{aV}}
\quad\hbox{on }H_j
\tag{D9}
\]

for all large a, uniformly in the finite collection of rows and all
\(V\in[U,U+1]\).

Take a degree-at-most-k polynomial p nonnegative on \(J_j\), and put
\(S_+=\max_{H_j}p\). Polynomial extrapolation from the upper half
of \(I_j\) gives

\[
\sup_{I_j}|p|\le C6^kS_+,\qquad
\operatorname{Var}_{J_j}(p)\le C(k+1)6^kS_+,\qquad
\int_{H_j}p\,d\xi\ge
\frac{c\sqrt V}{(k+1)^3}S_+.
\tag{D10}
\]

These bounds allow either sign of p on the omitted scalar interval
\([0,1)\). Beyond e = T + 1, both p and the measure are nonnegative.
Using the full low total variation (D6), rather than only its negative
part, yields

\[
\mathcal L_j(p)\ge S_+
\left[
\frac{c\,e^{4\sqrt{aV}}}{(k+1)^3}
-C\mathcal B_a6^k
\right].
\tag{D11}
\]

The decisive comparison is

\[
4\pi\sqrt{\frac{T+1}{U}}<1,\qquad \log6<2.
\tag{D12}
\]

The first follows already from
\(16(22/7)^2\cdot11<2048\) and \(\pi<22/7\).
Using \(k\le\sqrt{aU}\), the logarithm of the ratio of the
positive term in (D11) to the subtracted term is bounded below by

\[
\left(4-\log6-4\pi\sqrt{\frac{T+1}{U}}\right)\sqrt{aU}
-O_U(\log a)\longrightarrow+\infty.
\]

The coefficient in parentheses is greater than 1. The floor in (D4)
only improves this comparison. Thus the functional is strictly
positive for every nonzero nonnegative p on the allowed interval, and

\[
\mathcal L_j(p)\ge\beta_a\operatorname{Var}_{J_j}(p),\qquad
\beta_a\ge
\frac{c\,e^{4\sqrt{aU}-k\log6}}{(k+1)^4}.
\tag{D13}
\]

In particular \(\beta_a>k+3/2\) eventually. This is stronger than
the reserve used by the original prescribed-count theorem.

On the movable endpoint interval \([U,U+1]\), the density is
strictly positive and its mass increment tends to infinity with a.
Thus the original endpoint rule
\(M_j=\lceil\mathcal L_{j,U}(1)\rceil\) has a unique
\(V_j\in[U,U+1]\) with total mass \(M_j\in\mathbb Z_{>0}\).
Apply the signed-moment representing-measure argument and the
prescribed-count quadrature theorem on \(J_j\).
This gives precisely M_j unit nodes matching moments 0 through k.

For determinism, use the lexicographically least sorted feasible vector
on \(J_j\), as in the original prescription. The feasible set is
nonempty and compact. This is an existence prescription, without a
new computability claim about lexicographic selection.

## 4. Extending the initial completion bound to the zero endpoint

The original initial completion lemma is stated for \(L\ge2\).
Its proof extends to the present \(L=|J|\ge0\), provided the source
has no atom at \((0,0)\). Here that condition holds by (D2) and (D8).
The ordinary signed residual

\[
\nu_j=\mathcal Q_j-\mu_j^{\rm cell}
\]

is a finite measure in \(\mathcal M_{B_0}\), with
\(\|\nu_j\|_{\rm TV}\le2\|\mu_j^{\rm cell}\|_{\rm TV}\).
It has vanishing \(\xi\)-moments through k, including mass and
the first moment.

To check the extension, set
\(E=z^2+|J|\) in the full kernel and use the ellipse

\[
\varpi=1+\frac{\varepsilon_{\rm ell}\sqrt a}{|I_j|}.
\]

For \(V\le\tau_0a\), the same proof gives
\(|\operatorname{Im}z|\le\varepsilon_{\rm ell}\sqrt a/2\) and
\(|z|^2+2|J|\le Ca\). Neither bound uses \(L\ge2\).
The cosine functions of square roots are entire, including at z = 0.
The central arithmetic term cancels by zero mass, and the scalar
rank term cancels by the first moment. Chebyshev approximation is
on the full interval \(I_j\), which contains the entire residual
support, not merely the node interval \(J_j\).

The remaining inverse and anchor are at B_0 = 4100, within their
original \(B\ge2\) domain. The direct remote-anchor term is retained.
Thus, with fixed \(\varepsilon_{\rm ell}>0\) satisfying
\(2\gamma=4\pi\varepsilon_{\rm ell}<7\), and all sufficiently large a,
the complete exterior estimate remains

\[
\sup_{e>B_0,\,|s|\le e}
\frac{|r_{B_0,s}[\nu_j](e)|}{H_a(e)}
\le C\|\nu_j\|_{\rm TV}\sqrt{aB_0}\,
e^{CB_0}\varpi_*^{-k},\qquad
\varpi_*=\varepsilon_{\rm ell}\sqrt{\frac a{U+1}}.
\tag{D14}
\]

Here \(\varpi_*\ge2\) eventually; also
\(2V_j+2\le B_0\le2V_j+4\).
By (D7), the logarithm of the right-hand side of (D14) is

\[
4\pi\sqrt{a(U+1)}
-\lfloor\sqrt{aU}\rfloor
  \log\!\left(\varepsilon_{\rm ell}\sqrt{\frac a{U+1}}\right)
+O_U(\log a).
\tag{D15}
\]

With fixed U this equals
\(-\tfrac12\sqrt{aU}\log a+O_U(\sqrt a+\log a)\), and tends to
minus infinity. Therefore the sum of all 21 initial relative errors
is at most 1/8 for sufficiently large a.

All initial repairs have the same B_0 and leave the other initial
cells unchanged. The exact zero-threshold local repair formula is
used throughout; no origin atom is introduced.

## 5. Uniform later-cell reserve at a fixed positive front

After the initial block, apply the original minimum-front schedule
and endpoint rules. New rows have \(|j|>10\), and old fronts are at least
2048. Thus all later fronts satisfy \(L\ge T=10\).
Take the same fixed sufficiently large \(K_*\) as in the original
tail-completion argument:

\[
k_L=\lceil K_*(a+L)\rceil,\qquad
B_L=2+\max(U+2,L).
\]

The original signed-tail positivity proof uses

\[
8\sqrt{aL}-7\sqrt{a(L+1)}\ge\frac12\sqrt{aL},\qquad L\ge10.
\]

The comparison
\(\frac12\sqrt{aL}-6\log(a+L)\) increases with L for large a,
and at the fixed lower endpoint L = 10 it tends to infinity
as a grows. Thus the dominance is still uniform for every \(L\ge10\);
one does not need \(T=\kappa R_0a\).

For the reserve, the original lower bound gives

\[
\beta_{a,L}\ge
\frac{c\,e^{8\sqrt{aL}}}{(L+1)[C_{K_*}(a+L)]^{10}}.
\tag{D16}
\]

To compare this with the growing degree, include one more factor
\(C_{K_*}(a+L)\) in the denominator. The derivative of its logarithm
is

\[
\frac{4\sqrt a}{\sqrt L}-\frac1{L+1}-\frac{11}{a+L}
\ge\frac{4\sqrt{aL}-12}{L}>0
\]

for all \(L\ge10\) and sufficiently large a. At L = 10 it tends
to infinity. Hence the reserve exceeds the required degree-dependent
threshold uniformly. The endpoint mass increment is positive and
eventually greater than one by the same original pointwise estimate
on the last half of each cell.

For the exterior budget, U is fixed and U <= a eventually, so
\(B_L\le C(a+L)\) and the original bounds

\[
\log(2+\|\nu_L\|_{\rm TV})\le C(a+L),\qquad
\sup\frac{|r_{B_L}[\nu_L]|}{H_a}
\le C\|\nu_L\|_{\rm TV}B_Le^{CB_L}2^{-k_L}
\]

are unchanged. One fixed sufficiently large K_* gives the summable
budget \(c_{\rm bud}(2+L)^{-4}\). There are O(n+1) cells with
front in \([n,n+1)\), so the total later error is at most 1/8
after choosing c_bud. Together with (D5) and (D14), this closes
the original invariant with total relative error at most 3/4.

## 6. Limit, gap, and remaining scope

The original cutoff argument protects all earlier cells and atoms.
Every bounded region is processed after finitely many steps.
The comparison measure on \(e\ge T>0\) has finite thermal norms;
the finite initial block is harmless. The original proof of absolute
thermal convergence of complete modular corrections therefore applies.
It gives a modular, locally finite integer atomic limit and preserves
the unique vacuum and zero scalar threshold.

All recursive atoms have e at least 1: this follows from (D8) in
the initial block and L >= 10 in the tail. The surviving lattice
atoms have minimum e = 1/2. There are exactly four lattice points
there, \((\pm1,0),(0,\pm1)\), each with coefficient 6 and spin 0.
This proves (D1), including the complete multiplicity 24.

The first level is a retained lattice level, not a computed
unprescribed quadrature node. A concrete finite-a certificate, a practical
implementation of the changed scalar moment problem, and effective
selection rules would be separate work. The argument does remove the
initial gap inverse from this endpoint construction; it does not remove
the modular repair inverses needed to discretize later cells.

The estimates prove eventual success at fixed positive T and U.
They do not assert success at every K, continuous dependence on kappa,
or preservation of the old selected spectrum.
