# Actual smooth interior localization

`ModularInteriorLocalization.lean` constructs a real globally smooth cutoff
for every compact `K ⊆ modularInterior`. The main theorem
`ModularGradient.exists_modularInteriorCutoff` supplies `χ : ℂ → ℝ`, an open
set `V`, and `L : ℝ` such that:

- `0 ≤ L`, `ContDiff ℝ ∞ χ`, and `HasCompactSupport χ`;
- the full `tsupport χ` lies in `modularInterior` and in `{z | z.im ≤ exp L}`;
- `range χ ⊆ Icc 0 1`;
- `K ⊆ V`, `closure V ⊆ modularInterior`, and `EqOn χ 1 (closure V)`.

Thus the cutoff is one on a genuine neighborhood of the compact set. The
only premises are compactness and interior containment. Empty compact sets
are included. `exists_localEvaluationRectangleCutoff` specializes the result
to the literal real/imaginary rectangle used by the local evaluation map;
cutoff existence itself does not require nondegenerate sides.

The real smoothness, compact support, and interior-support conclusions match
the actual `InteriorCutoff.formMultiplier_mem_laplacian_domain` and
`InteriorCutoff.laplacian_formMultiplier` hypotheses. This module supplies
their cutoff witness; it does not change those operator theorems or the
existing finite, nonnumerical local graph-norm bound. Its support condition
does not include cutoffs crossing fundamental-domain seams.

## Pinned construction

The implementation first checked the existing project construction in
`ModularTruncatedCutoff`. It uses the same pinned smooth Urysohn API, with a
second relatively compact neighborhood to ensure a plateau near `K`:

```lean
exists_open_between_and_isCompact_closure
  (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
  ∃ V, IsOpen V ∧ K ⊆ V ∧ closure V ⊆ U ∧ IsCompact (closure V)

exists_contDiff_support_eq_eq_one_iff
  (hs : IsOpen s) (ht : IsClosed t) (h : t ⊆ s) :
  ∃ f : E → ℝ, ContDiff ℝ n f ∧ range f ⊆ Icc 0 1 ∧
    Function.support f = s ∧ (∀ x, x ∈ t ↔ f x = 1)
```

These are in pinned mathlib `Topology/Separation/Regular.lean` and
`Geometry/Manifold/PartitionOfUnity.lean`, respectively. The latter is applied
with `E = ℂ`, `n = ∞`, inner closed set `closure V`, and an outer open set `W`
with compact closure inside `U`. Its exact support equality gives
`tsupport χ = closure W`; no cutoff-existence assumption is introduced.

For the height cap, compactness bounds the imaginary-coordinate image of
`tsupport χ` by a real `M`. Taking `L = max M 0` gives
`z.im ≤ M ≤ L < L + 1 ≤ exp L`. The helper
`exists_nonneg_height_cap_of_hasCompactSupport` proves this stronger strict
cap without smoothness, sign, or nonempty-support assumptions. The main
theorem weakens it to the requested nonstrict cap.

## Validation

`lake build ConjectureD.Analytic.ModularInteriorLocalization` terminated with
exit 0, 3448 jobs; the new module has no warnings. Existing dependency
deprecations were replayed. `/tmp/ModularInteriorLocalizationBuild.log` records
the successful build.

`/tmp/ModularInteriorLocalizationAudit.lean` prints full types with explicit
arguments and all axiom closures for the four new public declarations. The
audit terminated with exit 0 and no diagnostics; all four use only `propext`,
`Classical.choice`, and `Quot.sound`. Its output is
`/tmp/ModularInteriorLocalizationAudit.log`. Independent read-only semantic
and pinned-API review passed, including neighborhood containment, full closed
support, the height cap, and empty/degenerate cases. The four earlier evaluation
modules and immutable preservation metadata remain unchanged. The root's
later full audit is authoritative for this new project batch.
