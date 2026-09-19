# Zero-frequency Kloosterman continuation

The four `KloostermanZeroContinuation*.lean` modules prove the actual arithmetic continuation for a zero Fourier frequency. They do not assume a continued Kloosterman function, a Ramanujan coefficient formula, or a threshold value.

## Arithmetic identity

`KloostermanZeroContinuationRamanujan.lean` decomposes residues by their gcd with the modulus and uses the actual standard additive character to prove

\[
\sum_{d\mid c}\operatorname{kloostermanCoefficient}(0,1,d)=\mathbf1_{c=1}.
\]

The arithmetic-function convolution inverse then gives `kloostermanCoefficient_zero_one_eq_moebius` for every natural denominator, including zero and one. Substitution into the genuine Möbius L-series gives the primitive reciprocal-zeta formula.

`KloostermanZeroContinuationTotient.lean` proves the actual totient/convolution identity from `Nat.sum_totient`, with absolute convergence before multiplying L-series. Its public endpoint is `kloostermanDirichlet_zero_zero_eq_zeta_div`.

In the half-plane `1 < s.re`, the main module proves

\[
\mathcal Z_{0,j}(s)=
\begin{cases}
\zeta(2s-1)/\zeta(2s),&j=0,\\
\left(\sum_{d\mid |j|}d^{1-2s}\right)/\zeta(2s),&j\ne0.
\end{cases}
\]

This is equality with the existing actual `kloostermanDirichlet`, whose exponent is `2 * s` and whose positive moduli include one. The main `HasSum` theorem and the prior absolute-convergence theorem retain ordinary convergence semantics. Signed nonzero frequencies use `j.natAbs.divisors`; the zero-zero case is a separate totient quotient, avoiding the empty divisor set for zero. Frequency symmetry supplies the same result when the second frequency is zero.

## Analytic continuation

`KloostermanZeroContinuationReciprocal.lean` defines

\[
\operatorname{ordinaryZetaReciprocal}(z)
=\Gamma_{\mathbb R}(z)\frac{z(z-1)}{\operatorname{spectralXi}(z)}.
\]

The Gamma factor is necessary: `spectralZetaReciprocal` is the reciprocal of the completed zeta. Off zero and one, the new function equals the reciprocal of the actual ordinary Riemann zeta. It is analytic at every point with real part at least one; at one it is zero with derivative one.

The main definition `zeroFrequencyKloostermanContinuation j s` multiplies this reciprocal at `2*s` by the appropriate numerator above. It agrees with the actual Dirichlet series for `1 < s.re`, is analytic at every point with `1/2 ≤ s.re`, and excludes `s=1` only for `j=0`.

For every signed frequency `j`, the continuation has value zero at `s=1/2`. Its derivative is exactly

\[
\left.\partial_s\mathcal Z_{0,j}^{\mathrm{cont}}(s)\right|_{s=1/2}
=\begin{cases}-1,&j=0,\\2\#\{d:d\mid|j|\},&j\ne0.\end{cases}
\]

The theorem is `zeroFrequencyKloostermanContinuation_hasDerivAt_half`. These are the numerical coefficients `c_J` specified in foundation F0. Punctured limits of the actual zeta quotient are proved both directly and after division by `s-1/2`; thus no endpoint is inferred from a totalized value at a zeta pole.

## Verification

`lake build ConjectureD.Analytic.KloostermanZeroContinuation` passed. An explicit axiom audit of the coefficient identity, both quotient identities, agreement, actual `HasSum`, analyticity, derivative, and both quotient limits found only `propext`, `Classical.choice`, and `Quot.sound`. No `sorry`, assumed analytic identity, or new axiom was introduced.

## Remaining scope

The formula is not claimed to be a globally regularized quotient: its totalized value at `s=0`, and its scalar value at `s=1`, have no analytic significance in these results. An independent semantic review found no normalization or convergence defect.

These results do not identify the threshold derivative with an atom in the full inverse Fourier–Laplace output. That identification still needs the corresponding continued point-seed and transform theorem. They do not construct or bound the continuation when both frequencies are nonzero, do not prove the full central kernel bound, and do not close `kernel_complete`. The existing exact Selberg identity is continued here only in the explicit zero-frequency case.
