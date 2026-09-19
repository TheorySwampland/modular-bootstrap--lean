# Cutoff height absorption

`ConjectureD.Analytic.ModularCutoffHeight` proves exact absorption of the actual
low-height indicator by compact coefficient multiplication. If the coefficient
has topological support in `{z | z.im ≤ H}`, then
`M.comp (modularLowCut H) = M`. This holds for any real height, hence directly
for `H = Real.exp L`, including the height boundary.

For the existing real smooth cutoff, the module proves that both `y ∂jχ` and
`−y² ∂j²χ` have topological support inside `tsupport χ`; no separate derivative
height hypothesis is assumed. The actual `valueMultiplier`,
`derivativeMultiplier`, and `secondMultiplier` therefore absorb the same height
projection. Both continuous-linear-map and applied-vector equalities are
provided.

`formMultiplier_value_lowCut` and `formMultiplier_gradient_lowCut` reconstruct
the actual cutoff form value and gradient from the low-height fields.
`commutatorValue_lowCut` does the same for the proved physical commutator using
only truncated source, value, and gradient fields. Together with
`laplacian_formMultiplier`, this is the actual Laplacian-domain cutoff formula;
it introduces no parameter continuation or PDE premise. The form and operator
interpretation retains the original smooth compact interior support scope.

The new leaf imports `ModularCutoffLaplacian` and `ModularTruncatedIndicator`.
The existing six cutoff modules remain byte-for-byte unchanged. Targeted build
passed without warnings (3264 jobs). All 13 new declaration types and axiom
closures passed the focused audit without omissions, using only `propext`,
`Classical.choice`, and `Quot.sound`. Independent endpoint review confirmed
the support bounds, height boundary, and form/operator scope. Root's full audit
remains separate.
