# Upper-chart gradient recovery

[ModularUpperGradientRecovery](../ConjectureD/Analytic/ModularUpperGradientRecovery.lean) proves that every genuine smooth compact cutoff supported in the upper half-plane admits one logarithmic height `L ≥ 0` and bounded complex linear recovery maps from the ambient gradient Hilbert space to ordinary plane L². For every actual `FormDomain` element, these maps recover `upperCutoffGradientOperator χ … v` from the two actual modular gradient components cut at height `exp L`. The result allows complex cutoffs, so it includes real cutoffs, and their supports may cross modular seams.

The endpoint `ModularGradient.exists_upperCutoffGradient_recovery` chooses `L` before the arbitrary direction `v`. Its operator equality is

```
B.comp ((gradientLowCut (Real.exp L)).comp formGradient)
  = upperCutoffGradientOperator χ hχ hc hs v.
```

`exists_upperCutoffGradient_pair_recovery` spells out the two coordinate maps and their common input `(P_L grad_x u, P_L grad_y u)` in the actual `WithLp 2` Hilbert sum. This is an exact all-form-domain identity. On arbitrary ambient pairs the recovery map is the bounded extension obtained by orthogonal projection onto the closed range of actual truncated gradients.

[ModularSeamTruncatedEnergy](../ConjectureD/Analytic/ModularSeamTruncatedEnergy.lean) retains the finite height already supplied by the genuine finite translated-tile cover. Invariant nonnegative integrals over a compact chart are bounded by a finite multiple of the integral over the truncated fundamental domain. Overlaps and the central matrix kernel are handled by subadditivity. [ModularGradientLowCut](../ConjectureD/Analytic/ModularGradientLowCut.lean) identifies this truncated frame-energy integral with the exact squared norm of the literal two-component low cut. The inclusive height boundary is preserved.

[ModularUpperGradientRecoveryBound](../ConjectureD/Analytic/ModularUpperGradientRecoveryBound.lean) cancels `y²` frame energy against hyperbolic area density, bounds the compact cutoff coefficient and arbitrary real derivative direction, then extends the resulting inequality by the proved form-core density. [HilbertRangeFactor](../ConjectureD/Analytic/HilbertRangeFactor.lean) factors a norm-dominated map through the actual range, extends to its closure, and composes with orthogonal projection. Its correctness theorem explicitly consumes the norm bound. No compatibility, closed-range, or regularity premise is assumed in the actual recovery endpoint.

The five-module leaf build completed with exit 0 and no warnings. All 19 public declarations passed complete explicit type and axiom inspection with only `propext`, `Classical.choice`, and `Quot.sound`. Independent reviews covered the actual estimate/factorization and separately the generic range factor and low-cut identities; no actionable issue was found. Evidence is preserved in `.lake/current-weighted-seam-promotion/upper-gradient-recovery/manifest.json`, SHA-256 `bb1fba3fbd81ecd77e1d5bf5a39df915cc9ced4775f430049e4b2f966ebee17a`. The full explicit type log is stored compressed with both compressed and uncompressed hashes. The root full audit remains the integration gate.
