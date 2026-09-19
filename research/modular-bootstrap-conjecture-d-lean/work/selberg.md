# Finite Selberg identity

[Selberg.lean](../ConjectureD/Analytic/Selberg.lean) proves the actual finite divisor identity for the project's [Kloosterman sum](../ConjectureD/Analytic/Kloosterman.lean). The endpoint `ConjectureD.Analytic.kloostermanSum_selberg` has only the explicit parameters `(m n : ℤ) (c : ℕ)`. The project index `c` means the positive denominator `c+1`.

Its conclusion is

\[
S(m,n;c+1)=\sum_{d\mid(c+1),\ d\mid m,\ d\mid n}
d\,S\left(\frac{mn}{d^2},1;\frac{c+1}{d}\right).
\]

The formal sum runs over the finite subtype `{d : ℕ // d ∣ c+1}` and uses an `if` to retain precisely the common divisors of the signed integer frequencies. The smaller denominator is represented by the project index `(c+1)/d-1`; its strict positivity follows from positive-divisor arithmetic. The theorem includes negative and zero frequencies, denominator one, and the divisor equal to the whole denominator.

## Proof

The construction follows the additive-character route explicitly permitted in F2 of [foundation.md](../input/foundation.md): Ping Xi, [An elementary proof of the Selberg identity for Kloosterman sums, arXiv:2306.16929v1](https://arxiv.org/pdf/2306.16929v1), Section 2. This is an alternative proof of the same identity in frozen X, `app:selberg-proof`, equation `eq:finite-divisor-derived`, at commit `09655955244e982cae6344d1ccfdc423b6e14277`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`. No change to the construction or source baseline is adopted.

* `selberg_character_orthogonality` uses primitivity of the actual `ZMod.stdAddChar`. Product-one residue pairs are equivalent to the unit group, producing `residueKloostermanSum_eq_triple_sum` and then `residueKloostermanSum_eq_linear_constraint`.
* [SelbergGcd.lean](../ConjectureD/Analytic/SelbergGcd.lean) constructs `divisorUnitEquiv`: every residue is uniquely a divisor times a unit modulo the complementary divisor. Its divisor coordinate is proved equal to the residue's actual gcd with the modulus. The zero residue is retained through the unit group modulo one.
* [SelbergCongruence.lean](../ConjectureD/Analytic/SelbergCongruence.lean) divides the linear congruence exactly, including signed integer inputs, and identifies its solution with a fibre of `residueReduction`.
* [SelbergLift.lean](../ConjectureD/Analytic/SelbergLift.lean) gives an explicit equivalence between that fibre and `ZMod d`. Finite character orthogonality computes its weighted sum, without assuming coprimality of the two modulus factors. Negated inversion normalizes the surviving phase.
* `selberg_divisor_block` evaluates each stratum with its exact multiplicity. Finite reindexing proves `residueKloostermanSum_selberg`; exact integer division and the public indexing convention give `kloostermanSum_selberg`.
* [SelbergUnit.lean](../ConjectureD/Analytic/SelbergUnit.lean) separately proves frequency symmetry and unit rescaling for the original sum, including `kloostermanSum_eq_one_mul`.

All sums in this argument are finite. No continued zeta function, infinite rearrangement, analytic bound, unproved identity, or computational certificate is assumed.

## Verification

Commands run from the research-unit root:

```sh
lake build ConjectureD.Analytic.Selberg
lake build ConjectureD.Analytic.SelbergUnit
lake env lean --stdin <<'EOF'
import ConjectureD.Analytic.Selberg
import ConjectureD.Analytic.SelbergUnit
#check @ConjectureD.Analytic.kloostermanSum_selberg
#check @ConjectureD.Analytic.residueKloostermanSum_selberg
#print axioms ConjectureD.Analytic.kloostermanSum_selberg
#print axioms ConjectureD.Analytic.residueKloostermanSum_selberg
#print axioms ConjectureD.Analytic.kloostermanSum_eq_one_mul
EOF
```

The build and declaration inspection passed with exit status `0` under the pinned Lean 4.34.0 and mathlib environment. Each inspected theorem depends only on `propext`, `Classical.choice`, and `Quot.sound`. The unit-wide audit records the delivered source identities and complete type exports.

## Remaining scope

The finite arithmetic identity is complete. The convergent Dirichlet-series divisor identity, its analytic continuation to `s=1/2`, and the weak joint bound for the actual continued Kloosterman-zeta term remain separate obligations. None is inferred solely from the finite identity, and the counterexample family remains unproved.
