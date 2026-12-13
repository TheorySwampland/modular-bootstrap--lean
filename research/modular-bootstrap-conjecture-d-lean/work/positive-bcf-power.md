# Positive powers in the bounded continuous function norm

`ConjectureD.Analytic.PositiveBCFPower` constructs the actual family
`positivePower p hp hpos M hM : ℂ → (X →ᵇ ℂ)` for any topological space `X`,
continuous real `p`, pointwise positivity `0 < p x`, and fixed upper bound
`p x ≤ M`. `positivePower_apply` identifies it with `(p x : ℂ)^s` when
`0 < s.re`; `positivePower_analyticAt` proves analyticity in the BCF norm
there. No uniform positive lower bound, compactness, or nonempty-domain
premise is required. Outside this half-plane the family is totalized to zero;
no power identity or analyticity is claimed there. A fixed BCF amplitude can
be multiplied in using `positivePower_mul_analyticAt`.

`PositivePowerClampFamily` constructs bounded logarithms of `max ε (p x)`
by factoring through a compact real interval, then applies the actual
Banach-algebra exponential. `PositivePowerClampBound` proves the error bound
`‖(max ε p : ℂ)^s - (p : ℂ)^s‖ ≤ 2 * ε^δ` for `0 < ε ≤ 1` and
`Re s ≥ δ > 0`. This gives locally uniform convergence in the genuine BCF
norm for `ε = exp(-n)`. The pinned Banach-valued Weierstrass theorem gives
holomorphy and then norm analyticity. This is an individual power-family
result; a Poincaré sum still needs its separate normal-convergence proof.

## Promotion and validation

The three frozen sources from `.lake/source-analytic-next/power/` were
promoted on baseline `31bfb5dde1e026b8728937032fa50154cdf8fdb2`:

- `PositivePowerClampBound.lean` is byte-identical; its scalar theorem stays
  in namespace `ConjectureD.Analytic`.
- `PositivePowerClampFamily.lean` retains its basename.
- `positiveBCFPowerScratch.lean` becomes `PositiveBCFPower.lean`.

The latter two use namespace `ConjectureD.Analytic.PositiveBCFPower`.
Only namespace/import normalization changed; all 13 declaration shortnames,
signatures, premises, and proof bodies are preserved. Reversing the recorded
mapping reproduces all frozen source bytes. The immutable package manifest
SHA-256 is `02f2881877df964eb5baf92c469085cc0439362962f5137d9fc2398622c51690`.
The complete hash/mapping record is `/tmp/PowerRestrictionPromotionEvidence.json`.

The preserved complete-type/axiom audit of all 13 public declarations and
independent semantic review are reused unchanged. A separate read-only
promotion review verified the exact mapping and unchanged manifests.
`lake build ConjectureD.Analytic.PositiveBCFPower` completed with exit 0,
2784 jobs, without warnings. `/tmp/PowerRestrictionPromotionCheck.lean`
checked the promoted norm-analyticity, literal power value, and quantitative
BCF error signatures and the principal axiom closure; it exited 0, with only
`propext`, `Classical.choice`, and `Quot.sound`. No duplicate full declaration
export was run. Root's later full audit is authoritative for the promoted batch.
