# Actual scalar profile form lift

The five new `CuspProfileForm*.lean` modules construct a scalar cusp profile as
an element of the existing closed modular gradient form domain. The endpoint
`cuspProfileForm b hb hb1 hv hd` requires exactly:

* `b : ℝ → ℂ` is `ContDiffOn ℝ ∞` on `Ioi 0`;
* `b 1 = 0`;
* `y ↦ ‖b y‖² / y²` is ordinarily integrable on `Ioi 1`;
* `y ↦ ‖deriv b y‖²` is ordinarily integrable on `Ioi 1`.

No membership, weak-gradient realization, or approximation sequence is assumed.
The explicit cutoffs from `CuspProfileApproximation` give compact smooth
profiles supported strictly above height one. Their actual periodizations
belong to `smoothCore`. The exact profile difference norm bounds their squared
graph distance by twice the sum of their four scalar approximation errors.
Those errors tend to zero, so the sequence is Cauchy in the complete actual
`FormDomain`.

`cuspProfileForm_core_tendsto` records convergence of this exact canonical
sequence, not merely existence of some smooth approximants. The embedding and
gradient components converge in the genuine modular `L²` spaces. A subsequence
converges almost everywhere, and the explicit cutoff values and derivatives
identify the limits:

\[
  u(x+iy)=\mathbf 1_{y>1}b(y),\qquad
  D_xu=0,\qquad D_yu=\mathbf 1_{y>1}y b'(y).
\]

These are equalities of actual representatives almost everywhere for
`modularMeasure`. The values on and below height one are included in the
identification. The proof does not assume a slice formula for arbitrary
modular `L²` vectors.

`cuspProfileForm_value_norm_sq`, `cuspProfileForm_gradient_norm_sq`, and
`cuspProfileForm_norm_sq` prove the exact identities

\[
 \|u\|_{L^2}^2=\int_1^\infty\frac{|b(y)|^2}{y^2}\,dy,
 \quad \|Du\|_{L^2}^2=\int_1^\infty|b'(y)|^2\,dy,
 \quad \|u\|_{\mathrm{Form}}^2=
 \int_1^\infty\left(\frac{|b(y)|^2}{y^2}+|b'(y)|^2\right)dy.
\]

The last displayed sum is implemented as the sum of the two integrals. The
measure step uses the proved high-cusp product transport, whose horizontal
width is one. The factor `y²` from the vertical gradient cancels the
hyperbolic weight only on `Ioi 1`, where `y` is nonzero. The generic measure
and norm helpers also prove scalar integrability directly from actual `L²`
representatives. `cuspProfileForm_trace_eq_zero` follows from continuity of
the constructed boundary trace and the already proved zero trace of every
compact profile approximant.

This result applies to smooth finite-energy profiles with the stated boundary
condition. It does not itself construct the completed scalar projection,
decompose arbitrary form vectors, or identify a full scalar operator domain.

Validation: `lake build ConjectureD.Analytic.CuspProfileForm` completed with
exit zero (3302 jobs), without warnings. The complete types and axiom closures
of all 20 public declarations in the five modules were checked with
`lake env lean /tmp/AuditCuspProfileForm.lean`; its output is
`/tmp/AuditCuspProfileForm.out`. Every closure contains only `propext`,
`Classical.choice`, and `Quot.sound`. Source checks found no proof placeholder,
native evaluation, unsafe or partial declaration. A separate read-only review
checked the actual graph closure, clipped representative limits, weight
cancellation, norm identities, and trace argument, and found no issue.
