# Scalar lattice bridge

[LatticeEisenstein.lean](../ConjectureD/Analytic/LatticeEisenstein.lean) proves the exact normalization between the actual scalar Poincaré series and the Dirichlet series of all nonzero integer rows:

\[
\sum_{v\in\mathbb Z^2\setminus\{0\}} Q_z(v)^{-s}
=2\zeta(2s)P_{0,0}(z;s),\qquad \operatorname{Re}s>1,
\quad Q_z(m,n)=\frac{|mz+n|^2}{\operatorname{Im}z}.
\]

The shared definition and convergence estimates are in [LatticeHeight.lean](../ConjectureD/Analytic/LatticeHeight.lean). These modules supply the scalar identification needed by the theta/Mellin route to continuation. They do not themselves perform that continuation.

## Source and representation

The pinned source X is commit `09655955244e982cae6344d1ccfdc423b6e14277`, path `notes/conjecture-d-counterexample/conjecture-d-counterexample.tex`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`. The relevant source locations are `eq:poincare` specialized to `E=J=0`, the primitive lower-row discussion before `eq:poincare-cosets`, and `app:eisenstein` / `eq:eisenstein-derived`. X derives the scalar continuation through its Fourier expansion. The present algebraic lattice identity supplies an equivalent convergent-region normalization for the theta/Mellin implementation; it does not assume X's continued Fourier formula.

Integer rows are `Fin 2 → ℤ`, matching mathlib's Eisenstein and gcd APIs and the existing `cuspBottomRow`. `latticeEnergy z v` is `Complex.normSq ((v 0 : ℂ) * z + v 1) / z.im`. `latticeDirichletTerm z s v` is its complex `(-s)` power. `latticeDirichletSeries` explicitly sums over `{v : Fin 2 → ℤ // v ≠ 0}`. Nonzero rows have positive energy, proved by a quantitative coercivity estimate using the same Eisenstein denominator bound as the original cusp-series convergence proof.

## Checked decomposition

The pinned library search found the exact integer-weight prototype `EisensteinSeries.tsum_eisSummand_eq_riemannZeta_mul_eisensteinSeries` in `EisensteinSeries/QExpansion.lean`. Its complex-exponent counterpart is proved here using the actual declarations `gammaSetDivGcdSigmaEquiv`, `gammaSetDivGcdEquiv`, and `gammaSet_eq_gcd_mul_divIntMap` from `EisensteinSeries/Defs.lean`.

The proof has three explicit steps:

* `summable_norm_latticeDirichletTerm` proves absolute convergence on the full integer-row lattice for `re s > 1`; the nonzero-row subtype inherits it. `latticeDirichletTerm_zero` proves the zero-row summand is zero in this region before the full-lattice gcd decomposition is used.
* `latticeDirichletTerm_nsmul` proves the exact scaling law `Q_z(nv)^(-s) = n^(-2s) Q_z(v)^(-s)`. The gcd decomposition and justified infinite-sum regrouping give `tsum_latticeDirichletTerm_eq_riemannZeta_mul_primitive`. The coefficient sum is the actual mathlib `riemannZeta (2*s)` by `zeta_eq_tsum_one_div_nat_cpow`, whose convergence condition follows from `re s > 1`.
* `cuspSignedRowEquiv` is an actual equivalence `(CuspCoset × Bool) ≃ EisensteinSeries.gammaSet 1 1 0`. It sends each selected cusp lower row to its two signs. Injectivity uses primitive nonzero rows; surjectivity uses the previously proved matrix representative existence and quotient classification. `primitive_height_sum_eq_two_cusp` proves the factor two by an absolutely convergent reindexing, with no omitted or extra sign.

The final equality is `latticeDirichletSeries_eq_two_zeta_mul_poincare`. The stronger endpoint `hasSum_latticeDirichletTerm_two_zeta_mul_poincare` states that the nonzero-row summands have the actual sum `2 * riemannZeta (2*s) * complexPoincareSeries 0 0 s z`. Their only mathematical parameters are the upper-half-plane point, complex exponent, and the required inequality `1 < s.re`.

## Modular change of variable

`latticeRowEquiv g` is the actual permutation `v ↦ v ᵥ* g` of integer rows, with inverse given by the integral matrix `g⁻¹`. `latticeEnergy_smul_eq` proves

\[
Q_{gz}(v)=Q_z(vg).
\]

The proof uses the actual Möbius action and denominator formula; it specializes the library's `eisSummand_SL2_apply` to weight `-1`, takes squared norms, and cancels the transformed imaginary part. This gives a direct reindexing proof of modularity for the actual lattice theta sums and their continued integral formulas in downstream modules. `latticeDirichletSeries_smul` also records modularity in the absolutely convergent Dirichlet region.

## Verification and scope

`lake env lean ConjectureD/Analytic/LatticeHeight.lean`, `lake env lean ConjectureD/Analytic/LatticeEisenstein.lean`, and `lake build ConjectureD.Analytic.LatticeEisenstein` exited `0`. A separate built-environment inspection printed the three semantic definitions, complete theorem types, and axiom closures of convergence, gcd factorization, the signed-row equivalence, factor-two identity, final equality, `HasSum` certificate and modular row action. All inspected closures use only `propext`, `Classical.choice`, and `Quot.sound`. An independent agent reviewed the integrated normalization and convergence scopes and compiled both modules without errors.

No new mathematical axiom, computational input, `sorry`, or native evaluation is used. Scratch derivations remain under ignored `work/tmp/`. The bridge does not supply a nonzero-spin continuation, Fourier–Laplace output, threshold atom, or spectral positivity. [ThetaContinuation.lean](../ConjectureD/Analytic/ThetaContinuation.lean) uses this normalization to identify its actual Mellin continuation with the scalar cusp series in their common convergence region. [ScalarSeedContinuation.lean](../ConjectureD/Analytic/ScalarSeedContinuation.lean) then adds the proved energy correction. An independent semantic review confirmed their factor-two cancellation, genuinely convergent Mellin transform, analytically regularized reciprocal zeta at the half parameter, and agreement with the original scalar seed sums; it did not infer the remaining spinful or Fourier conclusions.
