# Proposition 2.3: statement correspondence

[中文](human-review-btz-entropy.md) · [Project](../README.md)

**Paper:** [arXiv:2609.39930](https://arxiv.org/abs/2609.39930). This guide compares Proposition 2.3, the observable in Section 6, and the saddle expansion in Appendix F with the Lean definitions. The paper's $\lambda$ is named `x` in the main contract and `energyRatio` in coefficient definitions.

## Entry point and quantifier order

[SmoothEntropy.lean](../BTZEntropy/SmoothEntropy.lean) proves

```lean
theorem smoothBTZEntropy_fixedGap : FixedGapSmoothEntropyFamilyExists
```

The full proposition in [Contract.lean](../BTZEntropy/Contract.lean) is

```lean
def FixedGapSmoothEntropyFamilyExists : Prop :=
  ∀ δ : ℝ, 0 ≤ δ → ∃ a₀ : ℝ, 1 ≤ a₀ ∧ ∃ family : ℝ → GapFamily.Spectrum,
    (∀ a : ℝ, a₀ ≤ a → GapFamily.RealizesGap a δ (family a)) ∧
    Filter.Tendsto
      (fun a => GapFamily.firstShiftedEnergy (GapFamily.gapFamilyCharge a) (family a))
      Filter.atTop (nhds δ) ∧
    Filter.Tendsto
      (fun a => GapFamily.firstShiftedEnergy (GapFamily.gapFamilyCharge a) (family a) / a)
      Filter.atTop (nhds 0) ∧
    ∀ (φ : SmoothKernel) (P : ℕ) (L U : ℝ), 0 < L → L ≤ U →
      ∃ C : ℝ, 0 < C ∧ ∃ A : ℝ, a₀ ≤ A ∧
        ∀ a : ℝ, A ≤ a → ∀ x ∈ Icc L U,
          0 < smoothCount φ (GapFamily.gapFamilyCharge a) (family a)
            (x * GapFamily.gapFamilyCharge a) ∧
          |smoothEntropy φ (GapFamily.gapFamilyCharge a) (family a)
              (x * GapFamily.gapFamilyCharge a) -
            entropyTruncation φ x (GapFamily.gapFamilyCharge a) P| ≤
            C / GapFamily.gapFamilyCharge a ^ (P + 1)
```

For each fixed real $\delta\ge0$, a single family is chosen before quantifying over kernels and orders. Thus the same family satisfies Theorem 2.2(ii) and every stated entropy expansion. It is not chosen separately for each kernel or each truncation order.

The charge remains $c=12a+1$. `RealizesGap a δ` supplies the spectral class and exact shifted primary gap $\delta$, with the same two limits as Theorem 2.2(ii). The stronger unique scalar, multiplicity-one lowest primary is a property of the constructed witness, not a hypothesis. See the [Theorem 2.2 guide](human-review-gap-family.en.md) for the shared spectrum definitions.

The expansion is evaluated at the exact center $E=xc=\lambda c$. `P : ℕ` includes zero. For each fixed kernel, order, and interval $[L,U]\subset(0,\infty)$, constants `C > 0` and `A ≥ a₀` are chosen before `a` and `x`. This is the uniform remainder $O(c^{-P-1})$: its constants may depend on $\delta,\phi,P,L,U$, but not on the subsequently quantified $a$ or $x$. Every nonempty compact subset of the positive axis lies in such an interval. Positivity of the smoothed count is included at the same threshold, so the logarithm has the intended domain.

## Fixed smooth kernel

[Observable.lean](../BTZEntropy/Observable.lean) defines

```lean
structure SmoothKernel where
  toFun : ℝ → ℝ
  smooth : ContDiff ℝ ∞ toFun
  nonneg : ∀ u, 0 ≤ toFun u
  compactSupport : HasCompactSupport toFun
  normalized : ∫ u, toFun u = 1
```

These fields encode $\phi\in C_c^\infty(\mathbb R)$, $\phi\ge0$, and integral one. The function coercion allows `φ u` to mean `φ.toFun u`. The kernel is selected before the large-`a` limit; it is a single real function, not an `a`-dependent kernel family. No symmetry assumption or numerical width restriction is added.

## Full-state observable

The paper uses

$$
N_\phi(E)=\sum_s d_s\phi(E_s-E),\qquad S_\phi(E)=\log N_\phi(E).
$$

The Lean observable uses the same sign in the kernel argument. `smoothCount` is the sum of `smoothTerm`, and `smoothEntropy` is its `Real.log`. Since Lean's real logarithm is totalized, the positive-count conclusion in the main proposition is essential to its intended interpretation.

The state labels retain primary and left/right descendant levels rather than grouping all states with the same energy and spin:

```lean
abbrev StateLevel (s : GapFamily.Spectrum) :=
  (ℕ × ℕ) ⊕ (s.support × (ℕ × ℕ))

def stateMultiplicity (s : GapFamily.Spectrum) : StateLevel s → ℕ
  | .inl (nL, nR) => vacuumPartitionCount nL * vacuumPartitionCount nR
  | .inr (p, nL, nR) => s.multiplicity p * partitionCount nL * partitionCount nR

def stateEnergy (c : ℝ) (s : GapFamily.Spectrum) : StateLevel s → ℝ
  | .inl (nL, nR) => (nL : ℝ) + (nR : ℝ) - c / 12
  | .inr (p, nL, nR) =>
      GapFamily.dimension p + (nL : ℝ) + (nR : ℝ) - c / 12
```

The left branch contains the vacuum module; the right branch contains each primary and all its descendants. There is no spin projection. Summing over pairs with $n_L+n_R=N$ gives the paper's $p_2(N)=\sum_{\ell=0}^N p(\ell)p(N-\ell)$. `partitionCount n` counts `Nat.Partition n`; `vacuumPartitionCount n` counts partitions with no part equal to one, implementing the vacuum level-one exclusion.

The nonvacuum energy $\Delta_p+n_L+n_R-c/12$ equals $\widehat E_p-1/12+N$, since $\widehat E_p=\Delta_p-(c-1)/12$. Thus the finite-charge $1/12$ difference between shifted primary energy and cylinder energy is retained.

Grouping module/level labels with the same energy and spin simply adds their multiplicities. `smoothTerm_hasFiniteSupport` proves that, for a `TorusAdmissible` spectrum, only finitely many labels contribute at any fixed `E` with a compactly supported kernel. This justifies the finite regrouping and the intended use of `tsum`; the observable has no artificial truncation parameter.

## Entropy truncation

The paper's target is

$$
S_\phi(\lambda c)=2\pi c\sqrt{\lambda/3}-\tfrac12\log c+
C_{0,\phi}(\lambda)+\sum_{m=1}^P C_{m,\phi}(\lambda)c^{-m}+O(c^{-P-1}).
$$

The explicit part is [Contract.lean](../BTZEntropy/Contract.lean)'s

```lean
def entropyTruncation (φ : SmoothKernel) (x c : ℝ) (P : ℕ) : ℝ :=
  leadingAction x c - (1 / 2 : ℝ) * Real.log c +
    ∑ m ∈ Finset.range (P + 1), entropyCoefficient φ x m / c ^ m
```

[Coefficient.lean](../BTZEntropy/Coefficient.lean) defines `saddleRadius x = sqrt (12 * x)` and `leadingAction x c = π * c * saddleRadius x / 3`, equal to $2\pi c\sqrt{x/3}$ for $x>0$. The sum includes $m=0,\ldots,P$; consequently `P = 0` retains the constant term. Coefficients take only the kernel, energy ratio, and order as arguments; they have no gap or spectrum parameter.

## Constant term and amplitude

Write $r=\sqrt{12\lambda}$, $\beta_*=2\pi/r$, and $\widetilde\beta_*=4\pi^2/\beta_*$. The code names these `saddleRadius`, `saddleBeta`, and `dualSaddleBeta`. Its constant term is

$$
C_{0,\phi}(\lambda)=\tfrac12\log6-\tfrac32\log r+
\log K_\phi(\beta_*)+\log V(\widetilde\beta_*),
$$

with

$$
K_\phi(\beta)=\int_{\mathbb R}\phi(u)e^{\beta u}\,du,\qquad
V(u)=\prod_{m=2}^{\infty}(1-e^{-mu})^{-2},\qquad
A_\phi(\beta)=K_\phi(\beta)V(4\pi^2/\beta).
$$

These are `kernelTransform`, `boundaryGravitonFactor`, and `amplitude`. The sign $+\beta u$ matches the observable's $\phi(E_s-E)$. The product is indexed by natural `m` using `m + 2`, so its first factor is the paper's $m=2$ factor. `constantCoefficient` records the four logarithmic terms in the displayed order.

## Higher coefficient algorithm

Appendix F specifies the positive-order entropy coefficients through the formal logarithm of the normalized saddle counting series:

$$
\log\left[\frac{1}{A_\phi(\beta_*)}\sum_{m\ge0}t^m(\mathcal L_m A_\phi)(\beta_*)\right]
=\sum_{m\ge1}C_{m,\phi}(\lambda)t^m.
$$

Lean computes these using finite Taylor–Gaussian operations and finite polynomial logarithms, rather than directly defining the appendix's closed differential operator $\mathcal L_m$.

`countCorrectionPolynomial φ x N` stores only the positive-degree part $u(t)=\sum_{m=1}^N q_m t^m$. `logarithmicCoefficient φ x n` extracts the coefficient of $t^n$ from

$$
\sum_{k=1}^{n}\frac{(-1)^{k-1}}k u(t)^k.
$$

This finite expression suffices because $u$ has zero constant term. In the code the sum index is `j = k - 1`, and `.coeff n` extracts the coefficient. The zero-order entropy coefficient is treated separately as `constantCoefficient`.

The normalized count coefficient is

```lean
def saddleCountCoefficient (φ : ℝ → ℝ) (energyRatio : ℝ) (m : ℕ) : ℝ :=
  gaussianEvaluation (saddleHessian energyRatio)
      ((amplitudeTaylor φ energyRatio (2 * m) * phaseExponential energyRatio (2 * m)).coeff (2 * m)) /
    amplitude φ (saddleBeta energyRatio)
```

The denominator is $A_\phi(\beta_*)$. `phaseConstant = π²/3` and `saddleHessian x = 2 * phaseConstant / saddleBeta x ^ 3` encode the second derivative of $f_\lambda(\beta)=\lambda\beta+\pi^2/(3\beta)$ at its saddle.

The nested type `Polynomial (Polynomial ℝ)` uses an outer variable $\varepsilon=c^{-1/2}$ and an inner saddle-displacement variable $v$:

* `amplitudeTaylor` encodes $A_\phi^{(j)}(\beta_*)\varepsilon^j v^j/j!$ using `iteratedDeriv` and two nested monomials.
* `phaseDeviation` starts at outer degree one and inner degree three. It represents $c[f(\beta_*+\varepsilon v)-f(\beta_*)-f''(\beta_*)\varepsilon^2v^2/2]$, using the Taylor coefficients of $\pi^2/(3\beta)$.
* `phaseExponential` takes a finite exponential power sum with coefficients $1/j!$.
* `.coeff (2 * m)` selects $\varepsilon^{2m}=c^{-m}$ before Gaussian evaluation.

`gaussianEvaluation` applies normalized imaginary Gaussian moments termwise. `imaginaryGaussianMoment h n` is zero for odd `n`; for even `n` it is

$$
(-1)^{n/2}\frac{n!}{2^{n/2}(n/2)!h^{n/2}}.
$$

The sign comes from the vertical contour displacement. This also explains why odd powers do not contribute to the real inverse-charge expansion.

An explicit first-order connection is proved by `entropyCoefficient_one_smoothKernel` in [Analytic/Amplitude.lean](../BTZEntropy/Analytic/Amplitude.lean). For a smooth kernel and positive energy ratio, the algorithm's first coefficient equals `firstEntropyCoefficient`, namely

$$
-\frac{3\beta_*}{16\pi^2}\left(3+12\beta_*\frac{A_\phi'(\beta_*)}{A_\phi(\beta_*)}
+4\beta_*^2\frac{A_\phi''(\beta_*)}{A_\phi(\beta_*)}\right).
$$

The code writes the prefactor as $-\beta_* /(16\,\mathrm{phaseConstant})$. This first-order equality alone is not a proof of equality with every closed operator in the appendix. The all-orders connection below identifies the actual reference integral and its expansion.

## BTZ reference integral

The paper specifies

$$
Z_{\rm BTZ}^{\rm pert}(\beta)=e^{\pi^2c/(3\beta)}V(4\pi^2/\beta),\qquad
N_\phi^{\rm BTZ}(E)=\int_{\gamma-i\infty}^{\gamma+i\infty}
\frac{d\beta}{2\pi i}\,e^{\beta E}K_\phi(\beta)Z_{\rm BTZ}^{\rm pert}(\beta).
$$

`perturbativeBTZTransform` in [ReferenceAssembly.lean](../BTZEntropy/Analytic/ReferenceAssembly.lean) is the positive-real-axis expression. [ReferenceInversionContour.lean](../BTZEntropy/Analytic/ReferenceInversionContour.lean) defines `complexPerturbativeBTZTransform` and the three-factor integrand `btzInverseIntegrand`.

The contour is `saddleContour β t = β + t * I`, defined in [SaddlePhase.lean](../BTZEntropy/Analytic/SaddlePhase.lean). `complexKernelTransform` in [ComplexKernel.lean](../BTZEntropy/Analytic/ComplexKernel.lean) is the zeroth `complexKernelMoment`, the integral of $\phi(u)e^{zu}$. Thus it uses the same smoothing kernel, extended to complex inverse temperature.

The complex determinant is encoded in [ComplexDeterminant.lean](../BTZEntropy/Analytic/ComplexDeterminant.lean) using a modularly transformed Euler product:

$$
(1-e^{-4\pi^2/z})^2\frac{2\pi}{z}
\exp\left(\frac{z-4\pi^2/z}{12}\right)
\left[\prod_{n\ge1}(1-e^{-nz})\right]^{-2}.
$$

`complexDualBoundaryGravitonFactor_ofReal` identifies it with $V(4\pi^2/\beta)$ for real $\beta>0$, and `analyticAt_complexDualBoundaryGravitonFactor` gives analyticity on the right half-plane. This representation is not a freely chosen new determinant.

`btzCount_eq_inverseContour` identifies the reference count with

```lean
((1 / (2 * Real.pi) : ℂ) *
  ∫ t : ℝ, btzInverseIntegrand φ (saddleBeta x) (x * c) c t).re
```

The factor $1/(2\pi)$ follows from $d\beta=i\,dt$; the center is exactly $xc$. `integrable_btzInverseIntegrand` proves integrability for `x > 0` and `c ≥ 0`, which covers the main theorem's eventual parameter range. The `.re` records the real part used for `btzCount`.

## Uniform expansion of the reference count

[Analytic/SaddleExpansionUniform.lean](../BTZEntropy/Analytic/SaddleExpansionUniform.lean) proves `uniformSaddleCountExpansion_btzCount`. The predicate it supplies, defined in [SaddleEntropy.lean](../BTZEntropy/Analytic/SaddleEntropy.lean), states that for every order and positive compact interval there are uniform constants with

$$
\left|\frac{N_\phi^{\rm BTZ}(xc)}{\mathrm{saddleCountScale}(\phi,x,c)}
-\left(1+\mathrm{countCorrectionPolynomial}(\phi,x,P)(c^{-1})\right)\right|
\le D c^{-P-1}.
$$

[Prefactor.lean](../BTZEntropy/Analytic/Prefactor.lean) defines

$$
\mathrm{saddleCountScale}=\frac{e^{\mathrm{leadingAction}}}{\sqrt c}
\frac{A_\phi(\beta_*)}{\sqrt{2\pi f''(\beta_*)}}.
$$

Since $f''(\beta_*)=r^3/(12\pi)$, the prefactor is $\sqrt6 A_\phi(\beta_*)/r^{3/2}$, matching the paper after factoring out the amplitude. The remaining normalized correction has constant term one.

`saddleCount_log_bound_on_charge` in [SaddleEntropyUniform.lean](../BTZEntropy/Analytic/SaddleEntropyUniform.lean) converts such a count expansion to positivity and an entropy error bound against the same `entropyTruncation`, along $c=12a+1$. Applying it to `btzCount` connects the finite coefficient algorithm to the specified BTZ integral at every finite order.

The final main proposition concerns the actual discrete spectrum's `smoothEntropy`; the truncation coefficients have no spectrum-dependent freedom. The connection to the BTZ integral is the basis for their interpretation as its coefficients. The formalization does not directly define every appendix operator in closed form or assert a separately proved symbolic identity with each such operator.

## Audit

The release acceptance criterion permits only `propext`, `Classical.choice`, and `Quot.sound` as axiom dependencies of the main theorem. It excludes `sorryAx` and additional mathematical axioms. See [Audit/Summary.lean](../Audit/Summary.lean) and the [verification guide](verification.en.md). This assumption audit does not substitute for human review of the contract and its relation to the paper.
