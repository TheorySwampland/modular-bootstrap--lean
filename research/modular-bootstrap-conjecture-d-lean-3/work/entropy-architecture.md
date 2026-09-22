# BTZ 熵证明架构

2026-09-23，Owner 确认在现有 Lake 项目中新增独立的 `BTZEntropy` 库，用于 Proposition 2.3。Theorem 2.2 的 `ConjectureD` 库已经完成；新库可以单向引用它的定义、解析证明和构造部件。原有开发方式、依赖恢复和 CAS 许可继续适用，见 [ENTRY.md](../ENTRY.md)。

## 文件

正式项目保留 `ConjectureD/` 和 `ConjectureD.lean`，新增 `BTZEntropy/`、`BTZEntropy.lean` 与 `EntropyAudit.lean`。两个库共用 `lakefile.toml`、工具链、vendor 和 mathlib 缓存；分别执行 `lake build ConjectureD` 与 `lake build BTZEntropy`，默认 `lake build` 构建两者。

| 文件或目录 | 职责 |
| --- | --- |
| `BTZEntropy/Observable.lean` | 平滑核、全部左右后裔和真空模的态计数、cylinder energy 与熵 |
| `BTZEntropy/Coefficient.lean` | BTZ 振幅、鞍点及有限阶系数算法；不依赖所选离散谱 |
| `BTZEntropy/Contract.lean` | 固定 cutoff 谱条件、全阶展开及其一致余项的精确量词 |
| `BTZEntropy/Construction/` | 接入实际参考 seed、单元矩、递归与永久谱，建立固定 cutoff 的统一构造界 |
| `BTZEntropy/Comparison/` | 多项式逼近、单元替换与自旋和后裔求和，将离散观测量比较到连续参考 |
| `BTZEntropy/Analytic/` | 参考变换、eta 因子、鞍点展开、轮廓余项及取对数 |
| `BTZEntropy/SmoothEntropy.lean` | 完整最终定理的组装入口，证明闭合后建立 |
| `BTZEntropy.lean`、`EntropyAudit.lean` | 当前可编译模块入口、实际类型与公理检查 |

这是按证明职责划分的架构。尚未开始的目录和最终定理不以空文件或占位定理冒充实现；当前实物和编译状态见 [STATE.md](STATE.md)。一般解析部件按需引用已有 `ConjectureD` 基础，具体谱构造的适配集中在新库的 `Construction/`。

## 观测量

现有 `Spectrum` 记录不同非真空 primary 权重对及其重数。新观测量还需要左右后裔层数、各层的分拆重数以及独立真空模。非真空后裔的 cylinder energy 为 `dimension p + nL + nR - c/12`；真空模取 `nL + nR - c/12`，其分拆不含部件 1。

完整计数、真实光滑核、有限有效求和及其与 character 展开的精确热生成函数等价已经证明。取对数所需的大中心荷严格正性仍在渐近接口中显式保留。

## 构造连接

当前 [FixedGapSpectrum.lean](../output/ConjectureD/Construction/FixedGapSpectrum.lean) 选取随中心荷增长的清空 cutoff `b_K = κa_K`，足以证明 Theorem 2.2(ii)。Proposition 2.3 则使用固定 `B>0`，需要对 `δ ∈ [0,B)` 及具有共同构造界的一类节点选择给出一致估计。仅引用 `fixedGapFamilyExists` 会丢掉所需单元、矩和误差信息。

具体实现复用 `RealTailLocalData`、`TailCell.moment`、实际递归和永久谱。`Construction/FixedFamilyActual.lean` 已建立固定 cutoff 谱族，保留同一个谱的单元历史、有限稳定化及实际节点选择；非空允许类要求同一参考和已证明共同界。

原有 `realTailLocalData` 的 `t*a ≤ T` 条件无法用于固定起始层。新增 `FixedBandTailData.lean` 已证明固定 cutoff 的尾部启动，`FixedBandInitialMass.lean` 和 `FixedFamilyBound.lean` 给出固定端点的初始质量界，规模为关于 `a` 的固定多项式乘 `exp(O_B(sqrt a))`。这些结论使用真实初始单元和修补预算。

## 证明连接

证明分为三条可以并行推进的线：

* 构造线建立固定 `B` 的实际谱族及一致单元、矩阶数、自旋开口和初始包估计。
* 比较线从精确矩恒等式和光滑多项式逼近得到任意固定逆幂精度，再控制自旋、后裔和参考比较。
* 解析线证明连续参考的变换恰为指定 BTZ 配分函数，再给出一致鞍点展开及对数展开。

系数先从同一个 BTZ 振幅独立定义；它们不以未知谱的熵反向定义。有限形式展开算法与真正逆 Laplace 积分之间的联系是后续分析定理的职责。固定版本原文缺少 Appendix F，因此正文指定的轮廓余项与统一估计仍需补齐，不能把引用该附录视为完成证明。

抽象的余项和构造接口可先验证，但最终结论必须接回实际构造。尤其要明确允许的节点选择类及其共同界，避免空的选择类使统一命题变成空真。当前阶段不会把一个待满足的条件接口记成 Proposition 2.3 已证明。

## 文档

[input/entropy.md](../input/entropy.md) 保存完整数学目标及来源；[STATE.md](STATE.md) 记录已实现的源码、实际验证和剩余连接；项目内部的 [ENTROPY-REVIEW.md](../output/ENTROPY-REVIEW.md) 展开新定义与原文的对应。Theorem 2.2 的 [人工核验说明](../output/HUMAN-REVIEW.md) 与既有公理审计继续描述已完成结果。
