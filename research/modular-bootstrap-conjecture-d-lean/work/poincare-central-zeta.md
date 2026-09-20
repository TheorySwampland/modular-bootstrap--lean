# Canonical central Kloosterman zeta

The canonical sources now construct a local central-zeta continuation and prove the nonzero-frequency arithmetic estimate required by [F2](../input/foundation.md#f2-a-sufficient-weak-joint-arithmetic-bound). The endpoint is [exists_centralZeta_zero_joint_bound](../ConjectureD/Analytic/PoincareCentralJointBound.lean#L22), in namespace `ConjectureD.Analytic.PoincareCentralZeta`:

```lean
theorem exists_centralZeta_zero_joint_bound :
    ∃ C : ℝ, 0 < C ∧ ∀ j J : ℤ, j ≠ 0 → J ≠ 0 →
      ‖centralZeta j J 0‖ ≤ C * |(j : ℝ) * (J : ℝ)|
```

The constant is chosen before both signed frequencies. This declaration has no supplied continuation, fundamental-domain estimate, base-frequency estimate or Selberg identity as a premise. Its parameter `0` means the threshold `s=1/2`, because [exponent](../ConjectureD/Analytic/CuspFourierCutoffProfile.lean#L17) is `s=1/2+κ`. This note records source signatures and the actual proof chain; it does not replace the delivery's built-environment type exports or axiom audit.

## Definition

The original function is [kloostermanDirichlet](../ConjectureD/Analytic/KloostermanDirichlet.lean#L37), the library `LSeries` of the actual finite Kloosterman coefficients at exponent `2*s`. Its positive-denominator expansion is

\[
\mathcal Z_{j,J}(s)=\sum_{c\ge1}S(j,J;c)c^{-2s}.
\]

Lean's finite sum `kloostermanSum j J k` has denominator `k+1`; the coefficient at denominator zero is explicitly zero. [kloostermanDirichlet_hasSum](../ConjectureD/Analytic/KloostermanDirichlet.lean#L98) and the adjacent summable-norm theorem establish genuine absolute convergence for `1 < s.re`. A totalized `LSeries` value outside that region is not used to define the continued threshold value.

At height `y>0`, let `F(y,j,J,κ)` be the [continuedFourierCoefficient](../ConjectureD/Analytic/PoincareFourierContinuation.lean#L22) obtained by applying the bounded ordinary horizontal Fourier functional to the actual compact Poincaré continuation. Define

\[
N_{y,j,J}(\kappa)=F(y,j,J,\kappa)-\mathbf1_{j=J}y^{1/2+\kappa}
-\operatorname{fourierRemainder}(y,j,J,1/2+\kappa).
\]

This is exactly [centralNumerator](../ConjectureD/Analytic/PoincareCentralNumerator.lean#L14). The remainder is the genuinely convergent phase-minus-one Fourier remainder; it is not a separately summed divergent central series or an identification with the physical operator `R`.

The denominator is the actual [centralFourierFactor](../ConjectureD/Analytic/PoincareCentralFactor.lean#L49):

\[
B_{y,j}(\kappa)=
\frac{2\pi^{1/2+\kappa}}{\Gamma(1/2+\kappa)}
|j|^\kappa\sqrt y\,K_\kappa(2\pi|j|y).
\]

Here the Gamma and Bessel functions are the constructed functions, with their proved analytic and integral properties. For `j≠0`, this factor is entire in `κ`, and its threshold value is `2√y K₀(2π|j|y)≠0`. Its equality with the ordinary central Fourier integral is proved for `0 < κ.re`, namely `Re s>1/2`; the threshold formula does not assert ordinary convergence of that central integral at `s=1/2`.

[centralQuotient and centralZeta](../ConjectureD/Analytic/PoincareCentralQuotient.lean#L12) are concrete definitions:

```lean
def centralQuotient (y : ℝ) (hy : 0 < y) (j J : ℤ) (κ : ℂ) : ℂ :=
  centralNumerator y hy j J κ / centralFourierFactor y j κ

def centralZeta (j J : ℤ) (κ : ℂ) : ℂ :=
  centralQuotient 1 zero_lt_one j J κ
```

Thus the reference-height quotient supplies the actual continuation germ. The definitions are total functions, but analytic and arithmetic interpretations are asserted only in the proved scopes below.

## Continuation

The numerator is analytic on the connected [horizontalFourierDomain](../ConjectureD/Analytic/PoincareFourierContinuation.lean#L18), namely `ball 0 r ∪ {κ | 0 < κ.re ∧ κ ≠ 1/2}` for the constructed observation radius. On the original convergence half-plane, [centralNumerator_eq_factor_mul_dirichlet](../ConjectureD/Analytic/PoincareCentralHeightCoherence.lean#L13) proves `N=B·kloostermanDirichlet` without any nonvanishing assumption. Consequently the quotient's exact common-region signature is:

```lean
theorem centralQuotient_eq_dirichlet_common (y : ℝ) (hy : 0 < y)
    (j J : ℤ) (hj : j ≠ 0) {κ : ℂ} (hκ : (1 / 2 : ℝ) < κ.re)
    (hd : centralFourierFactor y j κ ≠ 0) :
    centralQuotient y hy j J κ = kloostermanDirichlet j J (exponent κ)
```

The denominator condition in [this theorem](../ConjectureD/Analytic/PoincareCentralQuotient.lean#L124) is explicit. Global nonvanishing on the connected continuation domain is not assumed. Instead, [centralNumerator_cross_eqOn](../ConjectureD/Analytic/PoincareCentralHeightCoherence.lean#L23) continues the cross-multiplied identity `N_y B_v=N_v B_y` from the genuine common region. The nonzero threshold factors then give equality of quotient germs at every pair of positive heights, on one neighborhood simultaneously for all input spins.

The local analytic signature is [exists_radius_centralZeta_analytic](../ConjectureD/Analytic/PoincareCentralQuotient.lean#L79):

```lean
theorem exists_radius_centralZeta_analytic (j : ℤ) (hj : j ≠ 0) :
    ∃ r : ℝ, 0 < r ∧ ∀ J : ℤ,
      AnalyticOnNhd ℂ (centralZeta j J) (Metric.ball 0 r)
```

This radius may depend on the output frequency `j`; it is chosen before `J`. At threshold, [centralZeta_zero_eq_height](../ConjectureD/Analytic/PoincareCentralQuotient.lean#L89) permits every positive observation height. The resulting [ordinary Fourier coefficient identity](../ConjectureD/Analytic/PoincareCentralQuotient.lean#L112) is

\[
\widehat P_{0,J}(j;y;1/2)
=\mathbf1_{j=J}\sqrt y+B_{y,j}(0)\,\operatorname{centralZeta}(j,J,0)
+\operatorname{fourierRemainder}(y,j,J,1/2),\qquad j\ne0.
\]

## Arithmetic

The route starts with [kloostermanSum_selberg](../ConjectureD/Analytic/Selberg.lean#L214), proved for the actual finite unit sum. Gcd residue decomposition, signed divisibility and finite unit reindexing feed [kloostermanDirichlet_selberg](../ConjectureD/Analytic/KloostermanDirichletSelberg.lean#L85): for `m≠0 ∨ n≠0` and `Re s>1`,

\[
\mathcal Z_{m,n}(s)=\sum_{d\mid\gcd(|m|,|n|)}
d^{1-2s}\mathcal Z_{mn/d^2,1}(s).
\]

Each dilated series is proved summable before finite L-series linearity is used. The [HasSum endpoint](../ConjectureD/Analytic/KloostermanDirichletSelberg.lean#L120) retains the original positive-denominator series. Unit-inversion symmetry also supplies the source's normalization with frequency `1` first.

For two nonzero frequencies, [centralNumerator_selberg_cleared](../ConjectureD/Analytic/PoincareCentralSelbergCleared.lean#L16) multiplies the finite identity by the actual Fourier factors and continues it on the connected reference-height domain. The weight is exactly `d^(-2κ)`. This step does not divide at possible factor zeros. At `κ=0`, every relevant factor is proved nonzero and every weight is one, giving [centralZeta_zero_selberg](../ConjectureD/Analytic/PoincareCentralSelberg.lean#L13):

```lean
theorem centralZeta_zero_selberg (m n : ℤ) (hm : m ≠ 0) (hn : n ≠ 0) :
    centralZeta m n 0 = ∑ d ∈ (m.natAbs.gcd n.natAbs).divisors,
      centralZeta (m * n / (d : ℤ) ^ 2) 1 0
```

The natural divisors are positive. [Exact signed division](../ConjectureD/Analytic/SelbergDivisorArithmetic.lean#L7) proves `mn/d²=(m/d)(n/d)` and preserves nonzeroness, including negative frequencies. The threshold identity is therefore proved for the actual continuation, rather than supplied as the premise of a generic finite-sum estimate.

## Estimate

The normalized bound uses the actual **zero-energy, input-spin-one** seed `thresholdSeed 1`. This differs from F2's suggested auxiliary positive-energy seed `P₁,₁`, and the observation height is `y_N=1/(1+|N|)` rather than `1/|N|`. Both choices are explicit in this proof route.

[exists_thresholdSeed_one_high_bound](../ConjectureD/Analytic/PoincareThresholdCuspBound.lean#L99) combines the high lift, scalar profile and constrained point estimate to bound this seed by `C√y` for `|x|≤1/2`, `y≥2`. [exists_thresholdSeed_one_fd_bound](../ConjectureD/Analytic/PoincareThresholdFundamentalBound.lean#L39) supplies the remaining compact low-height part by continuity, covering the entire closed fundamental domain and its seams. Its statement has no estimate premise. The subsequent [height reduction](../ConjectureD/Analytic/PoincareThresholdHeightReduction.lean#L14) uses actual modularity to obtain `C/√y` for `0<y≤1`, and hence the same bound for the ordinary Fourier coefficient, uniformly in output frequency. This establishes the point bound before using it in the central arithmetic estimate.

Subtracting the direct term and the [proved remainder bound](../ConjectureD/Analytic/PoincareFourierRemainderThreshold.lean#L46) gives [the actual numerator estimate](../ConjectureD/Analytic/PoincareCentralBaseBound.lean#L15)

\[
|N_{y,N,1}(0)|\le\frac{C+1+C_R}{\sqrt y}\quad(0<y\le1).
\]

At `y_N`, the Bessel argument lies in the fixed interval `[π,2π]`. [The frequency factor bound](../ConjectureD/Analytic/PoincareCentralFrequencyBound.lean#L10) provides one `0<δ≤1/8` and one `D>0` such that, for every nonzero integer `N` and `‖κ‖≤δ`,

\[
B_{y_N,N}(\kappa)\ne0,\qquad
|B_{y_N,N}(\kappa)|\le D\sqrt{y_N}|N|^{\Re\kappa},\qquad
|B_{y_N,N}(\kappa)^{-1}|\le D\sqrt{1+|N|}|N|^{-\Re\kappa}.
\]

At `κ=0`, [the exact square-root product](../ConjectureD/Analytic/PoincareCentralBaseHeight.lean#L27) and height coherence give `|centralZeta N 1 0|≤(C+1+C_R)D(1+|N|)≤2(C+1+C_R)D|N|`. The conditional assembly theorem in [PoincareCentralBaseBound](../ConjectureD/Analytic/PoincareCentralBaseBound.lean#L39) is discharged by the actual fundamental-domain theorem in [exists_centralZeta_zero_base_bound](../ConjectureD/Analytic/PoincareCentralJointBound.lean#L12).

Finally, the finite Selberg formula and the exact normalized-frequency absolute value reduce the joint estimate to a finite sum of `1/d²`. [sum_reciprocal_sq_le_zeta_two](../ConjectureD/Analytic/SelbergFiniteZeta.lean#L8) bounds it by `π²/6`. Thus a base constant `C₀` yields the single joint constant `C₀π²/6`, independently of both signed frequencies.

## Scope

| Result | Exact scope |
| --- | --- |
| Canonical quotient analyticity | A neighborhood of `κ=0` for each nonzero output `j`, uniform over input `J`; height coherence is equality of local germs. |
| Uniform local disk | The actual Fourier factor and its inverse at the moving height `y_j`, uniformly in nonzero `j`, with the stated `|j|^{±Re κ}` weights. |
| Joint arithmetic bound | One `C>0` for `‖centralZeta j J 0‖≤C|jJ|`, with both signed frequencies nonzero. No uniform-disk joint-zeta bound is asserted. |
| One zero frequency | The quotient results allow `J=0` when `j≠0`. The original Dirichlet series also has [one-zero divisor formulas](../ConjectureD/Analytic/KloostermanDirichletSelberg.lean#L131) for `Re s>1`. Neither statement extends the joint bound by setting `jJ=0`. |
| Zero output and all-zero frequency | The nonzero-factor quotient theorems do not certify `centralZeta 0 J`. The [all-zero Dirichlet coefficient is the totient](../ConjectureD/Analytic/KloostermanDirichletZero.lean#L29), with genuine convergence for `Re s>1`; scalar threshold atoms and their normalization remain separately typed obligations. |

This supplies F2's nonzero-spin central arithmetic estimate and its local continuation/ordinary Fourier identification. The complete Fourier–Laplace measure output, scalar threshold-atom identification, full physical-kernel assembly and spatial positivity require their own bridges. No admissible spectrum or counterexample family follows from this arithmetic endpoint alone.
