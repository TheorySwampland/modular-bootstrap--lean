# Theorem 2.2 人工核验指南

本文展开两个新公开定理的实际类型，供 Owner 核对形式化陈述是否符合原题。Lean 负责检查形式化定义到结论的证明；原文含义、约定和量词与这些定义的对应仍需人工判断。两个新声明已分别通过 Lean 检查和标准公理审计；全项目构建与分发验收记录见 [README.md](README.md)。

本文继续记录已完成的 Theorem 2.2。当前新增 Proposition 2.3 的独立 `BTZEntropy` 库见 [ENTROPY-REVIEW.md](ENTROPY-REVIEW.md)；其定义和待证目标不属于本文的完成记录。

目标是 upstream `c4e141e2159d44db5008f6993bbd9e0cd71212c9` 的 [Definition 2.1 与 Theorem 2.2](https://github.com/chimingchang/modular-bootstrap/blob/c4e141e2159d44db5008f6993bbd9e0cd71212c9/paper/sections/02-setup.tex)，标签分别为 `def:class`、`thm:analytic`。依赖版本、构造来源和恢复方式见本项目 README。

## 公开入口

两个声明都位于命名空间 `ConjectureD`，没有待调用者提供的构造、收敛或可容许性前提。

| 原文部分 | 公开声明 | 完整命题的定义 |
|---|---|---|
| Theorem 2.2(i) | [ProportionalSpectrum.lean](ConjectureD/Construction/ProportionalSpectrum.lean) 的 `proportionalGapFamilyExists : ProportionalGapFamilyExists` | [GapFamilyContract.lean](ConjectureD/GapFamilyContract.lean) |
| Theorem 2.2(ii) | [FixedGapSpectrum.lean](ConjectureD/Construction/FixedGapSpectrum.lean) 的 `fixedGapFamilyExists : FixedGapFamilyExists` | 同上 |

下文逐项展开这两个命题。继承的三个 Conjecture D 公开定理继续保留，见本文末尾。

## 中心荷与能量

单侧中心荷为 $c_L=c_R=c>1$，总中心荷为 $2c$。精确序列是

$$
a_K=\frac{100K}{31},\qquad c_K=12a_K+1,
$$

对应 `gapFamilyShift K` 和 `gapFamilyCharge K`。Lean 用自然数表示 $K$，两个定理都显式给出 $K_0\ge1$，并覆盖每个 $K\ge K_0$。中心荷没有取整；取整仅用于构造中的有限阶数或整数层起点。

对权重对 $p=(h,\bar h)$，约定为

$$
\Delta=h+\bar h,\qquad J=h-\bar h,\qquad
\widehat E=\Delta-a_K,\qquad E_{\mathrm{cyl}}=\widehat E-\frac1{12}.
$$

`dimension`、`spin` 和 `energy` 分别表示前三个量。`firstShiftedEnergy c s = firstDimension s - shift c`，其中 `shift c = (c-1)/12`，因此本文的 shifted gap 是 $\widehat E_1$，不是 cylinder energy。

## 首能级的含义

`firstDimension s` 定义为非真空总维数集合的实数下确界。`HasGap s d` 同时要求每个支撑点的总维数至少为 $d$，并存在一个支撑点恰好达到 $d$；`HasGap.firstDimension_eq` 将这个实际取得的最小值与 `firstDimension` 连接起来。

`HasUnitScalarGap s d` 在 `HasGap` 之外还明确要求：

* 标量权重对 $(d/2,d/2)$ 属于支撑。
* 该权重对在同一谱的重数函数中恰有重数 $1$。
* 每个总维数等于 $d$ 的支撑点都等于这个标量权重对。

因此它同时表达首能级标量性、唯一性和单位重数。`RealizesGap` 将这些性质与同一个谱的完整可容许性结合：

```lean
def RealizesGap (K : ℕ) (g : ℝ) (s : Spectrum) : Prop :=
  PureAdmissible (gapFamilyCharge K) s ∧
    HasUnitScalarGap s (gapFamilyShift K + g)
```

它直接给出 $\Delta_1=a_K+g$ 和 $\widehat E_1=g$。重数来自实际单位节点的有限纤维计数；[NodeFirstPrimary.lean](ConjectureD/NodeFirstPrimary.lean) 和 [PermanentSpectrumFirstPrimary.lean](ConjectureD/Construction/PermanentSpectrumFirstPrimary.lean) 把其余节点的严格能量界传到公开谱，未以事后指定重数替代计数。

## 正比例 gap

`ProportionalGapFamilyExists` 的完整量词与结论是：

$$
\begin{aligned}
&\exists\kappa_0\in\mathbb R,\quad \kappa_0>0,\quad
\forall\kappa\in\mathbb R,\quad 0<\kappa<\kappa_0\Longrightarrow\\
&\quad\exists K_0\in\mathbb N,\quad K_0\ge1,\quad
\exists(\mathcal S_K)_{K\in\mathbb N},\\
&\quad\left[\forall K\ge K_0,\quad
\operatorname{RealizesGap}(K,\kappa a_K,\mathcal S_K)\right],\\
&\quad\lim_{K\to\infty}\frac{\Delta_1(\mathcal S_K)}{c_K}
=\frac{1+\kappa}{12},\qquad
\frac1{12}<\frac{1+\kappa}{12}.
\end{aligned}
$$

这里 $\kappa$ 遍历一个固定正区间中的全部实数。每个充分大的整数 $K$ 都有谱，并且精确满足 $\widehat E_1=\kappa a_K$；$K_0$ 可以依赖 $\kappa$。谱族定义在全部自然数上，但只在门槛以后要求 `RealizesGap`，有限前缀不影响极限。

辅助常数的固定顺序还可在构造层直接核对。[ProportionalInitialData.lean](ConjectureD/Construction/ProportionalInitialData.lean) 的 `exists_proportional_initial_data` 先取固定整数 $R,s$，满足 $16\,\texttt{markerReferenceRadius}\le R$、$11\le s$ 及修补预算条件，再取 $\kappa_0>0$，然后才量化 $\kappa$ 和 $K$。其证明选择 $\kappa_0=1/(4Rs^2)$。尾部的 `canonicalTailMomentMultiplier` 也在 [CanonicalTailParameterConstant.lean](ConjectureD/Construction/CanonicalTailParameterConstant.lean) 中独立固定；随 $\kappa$ 改变的是所需的大中心荷门槛及其比较射线。

[GapFamilyLimit.lean](ConjectureD/GapFamilyLimit.lean) 使用实际取得的首维数与精确的 $a_K,c_K$ 推导所述比值极限，并通过选择把每个充分大指标处的谱组成总族。

## 固定 gap

`FixedGapFamilyExists` 的完整量词与结论是：

$$
\begin{aligned}
&\forall\delta\in\mathbb R,\quad\delta\ge0\Longrightarrow
\exists K_0\in\mathbb N,\quad K_0\ge1,\quad
\exists(\widetilde{\mathcal S}_K)_{K\in\mathbb N},\\
&\quad\left[\forall K\ge K_0,\quad
\operatorname{RealizesGap}(K,\delta,\widetilde{\mathcal S}_K)\right],\\
&\quad\lim_{K\to\infty}\widehat E_1(\widetilde{\mathcal S}_K)=\delta,
\qquad
\lim_{K\to\infty}\frac{\widehat E_1(\widetilde{\mathcal S}_K)}{a_K}=0.
\end{aligned}
$$

门槛可以依赖 $\delta$。其后的每一个谱都有精确的 $\Delta_1=a_K+\delta$，所以第一个极限来自最终恒等于 $\delta$，第二个极限还使用 $a_K\to\infty$。同样只对门槛后的谱要求可容许性。

$\delta=0$ 包含在量词内。此时首态是 $\widehat E=J=0$ 的非真空 primary，左右权重为 $a_K/2>0$，重数为一。它与配分函数中独立的真空项不同。

实现将 marker 位置与清空 cutoff 分开。[FixedCutoffMarkerRepair.lean](ConjectureD/Construction/FixedCutoffMarkerRepair.lean) 的实际模修补取消原来位于 cutoff 的 marker，并将单位标量 marker 放到 $\delta$。在零端点，修补输入的规范化阈值质量给出该原子；[FixedCutoffReference.lean](ConjectureD/Construction/FixedCutoffReference.lean) 的 `fixedCutoffReferenceThermalMeasure_zero_gap` 直接给出零能量单点质量，无须令正 gap 趋于零。相同模函数的完整 Fourier–Laplace 输出随后进入初始化和递归。

这里“固定”指最终 gap $\delta$ 固定。最终证明选取一个正比例的清空 cutoff $b_K=\kappa a_K$，使 $\delta\le b_K$ 在充分大 $K$ 时成立，再把其余初始节点放在 $b_K$ 之上并启动尾部递归。`FixedCutoff...` 模块名表示 cutoff 与 marker 参数分离，并不表示公开族的清空 cutoff 不随 $K$ 增长。

原文另给出更强的统一接口：固定 $B>0$ 后，同一 $K_0(B)$ 对全部 $\delta\in[0,B)$ 有效，且其余 primary 严格高于 $B$。本文的公开 `FixedGapFamilyExists` 陈述没有声称这个统一接口，也不要求谱随 $\delta$ 连续；人工核验应以 Theorem 2.2 的上述完整量词为准。

## 谱类与特征标

[Contract.lean](ConjectureD/Contract.lean) 沿用原题的 `Spectrum`、`TorusAdmissible` 和 `PureAdmissible`。`Spectrum.support` 是不同非真空权重对的集合，`multiplicity` 是自然数重数。真空单独写入配分函数，重数为一。

令 $a=(c-1)/12$。对 $\tau\in\mathbb H$，实指数采用 $q^r=e^{2\pi i r\tau}$，并使用指定的 Virasoro 特征标：

$$
\chi^{(c)}_0(\tau)=\frac{q^{-a/2}(1-q)}{\eta(\tau)},\qquad
\chi^{(c)}_h(\tau)=\frac{q^{h-a/2}}{\eta(\tau)},
$$

$$
Z_{c,\mathcal S}(\tau)=|\chi^{(c)}_0(\tau)|^2+
\sum_{(h,\bar h)\in\mathcal S}
d_{h,\bar h}\,\chi^{(c)}_h(\tau)\,
\overline{\chi^{(c)}_{\bar h}(\tau)}.
$$

这里 $\eta$ 使用 Mathlib 的 `ModularForm.eta`。$\bar h$ 是实数右手权重，特征标外的上划线是复共轭。

| 谱类条件 | 实际要求 |
|---|---|
| 中心荷与权重 | $c>1$；每个非真空权重满足 $h>0$、$\bar h>0$ |
| 重数 | 每个支撑点的自然数重数严格为正 |
| 自旋 | $h-\bar h\in\mathbb Z$；总维数不要求为整数 |
| 局部有限 | 对每个实数 $D$，满足 $h+\bar h\le D$ 的支撑点集合有限 |
| 热收敛 | 对每个 $y>0$，$\sum d_{h,\bar h}e^{-2\pi y(h+\bar h)}$ 收敛 |
| 完整模不变性 | 对每个 $\tau\in\mathbb H$，上述同一个 $Z$ 满足 $Z(-1/\tau)=Z(\tau)$ 和 $Z(\tau+1)=Z(\tau)$ |
| pure 条件 | 每个非真空态满足 $h,\bar h\ge(c-1)/24$，包含等号 |

支撑点重数为有限正整数时，支撑点局部有限与按重数计数的 primary 局部有限等价。[SpectralClass.lean](ConjectureD/SpectralClass.lean) 的 `Spectrum.PrimaryBelow` 为每个有界维数支撑点附上 `Fin (multiplicity p)` 标签，`finite_primaryBelow_iff` 给出这个等价。其 `thermal_summable_iff` 使用 $t=2\pi y$ 将定义中的热收敛转换成原文要求的每个 $t>0$。

[GapSpectrumConvention.lean](ConjectureD/GapSpectrumConvention.lean) 进一步定义所有 primary 副本 `Spectrum.PrimaryCopy`，并证明 `summable_primary_copy_iff`：副本上的不带重数热和，与不同权重对上的重数加权热和等价。因此谱类定义的两种计数表达都对应原文 Definition 2.1。

## 构造与原文的对应

实现从继承的 D-marker 路线扩展：保留一个指定标量 marker，将普通连续输出离散化为真实有限单位节点，再按整数能量层执行尾部修补。它复用论文相关的模核、局部逆、矩匹配和热估计，但没有逐行采用新论文的 anchor 初始化。固定 gap 部分使用上文的 marker 转移及增长 cutoff；这项构造选择应与最终陈述分开核对。

| 需要连接的对象 | 形式化入口及作用 |
|---|---|
| 实参数初始化 | [RealInitialConstructionEndpoint.lean](ConjectureD/Construction/RealInitialConstructionEndpoint.lean) 把真实初始单元、参考输出和有限修补预算接入同一有限状态 |
| 严格首能级 | [RealInitialStateGeometry.lean](ConjectureD/Construction/RealInitialStateGeometry.lean) 给出初始节点严格高于 cutoff；[RealPermanentSpectrumGeometry.lean](ConjectureD/Construction/RealPermanentSpectrumGeometry.lean) 使用 marker 严格低于尾部起始层，排除后续节点达到首能级 |
| 实际尾部递归 | [RealTailData.lean](ConjectureD/Construction/RealTailData.lean) 由已证明的实际单元及误差预算建立局部数据；[RealTailRecurrence.lean](ConjectureD/Construction/RealTailRecurrence.lean) 用它执行有限状态更新 |
| 同一节点序列 | [RealPermanentSpectrumData.lean](ConjectureD/Construction/RealPermanentSpectrumData.lean) 证明永久谱的每个前缀恰好是 marker 加同一递归状态的节点列表，保留全部重复出现 |
| 热收敛 | [RealTailCellThermal.lean](ConjectureD/Construction/RealTailCellThermal.lean) 从实际单元区间的不交性与真空包络估计推出热和；[RealPermanentSpectrumThermal.lean](ConjectureD/Construction/RealPermanentSpectrumThermal.lean) 将它传到同一永久谱 |
| 完整可容许性 | [RealConstructionEndpoint.lean](ConjectureD/Construction/RealConstructionEndpoint.lean) 连接参考模输出、递归前缀及消失余项，得到该谱的完整特征标模不变性与单位标量首能级 |

局部参考输出和中间修补允许有符号测度；最终公开谱的重数是实际有限纤维的正整数计数。公开定理不把最终谱的正性、热收敛、完整模不变性或单位首态留作前提。

## 公理核验

两个新公开定理的实际 `#print axioms` 结果均只有 `propext`、`Classical.choice`、`Quot.sound`。这些是这里使用的 Lean 标准逻辑基础；没有额外 CAS 计算公理或未消去的构造假设。

[Audit.lean](Audit.lean) 是可重新执行的公开定理公理检查入口，构建和审计命令见 [README.md](README.md)。公开声明“无前提”的类型与公理依赖是不同的核验对象，交付时应同时核对声明和实际审计结果。

## 继承结果

原 Conjecture D 的题面来自 `755460af76c93d9468280a52d8010ad09aa78dc6` 的 [conjectures.tex](https://github.com/yuriever/modular-bootstrap/blob/755460af76c93d9468280a52d8010ad09aa78dc6/notes/conjectures/conjectures.tex)。[Counterexample.lean](ConjectureD/Counterexample.lean) 保留三个公开定理：

| 声明 | 实际结论 |
|---|---|
| `markerFamilyExists` | 存在一次固定的整数 $M>100$ 与门槛 $n_0$，每个 $n\ge n_0$ 都有 `PureAdmissible (12Mn+1) s` 且 `HasGap s ((M+1)n)` 的谱 |
| `counterexample_above_every_charge` | 存在固定 $\varepsilon>0$，对每个实数中心荷门槛 $C$，都有 $c\ge C$ 的 pure 可容许谱满足 $(1/12+\varepsilon)c<\Delta_1$ |
| `not_uniformConjectureD` | 否定 `UniformConjectureD`，即否定同一个 $C_\varepsilon$ 对其后所有中心荷与所有 pure 可容许谱都给出 $\Delta_1\le(1/12+\varepsilon)c$ 的原文 uniform 表述 |

旧固定整数比例族的量词与 Theorem 2.2 的两族不同；新目标由前述两个独立公开声明承担。三个旧声明的核验入口仍为 [Contract.lean](ConjectureD/Contract.lean)、[Arithmetic.lean](ConjectureD/Arithmetic.lean) 和 [Reduction.lean](ConjectureD/Reduction.lean)。

## 结论范围

对象是 genus-one 环面谱数据及同一个特征标配分函数。结论不要求 OPE 系数、关联函数或高亏格相容性，也不声称谱由完整 CFT 实现。Proposition 2.3 的熵结论、有效数值门槛、显式逐项谱表和统一固定 $B$ 的更强构造接口不属于上述两个公开命题。
