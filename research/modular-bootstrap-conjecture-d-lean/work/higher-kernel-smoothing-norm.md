# Finite row norm

`Analytic/HigherKernelSmoothingNorm.lean` proves

\[
\sum_i\lVert f_i\rVert\le\sqrt{\#\iota}\,\lVert f\rVert_{\mathrm{PiLp}\,2}
\]

for every finite index type and family of seminormed additive groups. The proof combines the pinned library's finite Cauchy–Schwarz inequality with the actual `PiLp.norm_sq_eq_of_L2` identity. The empty index type is included.

`piLp_two_sum_norm_le` is the general theorem. `lowBandHilbert_sum_norm_le` specializes it to the actual finite direct sum of physical low-band rows. No kernel assumption or arithmetic cardinality estimate enters either theorem.

The module supports the higher-kernel ordinary `L¹` smoothing estimate by converting the sum of input row norms into a Hilbert norm with a square-root cardinality factor.

`physicalLowBand_card_le` proves that an arbitrary injective integer-spin family satisfying `|J i| < B` has real cardinality at most `5 * B`, for `1 ≤ B`. The family embeds in the finite integer interval from `-ceil B` to `ceil B`; its cardinality is `2 * ceil B + 1 ≤ 5 * B`. No particular spin enumeration is required. `lowBandHilbert_sum_norm_le_physical` consequently bounds the row-norm sum by `sqrt 5 * sqrt B * ‖f‖`.
