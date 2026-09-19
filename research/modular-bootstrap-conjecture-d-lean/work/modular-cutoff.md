# Actual modular cutoff multiplication

The six cutoff modules promote the frozen closure in
`.lake/threshold-next/source/`. Each original source matched both the preserved
manifest and `SHA256SUMS`; promotion changes only scratch import paths to
`ConjectureD.Analytic`. Proof bodies, public names, and hypotheses are unchanged.

`interiorCutoffForm` from `ModularCutoffForm` (in namespace
`ConjectureD.Analytic.ModularGradient`) constructs bounded multiplication on the
actual completed form domain. Its input is a complex smooth compact function
whose support lies inside `modularInterior`. Its coefficient is the genuine
automorphic periodization of that function, and its value agrees with literal
multiplication almost everywhere on the fundamental domain. The full closed
gradient satisfies `D_j(χu) = χ D_j u + (y ∂_j χ)u`.

For a **real** smooth compact interior cutoff and an actual Laplacian-domain
vector, namespace `ModularGradient.InteriorCutoff` provides
`formMultiplier_mem_laplacian_domain` and `laplacian_formMultiplier`. They prove
genuine operator-domain preservation and

\[
A(\chi u)=\chi Au-y^2(\chi_{xx}+\chi_{yy})u
-2\bigl((y\chi_x)D_xu+(y\chi_y)D_yu\bigr).
\]

The argument uses actual bounded coefficient multipliers, the closed gradient
graph, complex compact-test integration by parts, and the dense smooth form
core. The final identity holds against every completed form test, which supplies
actual adjoint-domain membership. No constrained-subspace density premise is
introduced.

The single leaf import `ConjectureD.Analytic.ModularCutoffLaplacian` covers
`ModularCutoffMultiplier`, `ModularCutoffForm`, `ModularComplexFrameTest`,
`ModularCutoffCommutator`, and `ModularCutoffFrameProduct`. All other imports are
existing project or pinned mathlib dependencies; no scratch import remains.

Validation: the targeted leaf build completed without warnings (3261 jobs).
The original focused type/axiom audits and independent mathematical reviews are
reused: preserved `audit/ModularCutoffAudit.log` and
`audit/ModularCutoffLaplacianAudit.log` cover 19 endpoint declarations and only
`propext`, `Classical.choice`, and `Quot.sound`. A small promotion check inspects
the bounded form map, gradient identity, actual operator-domain membership, and
operator-value identity under their durable imports. The root full audit remains
separate.

An independent preservation review confirmed all six exact source hashes,
import-only promotion, and no preexisting declaration collision among the 60
public declarations.

This result is restricted to support inside the open fundamental region. It
does not assert a seam-crossing cutoff theorem or analytic continuation of a
parameter-dependent field.
