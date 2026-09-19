# Sources, normalization, and proof map

## Frozen default and pinned originals

**S — original statement.** [conjectures.tex at `755460af76c93d9468280a52d8010ad09aa78dc6`](https://github.com/yuriever/modular-bootstrap/blob/755460af76c93d9468280a52d8010ad09aa78dc6/notes/conjectures/conjectures.tex), labels `def:torus`, `def:pure`, `conj:D`. Its relocated source is pinned in the manifest as S-current. The original statement, not a construction-specific restriction, determines the public class.

**D — default construction.** The [original Chinese comment body](snapshot/issue-9-comment-5668048729.md) is frozen verbatim with [capture metadata](snapshot/issue-9-comment-5668048729.json). It is comment `5668048729` in [issue #9](https://github.com/ACACIA0047/ai-forum/issues/9#issuecomment-5668048729), updated `2026-09-15T03:47:41Z`, captured on `2026-09-19`. The body is UTF-8, 49,441 bytes, without an added terminal newline. Its SHA-256 is `d523f55ec22202311f238c86ac9c283a98deb80ea2dbc62c08fe016797f6f283`. This snapshot, rather than a future edit of the live comment, fixes the design baseline. The English notes explain it without replacing or modifying the original. Later useful source changes may be adopted explicitly with their identity and mathematical differences recorded.

**X — English expansion.** Use the original [standalone TeX at `09655955244e982cae6344d1ccfdc423b6e14277`](https://github.com/yuriever/modular-bootstrap/blob/09655955244e982cae6344d1ccfdc423b6e14277/notes/conjecture-d-counterexample/conjecture-d-counterexample.tex), blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`. Its detailed analytic and quantile proofs are reference material. It uses a theta baseline and a different schedule; it is not identical to D. Existing English source is used directly, without an unnecessary translation or repository-wide copy.

**C — common foundations.** The [C-unit entry](../../modular-bootstrap-conjecture-c/README.md) and [result](../../modular-bootstrap-conjecture-c/output/counterexample.md) locate the shared work. Exact sources at `ef00b7c00b5108527a731ea43a7b8406b0685d71` are listed in the [manifest](source-manifest.json). Research completion and internal review labels are not Lean certificates.

The 13 pinned Git source entries are retained unchanged. Only the mutable default comment needs a new local freeze. To verify its local integrity, run `python3 scripts/check-source.py` from the unit root; this checks provenance, not mathematics or Lean compilation.

## Proof cross-reference

D section and formula references refer to the frozen comment; X references are exact TeX labels. These are source locations, not already compiled Lean declaration names.

| Topic | D | X | Adaptation boundary |
|---|---|---|---|
| Statement and characters | §1, (1)–(7) | `def:class`, `eq:pure-cone`, `eq:D`, `thm:main` | S controls semantics; the source families differ |
| Point seeds and continuation | §2.2, F1–F2 | `prop:canonical-continuation`, `eq:normal-E`, `app:poincare-continuation` | Fixed-parameter and compact-parameter claims are distinct |
| Cosets, Fourier kernel, threshold | §2.1–2.2 | `eq:poincare-cosets`, `eq:Q`, `prop:induced-measure`, `eq:seed-threshold`, `app:scalar-arithmetic` | Retain the continued zero-order term and physical support |
| Weak joint arithmetic | §2.3, F3–F6, (16)–(17) | `lem:arithmetic`, `eq:compact-bound`, `app:selberg-proof` | D's weak bound avoids X's auxiliary theta argument |
| Ordinary finite seeds | §2.4, (13)–(14) | `eq:full-inverse`, `eq:R`, `eq:formula-C` | Measures, numerators and threshold atoms have different types |
| Spatial positivity | §2.5, F7–F13 | `eq:pair-poisson`, `eq:pretrace`, `eq:spatial-positivity`, `app:spectral-resolution` | Same regularization and normalization; analytic continuation is substantive |
| Energy positivity | §2.6, F14–F19 | `app:laplace-positivity`, `eq:gram-laplace-tests`, `eq:gram` | Use controlled finite Laplace tests, not a presumed positive inverse transform |
| Propagation and inverse | §2.7–2.8, F20–F29 | `lem:propagation`, `prop:inverse-H`, `eq:formula-inverse` | Choose a consistent disk/exponent; Neumann or a compatible formal inverse theorem |
| Ordinary mass and anchor | §3, (19)–(25) | `eq:measure-mapping`, `eq:zeta-row`, `eq:anchor-I`, `eq:anchor-properties`, `eq:anchor-cost` | Hilbert membership alone does not supply scalar L¹ mass |
| Local repair and exterior | §4, (26)–(29) | `eq:local-completion`, `eq:exact-local`, `eq:full-exterior`, `lem:completion` | Include the direct exterior anchor density; Taylor is the default approximation |
| Finite moments and unit nodes | §5, (30)–(33) | `sec:quantile-proof`, `lem:integer`, `eq:variation-reserve`, `eq:moment-interior` | Exactly the prescribed integer node count, not real weights |
| Reference and vacuum bounds | §6–7, (34)–(45) | `eq:reference`, `lem:vacuum`, `eq:leading-bounds`, `eq:negative-mass` | D has one marker and threshold coefficient 7; X's reference differs |
| Initial and tail cells | §8–9, (46)–(60) | `eq:initial-moments`, `eq:initial-error`, `lem:tail-moments`, `eq:uniform-tail` | Uniform in unbounded energy and spin; use D's weakened variation powers |
| Integer layers and limit | §10–11, (60a)–(67) | `eq:cell-update`, `sec:limit`, `eq:direct-summability`, `eq:formula-spectrum` | D uses finite slots and telescoping, not X's least-front recursion |

## Keep the constructions distinct

C retains censored atoms E=a/100, J=±31a/100. They violate E≥|J|, so they cannot be retained in a D witness. C's positive continuum estimates also cannot simply be reused after those seeds are removed. D instead uses positivity of finite signed moments while allowing negative continuum edges.

X uses F_MWK+6Θ and removes the closed low band 0<E≤b. Surviving lattice atoms give its upper gap estimate. D uses one marker at b and the open low band 0<E<b. Its threshold correction is 7−a(μ_b), including the marker seed's −1 contribution. Shared kernel and anchor proofs do not make their endpoint conventions interchangeable.

The source repository's [numerical implementation README](https://github.com/yuriever/modular-bootstrap/blob/09655955244e982cae6344d1ccfdc423b6e14277/tools/conjecture_d/README.md) distinguishes further adopted and historical spectra. Their fixed parameter presets, partial level computations and synthetic replay tests are not Lean evidence for this marker family.

## Type and normalization reminders

Physical Q_phys/R_phys and holomorphic Q_hol/response functions are named separately in [foundation.md](foundation.md). Agreement of the rank branch is asserted on nonnegative real parameters, never globally on complex square roots. Likewise ψ_num is a numerator, Ψ_B its ordinary measure, and θ_B=Ψ_B−μ[v_B] a signed measure.

Use almost-everywhere equalities for densities and actual measure equalities for atoms. Default variation losses are degree 6 for the initial reserve and degree 12 for the tail; X's earlier powers cannot be imported without their stronger estimate. Distinguish regularization s, integer scale s, denominator ℓ and energy layer m in actual Lean names.

The frozen source is preserved as evidence, including its notation. Any implementation clarification belongs in the English handoff or the formal definitions, not in an unrecorded edit of the snapshot.
