# 平滑 BTZ 熵核验说明

Proposition 2.3 的 Lean 形式化已完成。独立库 `BTZEntropy` 单向引用同项目的 `ConjectureD`；Theorem 2.2 的陈述和证明仍独立保留，见 [HUMAN-REVIEW.md](HUMAN-REVIEW.md)。

最终入口为 [SmoothEntropy.lean](BTZEntropy/SmoothEntropy.lean)：

```lean
BTZEntropy.smoothBTZFamily_fixedCutoff (B : ℝ) (hB : 0 < B) :
  SmoothBTZFamily B (fixedFamilySelectors B) (fixedFamilySpectrum B)

BTZEntropy.smoothBTZFamily_exists (B : ℝ) (hB : 0 < B) :
  ∃ (ι : Type) (selectors : Set ι) (family : ι → ℕ → ℝ → Spectrum),
    SmoothBTZFamily B selectors family
```

代码中的构造名位于 `BTZEntropy.Construction`，谱定义位于 `ConjectureD`。第一条定理明确给出真实构造类和同一永久谱，第二条是其存在性表述。二者都没有待调用者提供的谱、比较估计或解析前提。

原题采用 upstream `c4e141e2159d44db5008f6993bbd9e0cd71212c9` 的 [Proposition 2.3](https://github.com/chimingchang/modular-bootstrap/blob/c4e141e2159d44db5008f6993bbd9e0cd71212c9/paper/sections/02-setup.tex)，标签 `prop:btz-entropy`；观测量及证明路线位于 [§6](https://github.com/chimingchang/modular-bootstrap/blob/c4e141e2159d44db5008f6993bbd9e0cd71212c9/paper/sections/06-entropy.tex)。该快照缺少 Appendix F；所需技术估计已在本项目中证明，没有将缺失附录作为公理。

## 完整陈述

固定任意 `B>0`。存在非空的实际节点选择类和统一整数门槛，使每个允许 selector、每个充分大的整数 `K` 和每个 `δ∈[0,B)` 同时产生所需谱。精确参数为

\[
a_K=100K/31,\qquad c_K=12a_K+1.
\]

谱具有完整 character 可容许性，shifted gap 精确为 `δ`，首 primary 是唯一、重数为一的标量态，其他 primary 的 shifted energy 严格大于固定 `B`。零端点 `δ=0` 包含在内。

对每个固定非负、归一化、紧支撑的 `C∞` 核 \(\phi\)，每个整数 \(P\ge0\) 和每个 \(0<L\le U\)，存在 \(C>0\) 和统一门槛，使全部允许 selector、其后整数 \(K\)、\(\delta\in[0,B)\) 及 \(\lambda\in[L,U]\) 同时满足正计数和

\[
\left|S_{\phi,K,\delta}(\lambda c_K)-\left[
\frac{\pi c_K\sqrt{12\lambda}}3-\frac12\log c_K+
\sum_{m=0}^{P}\frac{C_{m,\phi}(\lambda)}{c_K^m}
\right]\right|\le\frac{C}{c_K^{P+1}}.
\]

首项等于原文的 \(2\pi c_K\sqrt{\lambda/3}\)。常数和门槛可以依赖固定 `B`、核、阶数、能量紧区间及允许类的共同构造界，但在具体 selector、`K`、`δ` 和 `λ` 之前量化。系数只依赖核与能量比，独立于 `B`、`δ` 和 selector。

[Contract.lean](BTZEntropy/Contract.lean) 的 `UniformFixedCutoffFamily`、`UniformCountPositive`、`UniformRemainder` 与 `UniformSmoothEntropyExpansion` 展开这些量词；`SmoothBTZFamily` 同时要求实际非空谱族和对每个核的展开。最终定理证明这些性质，包括 `P=0` 的精确下一阶余项。

## 观测量

[Observable.lean](BTZEntropy/Observable.lean) 复用 `ConjectureD.Spectrum` 的 primary 权重对和自然数重数。

| 定义 | 含义 |
| --- | --- |
| `SmoothKernel` | 非负、积分为一、紧支撑的实 `C∞` 函数 |
| `partitionCount n` | 整数 `n` 的分拆数，即非真空单侧后裔重数 |
| `vacuumPartitionCount n` | 不含部件 1 的分拆数，扣除真空一级 null state |
| `StateLevel s` | 真空或某 primary 的全部左右后裔层数，保留全部自旋 |
| `stateMultiplicity` | 左右分拆数之积，非真空时再乘同一谱的 primary 重数 |
| `stateEnergy c s` | 非真空为 `dimension p + nL + nR - c/12`，真空为 `nL + nR - c/12` |
| `smoothCount φ c s E` | 全部态标签上的 `multiplicity * φ(stateEnergy - E)` 之和 |
| `smoothEntropy φ c s E` | 上述实际计数的自然对数 |

不同标签产生相同能量时，其重数仍全部计入。已经证明任意固定能量的有效求和有限、真空分拆差分恒等式、整数自旋的后裔传递，以及真实态热和严格等于原有 eta character 配分函数，见 [Descendant.lean](BTZEntropy/Descendant.lean)。primary 的 shifted energy 与 cylinder energy 之间的 `1/12` 差显式保留。

`SmoothKernel.smooth` 使用真正的 `ContDiff ℝ ∞`。当前 mathlib 中 `⊤` 表示解析阶 `ω`，初始化时的误用已修正；[Kernel.lean](BTZEntropy/Kernel.lean) 构造实际归一化 bump `standardKernel`，给出 `Nonempty SmoothKernel`。最终结论没有使用空核类型。

## 系数

[Coefficient.lean](BTZEntropy/Coefficient.lean) 独立于所选谱定义

\[
K_\phi(\beta)=\int\phi(u)e^{\beta u}\,du,\qquad
V(u)=\prod_{m=2}^{\infty}(1-e^{-mu})^{-2},\qquad
A_\phi(\beta)=K_\phi(\beta)V(4\pi^2/\beta).
\]

令 \(r=\sqrt{12\lambda}\)、\(\beta_*=2\pi/r\)、\(H=r^3/(12\pi)\)。零阶项为

\[
C_{0,\phi}(\lambda)=\log A_\phi(\beta_*)-\tfrac12\log(2\pi H).
\]

`saddleCountCoefficient` 使用实际振幅的有限 Taylor 多项式、相位指数多项式和虚轴 Gaussian 矩给出计数系数 \(u_m\)。`entropyCoefficient` 对同一算法取有限形式对数；已证明 \(u_0=1\)、\(C_1=u_1\)、\(C_2=u_2-u_1^2/2\) 及原文的一阶导数公式。

实际无穷乘积收敛、振幅为正和复解析性已证明。[SaddleExpansionUniform.lean](BTZEntropy/Analytic/SaddleExpansionUniform.lean) 的 `uniformSaddleCountExpansion_btzCount` 将指定系数严格接到真实逆 Laplace 积分，对全部有限阶和正能量紧区间给出一致余项。系数不是从未知谱熵反向选择的序列。

## 构造与证明

[FixedFamilyActual.lean](BTZEntropy/Construction/FixedFamilyActual.lean) 构造固定 `B` 的实际初始单元和尾部选择，清空区间、处理端点及起始尾层不随中心荷增长。`fixedFamilySelectors B` 包含满足同一真实参考、矩阶数和共同定量界的全部实际选择，并已证明非空。每个数据保留实际单元、递归历史和由此产生的同一永久谱。

| 连接 | 证明内容 |
| --- | --- |
| [DiscreteReference.lean](BTZEntropy/Comparison/DiscreteReference.lean) | 永久谱的有限前缀、单元矩替换、光滑逼近、有符号密度质量、初始包和全部后裔的统一汇总 |
| [ReferenceLowBandActual.lean](BTZEntropy/Comparison/ReferenceLowBandActual.lean) | 将固定起点参考接到完整整数自旋锥域，真实真空抵消控制标量原点，低能带及后裔为次指数贡献 |
| [ReferenceInversion.lean](BTZEntropy/Analytic/ReferenceInversion.lean) | 连续参考及两侧后裔的真实平滑计数严格等于 BTZ 逆 Laplace 积分，包含 Fourier 反演、绝对 Fubini 和有限 shift 消去 |
| [SpinComparison.lean](BTZEntropy/Comparison/SpinComparison.lean) | 实际复参数 Poisson 恒等式、全部后裔的轮廓反演及非中心模像的严格指数抑制 |
| [SaddleExpansionUniform.lean](BTZEntropy/Analytic/SaddleExpansionUniform.lean) | 实际复振幅、局部 Taylor 积分余项、Gaussian 矩、奇数阶消去和非局部轮廓控制 |
| [SaddleEntropyUniform.lean](BTZEntropy/Analytic/SaddleEntropyUniform.lean) | 从实际计数展开推出正计数、指定熵系数及精确下一阶对数余项 |
| [SmoothEntropy.lean](BTZEntropy/SmoothEntropy.lean) | 将同一实际谱的全部比较接到鞍点定理，闭合 Proposition 2.3 |

真实尾单元从 `initial.front` 连续铺排，额外低能边界带显式保留。整数自旋的比较使用复参数恒等式和实际平滑反演，没有以正实热轴估计替代微正则结论。

## 验证

最终源码的默认 `lake build` 已成功，同时构建 `ConjectureD` 与 `BTZEntropy`，共 5866 个任务。`EntropyAudit.lean`、`Audit.lean` 和 `GapAudit.lean` 均成功。熵审计检查 40 个声明，包括两个最终定理；所有实际公理仅为 `propext`、`Classical.choice`、`Quot.sound`。正式证明没有 `sorry` 或新增 CAS 公理。

```sh
lake build
lake env lean EntropyAudit.lean
lake env lean Audit.lean
lake env lean GapAudit.lean
```

[EntropyAudit.lean](EntropyAudit.lean) 打印两个最终定理、完整目标定义以及关键构造和解析接口的公理。工具链、锁定依赖、共享库恢复和独立分发说明见 [README.md](README.md)。正式项目不依赖研究草稿或原文仓库。
