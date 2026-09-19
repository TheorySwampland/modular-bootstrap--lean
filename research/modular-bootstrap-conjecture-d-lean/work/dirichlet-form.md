# Dirichlet form realization

The new form infrastructure constructs an actual nonnegative self-adjoint operator from a complete form embedding, and then derives that embedding from the graph of a densely defined closed gradient. For a closed gradient `D`, the resulting operator has exactly the domain and value of `D.adjoint ∘ D`. A further wrapper starts with a genuinely closable gradient core and applies the construction to its graph closure. The [concrete modular implementation](modular-laplacian.md) now discharges these gradient, closability and density hypotheses and constructs its actual operator.

The source is X, `app:spectral-resolution`, at pinned commit `09655955244e982cae6344d1ccfdc423b6e14277`, TeX blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`. Its variational construction completes the automorphic Dirichlet domain in the energy-plus-mass norm, minimizes the shifted quadratic, and defines the Laplacian from the inverse weak resolvent. The checked infrastructure implements those functional-analytic steps; the actual automorphic form domain is now supplied by the modular implementation.

## Library boundary

Pinned mathlib's `Mathlib.Analysis.InnerProductSpace.LaxMilgram` treats real bilinear forms. Searches of the pinned inner-product, operator, and topology modules found no existing representation theorem from a closed nonnegative complex form to an unbounded self-adjoint operator. The implementation instead uses the Hilbert adjoint of the actual complete form embedding. It reuses the checked `ContinuousLinearMap.adjoint`, positive-operator, `LinearPMap.adjoint`, closed-graph, and Hilbert product APIs.

The external Spectra candidate described in [spectral-route.md](spectral-route.md) constructs bounded inverses from already self-adjoint operators. Its inspected declarations did not supply the missing form realization. No Spectra code or new external dependency is imported here. The actual modular operator can now serve as input to that resolvent machinery; no external library has been adopted for this purpose.

## Inverse construction

[DirichletInverse.lean](../ConjectureD/Analytic/DirichletInverse.lean) defines `inverseShift T hT` on the actual range of an injective continuous linear map `T`, with value `T⁻¹u − u`. Its two inverse identities are `inverseShift_apply_range_add` and `inverseShift_image_apply_add`. `inverseShift_isSelfAdjoint` proves self-adjointness from the genuine symmetry and dense range of `T`; `inverseShift_isClosed` then follows.

The adjoint-domain argument is explicit. For an element `u` in the adjoint domain, testing against `T x` proves `T (A.adjoint u + u) = u`. Thus `u` belongs to the original operator domain `range T`, and injectivity identifies the operator values. No unbounded extension or self-adjointness is assumed.

## Complete form domain

[DirichletForm.lean](../ConjectureD/Analytic/DirichletForm.lean) uses complete complex Hilbert spaces `V`, `H` and a continuous map `i : V →L[ℂ] H`. The definitions are

```text
q(u,v) = inner(u,v) − inner(iu,iv),
formSolution(f) = i.adjoint(f),
T = formResolvent = i ∘ i.adjoint,
A = formOperator = T⁻¹ − I on range(T).
```

`formEnergy_add_mass` proves `Re q(u,u) + ‖iu‖² = ‖u‖²`; `formEnergy_nonneg` proves nonnegativity when `‖i‖ ≤ 1`. Thus, when `i` is also injective, `V` describes a genuine closed nonnegative form domain in `H` with its complete shifted form norm.

The principal APIs are:

* `formSolution_weak`, `formSolution_unique`, and `existsUnique_formSolution`: the actual shifted weak equation and its unique solution.
* `formObjective_eq` and `formObjective_minimizer_iff`: the exact source objective `Re q(u,u) + ‖iu‖² − 2 Re inner(f,iu)` has the unique minimizer `i.adjoint f`, by completion of the square.
* `formResolvent_isPositive`, `formResolvent_isSelfAdjoint`, `formResolvent_injective`, `formResolvent_denseRange`, and `formResolvent_norm_le_one`: the weak resolvent's properties, using dense range of `i` for injectivity and dense range, and `‖i‖ ≤ 1` for the norm bound.
* `formOperator_isSelfAdjoint`, `formOperator_isClosed`, `formOperator_dense_domain`, `formOperator_nonnegative`, and `formOperator_apply_resolvent`: an actual self-adjoint nonnegative unbounded operator and `(A+1)T = I`.
* `formOperator_representation`: the operator represents the form on its canonical lifted domain.
* `formOperator_domain_iff` and `formOperator_value_of_weak`: with the explicit additional hypothesis that `i` is injective, `iu` belongs to `dom A` exactly when `q(u,·)` is represented by an ambient vector, and that vector is the value of `A`.

Some algebraic and resolvent helpers deliberately apply even to a noninjective map `i`. In that case the canonical lift lies in the orthogonal complement of `ker i`; the module does not assert that `q` descends to all ambient representatives. The full closed-form interpretation and full domain criterion require injection. The gradient graph construction below proves injection automatically.

## Gradient graph

[GradientGraph.lean](../ConjectureD/Analytic/GradientGraph.lean) constructs `gradientGraph D` as the actual graph of `D` inside the Hilbert product `WithLp 2 (H × G)`. The norm is the Hilbert sum norm, not the usual maximum norm on a product. `gradientGraph_completeSpace` proves completeness from `D.IsClosed` and completeness of `H`, `G`.

The first-coordinate map `gradientEmbedding D` is proved injective, has range exactly `D.domain`, and has operator norm at most one. Its dense range follows from density of `D.domain`. The second-coordinate map `gradientValue D` is proved to equal the actual value of `D` at the first coordinate. `gradientGraph_norm_sq` proves the exact energy-plus-mass norm identity, while `gradient_formEnergy` proves that the preceding abstract form is precisely `inner(Du,Dv)`.

[DirichletGradient.lean](../ConjectureD/Analytic/DirichletGradient.lean) therefore needs only an actual `D : H →ₗ.[ℂ] G`, its closedness, and its dense domain, with complete complex Hilbert spaces `H`, `G`. It does not require an assumed complete form space, resolvent, or self-adjoint operator.

* `closedGradientOperator_isSelfAdjoint`, `closedGradientOperator_isClosed`, `closedGradientOperator_dense_domain`, and `closedGradientOperator_nonnegative` establish the resulting operator's analytic properties.
* `closedGradientOperator_domain_le` puts its domain inside `D.domain`.
* `closedGradientOperator_representation` gives `inner(Au,v) = inner(Du,Dv)` for every `v` in the actual gradient domain.
* `closedGradientOperator_domain_iff` proves, for `u : D.domain`, that `u ∈ dom A` if and only if `D u ∈ dom D.adjoint`.
* `closedGradientOperator_value` proves the literal value `A u = D.adjoint (D u)` under that domain condition.
* `closedGradientOperator_kernel` proves the actual submodule equality `ker A = ker D`; identifying constants with that kernel remains an application task.

## Closable core

[DirichletCore.lean](../ConjectureD/Analytic/DirichletCore.lean) defines `closableGradientOperator D hD hd` using the actual graph closure, where `hD : D.IsClosable` and `hd` is density of the initial domain. The explicit closability proof excludes the library closure's fallback branch. The module inherits self-adjointness, nonnegativity, closedness, dense operator domain, and exact domain/value characterization for `D.closure.adjoint ∘ D.closure`.

`gradientClosure_graph`, under genuine closability, identifies the graph of the closure with the topological closure of the initial graph. In combination with this equality, `gradientClosure_hasCore` records that the initial domain is a graph core of the gradient closure. The standalone `HasCore` helper is inherited from a totalized library definition and is not used to infer closability. `gradientClosure_apply_core` identifies the closed gradient's values on the initial domain. These assertions concern the first-order gradient core, not an unsupported claim that the initial domain is an operator core or is contained in the second-order domain. `closableGradientOperator_core_domain_iff` gives the precise second-order domain condition for initial core vectors, and `closableGradientOperator_kernel` identifies the second-order kernel with the closed gradient's kernel.

`gradient_isClosable_of_formalAdjoint` proves a useful route to the input `hD`: if `S : G →ₗ.[ℂ] H` has dense domain and satisfies the actual formal-adjoint identity with `D`, then `D` is closable. The proof exhibits `S.adjoint` as a closed extension. Thus integration by parts on a dense divergence test domain is a sufficient concrete target for the modular application.

## Remaining modular scope

The construction does not choose the zero operator or assume a `SelfAdjointLaplacian` record. It applies to a supplied genuine first-order gradient and proves its second-order realization. The [actual modular application](modular-laplacian.md) now proves a well-defined gradient on automorphic equivalence classes, ambient smooth-core density and closability. Its coordinate transfer and scaled gradient explicitly handle the hyperbolic weight. These application results do not alter the explicit hypotheses of the reusable generic theorems above.

The compact core/cusp embedding, elliptic regularity, boundary trace, scalar-channel gluing, meromorphic continuation through continuous spectrum, Eisenstein spectral normalization, and pointwise pretrace estimates from X remain separate unresolved stages. Generic self-adjoint realization alone does not prove them.

## Verification

Targeted builds of `ConjectureD.Analytic.DirichletInverse`, `ConjectureD.Analytic.DirichletForm`, `ConjectureD.Analytic.DirichletGradient`, and `ConjectureD.Analytic.DirichletCore` compile against the pinned Lean/mathlib environment. The final declaration inspection covers the actual graph construction, self-adjoint realization, exact `D.adjoint ∘ D` domain/value, minimizer, and closable-core criterion. Their checked axiom closures contain only `propext`, `Classical.choice`, and `Quot.sound`.

Disposable Lean scratch sources are kept under ignored `work/tmp/`, not among the delivered proof modules. Root imports, unit-wide verification, and acceptance status remain the parent's integration responsibility.
