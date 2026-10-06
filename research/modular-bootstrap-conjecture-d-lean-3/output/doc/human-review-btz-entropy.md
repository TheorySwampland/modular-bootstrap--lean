# Proposition 2.3：原题与 Lean 陈述对照解读

最相关的文档与 Lean 文件：

| 类型 | 文件 | 用途 |
| --- | --- | --- |
| 原题 | [02-setup.tex](../../input/source/paper/sections/02-setup.tex#L239) | Proposition 2.3 的完整陈述 |
| 原题 | [06-entropy.tex](../../input/source/paper/sections/06-entropy.tex)、[Appendix F](../../input/source/paper/appendices/F-spectral-asymptotics.tex#L534) | 观测量、BTZ 积分与系数的定义 |
| 文档 | [input/btz-entropy.md](../../input/btz-entropy.md) | 熵目标的参数、观测量与一致性约定 |
| 文档 | [Theorem 2.2 对照解读](human-review-gap-family.md) | 本命题沿用的谱类与固定 gap 定义 |
| Lean | [BTZEntropy/SmoothEntropy.lean](../BTZEntropy/SmoothEntropy.lean#L77) | 最终定理 `smoothBTZEntropy_fixedGap` |
| Lean | [BTZEntropy/Contract.lean](../BTZEntropy/Contract.lean) | 完整命题与熵截断式 |
| Lean | [BTZEntropy/Observable.lean](../BTZEntropy/Observable.lean) | 平滑核、全状态标签、计数与熵 |
| Lean | [BTZEntropy/Coefficient.lean](../BTZEntropy/Coefficient.lean) | 指定系数的实际定义与有限算法 |

本文逐项对照 [Proposition 2.3](../../input/source/paper/sections/02-setup.tex#L239) 与实际 Lean 陈述：原题如何选择族、使用什么观测量、要求怎样的一致展开，以及怎样指定系数。原题关键内容与对应代码放在同一阅读位置，解释两者的连接与编码差异，供 Owner 判断转换是否忠实。

原题内容按条款摘述，公式沿用原文符号；代码直接摘自源码，定理只展示证明体之前的声明。原文的 $\lambda$ 在主声明里叫 `x`，在系数定义里叫 `energyRatio`。

## 从原题的展开式到完整命题

原题要求 Theorem 2.2(ii) 的族可以选成：对每个固定 $\delta\ge0$，在精确中心 $E=\lambda c$，对每个固定整数 $P\ge0$ 有

$$
S_\phi(\lambda c)
=2\pi c\sqrt{\frac{\lambda}{3}}-\frac12\log c
+C_{0,\phi}(\lambda)
+\sum_{m=1}^{P}\frac{C_{m,\phi}(\lambda)}{c^m}
+O_P(c^{-P-1}).
$$

原题还要求误差在 $\lambda\in(0,\infty)$ 的紧子集上一致，系数来自使用同一个核、对所有自旋求和的单个 perturbative BTZ saddle。先看承载整条命题的代码，再分别对照这些部分：

[`smoothBTZEntropy_fixedGap`（L77）](../BTZEntropy/SmoothEntropy.lean#L77)：

```lean
theorem smoothBTZEntropy_fixedGap : FixedGapSmoothEntropyFamilyExists
```

这个入口没有额外前提。它的命题名完整展开如下：

[`FixedGapSmoothEntropyFamilyExists`（L95）](../BTZEntropy/Contract.lean#L95)：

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

原题的“这些族可以选成”对应 `∃ family`，它在 `∀ φ`、`∀ P` 之前；因此同一个所选族要同时支持所有核和所有有限阶数。固定间隙 $\delta$ 则在选族之前给定。前半段的 `RealizesGap` 和两条 `Tendsto` 承接 Theorem 2.2(ii)，后半段用 `∧` 将熵性质加在同一个族上。

原题的渐近记号在这里没有采用一个叫 `O` 的自定义谓词，而是直接给出误差界。逐项对应如下：

| 原题要求 | 完整命题中的编码 |
| --- | --- |
| 每个固定整数 $P\ge0$ | `P : ℕ`，包括零 |
| 精确中心 $E=\lambda c$ | `x * GapFamily.gapFamilyCharge a` |
| $\lambda$ 在正紧区间内 | `0 < L → L ≤ U → ... ∀ x ∈ Icc L U` |
| 一致余项 $O_P(c^{-P-1})$ | 先取 `C > 0`、`A ≥ a₀`，再对所有 `a ≥ A` 和区间内 `x` 要求绝对误差不超过 `C / c ^ (P + 1)` |

这里 `Icc L U` 是闭区间 $[L,U]$。每个非空正紧集都包含在这样的区间内，所以这一写法承接原题的“正半轴紧子集”。`C`、`A` 可以依赖此前固定的 $\delta,\phi,P,L,U$，但不能逐个依赖后面量化的 `a`、`x`，这正是一致性在代码中的位置。

原文取对数处需要正计数；代码将 `0 < smoothCount ...` 与误差界并列，使用同一阈值 `A`。下面先确认“同一个族”，再确认误差式中两个自定义函数确实是原题的观测量和截断式。

## 同一个固定间隙族

原题引用的 Theorem 2.2(ii) 要求 $\widetilde Z_{a,\delta}\in\mathcal U_c$、$\widehat E_1=\delta$，并有 $\widehat E_1\to\delta$、$\widehat E_1/a\to0$。主命题前半段通过这些定义调用它：

[`gapFamilyCharge`（L17）](../GapFamily/GapFamilyContract.lean#L17)、[`RealizesGap`（L32）](../GapFamily/GapFamilyContract.lean#L32)、[`firstShiftedEnergy`（L20）](../GapFamily/GapFamilyContract.lean#L20)：

```lean
def gapFamilyCharge (a : ℝ) : ℝ := 12 * a + 1

def RealizesGap (a g : ℝ) (s : Spectrum) : Prop :=
  PureAdmissible (gapFamilyCharge a) s ∧ HasUnitScalarGap s (a + g)

def firstShiftedEnergy (c : ℝ) (s : Spectrum) : ℝ := firstDimension s - shift c
```

`gapFamilyCharge a` 对应 $c=12a+1$；`PureAdmissible` 对应 $Z\in\mathcal U_c$；`HasUnitScalarGap s (a + δ)` 指定首维数 $a+\delta$，从而经 `firstShiftedEnergy` 得到原题的 $\widehat E_1=\delta$。这里的 `GapFamily.` 只是命名空间前缀。

代码选择单位重数的唯一标量首态，是原题允许的族中更具体的见证选择。主命题要求这个见证同时具有熵展开，没有把首态条件作为额外假设交给调用者。

共享定义沿 [Theorem 2.2 导读的“读谱类条件”](human-review-gap-family.md#读谱类条件) 与 [“读精确间隙”](human-review-gap-family.md#读精确间隙) 展开：在那里逐段给出了 `Spectrum`、`PureAdmissible`、`TorusAdmissible`、character 配分函数、`HasUnitScalarGap`、`HasGap` 和 `firstDimension` 的代码。读完再回到本页的完整命题，核对 `δ` 在 `RealizesGap a δ (family a)` 中的位置，以及两条 `Tendsto` 是否确实使用这一族。

## 固定平滑核如何进入类型

[原题在命题之前](../../input/source/paper/sections/02-setup.tex#L225) 选取的核满足

$$
\phi\in C_c^\infty(\mathbb R),\qquad \phi\ge0,\qquad
\int_{\mathbb R}\phi(u)\,du=1,
$$

且形状、宽度固定。对应代码将函数及这些性质装在一个类型中：

[`SmoothKernel`（L30）](../BTZEntropy/Observable.lean#L30)、[`instance : CoeFun`（L37）](../BTZEntropy/Observable.lean#L37)：

```lean
structure SmoothKernel where
  toFun : ℝ → ℝ
  smooth : ContDiff ℝ ∞ toFun
  nonneg : ∀ u, 0 ≤ toFun u
  compactSupport : HasCompactSupport toFun
  normalized : ∫ u, toFun u = 1

instance : CoeFun SmoothKernel (fun _ => ℝ → ℝ) := ⟨SmoothKernel.toFun⟩
```

原题的 $C_c^\infty$ 在代码中拆成 `smooth : ContDiff ℝ ∞ toFun` 与 `compactSupport : HasCompactSupport toFun`；非负性、归一化分别由 `nonneg`、`normalized` 承接。`toFun` 才是实际实函数，`CoeFun` 使后面的 `φ u` 自动调用它。

“固定形状和宽度”对应主命题中先选 `φ`、后让 `a` 变大的量词顺序；这里传入的是一个 `ℝ → ℝ`，而不是随 `a` 改变的核族。代码并未另加固定宽度数值或要求对称性。

## 从原题的状态计数到求和标签

原文定义

$$
N_\phi(E)=\sum_s d_s\,\phi(E_s-E),\qquad
S_\phi(E)=\log N_\phi(E),
$$

并要求包含真空、所有 Virasoro 后裔及所有自旋。[Section 6](../../input/source/paper/sections/06-entropy.tex#L29) 以不同的 $(E_s,J_s)$ 为标签，将同一标签的简并度合入 $d_s$。Lean 先按 primary 与左右后裔能级标记各项，代码如下：

[`smoothEntropy`（L125）](../BTZEntropy/Observable.lean#L125)、[`smoothCount`（L121）](../BTZEntropy/Observable.lean#L121)、[`smoothTerm`（L115）](../BTZEntropy/Observable.lean#L115)：

```lean
def smoothEntropy (φ : SmoothKernel) (c : ℝ) (s : GapFamily.Spectrum)
    (E : ℝ) : ℝ := Real.log (smoothCount φ c s E)

def smoothCount (φ : SmoothKernel) (c : ℝ) (s : GapFamily.Spectrum)
    (E : ℝ) : ℝ := ∑' v : StateLevel s, smoothTerm φ c s E v

def smoothTerm (φ : SmoothKernel) (c : ℝ) (s : GapFamily.Spectrum)
    (E : ℝ) (v : StateLevel s) : ℝ :=
  (stateMultiplicity s v : ℝ) * φ (stateEnergy c s v - E)
```

对照原式，`stateMultiplicity s v` 承接 $d_s$，`stateEnergy c s v` 承接 $E_s$，而 `smoothTerm` 完整保留 $\phi(E_s-E)$ 的实参方向。`smoothCount` 是 $N_\phi$，`smoothEntropy` 外层的 `Real.log` 是 $S_\phi$。Lean 的实对数是总函数，所以主命题另有正计数条件，以承接原文“在 $N_\phi>0$ 处取对数”的使用范围。

关键差异在原文的状态标签怎样落成 `StateLevel`，而不在求和函数的名字。原文 [后裔计数式](../../input/source/paper/sections/06-entropy.tex#L47) 使用总能级 $N$，其 multiplicity 为 $p_2(N)=\sum_{\ell=0}^{N}p(\ell)p(N-\ell)$；能量是 $\widehat E-1/12+N$。Lean 保留左右能级 `nL`、`nR`，将这一步求和展开：

[`StateLevel`（L70）](../BTZEntropy/Observable.lean#L70)、[`stateMultiplicity`（L74）](../BTZEntropy/Observable.lean#L74)、[`stateEnergy`（L79）](../BTZEntropy/Observable.lean#L79)：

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

`⊕` 是和类型，`.inl` 和 `.inr` 分别匹配两种标签。左支只带两个自然数能级；右支还带一个 `p : s.support`。类型位置的 `s.support` 是带成员证明的权重对，使用 `p` 时 Lean 可把它转换回实际权重对。

真空模块对应 `.inl (nL,nR)`，其本征维数从零起；非真空 primary 及其后裔对应 `.inr (p,nL,nR)`。后者的重数是 $d_p\,p(n_L)p(n_R)$，把所有 $n_L+n_R=N$ 的项合并就回到原文的 $d_p p_2(N)$。

`stateEnergy` 对非真空支使用 $\Delta_p+n_L+n_R-c/12$。结合 $\widehat E_p=\Delta_p-(c-1)/12$，它与原文的 $\widehat E_p-1/12+N$ 相同，有限中心荷下的 $1/12$ 没有被略去。这里 `dimension p` 的实际定义是 `p.1 + p.2`，见 [Contract.lean](../GapFamily/Contract.lean#L24)。

原题把相同 $(E_s,J_s)$ 的项合并，代码保留各个模块、能级标签并分别加权；由于每项只通过能量进入同一个核，合并时就是将这些重数相加。整个 `StateLevel` 都参与求和，没有固定自旋筛选。下面的有限支撑声明还会确认这里实际只有有限个非零贡献，重组不依赖发散求和的约定。

原题中的分拆数 $p(n)$ 与真空的 level-one 排除分别实现为：

[`partitionCount`（L40）](../BTZEntropy/Observable.lean#L40)、[`vacuumPartitionCount`（L43）](../BTZEntropy/Observable.lean#L43)：

```lean
def partitionCount (n : ℕ) : ℕ := Fintype.card (Nat.Partition n)

def vacuumPartitionCount (n : ℕ) : ℕ :=
  Fintype.card {p : Nat.Partition n // 1 ∉ p.parts}
```

`Fintype.card` 取有限类型的元素数。`Nat.Partition n` 是整数分拆类型；`{p : ... // ...}` 是满足后方条件的 subtype。Owner 可在第二个定义直接看到排除部件 `1` 的条件，并据此对照真空后裔的计数。

`tsum` 是总定义，不能只看求和符号就略过其有效性。这里可停在一个已证声明：

[`smoothTerm_hasFiniteSupport`（L140）](../BTZEntropy/Observable.lean#L140)：

```lean
theorem smoothTerm_hasFiniteSupport (φ : SmoothKernel) {c : ℝ}
    {s : GapFamily.Spectrum} (hs : GapFamily.TorusAdmissible c s) (E : ℝ) :
    Function.HasFiniteSupport (smoothTerm φ c s E)
```

其前提只需要同一谱的 `TorusAdmissible`；`Function.HasFiniteSupport` 表示只有有限个标签的 `smoothTerm` 不为零。这就把原题紧支撑平滑核下的状态求和接到实际有限的非零贡献，也使前面按能量、自旋合并标签的解释有了代码依据。观测量无需另传一个人为截断参数。

## 展开式的各项怎样放进误差界

原题把 $S_\phi(\lambda c)$ 写成“显式截断式加余项”。Lean 将显式部分命名为 `entropyTruncation`，在主命题中从 `smoothEntropy` 减去它，再取绝对值：

[`entropyTruncation`（L68）](../BTZEntropy/Contract.lean#L68)：

```lean
def entropyTruncation (φ : SmoothKernel) (x c : ℝ) (P : ℕ) : ℝ :=
  leadingAction x c - (1 / 2 : ℝ) * Real.log c +
    ∑ m ∈ Finset.range (P + 1), entropyCoefficient φ x m / c ^ m
```

[`leadingAction`（L55）](../BTZEntropy/Coefficient.lean#L55)、[`saddleRadius`（L43）](../BTZEntropy/Coefficient.lean#L43)、[`entropyCoefficient`（L128）](../BTZEntropy/Coefficient.lean#L128)：

```lean
def leadingAction (energyRatio c : ℝ) : ℝ := Real.pi * c * saddleRadius energyRatio / 3

def saddleRadius (energyRatio : ℝ) : ℝ := Real.sqrt (12 * energyRatio)

def entropyCoefficient (φ : ℝ → ℝ) (energyRatio : ℝ) : ℕ → ℝ
  | 0 => constantCoefficient φ energyRatio
  | n + 1 => logarithmicCoefficient φ energyRatio (n + 1)
```

把原式与这几行逐项对照：

| 原题的项 | 代码中的项与表示差异 |
| --- | --- |
| $2\pi c\sqrt{\lambda/3}$ | `leadingAction x c` 写作 $\pi c\sqrt{12x}/3$，在 `x = λ > 0` 时相同 |
| $-\frac12\log c$ | `- (1 / 2 : ℝ) * Real.log c` |
| $C_{0,\phi}(\lambda)$ | `entropyCoefficient φ x 0 = constantCoefficient φ x` |
| $\sum_{m=1}^{P}C_{m,\phi}(\lambda)/c^m$ | 与零阶项合并为 `m ∈ Finset.range (P + 1)` 的和 |

`Finset.range (P + 1)` 列出 $0,\ldots,P$，所以 `P = 0` 时仍保留常数项，且高阶和不多出一项。主命题最后的 `C / ... ^ (P + 1)` 是扣除这一截断式后的余项阶数。

原题还指定 $C_{m,\phi}$ 只能依赖核与能量比。代码中 `entropyCoefficient` 的实参只有 `φ`、`energyRatio` 和阶数，没有 gap、谱族或原子选择参数。接下来需要检查这个确定的函数如何承接原题指定的系数。

## 常数项与核、determinant 的对应

原文 [Section 6 的常数项](../../input/source/paper/sections/06-entropy.tex#L463) 是

$$
C_{0,\phi}(\lambda)=\frac12\log6-\frac32\log r
+\log K_\phi(\beta_*)+\log V(\widetilde\beta_*),
\qquad r=\sqrt{12\lambda},\quad
\beta_*=\frac{2\pi}{r},\quad
\widetilde\beta_*=\frac{4\pi^2}{\beta_*}.
$$

`r` 已对应 `saddleRadius`。其余量及常数项的代码是：

[`constantCoefficient`（L61）](../BTZEntropy/Coefficient.lean#L61)、[`saddleBeta`（L45）](../BTZEntropy/Coefficient.lean#L45)、[`dualSaddleBeta`（L47）](../BTZEntropy/Coefficient.lean#L47)：

```lean
def constantCoefficient (φ : ℝ → ℝ) (energyRatio : ℝ) : ℝ :=
  (1 / 2 : ℝ) * Real.log 6 - (3 / 2 : ℝ) * Real.log (saddleRadius energyRatio) +
    Real.log (kernelTransform φ (saddleBeta energyRatio)) +
    Real.log (boundaryGravitonFactor (dualSaddleBeta energyRatio))

def saddleBeta (energyRatio : ℝ) : ℝ := 2 * Real.pi / saddleRadius energyRatio

def dualSaddleBeta (energyRatio : ℝ) : ℝ := 4 * Real.pi ^ 2 / saddleBeta energyRatio
```

`constantCoefficient` 的四项按原式顺序写出；`saddleBeta` 与 `dualSaddleBeta` 分别承接 $\beta_*$、$\widetilde\beta_*$。尚需打开 $K_\phi$、$V$ 两个函数，而不能仅凭名称认定相同。原文给出

$$
K_\phi(\beta)=\int_{\mathbb R}\phi(u)e^{\beta u}\,du,\qquad
V(u)=\prod_{m=2}^{\infty}(1-e^{-mu})^{-2},\qquad
A_\phi(\beta)=K_\phi(\beta)V(4\pi^2/\beta).
$$

它们分别对应：

[`kernelTransform`（L31）](../BTZEntropy/Coefficient.lean#L31)、[`boundaryGravitonFactor`（L36）](../BTZEntropy/Coefficient.lean#L36)、[`amplitude`（L40）](../BTZEntropy/Coefficient.lean#L40)：

```lean
def kernelTransform (φ : ℝ → ℝ) (β : ℝ) : ℝ :=
  ∫ u : ℝ, φ u * Real.exp (β * u)

def boundaryGravitonFactor (u : ℝ) : ℝ :=
  ∏' m : ℕ, ((1 - Real.exp (-((m + 2 : ℕ) : ℝ) * u)) ^ 2)⁻¹

def amplitude (φ : ℝ → ℝ) (β : ℝ) : ℝ :=
  kernelTransform φ β * boundaryGravitonFactor (4 * Real.pi ^ 2 / β)
```

`kernelTransform` 的积分与原式同用 $+\beta u$；它与计数中 $\phi(E_s-E)$ 的方向相配。`boundaryGravitonFactor` 中自然数 `m` 从零开始，故以 `m + 2` 表达原题从二开始的乘积；平方后取逆对应指数 $-2$。`amplitude` 则把这两个函数按原题的 $A_\phi$ 相乘。

这些对应既用于常数项，也决定高阶项中对哪个函数求导。

## 高阶系数：原题的形式对数与代码的有限算法

原文 [Appendix F](../../input/source/paper/appendices/F-spectral-asymptotics.tex#L622) 通过计数的 saddle 系数指定熵系数：

$$
\log\!\left[
\frac{1}{A_\phi(\beta_*)}
\sum_{m\ge0}t^m(\mathcal L_m A_\phi)(\beta_*)
\right]
=\sum_{m\ge1}C_{m,\phi}(\lambda)t^m.
$$

Lean 没有直接把附录的闭式微分算子 $\mathcal L_m$ 写进 `entropyCoefficient`。它先用有限 Taylor–Gaussian 运算求计数系数，再用有限多项式运算取形式对数。两种表达如何接到同一个 BTZ 展开，是本节与下一节要共同核对的内容。

先对照原式外层的对数：

[`logarithmicCoefficient`（L121）](../BTZEntropy/Coefficient.lean#L121)、[`countCorrectionPolynomial`（L117）](../BTZEntropy/Coefficient.lean#L117)：

```lean
def logarithmicCoefficient (φ : ℝ → ℝ) (energyRatio : ℝ) (n : ℕ) : ℝ :=
  ∑ j ∈ Finset.range n,
    ((-1 : ℝ) ^ j / (j + 1 : ℕ)) *
      (countCorrectionPolynomial φ energyRatio n ^ (j + 1)).coeff n

def countCorrectionPolynomial (φ : ℝ → ℝ) (energyRatio : ℝ) (N : ℕ) : Polynomial ℝ :=
  ∑ j ∈ Finset.range N, monomial (j + 1) (saddleCountCoefficient φ energyRatio (j + 1))
```

`countCorrectionPolynomial` 存的是归一化计数级数的非常数部分，原式中的常数 $1$ 不放进这个多项式。若把这部分记作 $u(t)$，`logarithmicCoefficient` 取的就是有限式 $\sum_{k=1}^{n}(-1)^{k-1}u(t)^k/k$ 的 $t^n$ 系数：代码以 `j = k - 1` 索引，`.coeff n` 抽取所需阶数。由于 $u$ 没有常数项，取这一系数只需这些有限项。这解释了原文形式对数怎样变成无需无限形式级数的代码。

再看代码用什么量承接原文的归一化计数系数 $(\mathcal L_m A_\phi)(\beta_*)/A_\phi(\beta_*)$：

[`saddleCountCoefficient`（L111）](../BTZEntropy/Coefficient.lean#L111)、[`saddleHessian`（L58）](../BTZEntropy/Coefficient.lean#L58)、[`phaseConstant`（L49）](../BTZEntropy/Coefficient.lean#L49)：

```lean
def saddleCountCoefficient (φ : ℝ → ℝ) (energyRatio : ℝ) (m : ℕ) : ℝ :=
  gaussianEvaluation (saddleHessian energyRatio)
      ((amplitudeTaylor φ energyRatio (2 * m) * phaseExponential energyRatio (2 * m)).coeff (2 * m)) /
    amplitude φ (saddleBeta energyRatio)

def saddleHessian (energyRatio : ℝ) : ℝ := 2 * phaseConstant / saddleBeta energyRatio ^ 3

def phaseConstant : ℝ := Real.pi ^ 2 / 3
```

这里的分母正是原式归一化所用的 $A_\phi(\beta_*)$。分子由 amplitude Taylor 多项式与相位指数多项式相乘，经 Gaussian 矩求值；所用 Hessian 是原文相位 $f_\lambda(\beta)=\lambda\beta+\pi^2/(3\beta)$ 的 $f_\lambda''(\beta_*)=2(\pi^2/3)/\beta_*^3$。

原文 [局部展开段落](../../input/source/paper/appendices/F-spectral-asymptotics.tex#L534) Taylor 展开 amplitude 和二次项以外的相位。代码将这两部分具体编码为：

[`amplitudeTaylor`（L97）](../BTZEntropy/Coefficient.lean#L97)、[`phaseExponential`（L104）](../BTZEntropy/Coefficient.lean#L104)、[`phaseDeviation`（L90）](../BTZEntropy/Coefficient.lean#L90)：

```lean
def amplitudeTaylor (φ : ℝ → ℝ) (energyRatio : ℝ) (N : ℕ) :
    Polynomial (Polynomial ℝ) :=
  ∑ j ∈ Finset.range (N + 1),
    monomial j
      (monomial j (iteratedDeriv j (amplitude φ) (saddleBeta energyRatio) / (j.factorial : ℝ)))

def phaseExponential (energyRatio : ℝ) (N : ℕ) : Polynomial (Polynomial ℝ) :=
  ∑ j ∈ Finset.range (N + 1),
    C (C ((j.factorial : ℝ)⁻¹)) * phaseDeviation energyRatio N ^ j

def phaseDeviation (energyRatio : ℝ) (N : ℕ) : Polynomial (Polynomial ℝ) :=
  ∑ j ∈ Finset.range N,
    monomial (j + 1)
      (monomial (j + 3)
        ((-1 : ℝ) ^ (j + 3) * phaseConstant / saddleBeta energyRatio ^ (j + 4)))
```

为对应原题的 $1/c$ 展开，代码引入外层形式变量 $\varepsilon=c^{-1/2}$，内层变量记录 saddle 位移，所以类型是 `Polynomial (Polynomial ℝ)`。`amplitudeTaylor` 的两层 `monomial j` 编码 $A_\phi^{(j)}(\beta_*)\varepsilon^j v^j/j!$；`iteratedDeriv j` 与阶乘分别落在这两个位置。

`phaseDeviation` 从外层一次、内层三次开始，承接 $c[f(\beta_*+\varepsilon v)-f(\beta_*)-f''(\beta_*)\varepsilon^2v^2/2]$ 的非 Gaussian 部分。其系数由 $\pi^2/(3\beta)$ 的 Taylor 展开给出；`phaseExponential` 再以有限的 $1/j!$ 幂和编码它的指数。`C (C a)` 只是把实数嵌入两层常数多项式。

因此 `saddleCountCoefficient` 抽取外层 `2 * m` 次项，正对应 $\varepsilon^{2m}=c^{-m}$。

回看 `saddleCountCoefficient`：它的 `.coeff (2 * m)` 仅抽出外层系数，结果仍属 `Polynomial ℝ`，交给下列函数：

[`gaussianEvaluation`（L84）](../BTZEntropy/Coefficient.lean#L84)、[`imaginaryGaussianMoment`（L77）](../BTZEntropy/Coefficient.lean#L77)：

```lean
def gaussianEvaluation (h : ℝ) (p : Polynomial ℝ) : ℝ :=
  p.sum fun n a => a * imaginaryGaussianMoment h n

def imaginaryGaussianMoment (h : ℝ) (n : ℕ) : ℝ :=
  if Even n then
    (-1 : ℝ) ^ (n / 2) * (n.factorial : ℝ) /
      (2 ^ (n / 2) * ((n / 2).factorial : ℝ) * h ^ (n / 2))
  else 0
```

原文沿竖直 contour 展开，奇次矩消失、偶次矩带有虚位移的符号。它们分别对应 `else 0` 与 `(-1 : ℝ) ^ (n / 2)`；其余阶乘和 Hessian 幂是归一化 Gaussian 矩。`gaussianEvaluation` 以 `p.sum` 逐项将这些矩作用在内层多项式上。

这条有限算法与原文的闭式算子不是逐字相同的定义。一个可直接对照的低阶连接是原文 [首阶公式](../../input/source/paper/sections/06-entropy.tex#L473)：

$$
C_{1,\phi}(\lambda)=-\frac{3\beta_*}{16\pi^2}
\left(3+12\beta_*\frac{A_\phi'(\beta_*)}{A_\phi(\beta_*)}
+4\beta_*^2\frac{A_\phi''(\beta_*)}{A_\phi(\beta_*)}\right).
$$

对应的定义与已证等式是：

[`firstEntropyCoefficient`（L68）](../BTZEntropy/Coefficient.lean#L68)：

```lean
def firstEntropyCoefficient (φ : ℝ → ℝ) (energyRatio : ℝ) : ℝ :=
  -(saddleBeta energyRatio / (16 * phaseConstant)) *
    (3 + 12 * saddleBeta energyRatio * deriv (amplitude φ) (saddleBeta energyRatio) /
      amplitude φ (saddleBeta energyRatio) +
      4 * saddleBeta energyRatio ^ 2 * iteratedDeriv 2 (amplitude φ) (saddleBeta energyRatio) /
        amplitude φ (saddleBeta energyRatio))
```

[`entropyCoefficient_one_smoothKernel`（L150）](../BTZEntropy/Analytic/Amplitude.lean#L150)：

```lean
theorem entropyCoefficient_one_smoothKernel (φ : SmoothKernel) {energyRatio : ℝ}
    (h : 0 < energyRatio) :
    entropyCoefficient φ energyRatio 1 = firstEntropyCoefficient φ energyRatio
```

代码前因子 `-saddleBeta / (16 * phaseConstant)` 以 `phaseConstant = π²/3` 承接原文的 $-3\beta_*/(16\pi^2)$；`deriv` 与 `iteratedDeriv 2` 对应两项导数。等式声明将有限算法的第一阶接到了这一表达式。

对全部阶数，后面的连接采用原题指定的实际积分及其渐近展开；这里不把首阶等式当成与附录闭式算子逐阶相等的证明。

## 把系数接到指定的 BTZ 积分

Proposition 2.3 指定“系数来自同一个核下的单个 BTZ saddle”。其 [Section 6 定义](../../input/source/paper/sections/06-entropy.tex#L99) 为

$$
Z_{\mathrm{BTZ}}^{\mathrm{pert}}(\beta)
=e^{\pi^2c/(3\beta)}V(4\pi^2/\beta),\qquad
N_\phi^{\mathrm{BTZ}}(E)
=\int_{\gamma-i\infty}^{\gamma+i\infty}\frac{d\beta}{2\pi i}
e^{\beta E}K_\phi(\beta)Z_{\mathrm{BTZ}}^{\mathrm{pert}}(\beta).
$$

先将积分中的热变换与乘积对照到代码：

[`perturbativeBTZTransform`（L41）](../BTZEntropy/Analytic/ReferenceAssembly.lean#L41)：

```lean
def perturbativeBTZTransform (c β : ℝ) : ℝ :=
  Real.exp (Real.pi ^ 2 * c / (3 * β)) * boundaryGravitonFactor (4 * Real.pi ^ 2 / β)
```

[`complexPerturbativeBTZTransform`（L12）](../BTZEntropy/Analytic/ReferenceInversionContour.lean#L12)、[`btzInverseIntegrand`（L24）](../BTZEntropy/Analytic/ReferenceInversionContour.lean#L24)：

```lean
def complexPerturbativeBTZTransform (c : ℝ) (z : ℂ) : ℂ :=
  Complex.exp ((Real.pi : ℂ) ^ 2 * (c : ℂ) / (3 * z)) *
    complexDualBoundaryGravitonFactor z

def btzInverseIntegrand (φ : SmoothKernel) (β E c t : ℝ) : ℂ :=
  Complex.exp (saddleContour β t * (E : ℂ)) *
    complexKernelTransform φ (saddleContour β t) *
      complexPerturbativeBTZTransform c (saddleContour β t)
```

[`saddleContour`（L67）](../BTZEntropy/Analytic/SaddlePhase.lean#L67)：

```lean
def saddleContour (β t : ℝ) : ℂ := (β : ℂ) + (t : ℂ) * Complex.I
```

`perturbativeBTZTransform` 对应第一式的正实轴值。第二式在代码中将 contour 参数化为 $\beta=\gamma+it$：`saddleContour β t` 的第一个实参是这条线的横坐标；`btzInverseIntegrand` 的三个因子依次承接 $e^{\beta E}$、$K_\phi(\beta)$、$Z_{\mathrm{BTZ}}^{\mathrm{pert}}(\beta)$。后面取横坐标为 `saddleBeta x`。

核仍是之前同一个 `φ`。它在复温度上的变换写为：

[`complexKernelTransform`（L22）](../BTZEntropy/Analytic/ComplexKernel.lean#L22)、[`complexKernelMoment`（L19）](../BTZEntropy/Analytic/ComplexKernel.lean#L19)：

```lean
def complexKernelTransform (φ : SmoothKernel) : ℂ → ℂ := complexKernelMoment φ 0

def complexKernelMoment (φ : SmoothKernel) (n : ℕ) (z : ℂ) : ℂ :=
  ∫ u : ℝ, (φ u : ℂ) * (u : ℂ) ^ n * Complex.exp (z * u)
```

第零阶 `complexKernelMoment` 就是这里采用的核变换。复 determinant 的实现则使用模变换后的表达式，不能仅凭名字认作实乘积的逐字复数版本：

[`complexDualBoundaryGravitonFactor`（L21）](../BTZEntropy/Analytic/ComplexDeterminant.lean#L21)、[`complexDualTemperature`（L19）](../BTZEntropy/Analytic/ComplexDeterminant.lean#L19)：

```lean
def complexDualBoundaryGravitonFactor (z : ℂ) : ℂ :=
  (1 - Complex.exp (-complexDualTemperature z)) ^ 2 *
    (2 * (Real.pi : ℂ) / z) * Complex.exp ((z - complexDualTemperature z) / 12) *
    (complexEulerProduct (Complex.exp (-z)))⁻¹ ^ 2

def complexDualTemperature (z : ℂ) : ℂ := 4 * (Real.pi : ℂ) ^ 2 / z
```

[`complexEulerProduct`（L18）](../BTZEntropy/Analytic/ComplexEulerBound.lean#L18)：

```lean
def complexEulerProduct (q : ℂ) : ℂ :=
  ∏' n : ℕ, (1 - q ^ (n + 1))
```

它与前面实轴上 `boundaryGravitonFactor` 的关系由以下声明给出：

[`dualTemperature`（L16）](../BTZEntropy/Analytic/DescendantModular.lean#L16)：

```lean
def dualTemperature (β : ℝ) : ℝ := 4 * Real.pi ^ 2 / β
```

[`complexDualBoundaryGravitonFactor_ofReal`（L52）](../BTZEntropy/Analytic/ComplexDeterminant.lean#L52)、[`analyticAt_complexDualBoundaryGravitonFactor`（L76）](../BTZEntropy/Analytic/ComplexDeterminant.lean#L76)：

```lean
theorem complexDualBoundaryGravitonFactor_ofReal {β : ℝ} (hβ : 0 < β) :
    complexDualBoundaryGravitonFactor β =
      (boundaryGravitonFactor (dualTemperature β) : ℂ)

theorem analyticAt_complexDualBoundaryGravitonFactor {z : ℂ} (hz : 0 < z.re) :
    AnalyticAt ℂ complexDualBoundaryGravitonFactor z
```

原题用 $V(4\pi^2/\beta)$ 写复 contour 上的 determinant，代码通过模变换后的 Euler 乘积表达它。第一条等式把代码与先前 $V$ 的正实轴值相连，第二条给出右半平面内的解析性；这是这里的表示差异与连接依据。无需将这个较长的乘积表达式当作一项新的自由输入。

接着看实际用于展开的 `btzCount` 与这条积分之间的等式，以及积分可积的声明：

[`btzCount_eq_inverseContour`（L63）](../BTZEntropy/Analytic/ReferenceInversionContour.lean#L63)、[`integrable_btzInverseIntegrand`（L55）](../BTZEntropy/Analytic/ReferenceInversionContour.lean#L55)：

```lean
theorem btzCount_eq_inverseContour (φ : SmoothKernel) {x c : ℝ}
    (hx : 0 < x) :
    btzCount φ x c =
      ((1 / (2 * Real.pi) : ℂ) *
        ∫ t : ℝ, btzInverseIntegrand φ (saddleBeta x) (x * c) c t).re

theorem integrable_btzInverseIntegrand (φ : SmoothKernel) {x c : ℝ}
    (hx : 0 < x) (hc : 0 ≤ c) :
    Integrable (btzInverseIntegrand φ (saddleBeta x) (x * c) c)
```

原积分的 $d\beta/(2\pi i)$ 在 $\beta=\beta_*+it$ 参数化后成为 $dt/(2\pi)$，所以代码采用这个系数。`x * c` 对应精确中心 $\lambda c$。代码中的 `btzCount` 取该复积分的实部（`.re`）；可积性单独由后一个声明保证，其 `c ≥ 0` 前提被主定理的参数范围满足。

原文 [全阶计数展开](../../input/source/paper/appendices/F-spectral-asymptotics.tex#L580) 是

$$
N_\phi^{\mathrm{BTZ}}(\lambda c)
=\frac{\sqrt6\,e^{\pi cr/3}}{\sqrt c\,r^{3/2}}
\left[\sum_{m=0}^{P}\frac{(\mathcal L_m A_\phi)(\beta_*)}{c^m}
+O_P(c^{-P-1})\right].
$$

代码将 $A_\phi(\beta_*)$ 一并提到 scale 中，其余部分归一化为常数项 $1$ 加上 `countCorrectionPolynomial`。这一展开对上述具体积分的声明是：

[`uniformSaddleCountExpansion_btzCount`（L28）](../BTZEntropy/Analytic/SaddleExpansionUniform.lean#L28)：

```lean
theorem uniformSaddleCountExpansion_btzCount (φ : SmoothKernel) :
    UniformSaddleCountExpansion φ (btzCount φ)
```

[`UniformSaddleCountExpansion`（L16）](../BTZEntropy/Analytic/SaddleEntropy.lean#L16)：

```lean
def UniformSaddleCountExpansion (φ : SmoothKernel) (reference : ℝ → ℝ → ℝ) : Prop :=
  ∀ (P : ℕ) (L U : ℝ), 0 < L → L ≤ U →
    ∃ D > 0, ∃ c₀ ≥ (1 : ℝ), ∀ c, c₀ ≤ c → ∀ x ∈ Icc L U,
      |reference x c / saddleCountScale φ x c -
          (1 + (countCorrectionPolynomial φ x P).eval c⁻¹)| ≤ D / c ^ (P + 1)
```

[`saddleCountScale`（L20）](../BTZEntropy/Analytic/Prefactor.lean#L20)、[`saddlePrefactor`（L11）](../BTZEntropy/Analytic/Prefactor.lean#L11)：

```lean
def saddleCountScale (φ : SmoothKernel) (x c : ℝ) : ℝ :=
  Real.exp (leadingAction x c) * saddlePrefactor φ x / Real.sqrt c

def saddlePrefactor (φ : SmoothKernel) (x : ℝ) : ℝ :=
  amplitude φ (saddleBeta x) / Real.sqrt (2 * Real.pi * saddleHessian x)
```

`reference` 的两个实参依次是能量比与中心荷；上一条定理将它取为 `btzCount φ`。原题的 leading prefactor 连同 $A_\phi(\beta_*)$ 对应 `saddleCountScale`：`saddleHessian = r³/(12π)` 时，`saddlePrefactor` 就是 $\sqrt6 A_\phi(\beta_*)/r^{3/2}$。

原题归一化后的各个 $c^{-m}$ 项对应 `(countCorrectionPolynomial φ x P).eval c⁻¹`；其中 `.eval` 将多项式变量代成 $1/c$。误差同样通过先选 `D`、`c₀`，再统一量化 `c`、`x` 表达。于是有限算法与原题指定的积分之间有了实际渐近命题的连接，而不只是相似的系数名称。

从计数展开到同一个熵截断式的连接，可止于下列声明：

[`saddleCount_log_bound_on_charge`（L18）](../BTZEntropy/Analytic/SaddleEntropyUniform.lean#L18)：

```lean
theorem saddleCount_log_bound_on_charge
    (φ : SmoothKernel) (reference : ℝ → ℝ → ℝ)
    (hexp : UniformSaddleCountExpansion φ reference)
    (P : ℕ) (L U : ℝ) (hL : 0 < L) (hLU : L ≤ U) :
    ∃ C > 0, ∃ a₀ : ℝ, 1 ≤ a₀ ∧ ∀ a, a₀ ≤ a → ∀ x ∈ Icc L U,
      0 < reference x (GapFamily.gapFamilyCharge a) ∧
      |Real.log (reference x (GapFamily.gapFamilyCharge a)) -
        entropyTruncation φ x (GapFamily.gapFamilyCharge a) P| ≤
      C / GapFamily.gapFamilyCharge a ^ (P + 1)
```

取 `reference = btzCount φ` 后，上一条展开定理提供这里的 `hexp`。这个声明把积分的对数连接到同一个 `entropyTruncation`，且余项阶数、能量比的一致范围与原题相配。

回到最终命题，`smoothEntropy` 是离散谱的实际观测量，`entropyTruncation` 的系数则由上面的确定算法给出，并通过这些声明接到指定的 BTZ 积分。这样可以分别核对原题的两层要求：比较的确实是所选谱族的熵；所比较的系数也确实由原题指定的 BTZ 展开确定。

`smoothBTZEntropy_fixedGap` 的公理依赖仅为 `propext`、`Classical.choice`、`Quot.sound`，没有 CAS 公理或 `sorry`。公理检查入口见 [Audit/Summary.lean](../Audit/Summary.lean#L10)。
