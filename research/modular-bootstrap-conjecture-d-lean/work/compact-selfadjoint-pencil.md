# Compact selfadjoint pencil meromorphy

The generic meromorphic step is now proved in [CompactSelfAdjointPencil.lean](../ConjectureD/Analytic/CompactSelfAdjointPencil.lean). Its actual endpoint is

```text
meromorphic_inverse_compactSelfAdjointPencil
  (R : H →L[ℂ] H)
  (hcompact : IsCompactOperator R)
  (hself : IsSelfAdjoint R) :
  Meromorphic (fun z : ℂ => Ring.inverse (compactSelfAdjointPencil R z))
```

The ambient assumptions are exactly a complete complex Hilbert space. The pencil is the actual operator `1 - (z + 1) • R`. No positivity, norm bound, injectivity, range density, spectral isolation, pre-existing meromorphic inverse, or analytic oracle is assumed.

## Construction

`CompactSelfAdjointPencilProjection` defines the actual orthogonal eigenspace projection `P = pencilEigenProjection R μ`. It proves `RP = PR = μP`, idempotence, and the complementary projection identities. For `K = R(1-P)` and `μ ≠ 0`, a fixed-vector argument followed by pinned mathlib's compact Fredholm alternative proves actual invertibility of `1 - μ⁻¹ K`. The eigenspace projection and every scalar multiple have finite-dimensional range.

`CompactSelfAdjointPencilAlgebra` proves both inverse products in an arbitrary complex algebra. If `1-aK` is a unit and `1-aμ ≠ 0`, the actual inverse of `1-aR` is

\[
(1-a\mu)^{-1}P+(1-aK)^{-1}(1-P).
\]

The main module takes `μ=(z₀+1)⁻¹` for `z₀ ≠ -1`. The deflated inverse is analytic near `z₀`, and the actual inverse agrees on a punctured neighborhood with

\[
(z-z_0)^{-1}C_{z_0}+A_{z_0}(z),\qquad
C_{z_0}=-(z_0+1)P.
\]

`pencilRegularPart_analyticAt` proves analyticity of the displayed regular part. `inverse_compactSelfAdjointPencil_eventuallyEq` proves the punctured equality. `pencilPoleCoefficient_finiteDimensional_range` proves that `C` has finite-dimensional range. `inverse_compactSelfAdjointPencil_residue_tendsto` proves the limit of `(z-z₀) • inverse Q(z)` to `C` in the operator-norm topology. Thus singularities are at most simple poles with finite-rank polar coefficient; the coefficient can vanish.

At `z₀=-1`, the pencil is the identity, so ordinary analytic inversion applies. `MeromorphicAt.congr` transfers the punctured decomposition to the totalized `Ring.inverse` without treating its value at a pole as a removable value.

## Interface

`CompactSelfAdjointPencilBasic` supplies the pencil, its value at minus one, its analyticity, and analyticity of its inverse at an actual unit parameter. `CompactSelfAdjointPencilRegular` proves

```text
IsUnit (compactSelfAdjointPencil R z) ↔ (z + 1)⁻¹ ∉ spectrum ℂ R
```

for `z ≠ -1`, and neighborhood persistence of actual invertibility. The main module imports the complete five-file closure. These interfaces are available for the actual constrained cusp source family `S.comp (Ring.inverse Q(z))`.

This is genuine meromorphy across singular parameters of a fixed compact selfadjoint pencil. The actual cusp weak-equation specialization is implemented separately in [CuspMeanZeroMeromorphic.lean](../ConjectureD/Analytic/CuspMeanZeroMeromorphic.lean). Full modular gluing remains a further step: the generic pencil result does not identify boundary traces, a full modular resolvent, threshold regularity, or a pretrace kernel.

## Verification

All five project modules build against the pinned Lean 4.34.0/mathlib environment. The final command `lake build ConjectureD.Analytic.CompactSelfAdjointPencil` exited 0 (2750 jobs; final module 2.1 seconds), without warnings or heartbeat overrides. A separate actual-import audit checked the complete types and transitive axioms of all 32 public declarations: `/tmp/CompactSelfAdjointPencilAudit.lean` and `/tmp/CompactSelfAdjointPencilAudit.log`, exit 0. Only `propext`, `Classical.choice`, and `Quot.sound` occur.

Only pinned mathlib was used. No external spectral-isolation source was adopted and no dependency lock changed. The clean whole-unit audit remains the integration check.
