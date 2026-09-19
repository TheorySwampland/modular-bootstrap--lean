# Low-band energy moment

`Analytic/HigherKernelResponseMoment.lean` proves ordinary integrability and the bound

\[
\int_{|j|<E<B}E\,\lVert f(E)\rVert\,d\omega_j(E)\le B\lVert f\rVert_{L^2(d\omega_j)}
\]

for every integer spin, nonnegative cutoff, and actual `LowBandRow j B` element. No finite scalar mass assumption is used.

The primitive `sqrt (E^2-r^2)` has nonnegative derivative `E/sqrt (E^2-r^2)` on the open interval above `r`. The pinned library's nonnegative-derivative theorem supplies integrability at the threshold, and the fundamental theorem gives the exact first energy moment `sqrt (B^2-j^2)` when `|j| ≤ B`. The inequality `E^2 ≤ B E` gives second energy moment at most `B^2`; Cauchy–Schwarz then gives the displayed bound. Empty bands are included.

Public endpoint: `lowBand_energy_norm_integrable` and `lowBand_energy_norm_integral_le`, with arguments `(j : ℤ) (B : ℝ) (hB : 0 ≤ B) (f : LowBandRow j B)`. The supporting exact moment and second-moment theorems are also public.

This closes the input moment needed by the higher-kernel holomorphic response. It does not supply the continued central arithmetic term or the full physical response.
