# Tail primitive identity

`Analytic/CuspGreenTailPrimitive.lean` identifies the actual bounded collar primitive of the `Lp` realization of `cuspGreenTailObserved` with the ordinary integral of `cuspGreenTailValue` over `0..t`, equivalently over `Ioc 0 t`.

Its endpoint `cuspCollarPrimitive_cuspGreenTailObserved_eq_cosh` proves

\[
1+\kappa^2\,\operatorname{cuspCollarPrimitive}(L,L)
\bigl(\operatorname{toLp}(\operatorname{cuspGreenTailObserved}(L,\kappa))\bigr)(t)
=\cosh(\kappa t).
\]

The statement holds for every complex parameter, including zero, and every actual point of the closed observation collar. The point's subtype supplies `0 ≤ t ≤ L`, so no separate nonnegativity assumption on `L` is needed.

The proof uses the existing actual representative/integral identity in `CuspCollarPrimitiveInterval` and the derivative/FTC theorem in `CuspGreenTailFramePrimitive`. It introduces no derivative or integral identity as an assumption. The focused build and endpoint audits pass with only the standard logical axioms.
