# Compact Poincaré continuation

The actual zero-energy spinning Poincaré series now has a continuation through
`s = 1/2` in the uniform norm on every compact upper-half-plane observation set.
The construction covers every integer spin with one local parameter disk and a
quadratic spin bound. The compact set may cross modular seams or have empty
interior.

Write `s = 1/2 + κ` and `λ = s(1−s) = 1/4−κ²`. The endpoint
[`exists_compactPoincareContinuation`](../ConjectureD/Analytic/PoincareCompactContinuation.lean)
constructs a family `P J κ : C(K, ℂ)`, numbers `r,C > 0` with `r ≤ 1/8`, and proves:

* Every `P J` is norm analytic on `ball 0 r ∪ {κ | 0 < κ.re ∧ κ ≠ 1/2}`.
* `‖P J κ‖ ≤ C (1 + J²)` on the closed radius-`r` disk, with `r,C` chosen before `J`.
* On `κ.re > 3/2`, its value at every point of `K` is the original convergent
  `complexPoincareSeries 0 J (exponent κ)`.

The family and its bound are constructed from actual operators and ordinary
convergent series. No continuation, PDE witness, domain certificate, source
support bound or majorant is an input to this endpoint.

## Identification

The global complementary-cutoff cusp series is automorphic. On the open strip
`y > 1/2` it equals the original series minus its high-cusp seed; this is a
neighborhood identity, not only an equality on the closed fundamental domain.
Its derivatives are therefore identified without differentiating a boundary
identity.

Actual all-order Möbius derivative estimates and the Faà di Bruno formula retain
the image-height power needed for summable compact majorants. They prove spatial
`C∞` regularity of the original series for `Re s > 1`. Ordinary compact-test Green
identities and actual integral/sum interchange give its weak equation. Modular
covariance transports the complementary residual equation across all seams.
For `Re s > 2`, the complement and its prescribed source are genuine smooth-core
functions with finite actual value and gradient norms.

Finite-height core truncations converge in the completed energy norm. Every such
truncation is reconstructed by a compact smooth upper-half-plane periodization.
These two proved facts extend the ordinary compact-test equation to every form
test and put the complement in the actual Laplacian domain. The actual physical
Schur left inverse then identifies the complete residual response with that
original complementary series. Actual graph evaluation recovers its continuous
representative pointwise, including on thin compact sets.

## Continuation

The full shifted residual is analytic in quarter-weighted Hilbert norm. The
weighted Schur response has a genuine local Poisson jet analytic through
threshold. Membership in the closed weak-Poisson subspace is proved before the
bounded projection and elliptic evaluation are used. This supplies analytic
`C(K)` evaluation on arbitrary compact upper charts.

The actual physical Schur solution, Hilbert resolvent and operator-domain graph
map are norm analytic throughout `Re κ > 0`, except the constant pole `κ = 1/2`.
Their compact residual response agrees with the threshold family on the whole
physical overlap. A literal gluing preserves analyticity at the patch boundary;
the public bound uses a smaller closed disk inside that patch.

The high-cusp lift is an actual full-group periodization. A finite set of orbit
terms, uniform in spin and parameter on each compact observation, proves its
entire dependence in `C(K)` norm. Adding this lift gives the full series and its
common-region identification above. The source norm grows at most quadratically
in spin; the high-cusp compact bound is independent of spin.

## Scope

The reported uniform-norm continuation is one part of F1. The complete continued
spatial smoothness and Fourier–Laplace output, the matching positive spectral
kernel, the construction estimates and the actual counterexample family remain
open. A canonical global full threshold seed and stronger agreement throughout
`Re s > 1` have separate scratch evidence and are excluded from this promotion.
The current verification status and exact delivered source scope are recorded in
[STATE.md](STATE.md) and the [report](https://github.com/TheorySwampland/modular-bootstrap--lean/blob/b2d17308fda1d8f83c4ea431cf5262a1d7ee895d/research/modular-bootstrap-conjecture-d-lean/work/verification/report.json).
