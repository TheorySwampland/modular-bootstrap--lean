# Tail reserve

## Scope

[TailReserve.lean](../ConjectureD/Construction/TailReserve.lean) proves the scalar exponent and uniform growth statements in [construction C8](../input/construction.md#c8-uniform-tail-moments). The bounds apply to every energy above a fixed positive charge ray, without an upper energy cutoff. The actual signed tail density and its comparison with the denominator-one vacuum density remain separate analytic obligations.

## Estimate

For every real `a ≥ 0` and `L ≥ 10`, `tail_exponent_gap` proves

\[
8\sqrt{aL}-7\sqrt{a(L+1)}\ge\tfrac12\sqrt{aL}.
\]

The proof compares the squares of `14√(a(L+1))` and `15√(aL)`. Nonnegativity justifies returning from the squared comparison to the roots.

`monotoneOn_tailLogMargin_pos` proves that

\[
L\longmapsto\tfrac12\sqrt{aL}-6\log(a+L)
\]

is nondecreasing on `(0,∞)` whenever `a ≥ 12`. The source's stated specialization `a > 12`, `L ≥ 10` is `monotoneOn_tailLogMargin`. Both follow from the actual derivative, with its sign controlled by the arithmetic–geometric mean inequality.

For every fixed `t > 0`, `tendsto_tailLogMargin_ray` proves divergence to positive infinity along `L = ta`. It reduces the square root to `a√t` for positive `a` and uses the library theorem that logarithmic growth divided by linear growth tends to zero.

## Uniformity

`eventually_tail_log_margin_ge_uniform` proves that, for each fixed `t > 0` and each real bound `R`, all sufficiently large charges `a` satisfy

\[
\forall L\ge ta,\qquad R\le\tfrac12\sqrt{aL}-6\log(a+L).
\]

The quantifier over all larger `L` occurs inside the eventual charge bound. The proof first makes `ta ≥ 10`, then combines ray growth with monotonicity. `eventually_tail_exponent_margin_ge_uniform` supplies the same result for the actual difference `8√(aL)−7√(a(L+1))−6log(a+L)`.

For every fixed `C > 0`, `eventually_tail_exponential_dominates` consequently proves

\[
C(a+L)^6e^{7\sqrt{a(L+1)}}\le e^{8\sqrt{aL}}
\]

uniformly for `L ≥ ta` and sufficiently large `a`. This is an actual exponential inequality, derived with the logarithm identities and positivity of each factor.

`eventually_tail_reserve_ge_uniform` proves the second uniform growth statement needed in C8: for every real `R`, all sufficiently large `a` satisfy

\[
\forall L\ge ta,\qquad
R\le\frac{e^{8\sqrt{aL}}}{(L+1)(a+L)^{12}}.
\]

`tail_layer_degree_lower` and `tail_layer_degree_upper` prove the layer comparisons

\[
K(a+L)\le K(a+m+1),\qquad
K(a+m+1)+1\le2(K+1)(a+L).
\]

Here `m` is natural, `K` is real and nonnegative, and the upper bound assumes `a ≥ 1`, `m ≤ L`; the lower bound assumes `L < m+1`. Thus the degree normalization loses only a fixed twelfth-power factor when applied to the uniform reserve estimate.

## Verification

`lake build ConjectureD.Construction.TailReserve` exits `0` with the pinned Lean and mathlib environment. Declaration inspection of all ten public theorems reports only `propext`, `Classical.choice`, and `Quot.sound`. No mathematical axiom, computational input, trusted native evaluation, or assumed uniform-growth statement is introduced.

The module does not prove that the actual modular tail density has the C8 lower bound, and it does not yet instantiate the layer recursion. Those construction obligations remain explicit.
