# Uniform terminal-half reserve

`Construction/CellReserveTerminal.lean` proves the numerical terminal condition used to choose an integer-mass endpoint in a tail cell. It uses the literal endpoint window `U = L + 1/2`, `W = L + 1` and the actual coordinate `rootCoord r E = sqrt (E-r)`.

For `0 ≤ r ≤ L`, `L ≥ 1`, and nonnegative `c,P`, `terminal_cell_mass_lower_bound` proves

\[
\left(2cP\sqrt L\,(L+\tfrac12-r)-\frac{2H}{\sqrt L}\right)
\left(\sqrt{L+1-r}-\sqrt{L+\tfrac12-r}\right)\ge\frac{cP}{16}
\]

under the scalar condition `4H ≤ cLP`. The source's coordinate-length theorem supplies the lower bound for the terminal half, uniformly through the spin-opening case `r=L`.

For every fixed `c>0` and `t>0`, `eventually_tail_terminal_conditions` proves that, for all sufficiently large real charges `a`, the same conditions hold simultaneously for every `L ≥ t*a` with

\[
P=e^{8\sqrt{aL}},\qquad H=e^{7\sqrt{a(L+1)}}.
\]

It derives `4H ≤ cLP` from `eventually_tail_exponential_dominates` with coefficient `4/c`, and derives `cP>16` from the proved uniform tail-reserve divergence. These scalar conditions are conclusions, not endpoint hypotheses.

Consequently `eventually_tail_terminal_mass_gt_one` proves that the displayed product exceeds one uniformly for all such `L` and all `0≤r≤L`. Instantiating `r=|j|` and `c=2π^4/625` gives the terminal condition for the actual vacuum-based transformed density. The module does not assert a current numerator or its approximation invariant.
