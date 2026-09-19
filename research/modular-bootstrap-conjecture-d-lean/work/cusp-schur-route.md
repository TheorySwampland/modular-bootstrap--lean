# Constant-coordinate gluing route

This is a mathematical implementation proposal, independently reviewed during
the frozen audit based at `5d0023d`. None of the new operator identities below is
a proved Lean endpoint. The actual scalar lift, form decomposition, orthogonality
and half-line domain bridges must first be supplied.

## Form decomposition

The proposed actual decomposition is

\[
 u=v+w+c\mathbf1,\qquad v\in V,\quad w\in W,
\]

where `V` is the genuine cusp-average-zero form space and `W` is the scalar
cusp lift with zero trace at height one. The intended V–W mass and energy
orthogonality both need proof. The constant function one has zero gradient,
trace one, and mass squared `π/3`; it is not normalized to unit mass.

Use the actual test-first convention

\[
 a_z(t,u)=\langle Dt,Du\rangle-z\langle t,u\rangle,
\]

with inner product linear in its second entry. Let `B(z)` denote the sum of the
embedded V and W weak solution operators at a common regular parameter.
For sources in their proved domain, testing against V and W gives

\[
 u=B(z)f+c\bigl(\mathbf1+zB(z)\mathbf1\bigr).
\]

The constant test then gives

\[
 D(z)c=\langle\mathbf1,f\rangle+
            z\langle\mathbf1,B(z)f\rangle,
\quad
 D(z)=-z\frac\pi3-z^2\langle\mathbf1,B(z)\mathbf1\rangle.
\]

There is no conjugate on either occurrence of `z` in this test-first formula.
Division requires actual `D(z)≠0`; proving its meromorphic zeros and removable
singularities is a further obligation. If B is analytic near physical z=0,
this formula has residue `−P_const`, where
`P_const f=(3/π)⟨1,f⟩1`, consistent with `(A−z)⁻¹`.

## Scalar coordinate

Under `y=exp(t)` and `u(y)=sqrt(y)v(t)`, the actual scalar mass is ordinary
`L²(dt)` and the zero-trace energy is

\[
 \int_0^\infty (|v'|^2+\tfrac14|v|^2)\,dt.
\]

The cross term vanishes only after the trace and limiting boundary statements
are proved. The scalar operator becomes Dirichlet `−d²/dt²+1/4`, so the Green
parameter obeys `κ²=1/4−z` with `Re κ>0` on the physical branch.

The existing finite-collar/compact-source Green theorem is insufficient by
itself for `B(z)1`: the scalar constant-source transform is `exp(−t/2)`, which
is not compactly supported. Its direct candidate response is nevertheless
explicit. For `κ≠±1/2`,

\[
 v_\kappa(t)=\frac{e^{-\kappa t}-e^{-t/2}}{z},
 \qquad
 u_\kappa(y)=\frac{y^{1/2-\kappa}-1}{z},
 \qquad z=\tfrac14-\kappa^2.
\]

It has boundary value zero, satisfies `−y²u″−zu=1`, and

\[
 u_\kappa'(y)=\frac{y^{-1/2-\kappa}}{\kappa+1/2},\qquad
 \int_1^\infty|u_\kappa'|^2\,dy
 =\frac1{2\operatorname{Re}\kappa\,|\kappa+1/2|^2}
 \quad(\operatorname{Re}\kappa>0).
\]

At `κ=1/2` its removable value is `log y`, with weighted mass squared two,
vertical energy one and ordinary pairing with the constant equal to one.
These formulas suggest a direct proof of actual W-form membership and response
uniqueness on the physical half-plane, after the scalar lift is established.

The pairing is

\[
 \langle\mathbf1,W(z)\mathbf1\rangle
 =\int_1^\infty u_\kappa(y)\,\frac{dy}{y^2}
 =\frac1{(\kappa+1/2)^2}.
\]

The ordinary integral is absolutely convergent for `Re κ>−1/2`, including the
removable value at `κ=1/2`. Elsewhere the rational expression is only its
meromorphic continuation. The profile itself leaves the actual unweighted
Hilbert/form space for `Re κ≤0`; continued local observation or weighted-space
maps must not be mislabeled as an unweighted form-valued resolvent. Its pointwise
continuation has a simple pole at `κ=−1/2`, whereas the continued pairing has a
double pole there.

## Remaining bridge

Prove the actual scalar lift and complete form decomposition, the two
orthogonality statements, the log-coordinate norm/energy identities with
boundary control, and the actual half-line weak solution and uniqueness.
Then derive the displayed algebra from full test equations and prove the
appropriate localized/weighted continuation. Constrained pencil regularity
alone does not exclude the full threshold pole or supply the normalized
spectral jump/pretrace positivity required by the counterexample construction.
