# Brouwer port

## Status

The pinned Brouwer candidate was ported and kernel checked against the unit's Lean 4.34.0 and mathlib `5ed2965256430c3649e86755f9576b54eca72435`. The verified five-file closure is [vendored in the project](../vendor/fixed-point/README.md), and [the fixed-point correction lemma](../ConjectureD/Quadrature/FixedPoint.lean) applies it. The source and scratch evidence below record the historical port; the archived project's later verification is described in [STATE.md](STATE.md). This theorem does not supply a continuous quadrature map or prove C4 by itself.

The historical scratch checkout was `/tmp/conjecture-d-fixedpoint-probe`; the hashes below identify the tested proof sources, which are retained in the vendor directory. Project adoption and its build audit were separate from this probe.

## Source

Upstream is [harfe/fixed-point-theorems-lean4 at `770940ddf9878cf61952ed53d910b92bca841838`](https://github.com/harfe/fixed-point-theorems-lean4/tree/770940ddf9878cf61952ed53d910b92bca841838). Its authoritative toolchain and dependency configuration use Lean/mathlib 4.32. The source manifest's Brouwer blob `7384d5b7fcbe476d461e02544a964d249a477eb9` matches the checkout. The theorem file is unchanged by this port.

The minimal upstream source closure is five files: `brouwer` imports `apply_cubical_sperner` and `convex_homeos`; `apply_cubical_sperner` imports `cubical_sperner`; `cubical_sperner` imports `cubical_sperner_prep`. The `kakutani` module and umbrella module are unnecessary for this import.

All paths in the table are relative to the upstream checkout. SHA-256 values describe the final tested port, not an intermediate failed attempt.

| File | Original Git blob SHA-1 | Tested source SHA-256 |
|---|---|---|
| `FixedPointTheorems/brouwer.lean` | `7384d5b7fcbe476d461e02544a964d249a477eb9` | `b014d761a559abbb87eebe4299191571c85de37f2d967ef0ee16e1ec2148d7de` |
| `FixedPointTheorems/apply_cubical_sperner.lean` | `ffbbbcd1c1c66c6ae8956ac7d8de1e3c311b38fc` | `d059b34aa7ad20cd07020eed07fa7a217f67fe7c2c6324e94345ab85d68b50ee` |
| `FixedPointTheorems/cubical_sperner.lean` | `0380c46b9fa683ed06ae091692ee7f4caa6ce167` | `de561de66944d82f165e3314c0b508a13fefeb313d1a58a919cfa6983b787254` |
| `FixedPointTheorems/cubical_sperner_prep.lean` | `243b3dbbeb52b883bfbc85e4ae9adfd44558feb5` | `e48efd489afd88a7c32b1d96377f8e1744967f218f5bca6fc6fcd939c1243e33` |
| `FixedPointTheorems/convex_homeos.lean` | `944544a81b1282f3de164cdb7332d8727d8cc6f2` | `c9ee9d5b6ce22a8d84d1b391f7a77de2e12a5a13c5cb12f723b61e287436269a` |
| `LICENSE` | `5c0d13a10ee9d860d8fd71c02880d986df549b95` | `4a13a0903dfd7cde7c8558f9cf263c0a13cabc86a34a2a43410cbed517034dbf` |

The upstream license is MIT, copyright 2026 harfe. Any vendored copy must preserve the complete `LICENSE` notice. The comments crediting Kuhn's cubical Sperner argument remain in the files. No separate upstream NOTICE exists.

## Patch

[brouwer-port.patch](brouwer-port.patch) changes only `cubical_sperner_prep.lean` and `cubical_sperner.lean`, with 16 inserted and 11 deleted lines. Its SHA-256 is `85aed369418db3df86c2408444e981cd65ff87dade74eed3d14161398bca222b`.

* Two finite counting definitions already using classical decidability are marked `noncomputable`.
* A fragile constructor/cardinality rewrite is replaced by equality of `Fin.val` and a scoped cardinality rewrite.
* Dependent indices definitionally equal to the child cube dimension are made explicit with `change`; finite-set membership is then simplified at the explicit type.

No mathematical definition body, theorem statement, proof hypothesis, axiom, or evaluation mechanism was changed. `noncomputable` affects executable code generation, not the logical meaning of the definitions. The patch was reapplied to fresh files extracted from the pinned Git objects; `git apply --check` and application both exited 0, and the resulting files matched the tested scratch files byte for byte.

## Type

The following is the compact output of `#check @brouwer_fixed_point` from the built environment, with universe and full-name printing enabled. The [audit output](brouwer-port.audit.txt) also contains the fully explicit instance-expanded type.

```text
@brouwer_fixed_point.{u_1} : ∀ {V : Type u_1} [inst : NormedAddCommGroup.{u_1} V] [inst_1 : NormedSpace.{0, u_1} ℝ V]
  [FiniteDimensional.{0, u_1} ℝ V] (s : Set.{u_1} V),
  Convex.{0, u_1} ℝ s →
    IsCompact.{u_1} s → Set.Nonempty.{u_1} s → ∀ (f : ContinuousMap.{u_1, u_1} ↑s ↑s), ∃ x, Eq.{u_1 + 1} (f x) x
```

Thus the theorem concerns every continuous self-map of a nonempty compact convex subset of a finite-dimensional real normed vector space. `↑s` is the subtype of elements of `s`, and `ContinuousMap ↑s ↑s` is mathlib's bundled continuous self-map with the inherited subtype topology. There is no additional existence hypothesis or unlisted mathematical input.

## Verification

On 2026-09-19, the scratch `.lake/build` directory was moved aside and `lake build FixedPointTheorems.brouwer` rebuilt all five external source modules. Matching shared mathlib artifacts were reused from `/Users/Reiko/.local/share/lean/mathlib/v4.34.0`; no old external project artifacts were reused. The command exited 0, with 3129 jobs in the build graph. The [build log](brouwer-port.build.log) records the five fresh module builds. Existing deprecation and style warnings remain.

`lake env lean BrouwerAudit.lean` then exited 0. The transitive axiom closures of `brouwer_fixed_point`, `brouwer_fixed_point_isFixedPt`, `brouwer_fixedPoints_nonempty`, `fixed_point_unit_cube`, and `homeo_unit_cube_of_convex_compact` each contain exactly `propext`, `Classical.choice`, and `Quot.sound`. The audit rejects a `sorryAx`-based or additional-axiom proof by inspection of the actual compiled closure. Source inspection of the five-file upstream closure also found no `sorry`, `admit`, custom axiom, unsafe declaration, native evaluation, or custom elaborator.

| Artifact | SHA-256 |
|---|---|
| `brouwer-port.audit.txt` | `2ac37a5e944a48d505ce0d7bd4a3bf17116b27266b5fdd05dfce09f63f01c55f` |
| `brouwer-port.build.log` | `ab4b2cbb101d416728e3d0831f040bf118cfadbe5919cc5bfb00ee26cb05ca53` |

## Reproduction

To recreate the source, clone the pinned upstream repository into a fresh `<checkout>` and apply the patch from `<unit>`:

```sh
git clone https://github.com/harfe/fixed-point-theorems-lean4.git <checkout>
git -C <checkout> checkout 770940ddf9878cf61952ed53d910b92bca841838
git -C <checkout> apply <unit>/work/brouwer-port.patch
```

In that checkout, set `lean-toolchain` to `leanprover/lean4:v4.34.0` and the mathlib requirement's `rev` in `lakefile.toml` to `5ed2965256430c3649e86755f9576b54eca72435`. Run `lake update` to regenerate the dependency manifest, or supply the unit's matching dependency manifest and local `.lake/package-overrides.json` if reusing the same shared checkouts. The successful probe used those shared overrides, whose mathlib path and identity are recorded above.

Save the following as `BrouwerAudit.lean` in the scratch checkout:

```lean
import FixedPointTheorems.brouwer
set_option pp.universes true
set_option pp.fullNames true
#check @brouwer_fixed_point
set_option pp.explicit true
#check @brouwer_fixed_point
#print axioms brouwer_fixed_point
#print axioms brouwer_fixed_point_isFixedPt
#print axioms brouwer_fixedPoints_nonempty
#print axioms fixed_point_unit_cube
#print axioms homeo_unit_cube_of_convex_compact
```

Run these commands from that checkout:

```sh
lake build FixedPointTheorems.brouwer
lake env lean BrouwerAudit.lean
```

The project retains the five-file closure, license, exact source hashes and patch. Its historical verifier checked upstream Git identity and patch reproduction as well as builds and axiom closure; that tooling is now retained in [Git history](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/b2d17308fda1d8f83c4ea431cf5262a1d7ee895d/research/modular-bootstrap-conjecture-d-lean/script/verify.py). The port alone does not complete the finite-moment or prescribed-count quadrature construction.
