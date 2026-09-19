# Actual coercivity on the zero-average cusp form space

The actual constrained weak response R is a strict contraction:

`cuspMeanZeroWeakResolvent_norm_lt_one : ‖cuspMeanZeroWeakResolvent‖ < 1`.

This is a theorem about the already constructed compact positive response on the literal modular Hilbert space. It has no remaining fixed-point, compactness, positivity, density or norm-bound hypothesis. The separate actual kernel theorem rules out nonzero fixed vectors using the genuine closed-gradient kernel and ordinary horizontal cusp averaging.

## Norm gap

The pinned Fredholm alternative and Rayleigh quotient APIs supply the bounded generic lemma in `CompactPositiveContraction`. For a compact positive contraction, absence of nonzero fixed vectors puts 1 in its resolvent set. If its norm were one, the Rayleigh quotient resolvent estimate would place every quotient uniformly below the norm. Positivity and the actual supremum formula for the operator norm contradict this. The proof includes the subsingleton case and needs no spectral-basis selection.

The concrete specialization supplies every premise from the actual modular construction. Its positive constant is

\[
\delta=1-\|R\|>0.
\]

The actual weak equation and Cauchy–Schwarz give

\[
\|S f\|_{\mathrm{form}}^2\le\|R\|\|f\|^2,
\qquad
\|i u\|^2\le\|R\|\|u\|_{\mathrm{form}}^2,
\]

where S is the actual constrained mass-plus-energy weak solution and i is the actual constrained form embedding. Combining the latter with the exact mass-plus-gradient form norm proves

\[
\delta\|u\|_{\mathrm{form}}^2\le\|D u\|^2
\]

for every completed constrained form vector. This is `cuspMeanZero_energy_coercive`.

## Energy solution

The strict norm bound proves `IsUnit (1 - cuspMeanZeroWeakResolvent)`. The resulting `cuspMeanZeroOneSubEquiv` is an actual continuous linear equivalence on the modular Hilbert space and has the explicit action f↦f−Rf.

`cuspMeanZeroEnergySolution` is the actual bounded map S composed with this equivalence's inverse. For every modular Hilbert source f and every constrained form test vector v, its proved equation is

\[
\langle D u,D v\rangle=\langle f,i v\rangle.
\]

`cuspMeanZeroEnergySolution_unique` proves uniqueness in the completed constrained form domain from actual gradient injectivity. Ambient sources orthogonal to the constrained value range may give zero solution; no density of that range in the entire modular Hilbert space is presumed.

## Scope

The form constraint is the kernel of the actual ordinary horizontal average above height one. The constant is positive but not numerically quantified or claimed uniform over any family. This does not assert a spectral gap for the full modular form space, compactness of the full cusp embedding, an ambient constrained-density theorem, or continuation of the modular resolvent. The solution is a genuine constrained weak solution; no additional unbounded-operator domain identification is claimed.

## Verification

`lake build ConjectureD.Analytic.CuspMeanZeroCoercive` passes cleanly (3318 jobs). Eight concrete endpoint axiom closures contain only `propext`, `Classical.choice`, and `Quot.sound`. The complete norm-gap, coercivity, weak-equation and uniqueness types and the actual definitions of δ, the equivalence and the solution map were printed from the built environment. The generic compact-contraction lemma separately passed build, type/axiom inspection and independent semantic review. Independent read-only review of the concrete coercivity and pure-energy solution also passed, including the ambient-source null-channel and constrained-test scope. No new mathematical axiom, `sorry`, native evaluation, root import, verification-script edit, state edit or commit was introduced by this worker.
