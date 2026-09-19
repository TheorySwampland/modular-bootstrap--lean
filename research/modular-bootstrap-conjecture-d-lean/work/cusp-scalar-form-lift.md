# Actual scalar lift on the completed modular form domain

`cuspScalarFormLift : FormDomain →L[ℂ] FormDomain` is now an actual bounded complex-linear map. It lifts the ordinary scalar cusp projection of the trace-free modular value into the genuine completed gradient graph.

Write Q=`cuspTraceFree`, P=`cuspScalarProjection`, i=`formEmbedding` and D=`formGradient`. For every completed form vector u the proved endpoints are

\[
i(T_0u)=P(i(Qu)),\qquad T_0u\in W,
\]
\[
\|T_0u\|_{\mathrm{form}}\le\|Qu\|_{\mathrm{form}},
\qquad\|D(T_0u)\|\le\|Du\|,
\]

and its actual boundary-average trace is zero. Here W is the actual closed complex span, in the full form norm, of the genuine compact scalar profile core lifts. The lift is idempotent. On the actual trace-zero kernel it realizes P directly and is contractive in the full form norm.

## Core construction

For a genuine smooth automorphic core vector F, take the literal function

\[
b(y)=\operatorname{avg}(Q_{\mathrm{core}}F)(y).
\]

The proved actual average smoothness, zero trace, weighted mass bound and ordinary derivative-energy bound discharge all inputs of `cuspProfileForm`. Thus `cuspScalarFormLiftCoreFun` calls the constructed finite-energy profile lift, whose explicit compact profile approximants converge in the actual form graph. No general-profile existence assumption or abstract Sobolev record is introduced.

The limit belongs to W because each of those genuine compact approximants is a generator and W is closed. Its literal almost-everywhere value is the ordinary average above height one, extended by zero below it. The existing actual projection P has exactly that representative on QcoreF. Equality in modular L² therefore identifies the core lift's embedding with P(value(QcoreF)). The injective actual form embedding proves additivity and complex homogeneity, independent of the chosen profile limit representation.

The exact profile mass-plus-energy norm, combined with the two actual horizontal averaging estimates, gives the core form bound. The exact profile derivative-energy identity gives the gradient bound, using that subtracting the actual boundary trace times the constant core vector does not change the gradient.

## Completed extension

The core lift has the proved bound

\[
\|T_{0,\mathrm{core}}F\|\le\|Q\|\,\|\operatorname{coreForm}F\|.
\]

`LinearMap.extendOfNorm` constructs the continuous linear extension along the actual `coreForm` map. Its proved dense range and this proved bound give exact agreement on every genuine core vector. The embedding identity, scalar-space membership, trace zero, sharper Q-dependent norm bound and gradient bound pass to all completed vectors through closed sets and actual graph-core density. None of those properties is a premise of the final operator.

## Public endpoint

All names are in `ConjectureD.Analytic` and are available by importing `CuspScalarFormLift`:

- `cuspScalarFormLift_coreForm`: exact core agreement.
- `cuspScalarFormLift_embedding`: i(T₀u)=P(i(Qu)).
- `cuspScalarFormLift_mem`: actual W membership.
- `cuspScalarFormLift_trace_eq_zero`: vanishing completed trace.
- `cuspScalarFormLift_norm_le` and `cuspScalarFormLift_gradient_norm_le`: actual sharp bounds above.
- `cuspScalarFormLift_opNorm_le`: operator norm at most ‖Q‖.
- `cuspScalarFormLift_idempotent`: repeated lifting has no effect.

Trace-zero specialized embedding and form-norm bounds are also exported. The proof leaves the final constant/zero-average/scalar decomposition to its separate integration module; it does not assert that Q is a mass-orthogonal constant projection or that T₀ is contractive on the entire unmodified form space.

## Verification

`lake build ConjectureD.Analytic.CuspScalarFormLift` passes cleanly (3354 jobs), including the actual profile constructor, core lift and completed extension. Fourteen principal axiom closures contain only `propext`, `Classical.choice` and `Quot.sound`. The complete embedding, range-membership, trace, form-bound, gradient-bound and idempotence types were printed from the built environment, together with the literal core constructor and extension definitions. Independent read-only review passed: it checked the actual Cauchy profile construction, closed graph and scalar-span definitions, the discharged bounded-extension guard, all completed identities and the trace-kernel scope of contractivity. No new mathematical axiom, `sorry`, native evaluation, assumed profile-existence record, root import, verification-script, state, vendor or commit edit was introduced by this worker.
