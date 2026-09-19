# Uniform scheduled tail cell

[CellReserve](../ConjectureD/Construction/CellReserve.lean) now discharges both numerical inputs left explicit by the physical coordinate/residual theorem. The frozen schedule is read directly from [source §9–10](../input/snapshot/issue-9-comment-5668048729.md): `M=R*s²`, `a=M*n`, `T=R₀*n`, `k_m=K(a+m+1)`, with an executed slot satisfying `m≥T` and `m≤L<m+1`. Its endpoint window is the physical interval `[L+1/2,L+1]`.

## Endpoint

`exists_threshold_scheduled_tail_cell` proves that, for fixed positive natural `R₀,R,K,s`, one natural threshold `n₀` works for every later `n`, every layer `m≥R₀*n`, every executed real front `m≤L<m+1`, and every spin `|j|≤L`. The only remaining analytic inputs are:

* Ordinary integrability of the actual signed numerator `q` against `referenceMeasure j` on `(L,L+1)`.
* The genuine continuum comparison `|q(E)-vacuumLeading(a,E,j)|≤exp(7 sqrt(aE))` on `[L,L+1]`.

There is no assumed terminal mass inequality, polynomial reserve, good-parameter record, or assumed node existence. The conclusion includes `1≤k_m` and `HasTailCell j L k_m q`. The latter predicate contains only the actual conclusion: an endpoint in `[L+1/2,L+1]`, a positive natural `N` equal to its signed physical mass, exactly `Fin N` unit nodes supported in the physical cell, and the actual finite signed residual with zero mass, zero variation outside the closed cell, and integrable vanishing coordinate-polynomial moments through `k_m`.

## Numerical proof

The vacuum/coordinate bridge retains its actual coefficient `c=2π⁴/625`, with `P=exp(8 sqrt(aL))`, `H=exp(7 sqrt(a(L+1)))`, and coordinate density lower bound `2cP sqrt(L) x²-2H/sqrt(L)`.

[CellReserveBound](../ConjectureD/Construction/CellReserveBound.lean) proves, for `L≥1`, that the shortest coordinate cell has length `d≥1/(8 sqrt L)`. If `1048576 (k+1)^6 H≤cP`, its actual C3 reserve is at least

\[
\frac{cP}{268435456\,L(k+1)^{12}}.
\]

These are explicit sufficient losses derived from the existing C3 constants `8192` and `64`. [CellReserveUniform](../ConjectureD/Construction/CellReserveUniform.lean) discharges the dominance and growth conditions using the proved uniform asymptotics in [TailReserve](../ConjectureD/Construction/TailReserve.lean). For each fixed `t,c,D>0`, one real charge threshold makes the actual shortest-cell reserve greater than `1/2` simultaneously for all `L≥ta`, all `0≤r≤L`, and all natural degrees `k+1≤D(a+L)`.

[CellReserveTerminal](../ConjectureD/Construction/CellReserveTerminal.lean) derives the actual transformed terminal-window product lower bound `cP/16`, and proves it exceeds one uniformly on the same unbounded ray. It uses the literal difference `sqrt(L+1-r)-sqrt(L+1/2-r)`; no coordinate half-length is substituted for the physical half-window.

[CellScheduleDegree](../ConjectureD/Construction/CellScheduleDegree.lean) proves the exact natural degree cast, the degree upper bound with `D=2(K+1)`, the cutoff identity `T=(R₀/M)a`, and transfer along `a=M*n→∞`. Thus the real uniform threshold gives one threshold for the source's entire natural schedule, including spin-opening cells and arbitrarily large layers. The local moment argument needs only positivity of these fixed integers, so the stronger source restrictions imposed for other parts of the construction are compatible without being assumed here.

## Verification and scope

The leaf import is `ConjectureD.Construction.CellReserve`. Its targeted build passes. Full endpoint type checks and axiom checks cover the uniform reserve, terminal mass and final scheduled-cell theorem; only `propext`, `Classical.choice`, and `Quot.sound` occur.

This is a proved numerical and quadrature construction bridge. It does not construct the current numerator or establish its approximation invariant, the complete modular repair, the initial-cell stage, parameter choices needed for exterior-error budgets, or the unconditional counterexample. Those obligations remain separate.
