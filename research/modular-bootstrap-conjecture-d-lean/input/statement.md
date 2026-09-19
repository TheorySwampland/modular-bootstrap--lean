# Statement contract and public theorem

## Authoritative statement

The source is [the fixed conjectures manuscript](https://github.com/yuriever/modular-bootstrap/blob/755460af76c93d9468280a52d8010ad09aa78dc6/notes/conjectures/conjectures.tex), `def:torus`, `def:pure`, and `conj:D`. The [source map](source-map.md) also identifies its relocated path. This English restatement supplies the semantic contract; the actual public Lean definitions must be compared with the source, not just given matching names.

## Charges, characters, and spectra

Each chiral central charge is c: c_L=c_R=c>1, while the total central charge is 2c. Set

\[
a=(c-1)/12,\qquad \Delta=h+\bar h,\qquad J=h-\bar h,\qquad E=\Delta-a.
\]

For τ=x+iy in the upper half-plane, q=exp(2πiτ), with q^r interpreted as exp(2πirτ) for real r. The prescribed characters are

\[
\chi_0^{(c)}(\tau)=\frac{q^{-a/2}(1-q)}{\eta(\tau)},\qquad
\chi_h^{(c)}(\tau)=\frac{q^{h-a/2}}{\eta(\tau)}\quad(h>0).
\]

The torus data have the character expansion

\[
Z(\tau,\bar\tau)=|\chi_0^{(c)}(\tau)|^2+
\sum_\alpha d_\alpha\chi_{h_\alpha}^{(c)}(\tau)
\overline{\chi_{\bar h_\alpha}^{(c)}(\tau)}.
\]

The vacuum is unique and has multiplicity one. Nonvacuum weight pairs are distinct, hα,h̄α>0, and dα are positive integers. Spins are integers; dimensions and energies need not be integers. For every finite dimension bound there are only finitely many weight pairs. For every y>0,

\[
\sum_\alpha d_\alpha e^{-2\pi y\Delta_\alpha}<\infty.
\]

The same function Z must be invariant under τ↦−1/τ and τ↦τ+1 on the entire upper half-plane. Integer spin plus imaginary-axis crossing is not a substitute for full S/T invariance.

The pure class additionally requires, for every nonvacuum primary and each finite c,

\[
h_\alpha,\bar h_\alpha\ge(c-1)/24=a/2.
\]

Equivalently E≥|J|, because

\[
h=(a+E+J)/2,\qquad \bar h=(a+E-J)/2.
\]

Equality is allowed. The original pure class can contain a nonvacuum state at E=J=0; the construction's stricter positive-energy support is not a reason to exclude that state from the public class definition. The vacuum module remains unchanged and is not constrained by the nonvacuum pure condition. The threshold is (c−1)/24, not c/24.

No parity, OPE coefficients, representation-category construction, genuine CFT existence, or higher-genus completion is required. Characters are the prescribed functions in the problem. In particular, negative coefficients in the four-term expansion of the vacuum numerator are not negative physical degeneracies.

## Conjecture D and the sufficient endpoint

The source defines the least nonvacuum dimension Δ₁ and

\[
G_{\mathrm{pure}}(c)=\sup\bigl(\{0\}\cup\{\Delta_1(Z):Z\in\mathcal T_c^{\mathrm{pure}}\}\bigr),
\qquad \limsup_{c\to\infty}\frac{G_{\mathrm{pure}}(c)}c\le\frac1{12}.
\]

It also states the equivalent uniform formulation:

\[
\forall\varepsilon>0\;\exists C_\varepsilon>1\;\forall c\ge C_\varepsilon\;
\forall Z\in\mathcal T_c^{\mathrm{pure}},\quad
\Delta_1(Z)\le(1/12+\varepsilon)c.
\]

It is enough to refute this uniform statement. The formal delivery must connect its public Lean formulation to the source; it need not develop a new supremum/limsup theory over all spectra. A fixed positive ε with admissible violating spectra at arbitrarily large charges suffices. One finite charge or a vanishing εₙ does not.

The default strengthened existence claim is

\[
\exists M\in\mathbb N,\ M>100,\ \exists n_0\in\mathbb N,\ \forall n\ge n_0,
\quad c_n=12Mn+1,\quad Z_n\in\mathcal T_{c_n}^{\mathrm{pure}},\quad
\Delta_1(Z_n)=(M+1)n.
\]

An alternative construction with a fixed positive margin and unbounded charges is acceptable. Computing M, optimizing it, or listing all nodes is not required. Noncomputable classical selection is compatible with the existence claim.

## Gap and multiplicity representations

A convenient internal relation `HasGap spectrum g` says every nonvacuum dimension is at least g and some primary attains g. Prove its meaning agrees with Δ₁ on the constructed spectra, or prove the original uniform conjecture implies the bound expressed with this relation. Do not silently assume equivalence for empty spectra or arbitrary unverified gap fields.

Repeated unit-node coordinates can be used during construction. At the end, index distinct weight pairs by the range of the coordinate map, and give each coordinate the cardinality of its finite nonempty fibre. Prove positive integer multiplicity, local finiteness, and preservation of the absolutely convergent sum under this regrouping. The marker supplies nonemptiness and attainment. The family is torus spectral data with its partition function, not unrelated choices of a modular function and a positive measure.

## Function–spectrum bridge

For unit nodes (Eα,Jα), the partition function is

\[
Z(x+iy)=\frac{e^{2\pi ay}|1-e^{2\pi i\tau}|^2+
\sum_\alpha e^{-2\pi yE_\alpha+2\pi iJ_\alpha x}}{|\eta(\tau)|^2}.
\]

There is no additional factor exp(−2πay) in each nonvacuum numerator. The equality between this node sum and the limit of complete modular corrections is part of the theorem. Summability/integrability must be proved; the default values of Lean's totalized `tsum` and `integral` cannot supply convergence.

Eta must be the actual function with its nonvanishing and transformation laws. An unspecified nonzero modular factor is not a faithful replacement unless the equivalence to the original characters is proved.

## Final arithmetic

For a=Mn, b=n, c=12Mn+1 and g=(M+1)n, take ε=1/(24M). Then

\[
g-(1/12+\varepsilon)c
=\frac38+\frac{n-1}{2}+\frac{M-1}{24M}>0\quad(M,n\ge1).
\]

Archimedean growth supplies n meeting both n≥n₀ and c≥C for every requested C. This is the short final step; the fully admissible family is its essential input.

The public delivery should expose the complete family theorem and the theorem refuting the source's D, with their actual types and semantic definitions in [the Owner packet](../OWNER-REVIEW.md). A result using external computational inputs is classified separately under [acceptance](../ACCEPTANCE.md); it does not change the mathematical statement above.
