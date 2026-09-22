# 当前状态

## 当前任务

2026-09-23，Owner 在已完成 Theorem 2.2 的基础上启动 Proposition 2.3（Smooth BTZ entropy）的形式化，并确认在同一个 Lake 项目中使用独立的 `BTZEntropy` 库，按需单向引用 `ConjectureD`。任务入口已更新为 [ENTRY.md](../ENTRY.md)，新目标见 [entropy.md](../input/entropy.md)，文件职责与具体依赖缺口见 [entropy-architecture.md](entropy-architecture.md)。原有开发方式、CAS 许可和草稿留存约定继续有效。

独立库、实际固定 cutoff 谱族、完整态 character 等价、精确 BTZ 参考变换及实际逆 Laplace 积分的全阶一致展开现已闭合。当前集中整合真实离散计数、整数自旋参考与该连续参考之间的比较。Proposition 2.3 尚未证明；下方 Theorem 2.2 的完成和验证记录只适用于既有 gap 结果。

## 熵实现

* [Observable.lean](../output/BTZEntropy/Observable.lean) 定义非负、归一化、紧支撑的光滑核，以及含全部左右后裔和真空模的 cylinder energy 计数。非真空重数用整数分拆数，真空排除含部件 1 的分拆；已经证明真空分拆差分恒等式、有限有效求和、可和性、非负性、正项给出正计数以及能量和自旋约定。[Kernel.lean](../output/BTZEntropy/Kernel.lean) 构造支撑在半径二内的真实归一化光滑核，并给出 `Nonempty SmoothKernel`。
* [Coefficient.lean](../output/BTZEntropy/Coefficient.lean) 从指定 BTZ 振幅定义独立于谱的有限 Taylor–Gaussian 和形式对数算法，给出每一阶系数。已经证明 `C₀` 等于原文明式、`C₁=u₁`、`C₂=u₂-u₁²/2`，以及一阶导数公式。算法现已与实际逆 Laplace 渐近严格对应，没有从未知谱熵反向选择系数。
* [Contract.lean](../output/BTZEntropy/Contract.lean) 定义固定 cutoff 谱条件、非空 selector 类、对正能量比紧区间和 `δ ∈ [0,B)` 一致的正计数及余项，覆盖 `P=0` 和 `c^(-P-1)` 精度。`SmoothBTZFamily` 的熵展开部分仍待闭合。
* [FixedFamilyActual.lean](../output/BTZEntropy/Construction/FixedFamilyActual.lean) 的 `actual_uniformFixedCutoffFamily B hB` 已给出真实非空固定 cutoff 谱族，门槛对全部允许 selector 和 `δ ∈ [0,B)` 一致。数据保留实际初始单元、tail selector、参考密度、矩阶数、修补历史及同一永久谱；允许类固定真实参考和共同构造界，没有用单元素类替代全部符合这些条件的选择。
* [Descendant.lean](../output/BTZEntropy/Descendant.lean) 从真实整数分拆生成函数证明全部态的热和精确等于 `ConjectureD.partitionFunction`，包括真空一级 null state 的扣除、Euler 乘积的收敛和 eta 因子。
* [ReferenceAssembly.lean](../output/BTZEntropy/Analytic/ReferenceAssembly.lean) 从实际连续自旋锥域积分得到 primary 参考变换，并通过 eta 反演得到完整 BTZ 变换 `exp(π²c/(3β)) V(4π²/β)`；两处有限 shift 显式保留后精确消去。
* [Amplitude.lean](../output/BTZEntropy/Analytic/Amplitude.lean) 证明真实核变换与 BTZ 振幅为正，在正实轴为 `C∞`；[ComplexKernel.lean](../output/BTZEntropy/Analytic/ComplexKernel.lean) 证明核变换的整函数延拓和各阶实际导数积分。`entropyCoefficient_one_smoothKernel` 因而只需正能量比，不再要求调用者提供振幅非零。
* [CellMomentSupport.lean](../output/BTZEntropy/Comparison/CellMomentSupport.lean) 将真实单元节点包与真实密度积分的误差控制到每个指定逆幂阶。光滑多项式逼近已经证明；不接触平移核支撑的单元与后裔 pair 严格删除，余项仅涉及相关 pair 的 `∫|ρ|`，不要求密度在自旋开口处为正。
* [SpectrumTestSmooth.lean](../output/BTZEntropy/Comparison/SpectrumTestSmooth.lean) 将真实永久谱的完整平滑计数精确拆成有限前缀、初始包和同一递归的实际单元。[InitialPacketFamily.lean](../output/BTZEntropy/Comparison/InitialPacketFamily.lean) 已对全部允许 selector 证明初始包、marker、全部后裔和真空贡献一致为 `O(exp(D√c))`。
* [ReferenceMassDescendant.lean](../output/BTZEntropy/Comparison/ReferenceMassDescendant.lean) 给出整数自旋参考质量及真实左右分拆求和的上界，保留精确主指数 `exp(4π√(aX))`；后裔能量通过固定正热参数的衰减求和。
* [SaddleExpansionUniform.lean](../output/BTZEntropy/Analytic/SaddleExpansionUniform.lean) 的 `uniformSaddleCountExpansion_btzCount` 已证明实际收敛逆 Laplace 积分的全阶计数展开，对所有实 `c≥1` 和每个正能量比紧区间一致，系数严格等于指定算法。证明包括实际复振幅、局部 Cauchy–Taylor 积分余项、Gaussian 矩、奇数阶消去及非局部轮廓余项。
* [SaddleEntropyUniform.lean](../output/BTZEntropy/Analytic/SaddleEntropyUniform.lean) 从真实计数展开推出正计数及精确 `P+1` 阶对数余项；[SaddleRelative.lean](../output/BTZEntropy/Analytic/SaddleRelative.lean) 将以显式鞍点主尺度归一的比较误差转成相对于实际参考计数的误差。两者待实际离散比较接入即可使用。
* [ReferenceInversion.lean](../output/BTZEntropy/Analytic/ReferenceInversion.lean) 已证明真实连续自旋密度及全部左右后裔的平滑计数严格等于 `btzCount`。连接包含紧支撑光滑核的 Fourier 反演、绝对 Fubini、复参数参考变换和复数分拆生成函数；不再只停留于正实热轴恒等式。
* [ReferenceTestActivePrefix.lean](../output/BTZEntropy/Comparison/ReferenceTestActivePrefix.lean) 给出同一实际谱相对于整数自旋参考的精确差分解。真实尾单元从 `initial.front` 连续铺到最终 front；初始 front 与固定起点之间的边界带被显式保留并估计。
* [CellMassTotal.lean](../output/BTZEntropy/Comparison/CellMassTotal.lean) 已将实际相关单元的有符号绝对密度质量和控制为 `C(1+X)² exp(4π√(aX))`，接合任意阶单元替换误差。[DensityErrorUniform.lean](../output/BTZEntropy/Comparison/DensityErrorUniform.lean) 将真实递归密度误差及全部后裔的卷积控制为 BTZ 主尺度的任意逆幂；单元拼接不产生单元数量损失。
* [DiscreteReference.lean](../output/BTZEntropy/Comparison/DiscreteReference.lean) 已闭合 `fixedFamily_discreteReference_uniformRemainder`：同一实际固定 cutoff 谱的完整平滑计数与整数自旋固定起点参考之差，除以显式鞍点主尺度后满足每阶 `UniformRemainder`，常数对允许 selector、`δ` 和正能量紧区间一致，无待补的单元或质量前提。
* [ReferenceLowBandActual.lean](../output/BTZEntropy/Comparison/ReferenceLowBandActual.lean) 已将固定起点参考接到完整整数自旋锥域。低能带连同全部后裔一致为 `O(exp(D√c))`；标量原点使用真实真空密度的抵消因子处理。闭合接口 `fixedFamily_fullIntegerReference_uniformRemainder` 直接比较实际谱与零 cutoff 的完整整数参考。
* [BTZEntropy.lean](../output/BTZEntropy.lean) 与 [EntropyAudit.lean](../output/EntropyAudit.lean) 是新库的入口和类型、公理检查。定义能编译与最终熵定理成立是不同状态。

2026-09-23，本批 `lake build BTZEntropy` 成功（3477 个任务），默认 `lake build` 同时构建两个库成功（5677 个任务），`lake env lean EntropyAudit.lean` 成功。独立审计展开目标的实际类型，并检查九项已完成基础引理；它们均只依赖 `propext`、`Classical.choice`、`Quot.sound`。新代码没有 `sorry` 或新增公理。检查确认 `ConjectureD` 没有反向 import `BTZEntropy`；本批相关文档的本地链接均可定位，`output/` 文档链接保持目录内自足。

## 熵待完成

2026-09-23，完整态、参考变换及振幅批次的公开入口 `lake build +BTZEntropy` 成功（3984 个任务），`lake env lean EntropyAudit.lean` 成功。新增六项接口审计均仅含三个标准公理；本批未使用 CAS 公理或 `sorry`。

固定 cutoff 构造的定向构建成功（5530 个任务）；加入公开入口后的构建成功（5551 个任务）。独立审计已展开 `actual_uniformFixedCutoffFamily` 的实际类型并核验该定理、selector 非空性和实际初始质量界，均仅含三个标准公理。

单元替换、永久谱前缀、初始包与参考质量批次的四个入口定向构建成功（5568 个任务）；公开入口和更新后的 `EntropyAudit.lean` 直接编译成功，新增四项接口均仅含三个标准公理。

实际鞍点展开及对数转移批次全部模块已直接编译，公开入口与更新后的独立审计通过；闭合定理 `uniformSaddleCountExpansion_btzCount` 及两个一致转移接口均仅含三个标准公理。尚未以这一参考展开替代最终离散谱定理。

连续参考反演批次各模块、公开入口及独立审计直接编译通过；`physicalSmoothCount_eq_btzCount`、显式后裔版本和复 BTZ 变换接口均仅含三个标准公理。

精确参考差分解、实际绝对质量汇总和递归密度误差批次各模块、公开入口与更新后的独立审计直接编译通过，三项主要接口仅含标准公理。

离散谱到完整整数参考的组装批次已直接编译，公开入口和独立审计通过。固定起点比较、包含标量原点的低能带比较，以及最终零 cutoff 比较均仅含标准公理。

| 连接 | 当前缺口 |
| --- | --- |
| 完整态与 character | 已闭合真实分拆热和及其与 eta character 配分函数的解析等价 |
| 固定 cutoff 实际谱族 | 已闭合固定 `B` 初始化、无增长射线条件的尾部启动、共同界和非空允许 selector 类 |
| 光滑比较 | 实际离散谱到完整整数自旋参考的全阶一致比较已闭合，低能 cutoff 带已计入；剩余整数自旋到连续参考的轮廓误差 |
| BTZ 参考 | 精确热变换、有限 shift 消去及真实连续自旋平滑计数反演均已闭合；剩余整数自旋比较 |
| 全阶展开 | 实际 BTZ 逆 Laplace 全阶一致展开、指定系数对应、轮廓余项及对数转移均已闭合 |
| 最终声明 | 实际非空构造类满足 `SmoothBTZFamily`，并把固定原文的允许 selector 与此类对应 |

固定原文保存了 §6，但没有 Appendix F；该附录被引用的技术估计属于待推导和形式化的工作。当前新增代码不以计算公理假设这些整条分析或构造结论。

## 核类型修正

继续证明时核对 mathlib 4.34 的定义发现，`ContDiff` 的阶数类型是 `ℕ∞ω`，其中 `⊤` 表示解析阶 `ω`，`∞` 才表示任意有限阶可微。初始化的 `SmoothKernel.smooth` 误用了 `⊤`；结合紧支撑和积分归一会使核类型为空，不能用这个定义证明原题。

已改为 `ContDiff ℝ ∞` 并用 [Kernel.lean](../output/BTZEntropy/Kernel.lean) 构造实际见证。新增的分析与逼近模块均使用这个真实 `C∞` 条件，不能依赖旧空类型。旧构建记录仅说明当时代码通过 Lean 检查，不证明旧核条件符合题意。

## Gap 交付

2026-09-23，Theorem 2.2 两部分的 Lean 形式化已完成。独立项目位于 [output/](../output/README.md)，合并入口为 [GapFamily.lean](../output/ConjectureD/GapFamily.lean) 的 `ConjectureD.gap_families`。两个组成定理均无待调用者提供的构造或解析前提：

* `ConjectureD.proportionalGapFamilyExists : ProportionalGapFamilyExists`
* `ConjectureD.fixedGapFamilyExists : FixedGapFamilyExists`

实际完整陈述、自定义概念及原题对应见 [HUMAN-REVIEW.md](../output/HUMAN-REVIEW.md)，供 Owner 核对。两个定理使用精确的 `a_K = 100K/31`、`c_K = 12a_K+1`，覆盖每个充分大的正整数 `K`。每个谱均具有完整 character 可容许性及唯一、重数为一的标量首态。

正比例族先固定辅助常数，再覆盖固定正区间内的每个实数 `κ`，精确 shifted gap 为 `κa_K`，首维数与单侧中心荷之比趋于 `(1+κ)/12 > 1/12`。固定族覆盖每个 `δ ≥ 0`，包括零端点，精确 shifted gap 为 `δ`，并具有所述两个极限。

## 证明

[GapFamilyContract.lean](../output/ConjectureD/GapFamilyContract.lean) 给出完整量词和谱条件。[GapFamilyLimit.lean](../output/ConjectureD/GapFamilyLimit.lean) 将每个充分大指标处的实际谱选成完整族，并证明精确序列上的极限。

构造沿用 lean-2 的 D-marker 路线，推广到实参数初始单元、取整矩阶数及整数层递归。单位求积节点严格位于单元内部；[NodeFirstPrimary.lean](../output/ConjectureD/NodeFirstPrimary.lean) 由实际节点纤维的计数得到首态重数一及唯一性。[RealConstructionEndpoint.lean](../output/ConjectureD/Construction/RealConstructionEndpoint.lean) 将同一递归的永久谱、实际参考模输出和热极限接成完整可容许谱。

[ProportionalSpectrum.lean](../output/ConjectureD/Construction/ProportionalSpectrum.lean) 闭合正比例族。[FixedGapSpectrum.lean](../output/ConjectureD/Construction/FixedGapSpectrum.lean) 选取一个固定正比例的清空 cutoff `b_K = κa_K`，对每个固定 `δ` 在充分大指标处转移单位 marker 到 `δ`。零端点由实际修补的阈值系数给出单位原子。这个实现完成 Theorem 2.2(ii)，未声称原文较强的固定 `B` 后对全部 `δ ∈ [0,B)` 使用同一门槛的统一接口。

[SpectralClass.lean](../output/ConjectureD/SpectralClass.lean) 和 [GapSpectrumConvention.lean](../output/ConjectureD/GapSpectrumConvention.lean) 证明按重数计数的局部有限性、两种正热参数约定，以及重复 primary 与加权支撑热和的等价性。

继承的 `markerFamilyExists`、`counterexample_above_every_charge`、`not_uniformConjectureD` 仍然保留。它们与两个新公开定理分别承担各自的结论。

## 验证

下列命令于 2026-09-23 在最终 `output/` 源码上成功执行：

```sh
lake build ConjectureD
lake env lean Audit.lean
lake env lean GapAudit.lean
```

整库构建成功，共 5672 个任务。`Audit.lean` 检查两个新公开定理、合并定理及三个继承定理，全部只依赖 `propext`、`Classical.choice`、`Quot.sound`。`GapAudit.lean` 展开两族的完整类型、`RealizesGap`、`HasUnitScalarGap` 和 shifted energy 定义，并核验关键接口的公理依赖。正式证明没有采用 CAS 公理或 `sorry`；原有 CAS 许可仍按 [ENTRY.md](../ENTRY.md) 保留。

工具链固定为 `leanprover/lean4:v4.34.0`，mathlib 固定为 `5ed2965256430c3649e86755f9576b54eca72435`。构建使用的共享 mathlib 已核对该提交且工作树干净。锁文件、必要第三方源码、许可证、兼容补丁和依赖恢复说明均随 `output/` 保留；分发不依赖研究单元的其他目录。机器上的 `.lake/` 缓存和日志可再生成，无需分发。

## 来源

目标以 upstream `c4e141e2159d44db5008f6993bbd9e0cd71212c9` 的 Theorem 2.2 和 Proposition 2.3 为准，本地固定版本见 `input/source/gap-paper/`，辅助材料见 `input/source/gap-repair/`。已完成的 gap 原题见 [theorem.md](../input/theorem.md)，当前熵目标见 [entropy.md](../input/entropy.md)，来源与构造差异见 [source-map.md](../input/source-map.md)。原文论证不替代 Lean 证明。

初始化与 lean-2 继承记录见 [baseline.md](baseline.md)。[control-update.md](control-update.md) 记录本轮撤回额外初始化限制的控制文档更新；本任务按更新后的 ENTRY 执行。`draft/` 保留继承的研究草稿，正式闭合结果以 `output/` 为准。
