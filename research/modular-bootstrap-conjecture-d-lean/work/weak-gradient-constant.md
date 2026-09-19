# Weak gradient constancy

The missing closed-kernel reverse inclusion is now proved:

```lean
ConjectureD.Analytic.ModularGradient.closedGradient_kernel_eq_constantSpace :
  closedGradient.ker = modularConstantSpace
```

This concerns the actual graph-closed modular gradient and actual modular
`L²` constant channel. It is not an assumption about an abstract operator.

## General endpoint

`WeakGradientConstant.lean` proves

```lean
exists_ae_eq_const_of_integral_basis_fderiv_mul_eq_zero
  {U : Set ℂ} (hU : IsOpen U) (hconn : IsConnected U) {f : ℂ → ℂ}
  (hf : LocallyIntegrableOn f U volume)
  (hx : ∀ ψ : ℂ → ℝ, ContDiff ℝ ∞ ψ → HasCompactSupport ψ →
    tsupport ψ ⊆ U → ∫ t in U, (fderiv ℝ ψ t 1 : ℂ) * f t = 0)
  (hy : ∀ ψ : ℂ → ℝ, ContDiff ℝ ∞ ψ → HasCompactSupport ψ →
    tsupport ψ ⊆ U → ∫ t in U, (fderiv ℝ ψ t Complex.I : ℂ) * f t = 0) :
  ∃ c : ℂ, f =ᵐ[volume.restrict U] fun _ => c
```

The function may be any locally integrable representative. There is no
continuity, differentiability, Sobolev approximation, or pre-existing inverse
hypothesis. Local integrability and compact test support prove that every
derivative-test product in the hypotheses is integrable. The preceding
all-direction version uses real scalar multiplication; real linearity and
the basis `1, I` derive its hypothesis from the displayed two tests.

## Proof

`WeakGradientConstantLocal.lean` chooses a small radius `r` around each domain
point such that `closedBall x (3*r) ⊆ U`, and localizes `f` by that closed
ball's indicator. Local integrability gives a globally integrable localized
function. Test derivatives supported in `ball x (2*r)` see the original
function, so their actual integrals still vanish.

For a smooth bump with outer radius less than `r`, and `y ∈ ball x r`, the
reflected test `t ↦ η(y-t)` is compactly supported in `ball x (2*r)`. Its
derivative is `-Dη(y-t)`. Mathlib's checked convolution differentiation
theorem identifies the mollified derivative with the negative of that weak
test integral, hence zero. The ordinary classical constancy theorem makes
each mollification constant on `ball x r`. No derivative is assigned to the
original locally integrable function at this stage.

`WeakGradientConstantApprox.lean` constructs normalized bumps explicitly,
with outer radii `r/(n+2)` and inner radii half as large. Mathlib's
almost-everywhere convergence theorem applies. A convergence point exists
because a positive-radius ball has positive volume. Equality of all
mollified values and uniqueness of limits then prove almost-everywhere
constancy of the original localized function on the ball.

`WeakGradientConstantGlue.lean` proves that constants from overlapping
nonempty open neighborhoods agree, because those overlaps have positive
measure. The chosen local constants form a locally constant function on
`U`; connectedness makes it constant. A countable subcover, supplied by
second countability, joins the local almost-everywhere equalities into one
global almost-everywhere equality. This glue theorem works for any
second-countable space with a measure positive on nonempty open sets.

`ModularGradientKernelClosed.lean` applies the result to `coordinateValue u`
for a vector in the actual closed-gradient domain with zero gradient. The
two coordinate weak derivatives are almost everywhere zero, so the actual
weak identities in `ModularGradientDistribution.lean` supply the two test
hypotheses. The modular interior's proven connectedness and local
integrability supply the remaining premises. Equality of Euclidean and
hyperbolic null sets, followed by the constructed coordinate isometry,
gives exactly `(u : ModularHilbert) = c • modularConstant`. Combining this
with the existing constant inclusion gives the stated kernel equality.

## Source and validation

The pinned Mathlib convolution differentiation, normalized-bump convergence,
classical mean-value, open-positive-measure, locally constant, and Lindelöf
APIs were checked before implementation. External Spectra and DeGiorgi
formalizations were searched as recorded in
[the kernel inventory](modular-gradient-kernel.md); no external source
implementation or dependency was vendored. The new proof uses the pinned
Mathlib primitives directly.

All five new modules compile. Targeted builds passed for
`ConjectureD.Analytic.WeakGradientConstant` and
`ConjectureD.Analytic.ModularGradientKernelClosed`. The generic theorem,
the mollifier derivative theorem, the approximation and gluing endpoints,
and the actual kernel equality have axiom closures containing only
`propext`, `Classical.choice`, and `Quot.sound`. An independent read-only
review checked the reflected derivative sign, strict support radii,
integrability, convergence, connected gluing, and final hypothesis scope.

No root import, project state file, validation script, dependency manifest,
or commit was changed by this task.
