# Local evaluation in the Laplacian graph norm

For a fixed nondegenerate closed rectangle `K` contained in `modularInterior`,
the actual Laplacian graph has a continuous linear restriction into `C(K, ℂ)`.
Its point evaluations satisfy

```lean
∃ C : ℝ, 0 < C ∧ ∀ (u : laplacian.domain) (z : K),
  ‖laplacianRectangleEvaluation a b c d hab hcd hK z
      (Dirichlet.gradientLift laplacian u)‖ ^ 2 ≤
    C ^ 2 * (‖(u : ModularHilbert)‖ ^ 2 + ‖laplacian u‖ ^ 2)
```

The constant is independent of `u` and `z`. It is finite by the closed graph
theorem; this result does not compute a numerical Hessian constant. The literal
rectangle requires `a < b`, `c < d`, and
`{z | a ≤ z.re ∧ z.re ≤ b ∧ c ≤ z.im ∧ z.im ≤ d} ⊆ modularInterior`.
No assertion across a fundamental-domain seam, at the cusp, or on the global
boundary is made.

## Construction

`LocalContinuousRepresentative` glues continuous local representatives on an
open subset of ℂ, using exact agreement on open overlaps and a countable
subcover for the almost-everywhere identity. `LocalContinuousClosedGraph`
proves boundedness of a linear continuous-representative map whose genuine
coordinate-L² identity is given, on a compact set with dense interior.

`ModularLocalEvaluation` supplies that identity for the actual operator. The
proved `laplacian_exists_local_continuousRepresentative` gives local
representatives of each actual Laplacian-domain vector, and the gluing theorem
gives one on the whole open modular interior. Almost-everywhere agreement
implies exact linearity there. The domain is the complete actual graph
`Dirichlet.gradientGraph laplacian`, whose squared norm is the sum of the
squared value and Laplacian norms. The closed graph argument therefore has
proved hypotheses, rather than an assumed representative or boundedness
property of an arbitrary operator-domain vector.

`ModularRectangleEvaluation` verifies the rectangle geometry and constructs
`laplacianRectangleRestriction` and `laplacianRectangleEvaluation`. The
restriction agrees almost everywhere with the actual coordinate value.
`laplacianRectangleEvaluation_eq_localRepresentative` identifies evaluation
with every genuine continuous local representative, including at a rectangle
boundary point. The final bound is
`laplacianRectangleEvaluation_graph_bound`.

## Promotion and validation

The four files were promoted from the immutable
`.lake/threshold-next/source/` snapshot on base
`f3fde0eb700240e1970b86966a3f7aaf80c3e0f2`. All public names, namespaces,
signatures, premises, and proof bodies are unchanged. Only three bare scratch
imports became qualified project imports, and two module headings dropped
“Scratch”. The first two sources remain byte-identical.

| Module | Preserved source SHA-256 |
| --- | --- |
| `LocalContinuousRepresentative` | `2516c03cb2bc89b18acd71cd4ecb05dba944630d8397d3ee34138907640af988` |
| `LocalContinuousClosedGraph` | `1c3cabc94e0aea185230a11e10c1ff11bbcf6d8c96a81c036a62a906c6080e97` |
| `ModularLocalEvaluation` | `fc1f5d355d0725515eb3383d7f83ad8fbe217364031ea321b1911f4e9bd5799f` |
| `ModularRectangleEvaluation` | `d61baff04397e3d72dc0ca589219caee29f401b6eb9fabad1d052ea2f372bd6e` |

The unchanged preservation manifest has SHA-256
`7f3b5aedb911191e7222ddd2003d54a74b9fa9f4b7c62eb6e3470732258b072e`.
The preserved `audit/ModularRectangleEvaluationAudit.log` contains complete
types and axiom closures of all 31 named public declarations, with only
`propext`, `Classical.choice`, and `Quot.sound`; that evidence and its
independent semantic review are reused because the declarations and proofs
are unchanged. A separate read-only promotion review confirmed the exact
allowed differences and unchanged scope.

`lake build ConjectureD.Analytic.ModularRectangleEvaluation` terminated with
exit 0, 3447 jobs; all four new modules built without warnings. Its log is
`/tmp/ModularRectangleEvaluationPromotionBuild.log` (existing dependency
deprecation warnings were replayed). The focused
`/tmp/ModularRectangleEvaluationPromotionCheck.lean` also terminated with
exit 0: four explicit type assertions check the exact graph norm, point CLM,
coordinate AE identity, and final squared estimate. Its two principal axiom
checks again contain only the standard three axioms. No duplicate full
declaration export was run. The later root audit is authoritative for the
promoted project batch.
