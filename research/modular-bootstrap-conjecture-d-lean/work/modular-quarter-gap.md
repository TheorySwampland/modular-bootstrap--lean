# Actual modular quarter bound

[ModularQuarterGap.lean](../ConjectureD/Analytic/ModularQuarterGap.lean) proves `‖formEmbedding u‖² / 4 ≤ ‖formGradient u‖²` under the explicit condition that the actual value is orthogonal to `modularConstant`. The public endpoint is `form_quarter_mass_le_energy_of_constant_orthogonal`.

The trace-removed form splits into the genuine scalar and constrained components, orthogonal in both mass and gradient energy. Their proved bounds are `M_W ≤ 4E_W` and `M_V ≤ (5/2)E_V`. This gives `cuspTraceFree_mass_le_four_energy`. For an originally constant-orthogonal vector, subtracting its boundary-trace constant increases squared mass; no orthogonality of that trace complement is assumed.

The actual `formLift` and `laplacian_representation` yield `laplacian_quarter_energy_of_constant_orthogonal` on `laplacian.domain`. The separate endpoint `laplacian_eigenvector_eq_zero_of_pos_lt_quarter` shows that every actual eigenvector with real eigenvalue `0<a<1/4` is zero. Its constant orthogonality follows from the proved zero integral of the actual Laplacian value.

This module does not exclude an eigenvector at `a=1/4` or itself construct a resolvent. Subsequent projected-resolvent and local-continuation results have their own endpoints and hypotheses. The counterexample construction remains incomplete.

## Evidence

The preserved five-endpoint type/axiom audit and independent review are retained unchanged in [ModularQuarterGapScratchEvidence.json](../.lake/threshold-next/evidence/ModularQuarterGapScratchEvidence.json) and [its complete audit log](../.lake/threshold-next/audit/ModularQuarterGapScratchAudit.log). They record exit 0 and only `propext`, `Classical.choice` and `Quot.sound`. Source comparison confirms that promotion changes imports/comments rather than mathematical statements or proof steps. The current source passed independent scope review; no duplicate export was generated for this note. Root's clean integrated audit remains the authoritative evidence for the promoted source manifest.
