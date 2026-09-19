# Nonzero Fourier profile in the zero-average form space

[CuspFourierProfileMeanZero](../ConjectureD/Analytic/CuspFourierProfileMeanZero.lean) proves that `coreForm (cuspFourierProfileCore n b hb hc hs)` belongs to the actual `cuspMeanZeroForm` for every nonzero integer `n` and smooth compact profile supported in `(1,∞)`.

The proof first establishes genuine interval integrability and the exact zero ordinary integral of `exp(2π i n x)` over `[-1/2,1/2]`. It uses the pinned exponential integral formula and the already proved integer periodicity, with no restriction on the sign of `n`. The closed-FD value formula then gives the actual horizontal average at every `y≥1`, including height one and the seam endpoints. Finally `cuspFormAverage_core_ae` and actual `Lp` extensionality prove that the completed cusp-average vector is zero; membership follows from its defining kernel.

The public endpoint is `cuspFourierProfileCore_mem_cuspMeanZeroForm`. The exact ordinary average and completed average identities are separately available as `cuspFourierProfileCore_horizontalAverage_eq_zero` and `cuspFormAverage_cuspFourierProfileCore`.

The targeted canonical-module build passes without warnings. Focused endpoint type and axiom checks and independent semantic review cover the actual restricted cusp measure, closed horizontal endpoints, height one, negative modes and exclusion of the scalar mode. Only the standard three logical axioms occur. The previously promoted Fourier profile core is unchanged.

This supplies actual compact nonzero-mode data in the existing constrained form space. The full nonzero-spin Poincaré continuation, source estimates and Fourier–Laplace identification remain separate obligations.
