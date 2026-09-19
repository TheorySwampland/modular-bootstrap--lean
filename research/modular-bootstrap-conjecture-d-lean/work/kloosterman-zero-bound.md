# Uniform zero-frequency arithmetic bound

The modules in this batch bound the actual `zeroFrequencyKloostermanContinuation` constructed from the Ramanujan/totient zeta identities. They do not introduce a continued two-nonzero-frequency function or an assumed spectral theorem.

## Uniform spectral estimate

`KloostermanZeroBound.lean` proves that, for every signed integer `j` and every `s` with `1/2 ≤ s.re`,

\[
\left|\sum_{d\mid |j|}d^{1-2s}\right|\le d(|j|).
\]

The proof bounds the norm of each actual complex divisor power by one, including arbitrary imaginary parts of `s`. For nonzero `j`, this gives

\[
|\mathcal Z^{\mathrm{cont}}_{0,j}(s)|
\le d(|j|)\,|\operatorname{ordinaryZetaReciprocal}(2s)|.
\]

The genuine reciprocal has derivative two after composing with `2s`. Its punctured quotient limit supplies a fixed local bound with constant three. The zero-zero quotient has derivative minus one and separately supplies a local bound with constant two.

Consequently one positive radius \(\delta\), independent of every signed frequency, satisfies

\[
|\mathcal Z^{\mathrm{cont}}_{0,j}(s)|
\le 3w(j)|s-\tfrac12|,
\qquad
w(0)=1,\quad w(j)=d(|j|)\ (j\ne0),
\]

whenever \(|s-\tfrac12|<\delta\) and \(\Re s\ge\tfrac12\). The theorem is `exists_zeroFrequencyKloostermanContinuation_uniform_radius`. The normalized quotient bound uses the same type of uniform radius. Its value at the center is explicitly totalized zero; the separately proved punctured limit remains the actual threshold derivative.

The same radius controls every finite complex spin superposition by its divisor-weighted mass:

\[
\left|\sum_{j\in S}a_j\mathcal Z^{\mathrm{cont}}_{0,j}(s)\right|
\le3|s-\tfrac12|\sum_{j\in S}|a_j|w(j).
\]

Thus the neighborhood is chosen before the finite frequency set and its coefficients.

## Derivative estimate

`KloostermanZeroBoundDivisor.lean` supplies exact norm and frequency bounds for the actual derivative at one half. The scalar derivative has norm one; the nonzero-frequency derivative has norm \(2d(|j|)\), hence is at most \(2|j|\). A proved complementary-divisor pairing also gives `d(n) ≤ 2 Nat.sqrt(n) ≤ 2 Real.sqrt(n)`, so the actual nonzero-frequency derivative is bounded by `4 Real.sqrt(|j|)`. The same pairing improves the continuation estimate to `6 Real.sqrt(|j|) |s−1/2|`, with one radius independent of `j`. These are bounds on the proved zero-frequency threshold derivatives, with the ordinary/completed zeta Gamma normalization inherited from the existing continuation proof.

## Verification

Targeted module builds and explicit axiom audits pass with only `propext`, `Classical.choice`, and `Quot.sound`. The main radius, quotient and finite-superposition bounds have no arithmetic or analytic premise beyond their stated domains.

## Missing analytic input

For both frequencies nonzero, finite Selberg factorization only reduces the problem to the actual normalized family \(\mathcal Z_{1,k}(s)\). It does not construct that family's regular continuation at one half. The missing input is the nonzero-input-spin point-seed continuation with genuine Fourier extraction identifying its remainder as \(2\mathcal Z_{j,1}(1/2)\sqrt y\,K_0(2\pi|j|y)\), together with the required cusp estimate and prior thermal convergence. That is the analytic content needed in foundation F2 before Selberg can propagate the bound.

The scalar Eisenstein threshold derivative, and the zero-frequency estimates proved here, do not supply that nonzero-spin spectral input. They also do not identify a threshold derivative with a measure atom in the full inverse Fourier–Laplace output. The full continued central kernel and `kernel_complete` remain incomplete.
