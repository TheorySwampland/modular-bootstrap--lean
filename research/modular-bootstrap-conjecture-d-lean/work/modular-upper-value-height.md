# Upper cutoff value height

[ModularUpperValueHeight](../ConjectureD/Analytic/ModularUpperValueHeight.lean) proves exact finite-height absorption for the already constructed upper-chart Hilbert value map. For every smooth compact complex cutoff `χ` supported in the upper half-plane, `ModularGradient.exists_upperCutoffHilbertValueOperator_lowCut hχ hc hs` supplies `L ≥ 0` with

```
(upperCutoffHilbertValueOperator χ hχ hc hs).comp
  (modularLowCut (Real.exp L))
  = upperCutoffHilbertValueOperator χ hχ hc hs.
```

The cutoff may cross modular seams, and the identity holds on the entire ambient modular Hilbert space. It includes the real-cutoff case. The finite translated-truncated-tile bound controls compact mass; a compact height-square bound converts hyperbolic mass to ordinary plane mass. The proved density of actual smooth modular values extends the localized estimate to every Hilbert input. Low-cut idempotence then forces the map to vanish on `f − P_H f`, proving the equality directly.

This complements [upper-gradient recovery](modular-upper-gradient-recovery.md), giving actual finite-height inputs for both local value/source and first-derivative fields. No regularity, PDE, or compatibility witness is assumed. The mass and gradient endpoints each provide an existential height; this module does not assert they are the same chosen number.

The target build passed with exit 0 and no warnings. All six declarations passed type and axiom checks with only the standard three axioms; the final endpoint additionally passed a complete explicit type export without omitted terms. Independent complete-source review found no actionable issue. Evidence is preserved in `.lake/current-weighted-seam-promotion/upper-value-height/manifest.json`, SHA-256 `e77d2a1e1251c85edf417d06c8df2d8bf882af6d7261346124e69ad2b85c43c6`. The source is frozen; the root full audit remains the integration gate.
