# Scalar cusp source

The four source modules construct the actual collar-to-modular source embedding

```lean
cuspGreenSourceEmbedding (T : ℝ) :
  Lp ℂ 2 (cuspGreenCollarMeasure 0 T) →ₗᵢ[ℂ] ModularHilbert
```

All public declarations are in `ConjectureD.Analytic`. The top import is
`ConjectureD.Analytic.CuspGreenSourceEmbedding`.

## Construction

`CuspGreenSourceLift.lean` starts with a globally smooth compact complex profile
`f : ℝ → ℂ` whose topological support lies in `Ioi 0`. Its literal lift is
`cuspLift f y = Real.sqrt y • f (Real.log y)`. The support lies in the compact
set `Real.exp '' tsupport f`, and strictly above height one. Smoothness holds
at every real height, including the region where the lifted function is
locally zero. The source is the actual modular core value
`value (cuspProfileCore (cuspLift f) ...)`.

Its modular squared norm is the ordinary integral of `‖f t‖²` on `Ioi 0`.
Actual integrability is proved. If `tsupport f ⊆ Ioo 0 T`, this is exactly the
norm of `cuspGreenCollarSource 0 T f hf.continuous` in the literal,
unnormalized collar Lebesgue measure. The endpoint and exterior values vanish
under that support hypothesis.

`CuspGreenSmoothSourceDensity.lean` proves that the complex span of real smooth
compact interior sources is dense in the actual collar L² space, using test
separation. `CuspGreenSourceSpace.lean` defines the complex submodule of
smooth compact functions supported in `Ioo 0 T`. Its property order is
smoothness `.1`, compact support `.2.1`, and support inclusion `.2.2`.
The actual collar restriction is complex linear by its AE representatives;
the real test family lies in its range, so that range is dense.

`CuspGreenSourceEmbedding.lean` proves complex linearity and exact norm equality
for the modular source on this smooth submodule. The pinned
`LinearMap.extendOfIsometry` then extends it along the proved dense restriction
into the complete modular Hilbert space. Density, norm equality, and
injectivity are proved rather than supplied as new assumptions.

## Endpoint

- `cuspGreenSourceEmbedding_smooth` gives exact agreement with the literal
  modular core source for every smooth compact interior profile.
- `cuspGreenSourceEmbedding_smooth_ae` identifies its clipped square-root/log
  representative on those sources.
- `cuspGreenSourceEmbedding_norm` and `_injective` apply to every actual collar
  L² equivalence class.
- `cuspGreenSourceRestriction_denseRange` is the actual density input;
  `cuspGreenCollarOperator_ext_smoothSource` allows bounded source operators
  to be compared on the dense smooth family.

These statements hold for every real `T`. Empty or degenerate collars have
zero L² domain; no assertion of operator norm exactly one is made.

## Verification

Promotion in the cycle based at `47d4143` used the preserved
`.lake/scalar-gluing-next/manifest.json`. All four original SHA256 values were
checked before writing the new project files:

| Preserved file | SHA256 |
| --- | --- |
| `CuspGreenSourceLift.lean` | `bb3432719fe430f0c392c298a2b397272c1cb420856ea89c433032ecda3322c9` |
| `CuspGreenSourceSpace.lean` | `6ead6ab0a89e1945245cd0877a6b4163c479b90f811b9e3cb605b2ef84a1944a` |
| `CuspGreenSourceEmbedding.lean` | `d8da2215eb6c329d85bb4268de72c69774ffb16876f93929cafa004a80207f30` |
| `CuspGreenSmoothSourceDensity.lean` | `677627ae6c67ebcc3a9c8d677ee96335d2bd061cae50caae161dcb5ca2f60308` |

Promotion changed only project imports, the former `Scratch` namespace, and
inline audit commands. The top target `CuspGreenSourceEmbedding` built without
warnings using the pinned package overrides. A focused audit checked the
types and axiom closures of all 35 public declarations; every closure uses
only `propext`, `Classical.choice`, and `Quot.sound`. Local evidence is
`.lake/CuspGreenSourcePromotionAudit.lean` and its `.log`. The source scan
found no `sorry`, `admit`, added axiom, native evaluation, residual scratch
namespace, or inline audit command. Independent read-only scope review passed.

## Scope

This result establishes the actual source embedding. The literal AE formula
here is proved on the dense smooth source family. An arbitrary-source AE
formula, response identification with the Green integral, modular resolvent
intertwining, and parameter continuation are separate obligations.
