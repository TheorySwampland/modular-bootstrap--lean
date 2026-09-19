# Modular periodization

## Result

[ModularPeriodization.lean](../ConjectureD/Analytic/ModularPeriodization.lean) defines the literal sum `modularPeriodization φ z := (1/2 : ℂ) * ∑' γ : SL(2,ℤ), φ (rawModularAction γ z)`. For a globally real-smooth complex-valued seed with compact support contained in `modularInterior`, the sum is real-smooth on the whole upper half-plane, invariant under the full integer modular group, and equals the original seed at every point of the closed fundamental domain.

[ModularPeriodizationDensity.lean](../ConjectureD/Analytic/ModularPeriodizationDensity.lean) constructs `ModularGradient.periodizedCore` in the actual smooth automorphic finite-energy core. Its value and both hyperbolic frame derivatives belong to the actual modular `L²` space. The unconditional endpoints `value_dense_range`, `gradient_dense_domain`, and `closedGradient_dense_domain` prove density in `ModularHilbert`.

## Proof

The pinned proper-action and modular fundamental-domain APIs are used on the actual `SL(2,ℤ)` action. [ModularPeriodizationLocal.lean](../ConjectureD/Analytic/ModularPeriodizationLocal.lean) proves that the full group, including its finite central kernel, acts properly discontinuously and that the pullbacks of a compact interior support form a locally finite family. Around every upper-half-plane point this reduces the infinite sum to a fixed finite sum. [ModularPeriodizationAction.lean](../ConjectureD/Analytic/ModularPeriodizationAction.lean) verifies that the raw fractional-linear formula is the literal modular action and proves its real smoothness wherever the imaginary part is positive.

Right multiplication reindexes the sum and proves automorphy. The fundamental-domain uniqueness theorem forces every nonzero summand above a closed-domain point to come from `I` or `-I`. These two matrices have identical action, so the normalization `1/2` gives exact agreement with the seed, including at the boundary.

[ModularPeriodizationLp.lean](../ConjectureD/Analytic/ModularPeriodizationLp.lean) proves actual `L²` membership of compact smooth tests and their weighted directional derivatives. Exact interior agreement supplies equality of derivative germs, and the already proved boundary-null theorem transfers these facts to the periodized function. Density then follows from `localTestSpan_dense` through the actual coordinate unitary `modularCoordinateEquiv`: every interior test generator is the value of a periodized core function.

## Scope

The core is the existing space of all smooth automorphic functions with finite value and gradient norms, and already contains constants. Interior tests are used only to prove density of that core in the ambient `L²` norm. No claim of graph-norm density of interior zero extensions is made, and no artificial Dirichlet condition is imposed at the modular seams. This construction proves dense definition of the actual gradient; spectral continuation, cusp gluing, and resolvent estimates remain separate obligations.

## Verification

`lake build ConjectureD.Analytic.ModularPeriodizationDensity` checks the periodization and actual domain-density endpoints against the pinned dependencies. The build passed. A combined `#print axioms` audit of all 30 source declarations in the Action, Lp, Periodization, and Density modules, including the private central-matrix inequality, found only `propext`, `Classical.choice`, and `Quot.sound`. No new axioms, `sorry`, or native evaluation are used.
