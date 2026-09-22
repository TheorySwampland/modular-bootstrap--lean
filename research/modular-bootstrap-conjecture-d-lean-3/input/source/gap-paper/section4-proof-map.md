# Section 4: construction-to-source map

Editorial record: 20 September 2026. This accompanies the first main-text
draft of [Constructing a discrete integer spectrum](sections/04-construction.tex).
It records the construction choices and their proof destinations. It does
not constitute a new research result, an independent proof audit or an
executed spectral computation. The author has completed the main-text
walkthroughs of Sections 3 and 4. The subsequent
[Section 5 draft and source map](section5-proof-map.md) organize the global
argument inherited from the sources below.

Update, 21 September 2026: Sections 4.2 and 4.4 now explain the
flexibility of admissible choices. The displayed prescription remains
unchanged. The additional sources below record the supported variations
and the proof obligations for Sections 5-6 and Appendices C-D.

Update, 22 September 2026: the [first-round fixed-B audit](../research/conjecture-d/fixed-b-entropy-audit-2026-09-22-round1/report.md)
checked the signed-cell moment construction, compact inward selector,
initial/tail reserve, coverage, protection and thermal limit for fixed B,
conditional on the reviewed analytic inputs and Kane's interval-design
theorem. The common threshold is uniform in delta in [0,B). This is a
planning update: Appendix C remains unwritten, Appendix D already has a
draft, and no new appendix or manuscript text is written here. The audit
does not certify the positive-kappa regime or a numerical atom table.

Second-round update, 22 September 2026: the [positive-kappa audit](../research/conjecture-d/positive-kappa-entropy-audit-2026-09-22-round2/report.md)
now checks the growing-cutoff reserve, protection and reference-form
comparison, as well as the adopted lex selector's endpoint capacity and
fixed-gap-window count. It retains the full signed-cell functional,
integer mass and left-only inset [h,1]. The entire admissible parameter
vector is fixed before taking the limit; R_init>80 alone is insufficient.
The count has o(1) entropy accuracy, with the fixed offset/width and nonzero
descendant-window factor specified in the report. This updates proof
destinations only; Appendix C remains unwritten and no numerical atom table
or finite-K parameter certificate is supplied.

Third-round update, 22 September 2026: the [remaining-audits report](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/report.md)
checks smooth all-orders transfer, the all-spin sharp-window O(1/c) bound
and the realizable selector comparison. Its two alternative selectors share
a protected comparison block and have an order-1/c entropy difference on
an explicit subsequence; later histories can diverge. This does not compute
the adopted lex selector's coefficient or change the construction table.
Fixed-window constants are also uniform over delta in [0,B), with further
extensions subject to their explicit contracts. Appendix C remains unwritten.

## Sources

- **Recursive:** [recursive-torus-spectrum.tex](../notes/recursive-torus-spectrum/recursive-torus-spectrum.tex),
  the exact recursion and signed-cell quadrature sections.
- **Expanded:** [torus-spectrum-proof-review.tex](../notes/torus-spectrum-proof-review/torus-spectrum-proof-review.tex),
  `sec:quadrature`, `lem:integer`, `sec:schedule`, `eq:cell-update` and
  `app:formula`.
- **Anchor:** [anchor-only-initialization.md](../research/conjecture-d/kappa-zero-2026-09-16/anchor-only-initialization.md).
- **Half-open:** [half-open-cells.md](../research/conjecture-d/kappa-zero-2026-09-16/half-open-cells.md).
- **First-round construction review:** [construction.md](../research/conjecture-d/fixed-b-entropy-audit-2026-09-22-round1/reviews/construction.md),
  especially Section 2 for the signed functional, 15/16 inward reserve,
  Kane application and compact selector, and Sections 3-5 for the common
  threshold, all-history invariant, coverage and entropy interface.
  The [foundations review](../research/conjecture-d/fixed-b-entropy-audit-2026-09-22-round1/reviews/foundations.md)
  records the canonical continuation and tested-positivity dependencies.
- **Positive cutoff:** [positive-cutoff-gaps.md](../research/conjecture-d/kappa-zero-2026-09-16/positive-cutoff-gaps.md).
- **Second-round construction and selector reviews:** [construction.md](../research/conjecture-d/positive-kappa-entropy-audit-2026-09-22-round2/reviews/construction.md)
  checks the growing-cutoff reserve and form comparison, including spin
  openings; [capacity.md](../research/conjecture-d/positive-kappa-entropy-audit-2026-09-22-round2/reviews/capacity.md)
  checks integer endpoint saturation and the local kernel argument.
- **Third-round selector and transfer reviews:** [selector comparison](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/reviews/selector-comparison.md)
  checks the signed perturbations, exactly M unit-node realizations on the
  original inset, protected block and descendant separation;
  [sharp bound](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/reviews/sharp-bound.md)
  checks the moment-to-CDF estimate and all-spin summation;
  [smooth transfer](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/reviews/smooth-transfer.md)
  and [extensions](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/reviews/extensions.md)
  record the uniform moment and parameter contracts.
- **Choice flexibility:** [positivity-only-moment-rules.md](../research/conjecture-d/kappa-zero-2026-09-16/positivity-only-moment-rules.md),
  Section 5, Proposition P.3 and Sections 5.1-5.2, for bounded endpoint
  and degree alternatives; Section 8 for the dependence of counting
  results on the prescription. This source does not justify arbitrary
  degree growth, cutoffs or processing orders. Its alternative selector
  and degree-one initialization are not adopted here.
- **Selector comparison:** [no-inset-selector.md](../research/conjecture-d/kappa-zero-2026-09-16/no-inset-selector.md),
  Sections 6-7, for the support, moment and total-variation inputs to
  completion estimates and the scope of counting comparisons. The paper
  retains its inset interval and lexicographic selector.
- **Effective comparison only:** [alternative/README.md](../research/conjecture-d/exact-levels/2026-09-15-discrete-decisions/alternative/README.md).
  This is an unadopted, different prescription and is not imported as an
  implementation of the present construction.
- **External quadrature input:** Daniel M. Kane,
  [Small Designs for Path Connected Spaces and Path Connected Homogeneous Spaces,
  version 3](https://arxiv.org/html/1112.4900v3), Proposition 20 and the
  preceding alternative formula for the path-variation ratio. The design
  definition permits repeated points. These locations and the primary
  metadata were checked on 20 September 2026; `Kane2012` is added to the
  paper-local bibliography.

The [source manifest](revisions/2026-09-20-section4-first-draft/research-source-manifest.json)
records the consulted local versions. The historical notes' lattice
initializations and closed-endpoint minimizers are superseded here by
the anchor and half-open supplements.

The spin convention uses J for a general spin label, j_n for the spin of
the row selected at step n, and j when that step index is suppressed in
the single-cell discussion. It is introduced with the first j_n in
Section 2 and recalled at the start of Section 4.2. In the Section 3
kernel notation, applying the repair to this cell fixes the input spin
J'=j_n, while J remains the output label.

## Main-text statements and proof destinations

| Main-text label or passage | Source | Retained proof obligations and placement |
| --- | --- | --- |
| Initializations in `sec:construction-initial` | Anchor (A3), (A5), (A8)-(A10); Half-open (H1) and Proposition H.2; Section 2 initialization equations | Use actual B in all initial objects, B=b=kappa a for part (i), fixed B>delta for part (ii). The only initial atom is the prescribed scalar, including the origin at delta=0. The origin never enters the measure inverse. |
| `eq:construction-initial-measure` | Anchor (A8)-(A10); Section 3 full anchor and repair densities | Define mu_0 as the nonvacuum primary measure of F_0 and its atomic/continuous decomposition before listing the three initializations. Explain mu_0^at as the sum of Dirac contributions, consisting here of one scalar with multiplicity one. The recursion-data paragraph retains zero density through B and reconstructs the remainder above B. Include the six anchors once, and retain every direct remote-anchor contribution when obtaining rho_0. No lattice function or retained lattice atoms enter F_0. |
| `eq:construction-initial-fronts` | Anchor Section 6; Half-open Sections 3 and 6 | Every initial row starts at max(B,abs(J)), using the actual B even when B<2. The prescribed scalar belongs to the atomic measure; the continuum vanishes through the initial front. |
| `eq:construction-integer-endpoint` | Recursive `eq:mass-choice`, `eq:V-choice`; Half-open (H3) | Keep M=ceil(m(V^-)) and the unique root m(V)=M in the stated endpoint interval. Include equality at V^-. Section 5 and Appendix D establish positive initial mass, strict endpoint monotonicity and increment greater than one. This is an exact mathematical rule, not an effective ceiling algorithm. |
| `eq:construction-cell-functional` and `eq:construction-polynomial-variation` | Half-open (H2)-(H5); Expanded `eq:variation-reserve` | Paper uses u for square-root energy and s for the normalized coordinate, leaving t for the threshold functional. Polynomial variation is explicitly defined as the integral of the absolute derivative, separate from measure TV. The functional integrates over the entire original cell. |
| `prop:construction-integer-matching`, `eq:construction-moment-reserve`, `eq:construction-unit-moments` | Recursive/Expanded `lem:integer`; Half-open Lemma H.1 and (H11) | Appendix C: positive representation of signed finite moments, application of Kane Prop. 20, and the inward-support derivative bound. The stated reserve is beta>=1; with D_k=4(k+1)^3 and h=1/[64M(k+1)^3], its loss is 1/16 and the remaining reserve is at least 15/16>1/2. Constants have positive value M times the constant; nonconstant nonnegative polynomials have positive variation. This gives strict positivity as well as the prescribed count. |
| `eq:construction-node-set`, `eq:construction-cell-atoms` | Half-open (H11)-(H14) | The sorted feasible set is compact and nonempty. Successive coordinate minimization fixes one vector. Its nodes satisfy L<Ehat<=V, even at L=abs(j). Repeated nodes and right-endpoint nodes are allowed. No moments are truncated to the smaller node domain. |
| Choice flexibility after `eq:construction-cell-atoms` | Half-open Lemma H.1, (H6)-(H10), and the feasible-set definition | Appendix C records the sufficient range 0<h<1 with beta-M D_k h>1/2, where D_k=4(k+1)^3 and the original functional has reserve beta>1/2. Every feasible vector gives the required local support, positive integer multiplicities and moments. The displayed h and lexicographic rule remain fixed for the adopted member; alternatives can change its spectrum. |
| Availability of the normalized reserve | Half-open (H15)-(H17); Anchor (A15), (A27), (A34)-(A35) | Appendix C supplies the local polynomial estimates; Section 5 and Appendix D carry the induction for the evolving continuum. One eventual K threshold covers every tail cell. For fixed B it can be uniform over delta in [0,B); growing b uses its distinct quantitative argument. |
| `eq:construction-spectral-state`, `eq:construction-state-transform` | Recursive `eq:state-transform`, `eq:recursive-state`; Anchor initialization | Use mu_n^at, distinct from the modular anchor A_B. The nonvacuum measure includes the prescribed origin atom when delta=0. The vacuum remains a separate character contribution. F_n includes the remaining continuum at every finite stage. |
| `eq:construction-cell-residual`, `eq:construction-residual-properties` | Anchor (A16); Half-open (H18)-(H19) | Cells in the same spin row are disjoint, and all new nodes lie above their left endpoint. Earlier atoms and the prescribed scalar are outside the current cell. Residual moments vanish through k; TV is at most twice the cell TV. The original full interval remains the hull for exterior estimates. |
| `eq:construction-protecting-cutoff`, `eq:construction-full-update`, `eq:construction-front-update` | Recursive `eq:recursive-state`; Anchor (A31) and Section 6; Half-open Section 6; Section 3 exact repair proposition | A single B_n applies to all output spins and exceeds B and every processed endpoint, including the current one. Only the selected row advances. Use the full r_(B_n,J), including the direct anchor density. Extend the exterior term by zero below B_n. The density identity is an almost-everywhere statement. |
| Single-step protection | Section 3 exact band/threshold identities; Half-open Sections 6-7 | The update removes precisely the selected continuous measure, adds Q_n and preserves all earlier atoms, the vacuum and the prescribed scalar. Positive-energy support excludes the origin from every residual. Global limit arguments remain in Section 5/Appendix D. |
| `eq:construction-initial-scales` | Anchor (A22), (A25), fixed-B choices before (A13); Half-open Section 4 | Fixed B: B^sharp=max(2,B), T=5B^sharp, U=1024B^sharp. Growing b: T=R_0 b, U=R_init b, with fixed admissible constants. Section 5/Appendix D retain the strengthened reference bounds, R_0/R_init conditions and sufficient kappa range (A30); the simple displayed inequalities alone are not claimed sufficient. |
| `tab:construction-cell-parameters` and row order | Recursive `sec:recipe`; Anchor (A25), (A33) and Section 6 | Initial degrees floor(sqrt(aU)), cutoff 2U+4, endpoint interval [U,U+1]. Tail degrees ceil(A_tail(a+L)), cutoff 2+max(U+2,L), endpoint interval [L+1/2,L+1]. Initial order 0,-1,+1,...; later choose least front with ties by (abs(J),J). A_tail is chosen large enough universally. |
| Tail progress and cutoff protection | Anchor Section 6; Half-open Section 6 | Main text explains finite progress and states that the table cutoffs satisfy `eq:construction-protecting-cutoff`. Appendix D retains the cutoff verification: later selected fronts are nondecreasing; earlier tail endpoints are at most L_n+1 and initial endpoints at most U+1. Protect processed endpoints, not previous repair cutoffs; the cutoff may decrease at the initial/tail transition. Each selected row advances by at least 1/2, and only finitely many rows can have endpoints in a bounded energy band. Retain finite stabilization and all-spin summability in Appendix D. |
| Admissible choices in `sec:construction-schedule` | Choice flexibility, Proposition P.3 (P9) and Sections 5.1-5.2; Selector comparison, Section 6; Half-open Lemma H.1 | Section 5/Appendix D retain the allowed endpoint windows and exact positive integer full-cell weight. For a fixed nonnegative integer q, the initial degree can lie between floor(sqrt(aU)) and floor(sqrt(aU))+q. Tail degrees can lie between ceil(A_-(a+L)) and ceil(A_+(a+L)), for fixed admissible A_-<=A_+ with A_- large enough. The eventual K threshold may increase. Verify the variation reserve and full exterior estimates uniformly over the admitted histories when using the paper's inset selector. Protection, coverage, cell sizes and cutoff costs must be controlled jointly; fairness alone is not a replacement for these estimates. The table and actual selection rules are unchanged. |
| Dependence of counting results in `sec:construction-schedule` | Choice flexibility, Sections 8-8.2; Selector comparison, Sections 7 and 7.3; First-round construction review Section 5 and audit report Section 3; second-round report Sections 3-4 | Section 6/Appendix F separate conclusions proved uniformly from those tied to the adopted prescription. The first-round audit checked fixed-B leading and logarithmic counts from the support, exact mass and history-uniform contract, and fixed-window constants using the adopted high-moment prescription. Round 3 removes the delta=0 restriction uniformly within the prescribed delta in [0,B) family, checks smooth transfer to every finite inverse-c order and the all-spin sharp-window O(1/c) bound, and states the exact growing-window/spin and kernel contracts. Round 2 checks positive-kappa near-gap counts for the original selector and degree, and high-energy all-spin constants above the initial scale with a fixed positive margin. These results do not imply a universal sharp-window first coefficient across selectors. |
| Sharp-window selector dependence | Third-round selector-comparison review Sections 2-5 | Appendices C/F retain the positive perturbation, auxiliary degree k^2 and its inward reserve, exactly M nodes in the original inset, and the explicit K=31n protected comparison block. Common masses, endpoints and degrees apply to the paired block, not all future histories. Its all-state entropy difference is of order 1/c on that subsequence. Neither existence nor value of the adopted compact lex coefficient is established. |
| Positive-kappa endpoint capacity and localization | Second-round capacity review Sections 1-4; multiplier and spin/window reviews | Appendix C retains the integer packing argument from the entire signed functional, reserve and Kane theorem. Appendix F retains the parity-sensitive capacity formulas, inverse-operator convergence, degree-floor phase, local kernel lower bound and uniform spin majorant. The fixed-gap-window formula requires its nonzero descendant-window factor; a fixed-spin limit alone does not justify the all-spin sum. These are checked proof destinations, not drafted appendix text. |
| Tail-front interface for Section 6/Appendix F | First-round audit finding C-01; Construction review Section 5; Counting review Section 6 | Record `max(T,abs(j))<=F_j<=max(U+1,abs(j))` for the starting tail front in every row, and `L>=max(T,abs(j))` for every tail cell. The current construction already satisfies this: initial rows finish at least at U, and other rows open at abs(j)>T. An older abstract counting theorem omitted the lower bound; its historical text is preserved and the dated audit records the correction. No new construction rule is needed. |
| Construction summary and effective scope | Recursive `sec:recipe`; Half-open Section 5; blueprint Sections 4-5 | Fixed admissible constants, exact ceiling/root, compact node choice and row tie rules define one analytic member. Numerical termination for those exact choices is not inferred from existence or compactness. An effective alternative must be explicitly defined and shown compatible with the claimed gap, entropy and computed table. |

## Scope and remaining work

- The four approved subsections have completed the author's
  paragraph-by-paragraph review.
- Sections 5.1-5.3 now provide the main-text global argument, and Appendix D
  is included in the reading PDF. Appendices A-C and F remain unwritten.
  Provisional destinations use their planned section and appendix numbers.
- The Section 4 table and selector preserve the approved analytic
  construction. Section 5 organizes auxiliary admissibility conditions
  from the cited notes; their full inequalities remain assigned to
  Appendix D. No new numerical parameter
  certificate is claimed.
- The full old-cell functional is matched even though the selected
  positions lie in a smaller closed interval. Exterior estimates use its
  original hull; no inverse inset factor is introduced.
- The Appendix C proof destination is now backed by the first-round
  construction review: positive representation of the entire signed-cell
  functional, h=1/[64M(k+1)^3], remaining reserve 15/16, exactly M unit
  nodes from Kane (repetitions allowed), and compact coordinatewise
  minimization. Round 2 additionally checks the growing-cutoff construction
  and original selector's capacity argument. Preserve its uniform
  spin-opening form estimate in Appendix D, and the packing and localization
  bridges in Appendices C/F. Round 3 checks the smooth all-orders and
  sharp-window O(1/c) claims and the selector comparison; their constants,
  positivity and history contracts must accompany later writing.
  The full intermediate entropy profile, adopted lex first coefficient
  and full scalar O(1/a) remainder remain research tasks. Actual appendix
  drafting and review of the assembled paper are later tasks.
- No actual unprescribed-atom table or finite numerical moment solve has
  been performed here. The final effective member and exact multiplicity
  guarantees remain research integration requirements.
- Sections 2 and 3 were unchanged by the original Section 4 writing round,
  whose validation used compilation, logs, labels and extracted text without
  visual inspection. This planning-only update does not change or rebuild
  the manuscript.
