# Spinning Poincaré Fourier coefficient

The literal ordinary horizontal Fourier coefficient of the zero-energy spinning
Poincaré series has an absolutely convergent Kloosterman integral expansion for
`Re s>1`. Both input spin `J` and output frequency `j` range over all integers.

## Convergent formula

At height `y>0`, the coefficient equals its direct term
`if j=J then y^s else 0`, plus

`∑_{c≥1} S(j,J;c) ∫_{ℝ} (y/(c²(t²+y²)))^s`
`  · exp(−2πi J t/(c²(t²+y²))) · exp(−2πi j t) dt`.

[`complexPoincareSeries_fourier_eq`](../ConjectureD/Analytic/PoincareFourierRegroup.lean)
uses the actual existing Kloosterman sum, with denominator `c=n+1` in Lean.
Separate `HasSum` and summable-norm theorems supply genuine convergence.
The fixed-residue real-line kernel already has ordinary absolute integrability
for `Re s>1/2`; the complete denominator regrouping is asserted for `Re s>1`.

The proof starts from actual norm-integrable cusp-coset terms and justifies
interval integration before regrouping. The cusp quotient identifies matrix
signs. Its signed primitive-row expansion therefore carries exactly `1/2`.
Passing to the unique positive lower-left row removes this sign duplication.
The actual equivalence between coprime lower-right integers and a residue unit
plus an integer translation includes modulus one and negative translations.
The determinant relation identifies the upper-left residue with the inverse
unit and gives the exact Kloosterman phase. Ordinary interval partition then
unfolds each residue class to the full real-line integral.

## Continued coefficient

A compact horizontal row is a legitimate thin observation set. Applying its
bounded ordinary Fourier functional to the actual compact continued family
constructs the continued coefficient. The functional has norm at most one,
uniformly in output frequency. The coefficient is analytic on the actual
connected continuation region, agrees with the original coefficient for
`Re s>1`, and at threshold is the ordinary Fourier integral of the canonical
full zero-energy seed.

The compact-family bound gives one local parameter disk and a bound
`C(y)(1+J²)`, uniform in both input spin and output frequency. Analytic continuation
of the full coefficient does not assert convergence or termwise continuation of
the displayed denominator sum at threshold.

## Scope

The [continued central Kloosterman-zeta term](poincare-central-zeta.md), its required
joint arithmetic bound and its Bessel/Fourier identification are proved in the
accompanying arithmetic batch. The complete Fourier–Laplace output remains
separate. The scalar channel and previously proved higher entire kernel keep
their existing scope. Current delivered source identities and verification are
recorded in [STATE.md](STATE.md).
