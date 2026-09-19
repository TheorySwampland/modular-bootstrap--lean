# Elementary cusp gap and its actual-domain bridge

Read-only review during the root clean audit; no proof source was changed and
no build was launched. The frozen X source was read from commit
`09655955244e982cae6344d1ccfdc423b6e14277`, with verified blob
`5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`. Its cusp-gap argument is in
`app:spectral-resolution`, lines 4196–4214 of the pinned TeX.

## Estimate

The proposed weaker constant is valid. Put
\[
a=\sqrt3/2,\quad
\mathcal F=\{|x|\le1/2,\ |z|\ge1\},\quad
T=\{|x|\le1/2,\ y\ge a\},\quad C=T\setminus\mathcal F.
\]
The upper-half-plane condition is understood. On `C`, write
`q=x²+y²` and `r=|x|`. Then `q<1`, `r≤1/2`, and
\[
q-2r\ge r^2-2r+3/4=(r-1/2)(r-3/2)\ge0.
\]
Thus `S z = -1/z` has `|Re(S z)|=r/q≤1/2` and `|S z|>1`.
Consequently `S(C)⊆𝓕`; `S` is injective. For an actual automorphic
finite-energy function, conformal energy transport gives
\[
\mathscr E(T)=\mathscr E(\mathcal F)+\mathscr E(S(C))
\le2\mathscr E(\mathcal F).
\]
Boundary lines and the circle are null sets. The extra image has positive
area, so the counting constant two cannot be reduced just by this covering.

If the horizontal mean vanishes at almost every height `y≥a`, the existing
unit-interval Poincaré inequality with constant one gives
\[
\|u\|_{L^2(\mathcal F,dx\,dy/y^2)}^2
\le a^{-2}\int_T|u|^2\,dx\,dy
\le a^{-2}\int_T|u_x|^2\,dx\,dy
\le\frac83\mathscr E(\mathcal F).
\]
Together with the genuine operator energy identity
`𝓔(𝓕)=λ‖u‖²`, a nonzero eigenvector has `λ≥3/8>1/4`.
X uses the sharp circle constant `4π²`, giving the stronger
`λ≥3π²/2`. Its sharper Fourier inequality is unnecessary for threshold
exclusion.

Ordinary unweighted square integrability on `T` must be derived, not assumed
from hyperbolic `L²`. Prove the slice estimate on bounded-height truncations,
then use nonnegative integration/monotone convergence and finite energy before
writing ordinary integrals over the whole strip. This avoids a totalized
integral hiding divergence.

## Existing proof

* `CuspHorizontalPoincare.cusp_horizontal_poincare` has exactly the needed
  constant one. `CuspHorizontalSlice.modular_horizontal_poincare` already
  applies it to a genuinely smooth upper-half-plane function at any positive
  height; periodicity is not needed for this weaker inequality.
* `ModularSeamEnergy.frameEnergy_modularAction` and
  `ModularSeamMeasure.integral_frameEnergy_modular_translate` prove actual
  smooth-core energy invariance and integral transport. The coordinate-measure
  module identifies this hyperbolic frame energy with Euclidean Dirichlet
  energy. The special strip/cap containment and factor-two integral bound are
  still to be added.
* `ModularLaplacian.laplacian_representation` supplies the actual closed
  operator energy identity by testing at the eigenvector itself. A smooth
  distributional solution alone must not replace this domain membership.
* `CuspMeanZeroForm` supplies zero average above height one, and the new
  `CuspAverageTraceZero` supplies its zero value trace at height one. Neither
  statement gives a zero horizontal mean below one.
* `ModularLaplacianDistribution.laplacian_weak_identity` and
  `ModularEllipticHessian.laplacian_exists_local_weakHessian` are genuine
  operator-domain results, but are currently restricted to the open
  fundamental-region interior. They do not yet supply the global lift or
  equation across its seams.

## Remaining bridge

For a vector in the actual full modular Laplacian domain, the following work
connects the estimate to spectral exclusion.

1. Construct a compatible locally `H¹` automorphic lift from the completed
   form domain to the whole upper half-plane. The existing
   `exists_compact_euclidean_graphEnergy_bound` controls the smooth-core
   approximation on every compact set, including sets crossing seams; it is a
   concrete starting point for completion and compatibility. Identify the
   lifted weak derivatives and their finite strip energy with the closed
   gradient. A choice of an arbitrary `L²` representative outside the
   fundamental domain is insufficient.
2. Transfer the actual operator equation to arbitrary compact upstairs tests,
   including neighborhoods of seams and elliptic fixed points. Existing
   `periodizedCore` and its weak-test identities assume support inside
   `modularInterior`; general upstairs periodization/unfolding remains to be
   proved. This is a precise missing use of the full operator-domain equation.
3. For an eigenvector, obtain the scalar average equation
   `-y² A''(y)=λ A(y)` and propagate `A=0` from the cusp to `y>a`.
   A global smooth lift permits differentiation under the finite horizontal
   integral, with periodicity canceling the `u_xx` boundary term. A weak `H¹`
   lift and a one-dimensional weak ODE regularity argument also suffice, so
   full elliptic smoothness is not logically necessary for this gap. The
   pinned `ODE_solution_unique_of_mem_Ioo` applies to the first-order system
   `(A,A')'=(A',-λ A/y²)` on positive bounded intervals. Only propagation down
   to `a` is needed, although X states it for every positive height.
4. Apply the strip estimate to the actual lift and combine it with
   `laplacian_representation`. Its final operator statement should quantify
   an actual `laplacian.domain` vector, its eigen-equation, the existing cusp
   average condition, and nonzeroness, then conclude `3/8≤λ`.

An immediate bounded next lemma is the strip/cap energy bound on `smoothCore`,
followed by the norm inequality with an explicit all-height mean condition.
That lemma is useful geometry and analysis; it is not yet the operator cusp
gap until the bridges above discharge its hypotheses for actual eigenvectors.

## Constrained distinction

A pole vector of the current `cuspMeanZeroPencil` satisfies a variational
equation against constrained tests only. It need not be a full modular
Laplacian eigenvector. In particular, zero cusp average and zero value trace
do not prove the missing scalar flux condition or a global homogeneous
equation below the cut. The argument therefore does not by itself rule out a
constrained pole at `λ=1/4` or complete scalar-channel gluing.

Likewise, excluding arbitrary noncuspidal eigenfunctions in `(0,1/4)` still
uses the Eisenstein/Green identity from X, and excluding a threshold resonance
uses the matching boundary identity with the actual threshold derivative.
Neither follows just from the elementary cusp inequality. Independent
read-only review confirmed the geometry, constants, and these hypotheses.
