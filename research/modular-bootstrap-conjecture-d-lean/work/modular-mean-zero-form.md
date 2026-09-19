# Ordinary mean-zero form projection

`ConjectureD/Analytic/ModularMeanZeroForm.lean` defines the closed form subspace
`modularMeanZeroForm` as the kernel of
`innerSL ℂ modularConstant ∘ formEmbedding`, with its inherited complete Hilbert
space structure. `modularMeanZeroFormProjection` removes the ordinary normalized
modular average times `coreForm (constantCore 1)`. Its embedding is exactly the
ambient `modularMeanZeroProjection`, its actual closed gradient is unchanged,
and its form norm contracts. The projection is idempotent; its codomain-restricted
map `modularMeanZeroFormPart` is surjective. The ordinary average here is distinct
from the height-one cusp-average trace.

The promotion preserves every source byte and all 19 public declaration names
from `.lake/threshold-next/source/ModularMeanZeroFormScratch.lean`; there were no
scratch imports to replace. SHA-256:
`12d1f80cf1d619bf2cb4c1ef75eecf90f2dbec0de71961c124357036068af153`.
The preserved complete-type/axiom output is
`.lake/threshold-next/audit/ModularMeanZeroFormScratchAudit.out`; the retained
independent review and original validation scope are in
`.lake/threshold-next/note/ModularMeanZeroFormScratch.md`. The matching source,
audit, import probe and note hashes were checked against the preservation
manifest. The prior audit uses only `propext`, `Classical.choice` and `Quot.sound`.

On 2026-09-20, `lake build ConjectureD.Analytic.ModularMeanZeroForm
ConjectureD.Analytic.AnalyticClosedSubspace` completed with exit 0 and no warnings
(3360 jobs). Public-name collision inspection found no conflict. No signatures
or proof bodies changed, so no repeated focused export was needed; the next
root audit still covers the promoted declarations in their integrated setting.

This module makes no gap, operator-domain, or density assertion about a separate
ambient subspace.
