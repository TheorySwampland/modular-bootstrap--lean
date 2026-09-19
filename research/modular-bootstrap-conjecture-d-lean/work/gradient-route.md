# Route through the actual modular gradient

The concrete modular gradient, its dense smooth automorphic core, genuine graph closure and nonnegative selfadjoint Laplacian are now proved. [The implementation note](modular-laplacian.md) records the actual definitions, normalization and operator domain. This closes the form-realization stage described by the earlier version of this route.

## Local ingredient

[GradientLocalIBP.lean](../ConjectureD/Analytic/GradientLocalIBP.lean) proves ordinary real-Fréchet integration by parts on an open complex-plane region. Its actual product integrability follows from local smoothness and compact test support. The pinned library supplies the multidimensional integration theorem; no extension across the real axis is required.

[GradientLocalHyperbolic.lean](../ConjectureD/Analytic/GradientLocalHyperbolic.lean) proves cancellation of the hyperbolic density against the scaled frame tests. The actual pairing is between the directional gradient `y ∂v F`, the test `y φ`, and divergence `−y² ∂v φ`. For arbitrary frame components the vertical formal divergence has a zeroth-order term; the chosen scaled test cancels it, so it is not silently omitted.

[GradientLocalDensity.lean](../ConjectureD/Analytic/GradientLocalDensity.lean) proves separation by compact interior smooth real tests and density of their complex span. A continuous nonvanishing local weight is allowed without a global bound. These theorems use the pinned distribution-uniqueness theorem and actual local integrability.

## Concrete realization

* `ModularCoordinate` proves the literal pushforward measure identity, actual `L²` isometric equivalence, and continuous-representative derivative descent.
* `ModularGradientCore` defines real smooth invariant raw functions with actual finite value and gradient energy, then the quotient partial gradient. The codomain has the Hilbert sum norm. Constants are included.
* `ModularGradientTest` proves the actual Hilbert test identity and test separation. Real tests avoid any informal interchange of conjugation and differentiation.
* `ModularGradientClosed` extends the identities to the topological graph closure and proves its vertical part zero. Thus closability is proved directly. A separately bundled formal-adjoint partial map is unnecessary for this argument.
* [Automorphic periodization](modular-periodization.md) supplies ambient core density. The full `SL(2,ℤ)` sum has normalization one half, agrees with the seed on the entire closed fundamental domain, and has locally finite smooth germs. Both derivative `L²` conditions are discharged.
* `ModularResolvent` and `ModularLaplacian` construct the actual complete energy form, unique weak solution, nonnegative selfadjoint operator and both inverse identities for its shift by one.

The core consists of full smooth finite-energy automorphic functions. Interior tests witness density and integration by parts; the operator is not obtained by closing bare zero extensions with artificial Dirichlet conditions at modular seams.

## Next stage

[ModularGradientDistribution](gradient-distribution.md) proves that every closed-gradient vector has locally Lebesgue-integrable coordinate representatives and Euclidean weak derivatives equal to its frame components divided by height. This is the concrete input for local regularity and compactness.

[Weak-gradient constancy](weak-gradient-constant.md) now proves `ker closedGradient = constants` on the connected interior. The [actual Laplacian application](modular-laplacian-pde.md) identifies its one-dimensional zero eigenspace and range closure, and proves the local weak PDE on the full operator domain. [Genuine smooth Euclidean Rellich compactness](local-sobolev-compact.md) is now proved from constructed compact mollifier operators and uniform error estimates. Applying it to the completed modular graph domain still needs cutoff and graph-core transfers. Compactness across the identified fundamental-domain edges needs actual seam charts; measure-zero boundaries alone do not supply it.

The [nonzero-mode cusp tail estimate](cusp-horizontal-poincare.md) is now proved for the actual smooth core; its extension to the completed domain remains. Subsequent obligations are trace and Green identities, rank-one gluing, continuation through the continuous spectrum, threshold exclusion and spectral/pretrace normalization. The actual shifted inverse at spectral parameter `−1` is not that continuation.

## Verification

The new concrete modules compile against the pinned Lean/mathlib environment. Independent reviews found no defect in coordinate normalization, quotient descent, graph closability, periodization or operator realization. The full unit audit records the authoritative source hashes, complete declarations and axiom closures. See [the execution state](STATE.md) for its current result.
