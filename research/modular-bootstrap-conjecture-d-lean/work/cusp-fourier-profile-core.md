# Compact Fourier cusp profile

[CuspFourierProfileCore](../ConjectureD/Analytic/CuspFourierProfileCore.lean) promotes the frozen proof byte-for-byte, preserving SHA256 `3fe6fef19548f3179585f166dee54a7ea8d63ba403f13a5937f5ea947d2f7913`. The saved source, review context, full endpoint-type audit and axiom evidence are retained in `.lake/threshold-next` as recorded in [the preparation note](threshold-next.md).

For every integer `n` and smooth compact vertical profile supported in `(1,∞)`, the module constructs an actual `smoothCore` element with closed fundamental-domain value `b(y) exp(2π i n x)`, including the seams. It proves the actual value and directional/Hilbert-gradient representatives and exact agreement with `cuspProfileCore` when `n=0`. The existing full-`SL₂(ℤ)` periodization factor `1/2` is retained: integer periodicity factors the phase from the parabolic summands, and the established orbit-height estimate removes the nonparabolic terms.

The targeted canonical-module build passed without warnings. A minimal promotion check confirmed the closed-domain value and scalar-mode types and the directional endpoint's standard three axioms; the unchanged full saved type audit was reused.

## Completed extension

The subsequent [mean-zero theorem](cusp-fourier-profile-mean-zero.md) proves that, for `n≠0`, `coreForm (cuspFourierProfileCore n b hb hc hs)` belongs to the actual `cuspMeanZeroForm`. The exact exponential interval integral and integer periodicity make its horizontal integral zero; `cuspFormAverage_core_ae` identifies the completed average. Existing scalar-channel orthogonality theorems now apply. No new spectral framework is required.

The pinned X source (`app:poincare-continuation`, verified blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`) separates compact-collar forcing from the decaying nonidentity part of `P_{0,J}(s+2)`. The promoted core and its mean-zero extension supply actual compact Fourier-mode data only. They do not prove the nonzero-spin Poincaré continuation, its common-region identity, the decaying source estimate, or the full Fourier–Laplace output. Exact Laplacian action would additionally require Fourier-weighted test integration and its horizontal integration-by-parts term.
