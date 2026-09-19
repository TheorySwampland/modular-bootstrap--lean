# Truncated modular transport

The actual Euclidean `L²` space on the closed truncated fundamental domain
now has a concrete bounded transport into `ModularHilbert`:

```lean
ModularGradient.modularTruncatedTransport (H : ℝ) :
  ModularGradient.ModularTruncatedSource H →L[ℂ] ModularHilbert

ModularGradient.modularTruncatedTransport_norm_le_two (H : ℝ) :
  ‖ModularGradient.modularTruncatedTransport H‖ ≤ 2
```

The definition composes internally proved extension by zero, actual bounded
change of measure, and the existing coordinate unitary. It has no assumed
transport or norm-comparison premise.

## Target

`ModularTruncatedTransportBasic.lean` defines

```lean
modularTruncatedTarget H :=
  UpperHalfPlane.coe '' ModularGroup.truncatedFundamentalDomain H

ModularTruncatedSource H :=
  Lp ℂ 2 (LocalSobolev.restrictedVolume (modularTruncatedTarget H))
```

The target is compact for every real `H`. `restrictedVolume T` is exactly
`volume.comap (Subtype.val : T → ℂ)`, without normalization. The closed
fundamental-domain image contains its seams and the height boundary. For
every upper-half-plane point, membership is exactly
`τ ∈ ModularGroup.fd ∧ τ.im ≤ H`.

## Construction

`ModularTruncatedTransportZero.lean` constructs a complex-linear isometry
from `Lp ℂ 2 (restrictedVolume T)` to `Lp ℂ 2 volume` for every compact
complex set `T`. Its representative is
`Function.extend Subtype.val u 0`. The proof uses the actual subtype
pushforward, proves finite `eLpNorm` before forming the ambient `Lp` class,
and transports source almost-everywhere identities to the plane. Thus
extension of `LocalSobolev.restrictedLp T f hf` is the literal indicator
`T.indicator f` almost everywhere in ordinary area.

`ModularTruncatedTransportWeight.lean` proves the global comparison

```lean
modularCoordinateMeasure ≤ (4 : ℝ≥0∞) • (volume : Measure ℂ)
```

The actual fundamental domain has height greater than one half, so its
coordinate density `1/y²` is at most four. Mathlib's proved bounded
`LpToLpOfMeasureLeSMul` supplies the real-linear change of measure, and
representative identities prove that it is complex linear. The bound is
exactly the square root of four, namely two. No modular-area or probability
normalization factor is introduced.

`ModularTruncatedTransport.lean` composes that map with extension by zero
and `modularCoordinateEquiv`. In addition to its general extension-by-zero
representative, the completed transport satisfies

```lean
modularTruncatedTransport_restrictedLp_ae
  (H : ℝ) (f : ℂ → ℂ) (hf : Continuous f) :
  modularTruncatedTransport H
    (LocalSobolev.restrictedLp (modularTruncatedTarget H) f hf)
      =ᵐ[modularMeasure]
        {τ : UpperHalfPlane | τ.im ≤ H}.indicator (fun τ => f τ)
```

No global Euclidean or modular `MemLp` premise is needed for `f`; its
continuous restriction to the compact source already has finite norm.
Outside the chosen fundamental domain the transported coordinate measure
vanishes. On that domain, the compact source indicator is precisely the
height indicator. Existing null-boundary facts justify the resulting AE
identity without discarding any points from the compact source definition.

All statements allow arbitrary real `H`, including empty truncated targets.
The fixed bound two remains valid in those cases.

## Integration and verification

For a smooth cutoff equal to one on `modularTruncatedTarget H`, the proved
representative identity identifies the transport of its Euclidean cutoff
with the actual modular low-height restriction on the smooth core. The
separate compact-restriction construction can then use dense core
agreement and composition with this bounded map. This task supplies the
transport, not an assumed compactness result.

Pinned subtype pushforward, `eLpNorm`, and bounded measure-change APIs were
searched before implementation. All four new modules build under the
current pin; the aggregate target completed successfully with 3205 jobs.
Principal definitions, representative identities and norm bounds use only
`propext`, `Classical.choice`, and `Quot.sound`. Exact source/target types and
measure definitions were printed in the targeted audit. Independent review
checked the zero-extension construction and the transport normalization and
scope.

No root import, execution-state file, validation script, dependency manifest
or commit was changed by this bounded task.
