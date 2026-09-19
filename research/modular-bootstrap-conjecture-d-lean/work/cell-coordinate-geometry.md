# Cell coordinate geometry

`Construction/CellCoordinateGeometry.lean` defines the literal source coordinate

\[
\operatorname{rootCoord}(r,E)=\sqrt{E-r},\qquad
\operatorname{energyCoord}(r,x)=r+x^2.
\]

The inverse identities are proved on `E ≥ r` and `x ≥ 0`. The module proves continuity, strict increase of the root coordinate above the threshold, closed/open interval membership equivalences, exact interval-image identities, and a direct theorem mapping every node of the closed root-coordinate interval back into the energy cell.

For `0 ≤ r ≤ L` and `1/2 ≤ V-L ≤ 1`, `tail_cellCoordinateLength_bounds` proves exactly

\[
\frac{1}{4\sqrt{L+1}}\le\sqrt{V-r}-\sqrt{L-r}\le1.
\]

The proof uses the difference-of-squares identity and bounds both square roots by `sqrt (L+1)`. The endpoint `r=L` is included; no positive distance from the spin threshold is assumed.

For physical spin `J`, instantiate `r = |(J : ℝ)|`. This module proves the coordinate geometry used in C1, C7, and C8. It does not assert reference-density positivity or the signed-measure transport theorem.
