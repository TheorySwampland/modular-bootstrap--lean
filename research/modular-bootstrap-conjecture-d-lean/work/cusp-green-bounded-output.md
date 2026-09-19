# Entire bounded-height scalar Green output

[CuspGreenBoundedOutput](../ConjectureD/Analytic/CuspGreenBoundedOutput.lean) constructs
an actual `ModularHilbert →L[ℂ] ModularHilbert` family

```text
G_{L,T}(κ) = J_L ∘ K_{L,T}(κ) ∘ J_T†,
```

where both logarithmic collar measures are literal, unnormalized Lebesgue measure.
[CuspGreenMixedOperator](../ConjectureD/Analytic/CuspGreenMixedOperator.lean) proves
the actual mixed-collar integral, its convergence, compactness and entire dependence
in the uniform-kernel and operator norms. The
[collar-output identity](../ConjectureD/Analytic/CuspGreenCollarOutput.lean) supplies
the literal clipped modular representative without assuming global continuity of
a rough-source response.

The public `cuspGreenBoundedOutput` is entire in the genuine `H →L H` norm.
`cuspGreenBoundedOutput_ae` identifies its ordinary Green integral for every κ,
and `_zero_ae` gives the threshold min-kernel. `_tendsto_zero` is the actual
operator-norm limit. For `L,T ≥ 0`, `Re κ > 0` and source support below `exp T`,
`cuspGreenBoundedOutput_eq_physical` equals the low-height projection of the
actual scalar form solution.

The entire `cuspGreenLocalizedOutput` also applies the input cutoff. Its physical
identity is an equality of actual continuous linear operators on every ambient
Hilbert source:

```text
cuspGreenLocalizedOutput L T κ =
  P_L ∘ scalarCuspEmbedding ∘ cuspScalarPencilSolution (1/4 − κ²) ∘ P_T.
```

Here `P_H = modularLowCut (exp H)`. No source regularity or scalarity is required.
The entire continuation concerns bounded local output, with no global
form-valued response asserted at κ = 0.

## Verification

The three sources were promoted from the frozen `.lake/threshold-next/` archive
on baseline `8f86588`. Both preservation anchors and exact non-import proof text
match; signatures are unchanged. The preserved 31-declaration type/axiom audit
and independent operator-norm/normalization/threshold review are reused. Only
`propext`, `Classical.choice` and `Quot.sound` occur. The targeted
`ConjectureD.Analytic.CuspGreenBoundedOutput` build covers all eight new Green
modules; its log is `.lake/cusp-green-bounded-output-promotion-build.log`.
Root will perform the authoritative integrated audit. Original detailed notes,
source hashes and evidence remain in the archive; the
[compact-source note](cusp-green-compact-response.md) records the physical bridge.
