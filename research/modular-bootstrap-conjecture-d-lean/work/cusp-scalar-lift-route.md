# Scalar cusp lift into the actual form domain

This is a read-only implementation review during the clean audit based at
`5d0023d`. No Lean source was changed and no build was run. Every construction
below is a proposed next proof, not an additional established endpoint.

## Target

Let `T := cuspAverageTrace`, `c₁ := coreForm (constantCore 1)`, and
`Q u := u - T u • c₁`. Existing theorems give `T c₁ = 1`, continuity of `T`,
and `‖T‖ ≤ 4`. Hence `Q` is a bounded map into the closed trace kernel.

The useful next endpoint is an actual contraction

\[
 S:\ker T\longrightarrow\operatorname{FormDomain}
\]

with

\[
 \operatorname{formEmbedding}(Sv)
 =\operatorname{cuspZeroExtension}_1
   \bigl(A_1\operatorname{cuspRestrict}_1
          (\operatorname{formEmbedding}v)\bigr),
 \qquad T(Sv)=0,
 \qquad \|Sv\|_{\rm form}\le\|v\|_{\rm form}.
\]

Here `A₁` is the actual orthogonal cusp average already proved in
`CuspHorizontalProjection`. The displayed value is genuinely zero below
height one in the fundamental domain. Membership of this value in the actual
closed gradient domain must be proved by approximation by `smoothCore`;
membership cannot be inferred merely by assigning candidate weak derivatives.

Once `S` is built, every actual `u : FormDomain` has the unconditional identity

\[
 u=(Tu)c_1+S(Qu)+r(u),\qquad r(u)\in\operatorname{cuspMeanZeroForm}.
\]

The remainder assertion follows from `cuspRestrict_zeroExtend` and the proved
idempotence of `A₁`. All three summands are bounded linear functions of `u`.
The constant summand is a trace splitting, not an asserted orthogonal
splitting of the complete form norm.

## Proposed gluing consequence

Write the eventual decomposition as `u = v + w + c • c₁`, with
`v ∈ cuspMeanZeroForm`, `w` the scalar cusp lift supported above one with zero
trace, and `c = T u`. Mass orthogonality of `v` and `w` follows from the actual
average pairing and the literal support of `w`. Their energy orthogonality
requires the additional derivative-average compatibility from the proposed
profile/lift proof; the `L²` projection theorem alone does not give it.

The constant lift has exactly zero gradient. Consequently any coupling of
the constant coordinate in a parameter-dependent energy-minus-mass form is
through ordinary mass pairings with this one-dimensional coordinate. The
normalization is `T c₁ = 1`; its ambient value is the constant function one,
whose squared mass is the actual modular area `π/3`, rather than a presumed
unit Hilbert norm.

After the scalar-channel operator and the necessary inverse identities are
proved, eliminating this one-dimensional coordinate may give a rank-one
Schur-complement gluing construction. This route does not require an assumed
density of the constrained form image in an independently chosen ambient
kernel. No block operator, unbounded domain, Schur formula, or resolvent
identity is claimed by this note: those must be established from the actual
form decomposition and its proved orthogonality statements.

## Profile estimate

For a genuine smooth core function `F`, set

\[
 s_F(y)=\int_{-1/2}^{1/2}F(x+iy)\,dx,
 \qquad a_F(y)=s_F(y)-s_F(1).
\]

Two concrete new results are needed:

\[
 s_F'(y)=\int_{-1/2}^{1/2}
       \operatorname{fderiv}_{\mathbb R}F(x+iy)(i)\,dx
       \quad(y>0),
\]

\[
 \int_1^\infty|a_F'(y)|^2\,dy
 \le\int_1^\infty\int_{-1/2}^{1/2}|\partial_yF(x+iy)|^2\,dx\,dy
 \le\|\operatorname{coreGradient}F\|^2.
\]

The first identity uses
`hasDerivAt_integral_of_dominated_loc_of_deriv_le` from
`Mathlib/Analysis/Calculus/ParametricIntegral.lean`. Its local dominating
constant comes from the continuous vertical derivative on a compact
horizontal interval times a compact positive-height neighborhood. The actual
vertical derivative and its continuity are already available in
`CuspAverageTraceSlice`.

The second identity is ordinary unit-interval Jensen, followed by the actual
hyperbolic transport: `y ∂yF` has weight `y⁻²`, so its energy is the unweighted
vertical derivative integral. `CuspAverageTraceIntegral.cusp_horizontal_integral_sq_le`
and the high-cusp Bochner/lintegral transport are relevant existing inputs.
The weighted value estimate already follows from the genuine averaging
contraction applied to `F - s_F(1) • constantCore 1`.

Smoothness of `s_F` at all orders is also needed if its cutoffs are to be used
directly as smooth seeds. A pinned API avoids inventing a general smooth
parameter-integral theory: represent the horizontal integral as a convolution
at zero of the interval indicator with `ψ(t) F(-t+iy)`, where `ψ` is smooth,
compactly supported, and equals one on the integration interval. Then apply
`contDiffOn_convolution_right_with_param_comp` in
`Mathlib/Analysis/Calculus/ContDiff/Convolution.lean`, with parameter `y > 0`
and a fixed compact support in `t`. This theorem really supplies `ContDiffOn`
for arbitrary order and has been inspected at the pinned revision.

## Boundary cutoff

For a smooth profile `a` with `a(1)=0`, weighted value square integrable on
`(1,∞)`, and `a'` square integrable there, use smooth cutoffs `ηδ` and `χR`:

- `ηδ=0` on `y≤1+δ`, `ηδ=1` on `y≥1+2δ`, and `|ηδ'|≤C/δ`;
- `χR=1` on `y≤R`, `χR=0` on `y≥2R`, and `|χR'|≤C/R`;
- both cutoffs take values in `[0,1]`.

The compact profile `aδR=ηδ χR a`, extended by zero, has support strictly above
one. The essential estimates for convergence in the actual graph norm are

\[
 \int|\eta_\delta'a|^2
 \le 2C^2\int_1^{1+2\delta}|a'|^2\longrightarrow0,
\]

\[
 \int|\chi_R'a|^2
 \le 4C^2\int_R^{2R}|a(y)|^2y^{-2}\,dy\longrightarrow0.
\]

The first uses the zero boundary value and FTC–Cauchy–Schwarz:
`|a(y)|² ≤ (y−1) ∫₁ʸ |a'|²`. The second uses `y≤2R` on the derivative support.
The remaining derivative error is controlled by the ordinary derivative tail;
the value error follows by dominated convergence with the weighted value
square. Thus a fixed choice such as `δₙ=1/(n+1)`, `Rₙ=n+3` can give convergence
of both actual Hilbert value and actual gradient components.

Pinned tools inspected for these limits include
`Integrable.tendsto_setIntegral_nhds_zero` and
`tendsto_setIntegral_of_antitone`, as well as ordinary dominated convergence.
`MeasureTheory.MemLp.exist_eLpNorm_sub_le` and
`Lp.dense_hasCompactSupport_contDiff` supply value-only smooth approximation;
they do not control derivatives and therefore do not discharge this step.
The Fourier-defined Sobolev module has no ready identification with this
particular weighted half-line graph or its zero trace. Neither new Sobolev
infrastructure nor its import is necessary for the proposed construction.

## Automorphic core lift

For a smooth compact profile `b` supported strictly above one, the existing
interior-support periodization cannot directly periodize a horizontally
constant function: the latter crosses the vertical seams. The concrete
replacement is the compact seam-crossing seed

\[
 \phi(x+iy)=\chi(x)b(y),\qquad
 \chi(x)=\mathrm{smoothTransition}(x+\tfrac12)
          -\mathrm{smoothTransition}(x-\tfrac12).
\]

Its horizontal support lies in `[-1/2,3/2]`, and for
`x∈[-1/2,1/2]`, exactly the two potentially nonzero translation weights satisfy
`χ(x)+χ(x+1)=1`. The genuine full-`SL₂ℤ` periodization retains its factor `1/2`
for the two central representatives.

Three small geometric/API extensions are still needed:

1. Reprove the compact-support preimage, local finite-sum, and smoothness
   lemmas with `tsupport φ ⊆ upperHalfPlaneSet`. The current hypotheses use
   `modularInterior`, although these particular proofs only need the support
   to stay in the upper half-plane. This is separate from the old
   equality-to-seed theorem, which must not be applied to the seam seed.
2. Expose the actual matrix classification `γ = T^n ∨ γ = −T^n` when its lower
   left entry is zero. The pinned theorem
   `exists_eq_T_zpow_of_c_eq_zero` currently exposes equality of actions; its
   proof contains the matrix cases needed to count the full-group sum.
3. Prove maximal height on the closed fundamental domain:
   `τ∈fd → im(γ•τ)≤im τ`. In particular, every summand vanishes on the portion
   `im τ≤1`. The high-to-high estimate alone is insufficient for this lower
   portion. The required denominator bound `normSq(cτ+d)≥1` follows by the
   finite integer cases `c=0`, `|c|=1`, and `|c|≥2`, using the pinned
   fundamental-domain estimates. For `im τ>1`, nonzero `c` sends the point
   below height one, leaving exactly the relevant translations and their
   negatives.

These give literal equality of the periodized function with `b(im τ)` on
`fd`, including its zero value below height one. For actual `smoothCore`
membership, compare it there with a second compact smooth global test
`ψ(x+iy)=η(x)b(y)`, with `η=1` near the closed fundamental strip.
`modularDirectional_ae_eq`, `memLp_test_value`, and `memLp_test_directional`
then transfer both real frame derivatives and all three required `MemLp`
facts. This avoids requiring a new general periodized norm estimate.

## Graph closure and extension

Lift the profiles `aδR` by the preceding genuine smooth construction. Their
fundamental-domain values and gradients are explicit:

\[
 b(y),\qquad y\partial_xb=0,\qquad y\partial_yb=y b'(y).
\]

The cutoff estimates prove convergence of these actual values and gradients.
The limit pair lies in the closure of the genuine `gradient.graph`; the
already proved `closedGradient_graph` identifies that closure with the actual
closed-gradient graph. Equivalently, take the limit of the resulting
`coreForm` sequence in the already complete `FormDomain`. This is the required
membership argument.

Do this first for `a_F`, retaining the literal projected-value identity and
the form-norm estimate relative to `Q (coreForm F)`. Injectivity of
`formEmbedding` proves that the resulting core lift is linear and independent
of choices. The trace-corrected core map
`F ↦ Q (coreForm F)` has dense range in `ker T`: apply the continuous trace
correction to the existing `coreForm_denseRange`. Its limit gives the actual
contraction `S` through `LinearMap.extendOfNorm`. The value identity and
zero trace pass to the limit by continuity.

## Minimal source split

Four new proof modules are enough to keep the obligations visible:

1. `CuspAverageDerivative`: actual vertical derivative and smoothness of the
   core average, Jensen energy estimate, and scalar cutoff convergence.
2. `CuspScalarCore`: seam-compatible compact-profile periodization and literal
   core value/gradient identities.
3. `CuspScalarLift`: graph-closure membership and the bounded lift on `ker T`.
4. `CuspFormDecomposition`: the trace/constant correction and the unconditional
   scalar-plus-`cuspMeanZeroForm` remainder identity.

The unresolved premises are proof obligations in these modules: derivative
averaging and its energy bound; the boundary/infinity cutoff convergence;
seam-compatible core realization; and the final graph limit. Existing
orthogonal projection, collar mean, trace-zero, or value-density results do
not by themselves imply any of them. No additional analytic premise should
appear in the final decomposition theorem.
