# Actual scalar-profile Laplacian and orthogonality

Every globally smooth compact complex profile b with topological support contained in (1,∞) has an actual automorphic core lift `cuspProfileCore b hb hc hs`. Its literal modular value belongs to the **full** modular Laplacian domain, and the actual Laplacian has representative

\[
-y^2 b''(y).
\]

This is `cuspProfileCore_mem_laplacian_domain` together with `laplacian_cuspProfileCore_ae`. The support assumption makes b vanish on a neighborhood of height one and at sufficiently large heights; no boundary term or extra trace assumption is hidden.

## Pairing

The actual value pairing is transported using complex Bochner Fubini for the literal modular measure. For every genuine smooth automorphic core test F,

\[
\langle b,F\rangle_{L^2(d\mu)}
=\int_1^\infty y^{-2}\overline{b(y)}\,\operatorname{avg}F(y)\,dy.
\]

The integral has ordinary integrability, obtained from the actual L² pairing before measure transport. The horizontal average is the ordinary integral over the width-one fundamental interval, not a differently normalized projection.

The proved actual gradient pairing is

\[
\langle D b,D F\rangle
=\int_1^\infty\overline{b'(y)}\,(\operatorname{avg}F)'(y)\,dy.
\]

Its two y-scaled frame factors exactly cancel the hyperbolic density y⁻². `CuspProfileLaplacianIBP` proves ordinary integrability of both derivative products and actual one-dimensional integration by parts against functions smooth only on positive heights. It yields minus the integral of conjugate(b″) times the average.

The function q(y)=−y²b″(y) is itself a genuine globally smooth compact profile with support contained in (1,∞). `cuspProfileLaplacianValue` is its actual modular L² class, constructed through the same automorphic core lift. Its value pairing cancels y⁻² exactly and gives the integration-by-parts source with the correct sign and conjugation.

## Full domain

`cuspProfileCore_form_energy` states the weak pairing identity for **every** vector u in the actual completed full modular form domain:

\[
\langle q,i u\rangle=\langle D b,D u\rangle.
\]

The proof first establishes it on the genuine smooth graph core, then uses the already proved density of that core in the actual graph norm. Both sides are continuous in this norm.

The actual adjoint-domain criterion for the closed modular gradient puts Db in its adjoint domain with value q. Thus the profile lies in the previously constructed full modular Laplacian domain. The actual operator representation and proved full-domain density identify its operator value with q. No unrestricted PDE is assumed for a constrained source solution.

## Orthogonality

`cuspHorizontalAverage_cuspProfileCore` proves that the ordinary average of the lifted scalar profile is literally b at every height greater than one. Hence the genuine extended averaging projection fixes its high-cusp restriction. The profile equals the actual zero extension of that restriction; `cuspZeroExtend_inner_restrict` proves the corresponding literal-measure adjoint pairing.

For every actual `u : cuspMeanZeroForm`, the completed cusp average vanishes. The true projection pairing therefore gives

\[
\langle b,i u\rangle=0.
\]

Applying this mass orthogonality to q and the full-form identity gives

\[
\langle D b,D u\rangle=0.
\]

These are `cuspProfileCore_mass_orthogonal` and `cuspProfileCore_energy_orthogonal`, with no representative, density, or projection assumption added to their types.

## Scope

The Laplacian-domain theorem concerns genuine compact profiles supported strictly above height one. Passing mass and energy orthogonality to their closed form span is compatible with these results, but mere form convergence does not assert Laplacian-domain convergence. Noncompact scalar solutions, nonzero boundary values, full scalar/nonconstant decomposition and modular resolvent gluing remain separate obligations. In particular, the constrained weak equation is not silently treated as an unrestricted modular equation.

## Verification

`lake build ConjectureD.Analytic.CuspScalarOrthogonal` passes cleanly (3328 jobs), including the actual full-domain Laplacian chain. Thirteen principal endpoint axiom closures were inspected and contain only `propext`, `Classical.choice` and `Quot.sound`. Complete full-form, domain-membership, actual operator-value and both orthogonality types were printed, together with the literal second-order profile and source class definitions. The integration-by-parts module separately passed build, all five declaration audits and independent review. Independent read-only review of the complete bridge passed measure normalization, signs, conjugation, actual-domain scope and orthogonality. No new mathematical axiom, `sorry`, native evaluation, root import, script, state, vendor or commit edit was introduced by this worker.
