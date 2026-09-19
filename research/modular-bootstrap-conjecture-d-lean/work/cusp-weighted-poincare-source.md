# Weighted Poincaré source

The six promoted modules construct the actual nonidentity zero-energy Poincaré tail in modular L² and prove its norm holomorphy for `Re s > α + 2`, with weight `y^α`, `α ≥ 0`. The quarter-weighted shift `s = 5/2 + κ` is analytic at `κ = 0`. The literal weighted series agrees almost everywhere with the Hilbert vector.

On the whole closed fundamental domain, each nonidentity cusp height is at most `2 / ‖bottomRow‖`, and its product with the original height is at most one. These actual geometric inequalities give the explicit summable integer-row majorants and uniform convergence used in the L² and analytic constructions. No compact upper-height assumption enters this tail bound.

Promotion from the frozen `.lake/cusp-height-next/` package changes only imports and namespaces and removes standalone scratch audit commands. All six mapped sources were checked byte for byte against that transformation. The normal Lake build passes without warnings, including the exact pinned `LpSpace.InfiniteSum` dependency; no shadow Mathlib root is used. Focused complete-type and axiom checks cover all 54 public declarations, with only the standard three axioms. The preserved independent proof review is reused. Mapping and command evidence is in `.lake/cusp-height-promotion/`.

This shifted-source result does not establish continuation of the unshifted F1 seed, its weak residual equation, or form-domain membership. The [shifted residual-source assembly](cusp-poincare-residual.md) now combines this tail with the low-height direct remainder and the compact cutoff forcing, retaining the separate weak-equation obligation.
