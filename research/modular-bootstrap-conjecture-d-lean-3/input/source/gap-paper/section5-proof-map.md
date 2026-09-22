# Section 5: global argument and proof destinations

Editorial record: updated 22 September 2026. The author approved drafting
Sections 5.1-5.3, and then reorganizing
[Section 5.1](sections/05-global-consistency.tex) around one estimates
lemma and a complete main-text induction. Section 5.4 remains reserved
for the effective realization of the member used in the eventual atom table.

This record maps the manuscript to existing research arguments. It is
not an independent proof audit, a numerical parameter certificate, or an
executed spectral computation. A first
[Appendix D draft](appendices/D-global-estimates.tex) is now included in
the reading PDF. It derives the estimates used in the new lemma and the
thermal comparison bound, while recalling the polynomial comparison
inputs assigned to Appendix C. Appendices A-C are not yet included, and
their proofs remain to be drafted. The author has completed the
Sections 5.1 and 5.2 walkthroughs and approved shortening Section 5.3
to the completion of the gap theorem.

Audit-status update, 22 September 2026: the [first-round fixed-B audit](../research/conjecture-d/fixed-b-entropy-audit-2026-09-22-round1/report.md)
checked the fixed-B construction interface used by Section 6, including the
initial and tail estimates, all-history invariant, coverage, protection and
thermal limit. Canonical Poincare regularity, the ordinary spatial pre-trace
theorem with local bounds, and Kane's interval-design theorem are explicit
external inputs. Appendix D's fixed-B argument is covered by that review;
its growing-cutoff estimates and the positive-kappa entropy problem are not
certified by this verdict. This update changes planning and proof destinations
only. Appendices A-C and F remain unwritten; their actual drafting and a
review of the assembled proof belong to a later authoring phase.

Second-round update, 22 September 2026: the [positive-kappa audit](../research/conjecture-d/positive-kappa-entropy-audit-2026-09-22-round2/report.md)
now checks the growing-cutoff parameter chain, reserve, protection and
reference-form comparison under the same standard analytic inputs. Its
proof of uniform vacuum-remainder control at spin openings is a supplement
to retain in Appendix D during later writing. All auxiliary parameters must
satisfy the complete admissibility inequalities and be fixed before the
limit; R_init>80 alone is insufficient. This is an analytic result, not a
numerical kappa range or finite-K certificate. The corresponding near-gap
and high-energy all-spin entropy results are checked only on the report's
specified domains and at o(1) entropy accuracy. No appendix text is added.

Third-round update, 22 September 2026: the [remaining-audits report](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/report.md)
checks the fixed-B smooth all-orders and all-spin sharp-window O(1/c)
claims, selector dependence and the explicit parameter extensions. The
stronger global Gram identity is also checked as an energy-tempered
distribution for fixed spin pairs or finite spin sets, retaining scalar
axes and the corner. The direct tested proof remains sufficient for this
section. No unrestricted all-spin Schwartz estimate or atom test is used.
The proof-chain inventory passes static include/label/citation checks;
standalone manuscript review still requires the missing Appendices A-C/F.

Section 5.1 has four paragraphs:

1. **Reference density and the inductive bound:** retain the positive
   reference, the joint existence/invariant claim, its unprocessed-energy
   domain, and the bound defining the complete relative exterior error.
2. **Estimates used in the induction:** `lem:global-step-estimates` has
   an initial part and a conditional tail part. Initial cell statements
   concern F_0's continuous measure. Variation holds for every candidate
   endpoint; integer total weight follows only after endpoint selection.
   The tail part assumes only an already defined finite prefix and the
   invariant. Its threshold is uniform over all future fronts. The order
   of choices and fixed-B uniformity in delta remain in the main statement.
3. **Starting the induction:** the common cutoff keeps the continuous
   measure in every initial cell equal to its value in F_0. The lemma
   and Proposition 4.1 give all initial replacements, then the bound
   1/2 + 1/8 = 5/8 establishes the invariant for every initial prefix.
4. **Continuing the induction:** the lemma gives the next replacement.
   Count cells in shells for every finite prefix, obtaining the tail
   budget 1/32. Then 1/2 + 1/8 + 1/32 < 1 preserves the invariant.
   The proof does not assume an infinite recursion in order to establish it.

The detailed MWK remainder/initialization decomposition, exponential
comparisons, initial moment reserve, completion prefactors, sufficient
kappa range and uniform tail reserve now appear in Appendix D. Their
stable equation labels are retained despite the move. Section 5.2 points
to its explicit thermal comparison subsection; Section 5.3 now invokes
the lemma for the admissible positive-kappa range and the common fixed-B
threshold, without repeating their derivations.

Section 5.2 first displays the thermal norm of the full finite-stage
measure, retaining its atomic contribution and bounding its entire remaining
continuum across all spin rows. For n>=N_init the continuum lies above T,
so the invariant bounds it by the fixed comparison integral starting at
max(T,abs(J)). The finite-stage atomic norm is not claimed to be bounded
uniformly in n by this first estimate. The subsequent unnumbered estimate
bounds the atomic replacement on a tail cell by exp(beta) times the cell
norm. The triangle inequality for Q_n minus the cell measure supplies
1+exp(beta), and the invariant on I_n gives the numbered bound (5.11).
Summability uses both disjoint cells and the finite all-spin thermal norm
of the comparison measure.

The finite initial-step contribution is now handled before the tail-cell
estimates. The exterior tail terms are summed using the explicit budget
(5.7), `eq:global-tail-budget`, and combined with the direct terms to obtain
all-step summability. The text then separates existence of a thermal-norm
limit, obtained from (5.13) and the finite norm of mu_0, from its identification
with (5.9). On every bounded band, thermal convergence implies total-variation
convergence, while (5.8) fixes the eventual restriction to the atomic measure.
The two approved edits have been applied and recorded in the
[Section 5 edit queue](section5-pending-edits.md).

The Section 5.2 polish retains this structure and makes the tail-stage scope
of the endpoint-advance argument explicit. Subsequent approved clarifications
define N(W) as a number of completed recursive steps, remove the inset aside,
and attach the no-cancellation statement to the thermal norm itself.
The comparison measure is explicitly defined through all spin components
(rho^(1)_(a,J)+H_a) d omega_J restricted to Ehat>=T; its density is named
relative to d omega_J, the cell integrals refer directly to (5.11), and the
exterior thermal norm is bounded by epsilon_n times this same measure's
thermal norm. Appendix D.6 identifies the identical measure and conclusion.
The concluding paragraph states uncensored support and a unique vacuum
directly, replacing the unnumbered h/bar-h display and repeated scalar
threshold observation. Numbered formulas and the other displays are
unchanged. These are exposition changes, not a new proof audit.

Section 5.3, **Completion of the gap theorem**, consists of three short
paragraphs. The atomic-limit formula and support of every Q_n above B
give the unchanged prescribed-band identity (5.15). The two remaining
paragraphs apply the initial scalar choices and Lemma 5.1 to identify
the exact first primary in each family. The fixed-B threshold remains
uniform for delta in [0,B), including zero. The asymptotic limits refer
to the theorem's existing formulas; the repeated total-variation,
inverse, anchor, inset and parameter explanations are removed.

## Sources and conventions

- **Expanded:** [torus-spectrum-proof-review.tex](../notes/torus-spectrum-proof-review/torus-spectrum-proof-review.tex),
  especially `eq:leading`, `lem:vacuum`, `lem:completion`, the initial and
  tail moment estimates, `sec:kappa`, `sec:budget` and `sec:limit`.
- **Anchor:** [anchor-only-initialization.md](../research/conjecture-d/kappa-zero-2026-09-16/anchor-only-initialization.md),
  Sections 2-6, (A8)-(A42). This supplies the adopted initialization,
  its complete reference response and separate fixed-B/growing-b estimates.
- **Half-open:** [half-open-cells.md](../research/conjecture-d/kappa-zero-2026-09-16/half-open-cells.md),
  Sections 4, 6 and Proposition H.2, especially (H15)-(H26). This gives
  the adopted inset selector's reserve, unchanged complete exterior
  estimates, and strict remaining support with exact first multiplicity.
- **First-round construction review:** [construction.md](../research/conjecture-d/fixed-b-entropy-audit-2026-09-22-round1/reviews/construction.md),
  Sections 1 and 3-5 for the fixed-B initialization, uniform reserve,
  exterior budget, coverage, protection and limit. Its analytic dependencies
  are checked in the [foundations review](../research/conjecture-d/fixed-b-entropy-audit-2026-09-22-round1/reviews/foundations.md),
  using direct tested positivity. The stronger global spectral-feature
  identity was outside that round; the third-round reviews now check it
  for fixed spin pairs, globally in energy, with all scalar-axis terms.
- **Positive cutoff:** [positive-cutoff-gaps.md](../research/conjecture-d/kappa-zero-2026-09-16/positive-cutoff-gaps.md),
  the small-positive-cutoff inverse and anchor arguments, strengthened
  initial completion lemma (P26)-(P29), and uniform tail estimates
  (P33)-(P40).
- **Second-round growing-cutoff review:** [construction.md](../research/conjecture-d/positive-kappa-entropy-audit-2026-09-22-round2/reviews/construction.md),
  for the full parameter order, reserve, protection and the reference-form
  estimate uniform at spin openings. The [high-energy review](../research/conjecture-d/positive-kappa-entropy-audit-2026-09-22-round2/reviews/high-energy.md)
  checks the total initial-packet mass and descendant bound needed for the
  entropy interface above U with a fixed positive margin.
- **Third-round downstream and foundation reviews:** [smooth transfer](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/reviews/smooth-transfer.md),
  [sharp bound](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/reviews/sharp-bound.md),
  [parameter extensions](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/reviews/extensions.md),
  and the [global Gram review](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/reviews/global-gram.md).
  These use the same invariant, initial-mass and finite-stabilization
  contract, and do not alter this section's recursion.
- **Choice flexibility:** [positivity-only-moment-rules.md](../research/conjecture-d/kappa-zero-2026-09-16/positivity-only-moment-rules.md),
  Proposition P.3 and Sections 5.1-5.2. Only the bounded degree and endpoint
  alternatives recorded in the Section 4 map are relevant. The alternative
  selector and degree-one initialization are not adopted.

The [revision snapshot](revisions/2026-09-22-section51-reorganization/snapshot.json)
records the consulted source hashes. The paper uses Ehat for the notes'
shifted energy e or E, general spin J, selected spin j_n, and B_n for a
recursive repair cutoff (often C or C_n in the supplements).
The initial cutoff is fixed during a recursion: B=b=kappa a for part (i),
or fixed independently of K for part (ii). All densities in this section
are with respect to d omega_J. The thermal norm includes the scalar origin
when present.

The older notes' lattice baseline and closed-endpoint selectors are not
the paper's initialization or selector. The Anchor and Half-open sources
supersede those ingredients. The older source's local estimates are used
only with the compatibility arguments in those supplements.

## Statements, draft locations and sources

| Statement or stable label | Sources | Current location and retained conditions |
| --- | --- | --- |
| `eq:global-leading-density`, `eq:global-leading-bounds`, `eq:global-mwk-remainder-bound` | Expanded `eq:leading`, `eq:vacuum-m1-factorization`, `lem:vacuum` | Reference definition in 5.1; derivation and bounds in D.1. The superscript is the arithmetic denominator. The lower bound retains Ehat^2-J^2. The named MWK remainder is controlled for Ehat>=max(1,abs(J)); the separate scalar vacuum bound extends down to zero. |
| `lem:global-step-estimates`, `eq:global-invariant`, `eq:global-step-error` | Anchor (A11)-(A38); Half-open Sections 4 and 6 | Main text. The lemma states the needed estimates before the induction. The invariant holds only on unprocessed energies above T; epsilon_n bounds the complete exterior density relative to H_a, uniformly over output spins. The lemma supplies choices with the required smallness. |
| `eq:global-initial-reference`, `eq:global-initial-decomposition`, `eq:global-initial-response-bound` | Anchor (A8)-(A24); Positive cutoff (P13)-(P19) | Initial reference bound in the main lemma; derivation in D.2. The response includes all anchors and their direct density on [2B,3B]. Fixed-B bounds are uniform in delta. Growing b uses exp(Cb) control with fixed C_ref; R_0 is fixed before kappa. No inverse is applied to the scalar origin. |
| Initial cell reserve and endpoint conditions | Anchor (A14)-(A16), (A24)-(A27); Half-open (H15)-(H16); Expanded `eq:upper-half`, `eq:initial-moments`, `eq:initial-beta` | Lemma (i); D.3 proves the quantitative comparison using polynomial inputs recalled from the planned Appendix C. Only the variation inequality holds for every candidate V. The endpoint rule imposes positive integer weight. The main induction uses the shared cutoff to identify the actual cells with those of F_0. |
| `eq:global-initial-step-error`, `eq:global-growing-initial-error`, `eq:global-initial-budget` | Anchor (A17), (A28)-(A32); Half-open (H20)-(H22); Positive cutoff (P26)-(P32); Expanded `lem:completion` | Initial budget 1/8 in the lemma; D.4 develops the full completion estimate and the two regimes. Fixed-B log error has -sqrt(aU) log(a)/2; growing U=theta a requires its own estimate. Initial endpoints 0<L<2 use the strengthened completion argument. The sufficient kappa range is symbolic and not optimal. |
| `eq:global-tail-reserve` and tail endpoint conditions | Anchor (A33)-(A35); Half-open (H17); Positive cutoff (P33)-(P37) | Conditional statement in lemma (ii); derivation in D.5. The signed polynomial estimate retains the spin-opening zero and holds uniformly over all L>=T>=10 after one threshold. Endpoint weight, density and increment conditions are all established. |
| `eq:global-tail-error` | Anchor (A31), (A36)-(A37); Half-open (H19)-(H23); Positive cutoff (P38)-(P39) | Final bound 1/[64(2+L)^4] in lemma (ii); the full short-cell completion and prefactor appear in D.5. A universal tail degree dominates the source, inverse and anchor costs. All four exterior terms and the original residual hull are retained, without inverse inset factors. |
| `eq:global-tail-budget` and closing the induction | Anchor (A22), (A25), (A28)-(A30), (A38); Half-open Section 6 | Main text gives shell count 2(2q+1), the finite-prefix budget 1/32 and full induction. D.5 records the order of constants and uniformity of the admissible variations. Each step controls the actual evolving density. |
| `eq:global-finite-stabilization`, `eq:global-atomic-limit` | Anchor Section 6; Half-open Sections 6-7; Expanded `sec:limit` | Section 5.2: least endpoints tend to infinity; each bounded all-spin band receives finitely many finite atomic replacements. Include the prescribed scalar, including the origin case. There is no lattice measure. |
| `eq:global-thermal-norm`, comparison measure, `eq:global-direct-thermal-bound` | Anchor (A39)-(A40); Half-open (H24); Expanded `eq:atomic-thermal-bound`, `eq:direct-summability` | Main argument in 5.2; D.6 supplies the explicit integrals and spin sum. Width at most one and exact total weight give 1+exp(beta). Cells in each row are disjoint. The scalar comparison integral starts at T>0; the origin atom is included separately in the thermal norm. |
| `eq:global-complete-step`, `eq:global-complete-thermal-sum`, `eq:global-modular-limit` | Anchor (A31), (A37)-(A42); Half-open Section 6; Expanded `eq:thermal-compact-bound` | Section 5.2 sums absolute norms of direct residuals and complete exterior outputs, including the remote anchor. Thermal summability gives local uniform convergence on H and its modular images; the limit agrees with the stabilized atomic measure. Statements are for each fixed member, not a K-uniform thermal bound. |
| `eq:global-prescribed-band` and both gap regimes | Half-open Proposition H.2, (H25)-(H26); Anchor (A5), (A11)-(A17), (A29)-(A30) | Section 5.3 completes the theorem: (5.9) and the support of Q_n above B give (5.15), which identifies the unique prescribed first scalar. Lemma 5.1 supplies the positive-kappa range and the common fixed-B K_0 for delta in [0,B), including zero. Technical uniformity and the sufficient kappa range remain in Appendix D. |
| Fixed-B contract passed to Section 6/Appendix F | First-round construction review Section 5; [Counting review](../research/conjecture-d/fixed-b-entropy-audit-2026-09-22-round1/reviews/counting.md), Section 6; audit finding C-01 | In every spin row require `max(T,abs(j))<=F_j<=max(U+1,abs(j))` at the start of the tail, hence `L>=max(T,abs(j))` for each tail cell. Include all earlier packets in the controlled initial mass exp(O_B(sqrt(a))). The current construction already supplies these conditions; the lower bound repairs an omission in one historical abstract counting contract, not the manuscript's construction. Retain exact full-cell mass, widths in [1/2,1], k>=A_tail a, and the history-uniform invariant as separate inputs. |
| Growing-cutoff contract passed to Section 6/Appendix F | Second-round construction and high-energy reviews | Appendix D retains the uniform reference-form remainder bound at spin openings, using upper-quarter polynomial extrapolation rather than pointwise relative comparison at a vanishing endpoint. Appendix F retains total initial mass at most poly(a) exp(4*pi*a*sqrt(theta)), theta=R_init*kappa, and its exp(O(sqrt(a))) descendant cost. This makes initial packets negligible for r^2=12x-1>theta with a fixed positive margin, Delta=cx; it gives no boundary or full intermediate-profile theorem. |

## Appendix D draft coverage and review checks

The items below describe both regimes in the existing draft. Round 1 checks
the fixed-B parts and their uniform tail/thermal interface; round 2 checks
the growing-cutoff parameter chain with the additional uniform
spin-opening form argument recorded in its construction review. These
source-level checks do not replace later integration and assembled-proof review.

1. **Reference and parameter inequalities.** Use Anchor (A20) for the
   full growing-cutoff response, including all six threshold anchors and
   the boundary scalar. Choose R_0>5 with
   7 sqrt(R_0)>4 pi+C_ref/10+1. With the resulting negative-variation
   constant C_N, choose R_init>=16R_0 and C_N/sqrt(R_init)<=1.
   Fix the approximation parameters with gamma=2 pi epsilon_ell,
   2 gamma<7 and 0<tau_0<=min(epsilon_ell^2,1/10).
   For example, epsilon_ell=1/8 and tau_0=1/64 suffice.
   The sufficient kappa_0 is the minimum in Anchor (A30):
   1/100, tau_0/R_init, epsilon_ell^2/(4R_init), and
   epsilon_ell^2 exp[-2(C_0+C_1+1)]/R_init.
   This is an analytic sufficient range, not a transferred numerical
   certificate or an optimal gap bound.
2. **The fixed-B proof is separate.** Keep actual B in all initial
   inverse/anchor objects, even when B<2. With B^sharp=max(2,B),
   T=5B^sharp and U=1024B^sharp, the initial reserve has the strict
   margin 4-log(6)-4 pi sqrt((T+1)/U)>1. Use the scalar bound
   abs(rho_vac,0)<=Ca Ehat exp(4 pi sqrt(a Ehat)) down to zero and
   full continuous variation (A14). The direct remote anchor on [2B,3B]
   is included. Fixed-B constants cannot replace the growing-b estimates.
3. **Uniform tail estimates.** For L>=10, the positive/error exponent
   difference is at least sqrt(aL)/2. The smooth reserve lower bound
   c exp(8 sqrt(aL))/((L+1)[C_A(a+L)]^11) is increasing in L for
   sufficiently large a, and its value at L=10 tends to infinity.
   Do not use a+L<=C L with an a-independent constant at fixed T.
4. **Complete exterior.** Retain R nu-R v+t(v)R theta+t(v)rho^psi.
   The last term is the direct remote anchor. The initial completion
   estimate for L>0 and the tail estimate use the original residual
   hull; the inset selector only changes the atomic support inside it.
   No estimate is allowed to drop an anchor term or introduce inverse h.
5. **Cutoff protection.** Initial endpoints are at most U+1. At a later
   selected endpoint L, every earlier tail endpoint is at most L+1.
   Thus the table cutoff exceeds all processed endpoints. A later cutoff
   may be smaller than an earlier cutoff; the required protection is of
   processed cells and their atoms.
6. **All-spin thermal sum.** After absorbing exp(C sqrt(a Ehat)) into
   exp(beta Ehat/2), for J!=0 the remaining integral is at most
   sqrt(pi/(beta abs(J))) exp(-beta abs(J)/2). The scalar integral
   starts at T>0. Include the origin atom separately in mu_0 and the
   thermal norm. Restriction to a bounded band is continuous in that norm,
   identifying the thermal and stabilized limits.
7. **Admissible variations.** Preserve the Section 4 map's bounded
   initial-degree offset, fixed admissible lower/upper tail-degree
   coefficients, and positive integer endpoint selection within the same
   windows. Check reserve and complete exterior estimates uniformly
   over those admitted histories, with an increased eventual K threshold
   if required. The displayed main-text prescription is unchanged.

## Editorial and effective scope

- Sections 2-4 are unchanged in this revision. Their equation and
  proposition numbers, and the bibliography numbering, remain unchanged.
  Section 5 equation numbers may change as estimates are added; stable
  labels identify them throughout the source map and revision records.
- Section 5.1 separates the lemma from the complete induction. Appendix D
  is a first draft of the supporting estimates and thermal comparison;
  its local analytic and polynomial inputs still depend on Appendices A-C.
  The wrapper explicitly records the remaining drafting and review work.
- The compact selector defines an analytic member; it does not by itself
  supply effective ceilings, exact equality decisions, node enclosures,
  termination or complete multiplicity computation. Section 5.4 and
  Appendix E are not drafted from these analytic statements alone.
- The two gap limits are limits of the specified families. Fixed-B
  uniformity does not allow B to grow with K or tend to zero. No claim of
  continuity of selected spectra in delta, or a uniform next-level
  spacing, is added.
- Sections 6.1-6.2 are drafted. Their fixed-B leading/logarithmic counts
  and fixed-window constants passed the first-round audit under the
  external inputs above. Round 3 extends the fixed-window constants
  uniformly over delta in [0,B), using the common construction threshold,
  invariant and initial-mass bound. The manuscript's narrower delta=0
  statement is unchanged. Appendix F remains a proof destination, with
  the explicit tail-front lower bound recorded above; no appendix prose
  is added in this planning update.
- Round 2 checks positive-kappa fixed-gap-window counts and high-energy
  all-spin BTZ leading/log/constant terms on its stated domains at o(1)
  entropy accuracy. Round 3 checks smooth all-orders transfer and its
  reference coefficients, the all-spin sharp-window O(1/c) bound and
  selector dependence. It also records scoped upper-endpoint window,
  Gaussian spin, fixed Gaussian and controlled compact-kernel extensions.
  The adopted lex coefficient, full positive-kappa intermediate profile
  and full scalar multiplier O(1/a) remainder still require new work.
  No actual atom table is certified. See the [Section 6 map](section6-proof-map.md)
  and [writing blueprint](writing-plan.md) for these research tasks and
  later appendix authoring. Static proof-chain checks are complete for
  the existing draft; they are not a proof audit of absent appendices.
