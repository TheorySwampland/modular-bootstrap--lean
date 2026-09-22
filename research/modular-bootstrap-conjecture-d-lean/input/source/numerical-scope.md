# Conjecture D: adopted energy-level queries

The user adopted the collision-avoiding construction on 2026-09-15. Use
`levels` to query this fixed spectrum. Its mass rule, tail degree rule,
node selector, and fixed paired schedule differ from the historical
lexicographic construction; the same physical `K` and `kappa` do not make
them the same spectrum. Notes and historical research records are unchanged.

## Query distinct levels of the adopted spectrum

Run from the repository root with the recorded certified runtime:

```sh
PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=/private/tmp/conjecture-d-scalar-cell-deps \
  /opt/homebrew/bin/python3.13 tools/conjecture_d/spectrum.py levels \
  --kappa 1/28147497671065600 --K 17451448556060672 \
  --m 4 --epsilon 1/1000000 \
  --output output/conjecture-d/adopted-first-four.json \
  --transcript output/conjecture-d/adopted-first-four-transcript.json
```

Inputs `kappa` and `epsilon` are exact positive rationals (fractions or exact
decimal strings); `K` and `m` are positive integers. `m` defaults to 4 and
`epsilon` to `1/1000000`. The all-m termination guarantee currently covers
only the displayed `K`, `kappa` pair and its frozen auxiliary parameters.
Other pairs are rejected; accepting parameters at the interface does not
assert a proved all-m construction for arbitrary parameters.

`m` counts **distinct nonvacuum primary energy levels**, equivalently distinct
dimension levels because `dimension = a + energy`. Every returned level
includes all its spins and their exact positive integer multiplicities.
Energy intervals have width at most `epsilon`; multiplicities have no
numerical tolerance. Descendants are not counted. This is different from the
historical `prefix` command, where `m` counts states including multiplicity.

For `m <= 4`, a theorem shortcut gives the exact energies and complete counts:

| Energy | Spin and multiplicity | Total multiplicity |
|---|---|---:|
| 2 | 0: 1 | 1 |
| 5/2 | -2: 24; +2: 24 | 48 |
| 3 | 0: 1 | 1 |
| 4 | -4: 12; +4: 12 | 24 |

For `m > 4`, the command enters the connected full construction. Its finite
termination proof depends on the frozen analytic theorems and effective
presentation; it is not a practical runtime bound. The enormous actual cells
have not been completed, and the fifth level has not been computed. The
command does not substitute synthetic cells or the historical spectrum.

The output identifies the adopted instance and its candidate origin, records
the parameters and scope, and uses `proved_prefix_of_adopted_spectrum` for
the theorem shortcut or `computed_levels_of_adopted_spectrum` for a completed
construction query. `--transcript` records the method used; a shortcut record
is not a transcript of completed giant cells. Source/runtime checks guard
the pinned effective presentation when querying.

Read the adoption metadata without starting the construction:

```sh
python3 tools/conjecture_d/spectrum.py active
```

`active` reports stored adoption metadata with `verified_on_read: false`;
it does not freshly verify the pinned runtime or mathematical proofs.
See the [adoption record](../../research/conjecture-d/exact-levels/2026-09-15-adopted-spectrum/README.md)
for the instance identity, evidence, and remaining practical limits.

Python callers can use the same public interface:

```python
from tools.conjecture_d.spectrum import active, levels

metadata = active()
result = levels(
    kappa="1/28147497671065600",
    K=17451448556060672,
    m=4,
    epsilon="1/1000000",
    transcript_path="output/conjecture-d/adopted-first-four-transcript.json",
)
```

Binary floating-point inputs are rejected. The adapter writes the optional
transcript; the Python function returns the result instead of writing an
output file. On the command line, exit code 1 and a JSON error indicate
invalid inputs, unavailable pinned dependencies, or failed integrity checks.
Never infer a computed level merely from the existence of a plan or transcript.

## Preserved historical state-prefix commands

The preserved `prefix`, `preflight`, and `replay` commands target the **original lexicographic construction** in
[`torus-spectrum-proof-review.tex`](../../notes/torus-spectrum-proof-review/torus-spectrum-proof-review.tex).
The historical `prefix` command computes an **exact, conditional prefix for one sufficient
parameter regime**, using a mathematical shortcut. It is not a general-purpose
numerical implementation of all the inverse and moment equations.

For these three historical commands, Python 3.10 or newer is sufficient; no third-party packages are required.
Run commands from the repository root.

### Compute the historical supported prefix

```sh
python3 tools/conjecture_d/spectrum.py prefix \
  --parameters tools/conjecture_d/parameters-reference.json \
  --m 100 \
  --output output/conjecture-d/first-100.json
```

The parameter file contains exact values for `K`, `kappa`, `R0`, `R`,
`K_star`, `eta`, and `tau0`. Fractions and decimals must be JSON **strings**;
binary floating-point JSON numbers are rejected. Integers may be JSON numbers.
The current supported regime fixes all the auxiliary constants and kappa to
the values in that file, permits any integer `K` at least its listed value,
and permits `1 <= m <= floor(sqrt(a U))`. The minimum K is approximately
3.93 × 10^29, a sufficient bound rather than a practical minimum.

Queries count **nonvacuum primary states including multiplicity**. The ordering
is `(dimension, absolute spin, spin)`. This chooses scalar states first within
a dimension tie. Descendants are not counted. The returned compressed record
has exact rational `energy`, `dimension`, `h`, and `hbar`, integer `spin=0`,
and `prefix_count=m`. `prefix_count` is **not** the level's full multiplicity.
That multiplicity is unknown and is returned as `null`; a proved lower bound
is recorded separately. The result does not include all states tied at the
last dimension or the first m distinct dimensions.

The shortcut uses the original appendix's lexicographic rule. Sufficient
moment reserve allows reserving m nodes at the left endpoint of the initial
scalar cell. A feasible tuple with these nodes forces the lexicographic
minimum to start with at least those m nodes. Thus the output is

\[
E=b,\quad J=0,\quad \Delta=a+b,\quad h=\bar h=(a+b)/2.
\]

No giant node array or inverse matrix is allocated. The method proves this
prefix without materializing even the first complete cell. See
[`endpoint-reservation.md`](endpoint-reservation.md) for the argument and
the exact qualifications. The output is marked `conditional_exact_prefix`:
it assumes the analytical existence, positivity, and completion results in
the manuscript and frozen research notes. Exact arithmetic checks and file
hash checks do not formally verify those analytical proofs or establish a
full computed counterexample.

### Historical parameters and a finite state-prefix bound

```sh
python3 tools/conjecture_d/spectrum.py preflight \
  --parameters my-parameters.json --m 100
```

This computes the scales, initial degree, number of initial cells, necessary
finite-size checks, and a conditional upper bound on the required cell count.
It does not allocate one entry per spin, cell, or multiplicity.

Here is the bound, conditional on the manuscript's recursion working. Let
`q0=floor(sqrt(2b))+1` and `q=q0+floor((m-1)/24)`. Each axis radius supplies
24 retained theta states; hence the m-th primary has energy at most `q²/2`.
Process all initial cells, then advance each relevant row until its front is
strictly above that energy. Each tail step advances by at least 1/2. The
program sums these worst-case row counts in closed form. This is a cell-count
bound, not an estimate of the cost of constructing one cell.

`prefix` on unsupported parameters returns JSON `status: incomplete`,
`atoms: null`, and exit code 2. It does not substitute truncated arithmetic
series, floating-point moment fits, or a different selector. It also does
not infer inadmissibility from failure to match the one supported preset.

The remaining general computation needs the actual signed reference measure,
finite-band inverse and full exterior correction, cell moments, and a
computable realization of the original integer-mass endpoint and
lexicographically least nodes. The adopted `levels` command above uses the separately identified construction.
It is not substituted into these historical commands.

### Replay externally supplied historical cells

The exact bookkeeping engine can replay rational cell records and check the
strict stopping rule `H > E_m`, where `H` is the smallest row front. It
preserves old atoms, adds collisions with integer multiplicities, enumerates
the retained `6 Theta` lattice with its correct degeneracies, and includes
every dimension tie when returning a replayed prefix.

```sh
python3 tools/conjecture_d/spectrum.py replay \
  --parameters my-parameters.json --cells my-cells.jsonl --m 100 \
  --max-cells 10000 --lattice-pair-limit 1000000
```

Each JSONL record has this schema (all data must be externally supplied):

```json
{"index": 0, "J": 0, "V": "129", "M": 2,
 "atoms": [{"E": "2", "multiplicity": 1},
           {"E": "3", "multiplicity": 1}]}
```

The example is **schema illustration only**, not an actual modular cell.
The engine checks order, endpoint range, support and integer counts. It does
not check the moment equations, the ceiling-of-mass endpoint condition,
lexicographic optimality, or modular corrections. Its output says so even
when the structural stopping test passes. Actual nodes and endpoints need
not be rational; a rational decimal approximation must not be passed off as
an exact cell. A general enclosure-oracle backend is not implemented.

### Historical validation and output statuses

```sh
python3 -m unittest discover -s tools/conjecture_d -p 'test_*.py' -v
```

Tests cover the reservation output contract, exact weights and counts,
rejection outside the supported domain, the lazy schedule, unopened rows,
threshold boundaries, theta degeneracies, atom collisions, input validation,
and the requirement that unresolved data never be reported as a computed
spectrum. Synthetic records only exercise bookkeeping.

The adoption check found two pre-existing frozen endpoint evidence files that
no longer match their manifest. Consequently the current historical suite
has 26 passing tests and 5 failures, and the historical supported `prefix`
fails closed with `incomplete`. The saved pre-adoption entry produces the
same result. Adoption preserves this behavior and does not rewrite evidence
hashes to bypass it; the adopted `levels` entry uses its own pinned sources.
See the [legacy comparison record](../../research/conjecture-d/exact-levels/2026-09-15-adopted-spectrum/legacy-public-entry-checks.json).

Exit code 0 means the selected operation returned its documented result;
it does not mean the whole construction was certified. Code 2 means the
requested prefix is incomplete/unsupported. Code 1 means invalid input or
a resource limit. Always inspect the JSON `status` and qualifications.
