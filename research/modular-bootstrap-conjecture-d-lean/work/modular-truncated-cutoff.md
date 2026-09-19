# Cutoff existence

[ModularTruncatedCutoff.lean](../ConjectureD/Analytic/ModularTruncatedCutoff.lean)
constructs an actual smooth compactly supported cutoff; its existence is not
an analytic hypothesis.

`ModularGradient.exists_complexCutoff_eq_one` takes a compact set `T : Set ℂ`,
an open set `U`, and `T ⊆ U`. It produces `χ : ℂ → ℂ` with
`ContDiff ℝ ∞ χ`, `HasCompactSupport χ`, `tsupport χ ⊆ U`, and
`Set.EqOn χ 1 T`. The proof chooses an intermediate open set with compact
closure inside `U`, applies the pinned smooth Urysohn theorem, and embeds its
real-valued output into `ℂ`. Compact support and the topological-support
inclusion are proved through that embedding.

`ModularGradient.exists_upperCutoff_eq_one` specializes the result to an
actual compact subset of `UpperHalfPlane.upperHalfPlaneSet`. These are exactly
the cutoff conditions used by the completed upper-half-plane cutoff operator.
The theorem also permits an empty compact set. It does not assert compactness
of a particular truncated fundamental domain or identify the resulting
completed operator with a literal restricted modular `L²` map; those are
separate geometric and operator arguments.

Verification uses `lake build ConjectureD.Analytic.ModularTruncatedCutoff` and
`#print axioms` on both existence endpoints. Only `propext`, `Classical.choice`,
and `Quot.sound` occur; no new axiom, assumed cutoff, or `sorry` is introduced.
