# 平滑 BTZ 熵核验说明

`BTZEntropy` 是 Proposition 2.3 的独立证明库，单向引用同项目的 `ConjectureD`。当前已实现全态观测量、完整 character 等价、连续参考的精确 BTZ 变换、指定系数算法及一致展开目标；Proposition 2.3 尚未闭合。Theorem 2.2 的完成记录仍见 [HUMAN-REVIEW.md](HUMAN-REVIEW.md)。

原题采用 upstream `c4e141e2159d44db5008f6993bbd9e0cd71212c9` 的 [Proposition 2.3](https://github.com/chimingchang/modular-bootstrap/blob/c4e141e2159d44db5008f6993bbd9e0cd71212c9/paper/sections/02-setup.tex)，标签 `prop:btz-entropy`；观测量及证明路线位于 [§6.1–6.2](https://github.com/chimingchang/modular-bootstrap/blob/c4e141e2159d44db5008f6993bbd9e0cd71212c9/paper/sections/06-entropy.tex)。固定原文尚未提供它引用的 Appendix F。

## 观测量

[Observable.lean](BTZEntropy/Observable.lean) 复用 `ConjectureD.Spectrum` 的 primary 权重对及自然数重数。

| 定义 | 含义 |
| --- | --- |
| `SmoothKernel` | 非负、光滑、紧支撑且积分为一的实函数；一个核固定用于整个谱族 |
| `partitionCount n` | 整数 `n` 的分拆数，即非真空单侧 level `n` 的重数 |
| `vacuumPartitionCount n` | 不含部件 1 的分拆数，排除真空 level-one null state |
| `StateLevel s` | 真空的左右层数，或一个 primary 与其左右层数；保留全部自旋 |
| `stateMultiplicity` | 相应左右分拆数之积，非真空时再乘同一谱的 primary 重数 |
| `stateEnergy c s` | 非真空为 `dimension p + nL + nR - c/12`，真空为 `nL + nR - c/12` |
| `smoothCount φ c s E` | 全部标签上的 `multiplicity * φ(stateEnergy - E)` 之和 |
| `smoothEntropy φ c s E` | 上述计数的自然对数 |

不同标签可能产生相同能量和自旋，它们的重数均计入总和。已经证明真空正层分拆数为 `partitionCount n - partitionCount (n-1)`，真空基态重数为一且一级重数为零；primary 基态保留原有重数。

`SmoothKernel.smooth` 使用 `ContDiff ℝ ∞`。当前 mathlib 中 `⊤` 表示解析阶 `ω`，不能用来表示这里的 `C∞`；初始化时的这一类型错误已修正。[Kernel.lean](BTZEntropy/Kernel.lean) 给出实际归一化 bump `standardKernel` 及 `Nonempty SmoothKernel`，其支撑恰为半径二的开球，因此核条件不是空的。

`stateEnergy_primary` 精确保留 shifted primary energy 与 cylinder energy 的 `1/12` 差。`stateSpin_integral` 把 primary 的整数自旋传到全部后裔。

在 `TorusAdmissible c s` 下，`smoothTerm_hasFiniteSupport` 证明任意固定 `E` 只有有限多个标签能贡献非零值；`smoothTerm_summable` 和 `smoothCount_eq_finite_sum` 因而使计数确为有限和。`smoothCount_nonneg` 给出非负性，`smoothCount_pos_of_term_pos` 可由一个正贡献得到正性。最终大中心荷区域的一致严格正性尚未证明，它在目标类型中显式列出。

这些定义采用原题所指定的 Virasoro 模分拆重数。[Descendant.lean](BTZEntropy/Descendant.lean) 的 `hasSum_fullState_partitionFunction` 已证明真实态热和等于 `ConjectureD.partitionFunction` 的 eta character 展开。证明包含分拆 Euler 乘积的收敛、真空 null state 扣除和全部态求和的绝对可和性。

## 系数

[Coefficient.lean](BTZEntropy/Coefficient.lean) 独立于所选谱定义

$$
K_\phi(\beta)=\int\phi(u)e^{\beta u}\,du,\qquad
V(u)=\prod_{m=2}^\infty(1-e^{-mu})^{-2},\qquad
A_\phi(\beta)=K_\phi(\beta)V(4\pi^2/\beta).
$$

`saddleRadius λ = sqrt(12λ)`，`saddleBeta λ = 2π/saddleRadius λ`。相位为 `λβ + (π²/3)/β`，`leadingAction λ c = π*c*sqrt(12λ)/3`。

`saddleCountCoefficient` 使用有限的振幅 Taylor 多项式、相位指数多项式及虚轴方向 Gaussian 矩定义每一阶计数系数。`entropyCoefficient` 的零阶为原文明确给出的常数项，其余阶为同一计数算法的有限形式对数系数；不存在可任意选择的系数参数。

已证明 `C₀` 等于原文明式，非零振幅时 `u₀=1`，以及 `C₁=u₁`、`C₂=u₂-u₁²/2`。`entropyCoefficient_one` 在 `λ>0` 且鞍点振幅非零时，将算法的一阶系数化为原文给出的导数公式。

这份有限算法直接来自原文 §6.2 指定的相位和振幅。[Amplitude.lean](BTZEntropy/Analytic/Amplitude.lean) 已证明实际无穷乘积收敛、振幅为正及其正实轴上的 `C∞` 性质，因此一阶公式对每个正能量比成立，无需附加振幅非零假设。[ComplexKernel.lean](BTZEntropy/Analytic/ComplexKernel.lean) 给出核变换的整函数延拓。

[SaddleExpansionUniform.lean](BTZEntropy/Analytic/SaddleExpansionUniform.lean) 现已证明实际收敛逆 Laplace 积分 `btzCount` 的全阶一致展开，计数系数严格等于上述算法。`uniformSaddleCountExpansion_btzCount` 对每个核、每阶 `P`、每个正能量紧区间成立，余项为 `D/c^(P+1)`，无需调用者提供轮廓或逼近估计。证明包含实际复振幅、局部 Taylor 积分余项、Gaussian 矩、奇数阶消去、系数截断稳定性和非局部轮廓控制。

[SaddleEntropyUniform.lean](BTZEntropy/Analytic/SaddleEntropyUniform.lean) 已证明从计数展开到正计数及指定熵系数的统一对数转移。最终仍须把同一构造的离散光滑计数接到这个实际参考积分。

[ReferenceAssembly.lean](BTZEntropy/Analytic/ReferenceAssembly.lean) 已从真实连续自旋 primary 密度积分证明精确热变换，再结合两侧后裔 Euler 乘积、cylinder shift 和 eta 反演得到指定 BTZ 配分函数。

[ReferenceInversion.lean](BTZEntropy/Analytic/ReferenceInversion.lean) 的 `physicalSmoothCount_eq_btzCount` 进一步证明真实连续自旋密度及两侧后裔的平滑计数，严格等于同一 `btzCount` 逆 Laplace 积分。证明包含实际光滑核的 Fourier 反演、绝对可积性及 Fubini、复参数 Gaussian 变换和复分拆生成函数。剩余参考连接是整数自旋相对于连续自旋的误差控制。

## 目标类型

[Contract.lean](BTZEntropy/Contract.lean) 使用 Theorem 2.2 的精确 `a_K=100K/31`、`c_K=12a_K+1`。`family σ K δ` 表示一个给定节点选择 `σ`、指标 `K` 和 shifted gap `δ` 的谱。

`UniformFixedCutoffFamily` 要求 `B>0`、允许的 selector 集合非空，并存在一个正整数门槛，对全部允许的 selector、每个其后整数 `K` 和每个 `δ∈[0,B)` 同时成立：谱满足 `RealizesGap`，并且除唯一单位标量首态外的 primary 严格高于固定 cutoff `B`。

`UniformSmoothEntropyExpansion` 要求正计数，并对每个 `P : ℕ` 以及 `0<L≤U` 给出同一组常数与门槛，使全部允许的 selector、`δ∈[0,B)`、`λ∈[L,U]` 同时满足

$$
\left|S_{\phi,K,\delta}(\lambda c_K)-\left[
\frac{\pi c_K\sqrt{12\lambda}}3-\frac12\log c_K+
\sum_{m=0}^{P}\frac{C_{m,\phi}(\lambda)}{c_K^m}
\right]\right|\le\frac{C}{c_K^{P+1}}.
$$

这里的系数就是前述指定算法，依赖参数只有核和能量比。常数和门槛先于具体 selector、`K`、`δ`、`λ` 量化，因此在这些参数上一致；它们可以依赖固定 selector 类及其共同构造界。`P=0` 已包含在定义中。正计数和余项的门槛可以取较大值合并。

`SmoothBTZFamily` 将非空固定 cutoff 谱族条件与对每个 `SmoothKernel` 的展开性质结合。实际非空谱族条件现已证明，熵展开部分仍待闭合。

## 构造衔接

现有 [FixedGapSpectrum.lean](ConjectureD/Construction/FixedGapSpectrum.lean) 通过增长 cutoff `κa_K` 得到任意固定 gap，完成 Theorem 2.2(ii)。新库的 [FixedFamilyActual.lean](BTZEntropy/Construction/FixedFamilyActual.lean) 已独立构造固定 `B` 的实际谱族：清空区间、处理端点和起始尾层均保持固定，新的尾部启动不要求 `t*a≤T`。

`actual_uniformFixedCutoffFamily B hB` 无额外构造存在性前提。`fixedFamilySelectors B` 包含所有满足共同参考及定量界的实际单元选择，已证明非空；同一门槛覆盖全部选择、充分大指标和 `δ∈[0,B)`。每个数据保留参考密度、初始单元、尾部矩、递归历史及产生的永久谱，后续计数比较直接使用这些数据。

`Comparison/` 已证明真实永久谱的有限前缀拆分、光滑多项式逼近和单元矩替换。[CellMomentSupport.lean](BTZEntropy/Comparison/CellMomentSupport.lean) 将误差控制为相关单元及后裔 pair 的绝对密度质量乘任意指定逆幂；支撑窗外 pair 的误差严格为零，未假设自旋开口处的密度为正。

[InitialPacketFamily.lean](BTZEntropy/Comparison/InitialPacketFamily.lean) 已将真实初始节点、marker、真空及全部后裔统一控制为 `A exp(D√c)`。[ReferenceMassDescendant.lean](BTZEntropy/Comparison/ReferenceMassDescendant.lean) 已控制整数自旋参考及双后裔的质量和，保留精确主指数。总误差与整数自旋比较仍在组装；连接全部闭合后建立 `SmoothEntropy.lean` 的最终定理。

[ReferenceTestActivePrefix.lean](BTZEntropy/Comparison/ReferenceTestActivePrefix.lean) 给出同一实际谱的精确参考差分解，保留初始 front 的低能边界带。[CellMassTotal.lean](BTZEntropy/Comparison/CellMassTotal.lean) 闭合真实有符号单元及后裔的绝对质量汇总；[DensityErrorUniform.lean](BTZEntropy/Comparison/DensityErrorUniform.lean) 将递归密度误差统一控制为 BTZ 主尺度的任意逆幂。最终组装继续使用这些精确对象与同一谱的数据。

[DiscreteReference.lean](BTZEntropy/Comparison/DiscreteReference.lean) 已将上述部件组装成实际闭合比较：`fixedFamily_discreteReference_uniformRemainder` 证明全部允许 selector 的完整谱计数，与固定起点的整数自旋参考之差除以 `saddleCountScale` 后为每阶一致余项。没有要求调用者补充单元误差或质量上界。

[ReferenceLowBandActual.lean](BTZEntropy/Comparison/ReferenceLowBandActual.lean) 进一步闭合固定起点与完整锥域的低能差。标量原点处使用真实真空密度的抵消，避免粗界造成伪发散；包含全部后裔的低能带一致为 `O(exp(D√c))`。`fixedFamily_fullIntegerReference_uniformRemainder` 因而直接给出同一实际谱相对于零 cutoff 完整整数参考的每阶一致误差。

## 验证

构建与类型、公理审计命令为：

```sh
lake build BTZEntropy
lake env lean EntropyAudit.lean
```

2026-09-23，上述两条命令执行成功；独立库构建完成 3477 个任务。默认 `lake build` 同时构建两个库也成功，完成 5677 个任务。`EntropyAudit.lean` 检查的九项基础引理均只依赖 `propext`、`Classical.choice`、`Quot.sound`，新增源码没有 `sorry` 或新增计算公理。

`EntropyAudit.lean` 当前检查基础引理并展开目标，不会以 `#print` 或 `#check` 一个命题定义冒充该命题的证明。这些验证证明本批基础代码可用，尚不是 Proposition 2.3 的最终公理审计。

2026-09-23，加入完整态 character 等价、连续参考变换及振幅分析后，`lake build +BTZEntropy` 成功（3984 个任务），更新后的 `EntropyAudit.lean` 成功。新增六项真实接口的公理审计仅含三个标准公理；该批没有 `sorry` 或新增公理。

固定 cutoff 实际构造的定向构建成功（5530 个任务），加入公开入口后的构建成功（5551 个任务）。`EntropyAudit.lean` 已检查实际闭合谱族定理、selector 非空性及初始质量界，均仅含三个标准公理。

比较基础批次的四个入口定向构建成功（5568 个任务），公开入口与更新后的独立审计直接编译成功。实际单元误差、永久谱拆分、初始包界和双后裔参考质量四项接口的公理审计均仅含三个标准公理。

实际鞍点展开与对数转移批次的各模块、公开入口和独立审计直接编译通过。`uniformSaddleCountExpansion_btzCount` 的闭合类型已打印核验，公理仅标准三项；它证明实际参考积分的展开，最终离散谱的比较连接仍在后续批次完成。

连续参考反演批次各模块、公开入口及独立审计直接编译通过。真实平滑计数与 `btzCount` 的等式、显式后裔积分版本及复参数变换三项审计均仅含标准公理。

精确参考差分解、实际绝对质量汇总和递归密度误差批次各模块及公开入口直接编译通过，更新后的独立审计检查三项主要接口，公理均仅标准三项。

离散谱到完整整数参考的最终组装批次各模块、公开入口及独立审计直接编译通过。固定起点比较、真实低能带界及零 cutoff 完整比较的公理均仅标准三项。
