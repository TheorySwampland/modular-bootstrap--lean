# Convergent Kloosterman Dirichlet series

The actual series
\[
\mathcal Z_{m,n}(s)=\sum_{c\ge1}S(m,n;c)c^{-2s}
\]
is defined and proved absolutely convergent and holomorphic for \(\operatorname{Re}s>1\). The common-region Selberg divisor identity is proved from the existing finite identity. No continued value or bound at \(s=1/2\) is asserted.

## Definition

[KloostermanDirichlet.lean](../ConjectureD/Analytic/KloostermanDirichlet.lean) defines the natural-index coefficient as zero at denominator zero and as the actual project sum at every positive denominator:
```lean
kloostermanCoefficient m n c :=
  if c = 0 then 0 else kloostermanSum m n (c - 1)
kloostermanDirichlet m n s := LSeries (kloostermanCoefficient m n) (2 * s)
```

The standard pinned `LSeries` is a `tsum` of its explicit zero term and the positive-denominator terms divided by \(c^{2s}\). `kloostermanDirichlet_hasSum` supplies a genuine `HasSum` for the original successor-index sum, while `kloostermanDirichlet_hasSum_neg_cpow` gives the source's \(c^{-2s}\) convention. There is no Gamma or completed-zeta factor in this definition.

The actual finite Kloosterman bound gives \(\lvert S(m,n;c)\rvert\le c\), hence the real majorant \(c^{1-2\operatorname{Re}s}\). The proved coefficient-growth bound feeds the pinned L-series convergence and derivative theorems; the abscissa of absolute convergence is at most \(2\) in the ordinary L-series exponent. `summable_norm_kloostermanDirichlet` and `kloostermanDirichlet_analyticOnNhd` concern all signed integer frequencies, including zero.

## Divisor identity

[KloostermanDirichletSelberg.lean](../ConjectureD/Analytic/KloostermanDirichletSelberg.lean) exports
```lean
kloostermanDirichlet_selberg_one_left (m n : ℤ)
    (hne : m ≠ 0 ∨ n ≠ 0) {s : ℂ} (hs : 1 < s.re)
```

with conclusion
\[
\mathcal Z_{m,n}(s)=
\sum_{d\mid\gcd(|m|,|n|)}
d^{1-2s}\mathcal Z_{1,mn/d^2}(s).
\]
The result `kloostermanDirichlet_selberg_hasSum` states the same identity as an actual `HasSum` for the left-hand positive-denominator series. All parameters and hypotheses are the displayed frequencies, nonzero-pair condition, and convergence half-plane.

The proof first reindexes each coefficient by the fixed finite set of common-frequency divisors. [KloostermanDirichletDivisor.lean](../ConjectureD/Analytic/KloostermanDirichletDivisor.lean) proves that finite reindexing for arbitrary additive commutative monoids. [KloostermanDirichletDilation.lean](../ConjectureD/Analytic/KloostermanDirichletDilation.lean) proves the exact scaling identity for sequences supported on multiples of a positive integer, together with preservation and reflection of genuine L-series summability. The final finite interchange uses those convergence certificates, then combines \(d\,d^{-2s}=d^{1-2s}\). The source is F2 of [foundation.md](../input/foundation.md), following the finite arithmetic already recorded in [selberg.md](selberg.md).

## Zero frequency

For \(n\ne0\), `kloostermanDirichlet_zero_left` proves
\[
\mathcal Z_{0,n}(s)=
\left(\sum_{d\mid|n|}d^{1-2s}\right)\mathcal Z_{0,1}(s).
\]
Frequency symmetry gives `kloostermanDirichlet_zero_right`. Thus the main identity retains one-sided zero inputs rather than imposing an unnecessarily stronger nonzero-product condition.

The pair \(m=n=0\) is treated separately because its positive common divisors are not a finite set. [KloostermanDirichletZero.lean](../ConjectureD/Analytic/KloostermanDirichletZero.lean) proves the exact coefficient identity \(S(0,0;c)=\varphi(c)\), with `kloostermanDirichlet_zero_zero_totient_hasSum` and norm summability certifying the corresponding totient Dirichlet series. No Euler-product or totient zeta-quotient formula is presumed.

## Verification

The following build completed with exit status `0` under pinned Lean 4.34.0 and the shared pinned mathlib checkout:
```sh
lake build ConjectureD.Analytic.KloostermanDirichletSelberg ConjectureD.Analytic.KloostermanDirichletZero
```

Its imported project modules include all five new Dirichlet-series files. A subsequent `lake env lean` inspection exported the complete types of the Selberg equality, Selberg `HasSum`, analyticity, one-sided zero factorization, and all-zero totient `HasSum` endpoints. `#print axioms` for those endpoints reported only `propext`, `Classical.choice`, and `Quot.sound`; inspection exited `0`. There are no new mathematical axioms, assumed continued coefficients, computational certificates, or trusted evaluation mechanisms. The unit-wide verifier supplies the delivered-source hashes and declaration export.

## Remaining scope

This is the common convergence-region identity only. Continuing it to \(s=1/2\) requires the actual nonzero-spin arithmetic family and its analytic connection to these Dirichlet sums. The scalar Eisenstein results currently in the unit do not establish the required connection to the \(P_{1,1}\) Fourier coefficient or the weak joint bound for the continued central kernel. Those remain separate substantive obligations; the actual counterexample remains incomplete.
