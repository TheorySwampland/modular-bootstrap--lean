# Modular seam energy

The actual smooth automorphic core now has a uniform local energy bound on
every compact upper-half-plane neighborhood, including neighborhoods crossing
the side and circular seams of the chosen fundamental domain:

```lean
ModularGradient.exists_compact_graphEnergy_bound
  {K : Set UpperHalfPlane} (hK : IsCompact K) :
  ∃ N : ℕ, ∀ F : ModularGradient.smoothCore,
    IntegrableOn
      (fun τ => ‖F.val τ‖ ^ 2 + ModularGradient.frameEnergy F.val τ)
      K volume ∧
    (∫ τ in K, ‖F.val τ‖ ^ 2 + ModularGradient.frameEnergy F.val τ) ≤
      (N : ℝ) *
        (‖ModularGradient.value F‖ ^ 2 + ‖ModularGradient.coreGradient F‖ ^ 2)
```

Here `volume : Measure UpperHalfPlane` is the actual unnormalized hyperbolic
measure `dx dy / y²`. The constant `N` depends only on the compact set,
before any core function is selected. Separate endpoints
`exists_compact_valueEnergy_bound` and `exists_compact_frameEnergy_bound`
give the corresponding individual estimates. This task does not assert
compactness or transfer the bound to the completed form domain.

## Derivative

`ModularSeamLinear.lean` proves the conformal identity for any continuous
real-linear map `L : ℂ →L[ℝ] ℂ`:

```lean
‖L q‖ ^ 2 + ‖L (q * Complex.I)‖ ^ 2 =
  ‖q‖ ^ 2 * (‖L 1‖ ^ 2 + ‖L Complex.I‖ ^ 2)
```

It requires neither complex linearity nor a nonzero conformal factor.

`ModularSeamEnergy.lean` specializes Mathlib's actual real derivative of the
modular action and differentiates the literal automorphy identity on an open
upper-half-plane neighborhood. With `q = 1 / (cτ+d)²`, it proves
`DF(τ)v = DF(γτ)(qv)`. Thus the Euclidean derivative energy at `τ` equals
`|q|²` times that at `γτ`. Combining the exact height identity
`Im(γτ) = Im(τ) / |cτ+d|²` gives

```lean
frameEnergy F.val (γ • τ) = frameEnergy F.val τ
```

for every `γ : SL(2, ℤ)` and every `τ : UpperHalfPlane`. The definition is
`|y ∂x F|² + |y ∂y F|²`; the individual components can rotate and are not
asserted invariant. No fundamental-domain interior premise excludes seams.

## Cover

`ModularSeamCover.lean` proves a genuine geometric cover. Every modular
translate satisfies `Im(γτ) ≤ max (Im τ) (1 / Im τ)`. Compactness gives one
uniform height bound. Every point can be moved into the closed fundamental
domain, and its reduced representative therefore lies in one fixed compact
truncation. Proper discontinuity makes the set of translates of that compact
truncation meeting `K` finite. The resulting endpoint is

```lean
exists_finite_modular_truncated_cover (hK : IsCompact K) :
  ∃ H : ℝ, ∃ Γ : Finset SL(2, ℤ),
    K ⊆ ⋃ γ ∈ Γ, (γ • ·) '' ModularGroup.truncatedFundamentalDomain H
```

`exists_finite_modular_fd_cover` gives the corresponding finite cover by
closed `fd` translates. The proof never replaces them by `fdo` interiors.
The inverse of the reducing matrix supplies the covering translate.

The height-bound proof adapts the final estimate of
`ModularGroup.exists_bound_of_invariant_of_isBigO` in
`Mathlib/NumberTheory/ModularForms/Bounds.lean`, pinned at
`5ed2965256430c3649e86755f9576b54eca72435`. The new file retains David
Loeffler's original copyright and Apache 2.0 attribution, identifies the
adaptation, and links the pinned licence. No new dependency is introduced.

## Measure

`ModularSeamMeasure.lean` specializes Mathlib's preservation of actual
hyperbolic volume. For every invariant function integrable on the chosen
fundamental domain it transfers ordinary integrability to each translated
closed tile. For the actual frame energy it proves

```lean
IntegrableOn (frameEnergy F.val) (γ • ModularGroup.fd) volume

(∫ τ in γ • ModularGroup.fd, frameEnergy F.val τ) =
  ‖coreGradient F‖ ^ 2
```

The value energy similarly has integral `‖value F‖²`. These Hilbert norms use
the same `modularMeasure`, of area `π/3`; no probability normalization factor
is introduced.

`ModularSeamCompact.lean` first proves integrability on the finite union of
closed tiles and restricts it to `K`. It uses subadditivity of nonnegative
extended integrals and then extracts the ordinary integral estimate. All
overlaps are permitted. In particular, matrices `γ` and `-γ` may duplicate
a tile and only enlarge the cardinality bound. No false disjointness or
interior-coverage premise is used; exact accounting of null boundaries is
unnecessary for this upper bound.

The generic `exists_modular_compact_integral_bound` supplies the same uniform
bound for every nonnegative invariant integrable function. Its application
to actual value and full frame energy proves the graph-energy estimate.

## Coordinate

The two subsequent modules transfer this bound to ordinary Euclidean area.
`ModularSeamCoordinateMeasure.lean` proves the exact pushforward of full
hyperbolic volume restricted to `UpperHalfPlane.coe ⁻¹' K`:

```lean
Measure.map UpperHalfPlane.coe
  ((volume : Measure UpperHalfPlane).restrict (UpperHalfPlane.coe ⁻¹' K)) =
  Dirichlet.localHyperbolicMeasure K
```

Only positive height on `K` is needed. For measurable `K`, multiplication by
`y²` gives both the integral identity and a genuine integrability equivalence
with ordinary area on `K`. This concerns full upper-half-plane volume and
does not restrict to the chosen fundamental domain or discard seams.

`ModularSeamCoordinate.lean` applies the compact graph bound to the compact
upper-half-plane preimage of `K`. It chooses a constant `B ≥ 1` bounding
height squared on that set. Pointwise,

`y² (|F|² + |∂xF|² + |∂yF|²) ≤ B (|F|² + frameEnergy F)`.

The earlier graph bound and the measure cancellation give the explicit
ordinary coordinate endpoint

```lean
ModularGradient.exists_compact_euclidean_graphEnergy_bound
  {K : Set ℂ} (hK : IsCompact K) (hKU : K ⊆ upperHalfPlaneSet) :
  ∃ C : ℝ, 0 < C ∧ ∀ F : ModularGradient.smoothCore,
    IntegrableOn
      (fun z => ‖F.val z‖ ^ 2 + ‖fderiv ℝ F.val z 1‖ ^ 2 +
        ‖fderiv ℝ F.val z Complex.I‖ ^ 2) K volume ∧
    (∫ z in K, ‖F.val z‖ ^ 2 + ‖fderiv ℝ F.val z 1‖ ^ 2 +
      ‖fderiv ℝ F.val z Complex.I‖ ^ 2) ≤
      C * (‖ModularGradient.value F‖ ^ 2 +
        ‖ModularGradient.coreGradient F‖ ^ 2)
```

Here `C = B * (N+1)` is strictly positive and independent of `F`. All
ordinary integral convergence is proved, not inferred from a totalized
integral equality. The first five seam modules remain unchanged by this
coordinate extension.

## Interface and verification

The pinned derivative, height, invariant-volume, orbit-reduction, compact
truncation and properly-discontinuous-action APIs were inspected before
construction. `lake build ConjectureD.Analytic.ModularSeamCompact` passed,
checking all five new modules. Principal derivative, cover, measure-transfer
and compact-bound declarations have axiom closures containing only
`propext`, `Classical.choice`, and `Quot.sound`. Independent read-only review
checked derivative orientation, normalization, integral finiteness, genuine
closed-tile coverage, overlap handling and quantifier order.

The subsequent build of `ConjectureD.Analytic.ModularSeamCoordinate` also
passed. Its full-volume transport, integrability equivalence, and weighted
and ordinary coordinate bounds have the same standard axiom closure. These
seven modules provide the seam-safe input to Euclidean cutoff estimates.
Constructing cutoff maps and passing estimates along graph-core
approximation are separate integration steps. No root import,
execution-state file, validation script or commit was changed by this task.
