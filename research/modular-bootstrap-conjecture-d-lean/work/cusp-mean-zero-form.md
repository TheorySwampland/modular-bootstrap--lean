# Cusp mean-zero form space

`ConjectureD/Analytic/CuspMeanZeroForm.lean` defines the bounded map

\[
 A_1=\operatorname{cuspAverage}_1\circ\operatorname{cuspRestrict}_1
       \circ\operatorname{formEmbedding}
\]

on the actual completed modular gradient form domain, and the closed complex
subspace `cuspMeanZeroForm := ker A₁`. Its norm is the inherited mass-plus-energy
norm. Closedness gives completeness; `meanZeroCuspEmbedding` is the actual
injective inclusion into `ModularHilbert`.

The baseline average is the previously constructed bounded extension of the
ordinary horizontal integral. Its agreement with that integral on smooth
automorphic core representatives (`cuspFormAverage_core_ae`), and its coherence under increasing the
cutoff height, are proved in `CuspHorizontalHilbert` and
`CuspHorizontalHilbertHeight`. No averaging idempotence or range description
is needed here.

For every `H ≥ 1`, height coherence gives

\[
 \operatorname{cuspAverage}_H\operatorname{cuspRestrict}_H(iu)=0,
 \qquad
 \operatorname{cuspRestrict}_H(iu)
   =\operatorname{cuspFormResidual}_H(u)
 \quad(u\in\ker A_1).
\]

Consequently the earlier residual bound becomes a bound for the entire cusp:

\[
 \|\operatorname{cuspRestrict}_H(iu)\|^2
 \le H^{-2}\|\operatorname{formGradient}(u)\|^2,
 \qquad
 \|\operatorname{cuspRestrict}_H(iu)\|\le H^{-1}\|u\|.
\]

`meanZeroCuspTail H hH` extends this restriction by zero into the ambient
modular Hilbert space. The isometry of zeroextension preserves these bounds.

`CuspMeanZeroFormTruncation.lean` identifies this map with the actual high-height
indicator on every ambient equivalence class and proves

\[
 i-(\operatorname{modularLowCut}_H\circ i)=T_H,
 \qquad \|T_H\|\le H^{-1}.
\]

The corresponding equality and bound also use
`truncatedFormEmbedding H` restricted to `cuspMeanZeroForm`. These are the
direct inputs for norm approximation by the compact bounded-height embedding.
The boundary is assigned exactly: low height means `im τ ≤ H`, high height
means `H < im τ`.

This condition concerns the horizontal cusp average above height one. It is
distinct from the single global modular-average condition. The present files
do not identify the Hilbert closure of the constrained form image with an
independently defined spectral cusp subspace, or construct an orthogonal cusp
projection.

Validation on the cycle based at `47975fa`:

- `lake build ConjectureD.Analytic.CuspMeanZeroFormTruncation` succeeded,
  3265 jobs. The two new modules compiled in 3.2 and 2.6 seconds.
- All 29 declarations, including the concrete normed-space, inner-product,
  and completeness instances, passed `#print axioms`; only `propext`,
  `Classical.choice`, and `Quot.sound` occur.
- `/tmp/CuspMeanZeroFormAudit.lean` and its `.out` retain the targeted audit;
  principal exported types were also checked.
- Proof-source placeholder and whitespace checks passed. An independent
  read-only mathematical review found no defect or omitted boundary case.

No heartbeat or recursion-limit override was added. The operator-norm proof
uses the standard `ContinuousLinearMap.opNorm_le_bound` with explicit
canonical instances to avoid an elaboration ambiguity on the nested form
subspace. The two source files are frozen for root integration.
