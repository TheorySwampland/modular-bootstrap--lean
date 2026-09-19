# The actual scalar cusp form space

The scalar cusp subspace is now a constructed closed submodule of the actual
completed modular form domain. It is defined from genuine automorphic compact
profile core forms, without a form decomposition or scalar-domain assumption.

## Definition

[CuspScalarFormBasic.lean](../ConjectureD/Analytic/CuspScalarFormBasic.lean)
defines `cuspScalarFormGenerators` as the actual image of

`b ↦ coreForm (cuspProfileCore b hb hc hs)`,

where `hb` is global smoothness, `hc` is compact support, and `hs` places the
full topological support strictly above height one. It then defines

`cuspScalarForm := (Submodule.span ℂ cuspScalarFormGenerators).topologicalClosure`.

The closure is taken in `ModularGradient.FormDomain`, whose norm is the actual
mass-plus-closed-gradient norm. The resulting complex submodule is closed and
complete. Its inherited Hilbert-space instances are explicit.
`scalarCuspEmbedding` is the restriction of the genuine `formEmbedding`; its
injectivity follows from actual form embedding injectivity.

`cuspProfileCore_mem_cuspScalarForm` places every genuine compact profile in
the space. `cuspScalarForm_mem_of_tendsto` accepts actual form-norm convergence
of eventually scalar form vectors. The specialized
`cuspScalarForm_mem_of_profile_tendsto` accepts an actual convergent sequence
of compact profile core forms. Neither theorem assumes or invents the
existence of such a limit.

## Trace

[CuspScalarFormTrace.lean](../ConjectureD/Analytic/CuspScalarFormTrace.lean)
proves `cuspAverageTrace_cuspProfileCore`. Every point `x+i` on the closed
width-one horizontal segment lies in the closed fundamental domain, so the
literal core trace equals `b 1`, which is zero by the support condition.

[CuspScalarForm.lean](../ConjectureD/Analytic/CuspScalarForm.lean) passes this
identity to the actual closed subspace using the closed kernel of
`cuspAverageTrace`. The public results are
`cuspScalarForm_le_trace_ker` and `cuspScalarForm_trace`.

## Ambient projection

[CuspScalarFormProjection.lean](../ConjectureD/Analytic/CuspScalarFormProjection.lean)
constructs the actual ambient continuous linear map

\[
P=\operatorname{cuspZeroExtension}_1\circ
  \operatorname{cuspAverage}_1\circ\operatorname{cuspRestrict}_1.
\]

The public `cuspScalarProjection` has norm at most one, is idempotent and
selfadjoint, and therefore is a star projection. These statements use the
proved restriction, averaging and zero-extension identities; no projection
axiom is introduced. The literal compact profile values are fixed by `P`.

The final module passes that equality through the closed kernel of
`P.comp formEmbedding - formEmbedding`:

- `cuspScalarProjection_formEmbedding w` fixes every actual scalar form value;
- `cuspScalarProjection_scalarCuspEmbedding w` is the same statement in the
  restricted embedding notation;
- `cuspScalarProjection_meanZeroCuspEmbedding u` annihilates every actual
  zero-average cusp form value.

## Orthogonality

For `w : cuspScalarForm` and `u : cuspMeanZeroForm`, the final module proves

\[
\langle\operatorname{scalarCuspEmbedding}w,
  \operatorname{meanZeroCuspEmbedding}u\rangle=0,
\qquad
\langle\operatorname{formGradient}w,
  \operatorname{cuspMeanZeroGradient}u\rangle=0.
\]

The endpoint names are `cuspScalarForm_mass_orthogonal` and
`cuspScalarForm_energy_orthogonal`. Each proof starts from the corresponding
actual compact-profile theorem in `CuspScalarOrthogonal`, then uses the
closed kernel of an actual continuous linear functional. The fixed mean-zero
vector occupies the first inner-product slot, making that functional complex
linear in the scalar form variable; conjugate symmetry restores the displayed
orientation. Both mass and energy orthogonality therefore hold on the
completed form space.

`disjoint_cuspMeanZeroForm_cuspScalarForm` follows from the ambient projection
identities and actual form embedding injectivity.

These modules do not identify the whole ambient projection range with a form
domain, prove boundedness of this projection in the form norm, or assert that
the trace kernel is the sum of the two form subspaces. The actual scalar lift
and final form decomposition are separate integration work.

## Verification

The four owned modules are `CuspScalarFormBasic`, `CuspScalarFormProjection`,
`CuspScalarFormTrace`, and `CuspScalarForm`. The leaf build exited zero without
warnings. The imported full type/axiom audit checks all 32 public declarations,
including the three named inherited instances. It reports only `propext`,
`Classical.choice`, and `Quot.sound`, with no printed omission marker. The
actual generating-set, closed-subspace and projection definitions are also
printed. Retained local artifacts are `/tmp/CuspScalarFormAudit.lean` and
`/tmp/CuspScalarFormAudit.log`.

Independent review of the closed-space definition, closure arguments, limit
membership, trace, orthogonality and disjointness found no issue. The actual
projection was separately checked against its restriction/average/extension
formula and adjoint pairing. No root import, verification script, vendor file,
execution-state file or commit was changed by this bounded batch.
