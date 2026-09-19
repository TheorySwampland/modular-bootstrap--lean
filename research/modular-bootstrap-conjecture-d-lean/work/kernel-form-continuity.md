# Kernel form difference estimate

[KernelFormContinuity.lean](../ConjectureD/Analytic/KernelFormContinuity.lean) proves a quantitative difference estimate for the actual ordinary product-integral pairing from [WeakKernelForm.lean](../ConjectureD/Analytic/WeakKernelForm.lean). For four weighted `L²` functions, the difference between the pairings at `(f₁,g₁)` and `(f₂,g₂)` is the sum of the pairings at `(f₁,g₁-g₂)` and `(f₁-f₂,g₂)`. The proof establishes integrability of all four terms before using integral addition and subtraction.

The theorem `weakKernelPairing_sub_norm_le` bounds this difference by `C * weakKernelMomentConstant j J` times the sum of the products `‖f₁‖₂ ‖g₁-g₂‖₂` and `‖f₁-f₂‖₂ ‖g₂‖₂`. Every norm is the actual extended seminorm in `energySpaceMeasure`, converted to a real number under its explicit finite-norm hypothesis. The hypotheses on the kernel are its almost-everywhere measurability and the explicit weak spin/energy bound; continuity is proved through the estimate rather than supplied as an input.

The theorem `higherKernelPairing_sub_norm_le` specializes the estimate to the actual higher kernel, using the previously checked bound with constant `64π²`. It carries no kernel-bound hypothesis. This supplies the quantitative error control needed to pass from finite Laplace tests to weighted-space limits. The separately continued zero-order kernel and the spatial positivity identity remain outside this result.

Verification command: `lake build ConjectureD.Analytic.KernelFormContinuity`.
