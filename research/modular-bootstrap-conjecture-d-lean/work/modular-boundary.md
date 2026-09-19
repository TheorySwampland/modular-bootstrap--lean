# Modular boundary

[ModularBoundary.lean](../ConjectureD/Analytic/ModularBoundary.lean) proves that the boundary of the actual standard modular fundamental domain has zero hyperbolic volume. It then identifies the restricted measures on the closed and open domains:

```text
volume (ModularGroup.fd \ ModularGroup.fdo) = 0
volume (frontier ModularGroup.fd) = 0
modularMeasure = volume.restrict ModularGroup.fdo
∀ᵐ τ ∂modularMeasure, τ ∈ ModularGroup.fdo
```

The last measure is the same measure previously defined as `volume.restrict ModularGroup.fd`, with mathlib's actual density `dx dy / y²`. The open domain also has the exact area `π/3`.

## Proof

If a point belongs to the closed domain but not the open domain, either its norm is one or its real part is `1/2` or `-1/2`. `coe_fd_sdiff_fdo_subset` proves this inclusion for the actual coercion into `ℂ`.

The unit circle is null by the pinned theorem `Measure.addHaar_sphere`. A vertical line is carried by `Complex.measurableEquivRealProd` to a singleton times the full real line; volume preservation and the product-measure formula prove it null. The finite union is therefore Lebesgue-null. `UpperHalfPlane.volume_eq_lintegral` and `setLIntegral_measure_zero` transfer the nullity to the actual inverse-square-weighted measure.

`fd_ae_eq_fdo` proves almost-everywhere equality of the domain sets. `Measure.restrict_congr_set` then yields equality of measures, rather than just equality of their total areas. The membership and open-area corollaries follow from that equality.

## Interior density

The module additionally proves the assumption-free endpoint

```lean
modularInteriorContinuous_dense :
  Dense {f : ModularHilbert | ∃ g : UpperHalfPlane → ℂ,
    Continuous g ∧ HasCompactSupport g ∧
    tsupport g ⊆ ModularGroup.fdo ∧ f =ᵐ[modularMeasure] g}
```

The proof refines mathlib's `MemLp.induction_dense` argument. For an indicator of a finite-measure set, inner regularity selects a compact subset inside its intersection with the full-measure open domain. A compact closed neighborhood can then be chosen inside the open domain, and the library's continuous Urysohn approximation is supported in that neighborhood. The small discarded measure controls the Lp error. Finite addition preserves compact support inside the open domain, so the Lp induction supplies approximation of every vector. The actual endpoint uses `ae_mem_fdo`; it does not retain a boundary-null premise.

The precise meaning is density in the existing complex `Lp ℂ 2 modularMeasure`, whose norm comes from the actual hyperbolic measure. No smoothness or automorphic condition is imposed on these representative functions.

## Library search

Before implementation, local search inspected the actual declarations in the pinned mathlib files `Measure/Lebesgue/EqHaar.lean`, `Measure/Lebesgue/Complex.lean`, `Measure/Prod.lean`, `Measure/Restrict.lean`, `OuterMeasure/AE.lean`, and `Integral/Lebesgue/Basic.lean`. The [official EqHaar documentation](https://leanprover-community.github.io/mathlib4_docs/Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.html#MeasureTheory.Measure.addHaar_sphere) confirms the available Haar sphere-null theorem. Its assumptions are instantiated by ordinary complex Lebesgue volume; no boundary-null premise is introduced.

## Scope

This result justifies ignoring side identifications in the underlying `L²` measure classes. It does not identify the modular Laplacian or its energy form with an arbitrary Dirichlet/Neumann operator on the open region. The eventual energy-form core must still express automorphic compatibility, and its closedness and spectral properties remain separate obligations.

## Verification

The command

```sh
lake build ConjectureD.Analytic.ModularBoundary
```

completed with exit `0` using Lean `4.34.0` and pinned mathlib `5ed2965256430c3649e86755f9576b54eca72435`. The module contains ordinary kernel-checked proofs without new axioms. The final integration audit remains responsible for the complete source manifest and clean build.
