# Section 3: statement-to-proof map

Editorial record: 18 September 2026. This accompanies the first main-text
draft of [Exact local modular repair](sections/03-local-repair.tex).
It maps the existing research arguments to the proposed Appendices A and B;
it is not a new research result or a numerical certificate. The appendices
have not yet been incorporated into the reading PDF.

Update, 22 September 2026: the [first-round fixed-B audit](../research/conjecture-d/fixed-b-entropy-audit-2026-09-22-round1/report.md)
locally verified the canonical measure and tested positivity needed by the
construction, and checked the inverse and anchor estimates from those inputs.
Canonical Poincare continuation/regularity and the spatial pre-trace theorem
with its ordinary local bounds remain explicit external mathematical inputs.
This update records reviewed proof destinations only: Appendices A-B remain
unwritten, and no manuscript or appendix prose is drafted here. The stronger
global spectral-feature distribution identity was outside that first-round
verdict and is not required by the checked tested-positivity route.

Third-round update, 22 September 2026: the [remaining-audits report](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/report.md)
and two independent reviews now verify the global energy-distribution
identity for each fixed spin pair and therefore every finite spin set.
Scalar axes and the corner are retained before restriction. This does not
supply an unrestricted all-spin Schwartz estimate, pointwise spectral-series
convergence, or a pairing with individual atoms. The direct tested route
remains the shorter Appendix B proof; the stronger route is an audited
optional presentation. This status update writes no appendix text.

## Sources and conventions

- **Recursive:** [recursive-torus-spectrum.tex](../notes/recursive-torus-spectrum/recursive-torus-spectrum.tex).
- **Expanded:** [torus-spectrum-proof-review.tex](../notes/torus-spectrum-proof-review/torus-spectrum-proof-review.tex).
- **Positive cutoff:** [positive-cutoff-gaps.md](../research/conjecture-d/kappa-zero-2026-09-16/positive-cutoff-gaps.md),
  especially Section 2, (P3)-(P10), and Section 5.
- **Anchor initialization:** [anchor-only-initialization.md](../research/conjecture-d/kappa-zero-2026-09-16/anchor-only-initialization.md), (A1), (A8)-(A10).
- **First-round foundations review:** [foundations.md](../research/conjecture-d/fixed-b-entropy-audit-2026-09-22-round1/reviews/foundations.md),
  Sections 1-2 for the canonical measure and joint arithmetic bound,
  Sections 3-4 for direct tested positivity, and Section 5 for the inverse
  and anchor. The [audit manifest](../research/conjecture-d/fixed-b-entropy-audit-2026-09-22-round1/source-manifest.json)
  and frozen source tree identify the reviewed versions.
- **Third-round global Gram reviews:** [proof](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/reviews/global-gram.md)
  and [independent critique](../research/conjecture-d/remaining-entropy-audits-2026-09-22-round3/reviews/global-gram-critique.md).
  They supply the common finite-order Schwartz seminorm, normalized scalar
  homogeneous distributions, continuous spectral endpoint, axes/corner
  extension and two-variable Laplace uniqueness. Their scope is fixed
  spin pairs or finite spin sets, globally in energy.
- **Published normalization:** Keller--Maloney, [arXiv:1407.6008](https://arxiv.org/abs/1407.6008),
  Sections 3-4; the scalar threshold terms also appear in (72) and (76).
  The bibliographic entry already present in `references.bib` is retained.

The source notes use `(e,j)` for output and `(E,J)` for input. In the paper's
kernels, these become `(widehat E,J)` and `(widehat E',J')`, respectively:
source output j maps to paper J, and source input J maps to paper J'.
Both input labels carry primes, and kernel indices and arguments place
output before input, as in `Q_(J,J')(widehat E,widehat E')`. General spectral
coordinates and band definitions use the unprimed pair. Neither energy
variable is the cylinder energy E. The paper's `d omega_J` is the source
reference measure. A density rho with respect to this measure has ordinary
energy density `rho/sqrt(widehat E^2-J^2)`. In the canonical spectral formula,
sigma is the seed measure, Q sigma is the collection of induced densities,
and (Q sigma) d omega is the induced continuous measure. The source's direct-anchor
numerator is written `rho_B^psi` in the paper and identified as the
scalar density of psi_B with respect to d omega_0. The measure relation is
`d psi_(B,J)=delta_(J,0) rho_B^psi d omega_J`; the same spin factor appears
explicitly in the direct exterior term. All low-band measure restrictions
include atoms at widehat E=B and widehat E=abs(J)>0. The same subscript
`<=B` restricts density functions to the open Hilbert intervals; endpoint
values do not affect their L2 classes. The scalar origin is
excluded from M_B, and handled by the separate threshold functional.
The total-variation norm is defined in a footnote at its first use, with
the positive and negative parts described as nonnegative measures
concentrated on disjoint measurable sets.

The original source files and their hashes at this writing round are
recorded in [the research source manifest](revisions/2026-09-18-section3-first-draft/research-source-manifest.json).
Later research updates should be compared with that manifest before
changing the meaning of a stated input. No research file was edited.

## Main-text claims and proof destinations

| Main-text label or passage | Existing proof or formula | Appendix destination and retained obligations |
| --- | --- | --- |
| `eq:poincare-seed` and canonical continuation | Recursive `eq:poincare`, `input:KM`, `eq:normal-E`; Expanded `sec:canonical` | A: same continuation in the Poincare and arithmetic variables; local uniformity sufficient to integrate finite seeds, including those approaching zero |
| `eq:repair-reference-measure` and densities with respect to reference measures | Recursive `sec:map`, `eq:weights` | A: reference measure on open rows; distinguish scalar de/e integrability from nonzero-spin edge integrability |
| `eq:canonical-spectral-measure`, `eq:completion-threshold` | Expanded `prop:induced-measure`, `eq:induced-measure`, `eq:full-inverse`, `eq:threshold`; Recursive `eq:full-inverse` | A: unique ordinary induced measure, scalar threshold coefficients, absence of other induced atoms and all-spin thermal convergence |
| `eq:repair-kloosterman`, `eq:repair-Q-kernel` | Recursive `eq:kloosterman`, `eq:Q`; Expanded Fourier-to-measure calculation | A: normalization of the zero-order term and the intact cosine product-minus-one. The main text uses uniform O(m^(-2)) for each full summand on compact complex energy sets at fixed J,J', together with abs(S)<=m, without naming a separate constant or compact set. It explains absolute and uniform convergence and holomorphy in the energy variables; the indicator of JJ'!=0 is retained |
| `eq:repair-compact-kernel-bound` and the scalar threshold estimate | Recursive `lem:arithmetic`, `eq:higher-bound`, `eq:compact-bound` | A: joint continued-arithmetic bound; fixed-height thermal argument before the small-height comparison; Theta may remain an auxiliary comparison in this proof. The main text states the scalar inequality as an additional bound controlling the threshold and proceeds directly to local integrability and thermal convergence; it is not claimed to improve the general bound at every energy |
| `eq:repair-R-kernel`, `eq:corrected-completion`, `eq:constant-continuum`, `eq:corrected-completion-measure` | Recursive `eq:R`, `eq:complete-function`, `eq:constant-transform`, `eq:C-output`; First-round foundations review Sections 3-4 | A-B: constant term is a scalar continuum and leaves threshold unchanged; the checked spatial-to-energy tested calculation fixes the coefficient 12 |
| `eq:band-Hilbert-operator`, its kernel integral and operator properties | Recursive `sec:map`, `eq:weights`, `eq:compact-bound`, and `eq:band-operators` | B: use the same `<=B` restriction notation for functions and measures, retaining boundary atoms only in the latter. Scalar square integrability need not imply finite variation; the sqrt(input energy) factor in the compact-input kernel bound and Cauchy--Schwarz give absolute convergence for every Hilbert input. Define Hilbert-Schmidt and verify kernel square integrability in both variables; the main text retains boundedness, compactness and the resulting self-adjointness without this technical name |
| Positivity of `P_B` | Recursive `prop:gram`, `eq:gram`; Expanded `prop:gram` and Gram appendix; First-round foundations review Sections 3-4 | Existing main text describes coefficient 12 cancelling a negative term and leaving a sum and integral of absolute squares. B: use the independently checked direct Fourier-Laplace tested proof, with common continuation, scalar-axis terms, the spatial +6 / energy +12 normalization, thermal Fubini and compact-band transfer. Distinguish nonnegativity from coercivity; pointwise kernel positivity is not asserted. Round 3 separately verifies the stronger identity for each fixed spin pair and finite spin sets globally in energy. If retained in later authoring, include its common finite-order Schwartz estimate, scalar homogeneous continuation, axes/corner finite part and Laplace uniqueness before restricting to positive energies; no individual-atom tests or unrestricted spin sum is certified |
| `prop:controlled-band-inverse`, `eq:band-coercivity` | Recursive `prop:inverse-H`, `lem:propagation`; Positive cutoff (P3) | B: quantitative propagation and exponential inverse cost at B>=2; compression of P_2 for 0<B<2, followed by inversion on the actual H_B |
| `eq:ordinary-measure-inverse`, `eq:inverse-finite-variation`, `eq:inverse-measure-bound` | Recursive `prop:inverse-M`, `eq:measure-mapping`, `eq:resolvent-M`; Positive cutoff (P4)-(P5) | Main text: first check I_B[nu] belongs to M_B. The Hilbert input bound defines u; the two finite-variation bounds and u=R nu-R_B u make u d omega a finite measure. Explain the scalar L2/L1 distinction before that identity, then explicitly conclude I_B[nu] in M_B. Verify the inverse equation, bound and uniqueness in the next paragraph. B: all three mapping bounds and finite-variation identity; use finite small-B constants rather than reusing large-B power laws |
| Preservation of singular parts and boundary atoms | Same measure inverse; Positive cutoff Section 2.2 | Main text: u d omega has an integrable energy density in each spin sector, so all atoms in the band retain their positions and weights. Boundary atoms are included examples. At integer B, atoms in rows abs(J)=B remain inputs to the kernel integral defining R nu, despite the missing open Hilbert intervals. B: retain the full singular-part statement and the contribution of every input edge atom |
| `eq:band-inverse-series` | Recursive `eq:lambda`, `eq:inverse-series`, `eq:I-map` | Main text: choose lambda_B greater than the operator norm of P_B and use the proposition's strictly positive lower bound for contraction; applying the series to (R nu)_(<=B) gives u in the finite-measure inverse formula. B: define the Hilbert-Schmidt norm through the squared kernel integrals; give the explicit choice lambda_B=2+\|\|R_B\|\|_HS and the bound \|\|P_B\|\|<=1+\|\|R_B\|\|_HS<lambda_B; prove operator-norm convergence. Finite variation of u d omega is established separately; no claim that arbitrary Hilbert partial sums converge in total variation |
| `eq:anchor-response`, `eq:anchor-response-identity` | Recursive `eq:zeta-row`, `eq:zeta-dual`; Expanded `eq:threshold-superposition` | Main text: identify the input to I_B as the finite signed measure induced in B_B by the unit seed, without kernel-column terminology. B: boundedness on ordinary measures justifies Fubini and applying t after I_B; t is not used as a bounded functional on all of H_B |
| `eq:anchor-normalization-integral` | Positive cutoff (P6)-(P7); Recursive `eq:anchor-I` for B>=2 | Main text: define G_B on real z>0 and explain that vanishing throughout [2B,3B] would force G_B to vanish on [sqrt(2),sqrt(3)], hence identically, contrary to G_B(0)=-1. Real-valuedness and continuity give N_B>0 for every B>0. B: prove analytic extension of the induced finite measure in z, with the convention sqrt(Bz^2)=sqrt(B)z; it vanishes at z=0, so G_B(0)=c_0-t(I_B[0])=-1. The inverse acts on the zero measure, not an origin atom. Retain quantitative propagation for large B |
| `eq:anchor-seed-construction`, `eq:anchor-band-cancellation`, `eq:anchor-unit-threshold`, `eq:modular-threshold-anchor` | Positive cutoff (P8)-(P9); Expanded `eq:anchor-band-cancellation`, `eq:anchor-normalization`; Anchor initialization (A1) | Main text: introduce A_B by its spectral measure for widehat E<=B, a single unit atom at (0,0), including exclusion of negative-energy support. Give band cancellation and unit threshold separate explanations and numbered equations. Use the inline inverse identity and the two seed supports to display the vanishing band measure -v_B+mathscr R_B psi_B-mathscr R_B v_B, in every spin sector. For unit threshold, show the integral of zeta_B against d psi_(B,0), substitute its scalar density, and use the definition of N_B. B: integrable energy densities for theta_B in each spin sector, possibly nonzero-spin correcting seed. Main text derives the density property from those of psi_B and mathscr R_B psi_B and its preservation under I_B; it states that A_B has energy densities and no atoms above B, and that the seed densities and the anchor densities above B may take either sign |
| `eq:anchor-size-bound` | Positive cutoff (P10); Recursive `eq:anchor-cost` | Main text: explicitly attribute the full bound for every fixed B>0 to Appendix B, then state C_B<=exp(CB) for B>=2 with C independent of B. B: derive the finite fixed-B bound using the seed normalization, kernel estimates and finite-measure inverse; retain quantitative analytic propagation and N_B>=exp(-CB), together with the kernel and inverse bounds, for the large-B estimate. The paper uses the weaker TV bound implied by the source's weighted norm bound |
| `eq:exact-repair-formula`, `prop:exact-local-repair`, `eq:exact-repair-identities` | Recursive `eq:local-completion`, `eq:exact-local`; Anchor initialization (A1) | Main text states support only in widehat E>=abs(J), band equality, zero scalar threshold and exterior energy densities; the full singular-part statement remains in B. After the algebraic proof citing both anchor identities, one prose paragraph gives modularity, support inherited from w and theta_B under completion, and vacuum preservation, without a separate negative-energy sentence. It then uses the absence of w and v_B above B to identify the direct seed contribution -t(w) psi_B; this and (R sigma_B[nu]) d omega have energy densities in each spin sector. A-B supply its completion, inverse, support and anchor inputs |
| `eq:complete-repair-exterior` | Recursive and Expanded `eq:full-exterior` | Main text retains both the direct remote-anchor density with respect to d omega_J and the induced response; no exterior atoms |
| `eq:general-exterior-bound` | Combination of the compact-input bound, measure-inverse bound and anchor-cost bound just listed | Main text: the inverse and finitely many threshold coefficients control w and t(w); an unnumbered display controls the weighted variation of sigma_B[nu]. Apply the kernel bound to R with input cutoff 3B, and bound the direct term separately before absorbing it using widehat E>B. B: full coefficient and weighted-seed estimates, the B^(-1/2) factor for the direct term, and finite fixed-B versus exponential large-B constants. Retain the existing formula and label |
| `eq:repair-thermal-convergence` and its proof | Exterior density formula and its bound; the reference measures of `eq:repair-reference-measure`; finite band variation | Main text: a numbered all-spin total-variation integral defines the assertion at fixed beta=2 pi Im(tau)>0. Bound the band by \|\|nu\|\|_TV and each exterior spin integral by C_B \|\|nu\|\|_TV sqrt(pi/beta) exp(-beta abs(J)); explain finite spin-edge integrals and a geometric spin sum. A: the general substitution widehat E=abs(J)+s, sqrt(j+s)/sqrt(s(2j+s))<=s^(-1/2), the exponential integral and the integer-spin sum; use the same calculation for the canonical completion and complete repair. D: the additional summability needed for the infinite recursion, beyond convergence of an individual repair |
| `eq:repair-zero-moments`, `eq:moment-repair-decomposition`, `eq:moment-exterior-bound`, `eq:kernel-moment-approximation` | Recursive `eq:zero-moments`, `eq:repair-small-form`, proof of `lem:completion` | Main text cites (3.5) for zeroth-moment cancellation and uses the first-moment condition for the scalar rank-one term without a spin case split. Write v_nu=I_B[mathscr R_B nu], distinct from the fixed anchor correction v_B. A single sentence introduces v_nu, cites (3.18) and (3.29) for w=nu-v_nu, and leads into the seed decomposition in (3.35). Omit the intermediate inverse identity and the explicit t(w)=-t(v_nu) sentence. An unnumbered variation bound controls the additional seed measure sigma_B[nu]-nu by mathscr R_B nu, using (3.18), t and (3.28). Explain that (3.8), with input cutoff 3B, then controls R(sigma_B[nu]-nu); (3.28) also controls the direct anchor term, whose coefficient is t(v_nu). The numbered bound `eq:moment-exterior-bound` on the full exterior density leaves two quantities to estimate: the band variation of mathscr R_B nu and the exterior R nu. Present (3.37) as a two-line equality and inequality: the absolute value of R nu equals the absolute value of the cell integral of the kernel minus p(u), then is bounded by the total variation times the full-interval supremum. The introductory sentence cites (3.34) and the total-variation bound; omit the separate inline polynomial identity, generic inequality and redundant derivation prose. Keep widehat E' as the integration variable and u as defined in (3.34). Follow with two paragraphs on fixed-cell/fixed-output geometric approximation and parameter choices for summable exterior corrections. The second paragraph applies the approximation bounds to both terms in the exterior estimate, explicitly citing `eq:moment-exterior-bound`, and ends Section 3 with an explicit Appendix D reference for summability. Retain the full-cell requirement for the construction and Appendix D when restricted atomic locations are introduced: moments still match the original measure on the entire cell, and the supremum uses the full interval. B supplies the complex-ellipse estimate with its dependence on cell and output variables and the identity g_(J')=delta_(J',0) u behind the rank-one cancellation; the actual initial/tail choices, control of prefactors and inverse/anchor costs, and summability estimates belong in the construction and Appendix D. Retain stable labels while equation numbers follow the section sequence |

## Dependencies to retain when drafting the appendices

1. **Completion before inversion.** Establish the ordinary induced measure
   and the joint kernel bound before using Hilbert or measure mapping
   estimates. Keep both the separate scalar threshold and the scalar
   continuum induced by the modular constant. Appendix A supplies the
   general thermal integral: for j=abs(J) and widehat E=j+s, the exterior
   density bound times the reference measure is dominated by
   C_B ||nu||_TV exp(-beta j) exp(-beta s) ds/sqrt(s). Integrating gives
   sqrt(pi/beta); the spin sum is 1+2/(exp(beta)-1). This also covers the
   scalar row, while the finite band contributes at most ||nu||_TV.
2. **Tested positivity before coercivity.** Use the checked proof in
   the foundations review, Sections 3-4, with the same s-continuation
   throughout. Take the input Fourier coefficient before the scalar
   endpoint; retain `(1/2) Eisenstein'(1/2)`. Test both energy variables
   with finite exponential sums satisfying `p_0(0)=0`, which removes
   both scalar-axis terms. Thermal Fubini identifies the quadratic form;
   spatial +6 becomes the energy numerator `+12 sqrt(eE)`. Global L2
   plus sqrt(e)-weighted L1 approximation then transfers positivity to
   compact band tests. State canonical regularity and the ordinary spatial
   pre-trace theorem and local bounds as external inputs. The appendix
   also defines Hilbert-Schmidt and checks kernel square integrability.
   No global termwise inverse of spectral features is needed for this
   shorter proof. Round 3 also certifies that alternative at fixed spin:
   retain the common finite-order Schwartz bound, scalar homogeneous
   distributions and the complete axes/corner before Laplace identification.
   Only afterward restrict to positive energies and the smooth band core;
   extend to H_B by boundedness and density, not by testing individual
   atoms. This gives no unrestricted all-spin Schwartz estimate.
   The large-cutoff propagation
   argument gives the required inverse cost; the small-cutoff result is a
   compression argument for P, not for its inverse.
3. **Hilbert solution before the finite-measure conclusion.** The identity
   `u d omega = mathscr R_B nu - (R_B u) d omega` supplies finite
   variation. Its first term uses the measure operator, and its second
   uses the Hilbert operator. Hilbert square integrability alone is
   insufficient at zero.
4. **Anchor on the actual cutoff interval.** Establish the analytic
   continuation of the induced finite measure with sqrt(Bz^2)=sqrt(B)z.
   Its value at z=0 is the zero measure, giving G_B(0)=c_0-t(I_B[0])=-1;
   no inverse is applied to a threshold atom. The main text spells out
   the identity-theorem contradiction and uses real-valuedness and
   continuity for N_B>0 at each B>0. Retain the direct density on [2B,3B]
   in every exterior formula.
5. **Exact local identities before small-error claims.** A general band
   measure has an exact repair with a coarse exterior bound. Only a
   moment-cancelled residual gains the polynomial-approximation factor.
   The full original cell interval governs this estimate even when nodes
   are later selected on a smaller closed interval. Appendix B expands
   the threshold-coefficient bound, weighted seed variation, application
   of the kernel bound at input cutoff 3B, and the direct-density bound,
   tracking both finite fixed-B and exponential large-B constants.
   Convergence of one repair is established by the thermal estimate in A;
   summability of the infinite recursion remains in the construction and D.

For the eventual initial-cell completion estimate, use Positive cutoff
Section 5 to allow 0<L<2. The present section states the exact identities
and approximation mechanism for every 0<L<V<B; it does not silently import
the older quantitative lemma with its narrower lower-endpoint hypothesis.

## Scope of the local-repair draft

- The 19 September band-inverse exposition revision separates operator
  properties, quadratic-form nonnegativity and the strict inverse bound.
  Hilbert-Schmidt definitions and the detailed positivity proof are assigned
  to Appendix B, now through the tested route specified above. Section 2 contains a separate leading-entropy proposition
  and a preview of refinements; their proof plan belongs to Section 6 and
  Appendix F rather than this local-repair source map.
- Section 3 uses the completed anchor A_B and its continuous seed theta_B
  as distinct objects. It never adds 6 Theta to a partition function.
- The actual unprescribed-atom table remains uncomputed. The fixed-B
  leading, logarithmic and fixed-window constant statements passed the
  first-round audit under its explicit external inputs. Round 2 checks
  the specified positive-kappa near-gap and high-energy regimes. Round 3
  checks the smooth all-orders expansion, all-spin sharp-window O(1/c)
  bound, selector comparison and scoped parameter extensions, including
  fixed-window constants uniform in delta in [0,B). The actual lex
  sharp-window coefficient, full positive-kappa intermediate profile and
  quantitative scalar O(1/a) remainder remain research tasks. Global
  first-level rank and finite-c DOS samples are optional extensions. See the
  writing blueprint and [Section 6 map](section6-proof-map.md) for scope.
  The inverse series is an exact analytic representation, not a completed
  certified numerical implementation.
- Appendices A-B are mapped but not drafted. Their absence is stated in
  the reading PDF's draft-status note; provisional appendix letters in
  the text are not unresolved LaTeX references.
- Compiled artifacts from the writing rounds are checked without rendering
  or visual inspection, as requested by the author. This planning-only
  update does not change or rebuild the manuscript.
