# 当前状态

## 完成情况

实际反例族及原猜想的否定均已形式化。[Counterexample.lean](../output/ConjectureD/Counterexample.lean) 给出三个只依赖标准公理、没有剩余构造前提的公开定理：

* `ConjectureD.markerFamilyExists : MarkerFamilyExists`：存在固定整数 `M > 100` 和 `n₀`，每个 `n ≥ n₀` 都存在中心荷 `c = 12Mn + 1`、精确 gap 为 `(M + 1)n` 的可容许 pure 谱。
* `ConjectureD.counterexample_above_every_charge`：存在固定正裕量，在任意中心荷门槛以上仍有违例。
* `ConjectureD.not_uniformConjectureD : ¬ UniformConjectureD`：原猜想的 uniform 表述不成立。

这里的中心荷是每个手征侧的中心荷，总中心荷为 `2c`。谱满足指定真空与 Virasoro character、非真空正权重、正整数重数、整数自旋、局部有限性、所有正温度的热收敛、完整 S/T 模不变性，以及包含边界的 pure 条件。`HasGap` 同时断言下界和实际取到该值，故不依赖空谱或下确界的约定。完整陈述供 Owner 对照原题审阅，见 [THEOREM.md](../output/THEOREM.md)。

## 证明入口

| 步骤 | 正式源码入口 |
|---|---|
| 公开定义与最后的固定裕量算术 | [Contract](../output/ConjectureD/Contract.lean)、[Arithmetic](../output/ConjectureD/Arithmetic.lean)、[Reduction](../output/ConjectureD/Reduction.lean) |
| 实际参数、初始节点、递归及永久谱的最终连接 | [CanonicalCounterexample](../output/ConjectureD/Construction/CanonicalCounterexample.lean) |
| 同一整数参数族和共同阈值的存在性 | [CanonicalTailParameterChoice](../output/ConjectureD/Construction/CanonicalTailParameterChoice.lean) |
| 实际 reference 密度、所有初始行的单位节点与初始修复 | [MarkerReferenceDensityOutput](../output/ConjectureD/Construction/MarkerReferenceDensityOutput.lean)、[InitialReferenceCell](../output/ConjectureD/Construction/InitialReferenceCell.lean)、[CanonicalInitialRepairState](../output/ConjectureD/Construction/CanonicalInitialRepairState.lean) |
| 每个实际有限阶段的输出、普通可积性、清空区域、前沿推进与误差界 | [CanonicalScheduledRepairState](../output/ConjectureD/Construction/CanonicalScheduledRepairState.lean) |
| 实际递归的前缀误差与槽有效性 | [CanonicalTailRecurrenceEnvelope](../output/ConjectureD/Construction/CanonicalTailRecurrenceEnvelope.lean)、[CanonicalTailRecurrenceFrontier](../output/ConjectureD/Construction/CanonicalTailRecurrenceFrontier.lean) |
| 同一递归列表的永久谱、重合节点正整数重数和精确 gap | [CanonicalPermanentSpectrumState](../output/ConjectureD/Construction/CanonicalPermanentSpectrumState.lean)、[PermanentSpectrum](../output/ConjectureD/Construction/PermanentSpectrum.lean) |
| 实际发出节点及实际 signed residual 的普通热可和性 | [CanonicalTailThermal](../output/ConjectureD/Construction/CanonicalTailThermal.lean)、[CanonicalTailResidualThermal](../output/ConjectureD/Construction/CanonicalTailResidualThermal.lean) |
| 完整有限修复到同一永久谱变换的余项趋零及公开 admissibility | [PermanentSpectrumRemainderStateEndpoint](../output/ConjectureD/Construction/PermanentSpectrumRemainderStateEndpoint.lean) |
| 实际 canonical 局部修复及两种完整外区矩估计 | [PoincareCanonicalLocalRepair](../output/ConjectureD/Analytic/Poincare/Repair/PoincareCanonicalLocalRepair.lean)、[PoincareInitialExteriorEstimate](../output/ConjectureD/Analytic/Poincare/Repair/PoincareInitialExteriorEstimate.lean)、[PoincareTailExteriorEstimate](../output/ConjectureD/Analytic/Poincare/Repair/PoincareTailExteriorEstimate.lean) |
| 实际低能带正性、指数 coercivity、有界逆和普通 L1 保持 | [FullKernelInverse](../output/ConjectureD/Analytic/Kernel/FullKernelInverse.lean)、[FullKernelInverseSmoothing](../output/ConjectureD/Analytic/Kernel/FullKernelInverseSmoothing.lean) |
| 实际空间核正性、解析延拓和空间—能量配对 | [SpatialOrbitPointGram](../output/ConjectureD/Analytic/Spatial/SpatialOrbitPointGram.lean)、[SpatialLaplaceEnergyPairing](../output/ConjectureD/Analytic/Spatial/SpatialLaplaceEnergyPairing.lean) |
| 完整单 seed、普通 signed seed 及指定真空的 Fourier 输出 | [PoincareFullFourierOutput](../output/ConjectureD/Analytic/Poincare/Fourier/PoincareFullFourierOutput.lean)、[PoincareSignedOutputMeasure](../output/ConjectureD/Analytic/Poincare/Fourier/PoincareSignedOutputMeasure.lean)、[FullVacuumOutput](../output/ConjectureD/Analytic/Foundation/FullVacuumOutput.lean) |

参数按实际解析常数选择：先固定 reference 半径、初始半径及 tail 矩次数系数，再选择整数比值，最后取一个共同 `n₀`；`M = Rs² > 100`。初始误差至多 `5H/8`，全部 tail 槽的累积预算至多 `H/256`，所以实际前缀在未处理区域始终满足 `161H/256 < H`。由此证明每个实际到达的活跃槽都有有效单位节点 cell，消除了递归有效性的循环前提。

实际更新中每个完整修复与节点列表只加入一次。逐行前沿单调性给出实际 cell 内部不交，固定热包络给出永久节点热可和性。所有前沿趋于无穷后，普通全自旋热余项趋零，完整模输出收敛到同一实际 character 谱。

## 公理依赖

三个公开定理的 `#print axioms` 结果完全一致：仅有 `propext`、`Classical.choice`、`Quot.sound`。没有额外数学公理、`sorryAx` 或未满足的构造假设。

## 构建状态

2026-09-22，在隔离源码副本中执行 `LEAN_NUM_THREADS=6 lake --no-cache --rehash build ConjectureD`，全量构建通过（5611 jobs，退出码 0）。项目、vendor、mathlib 及实际使用的传递依赖均从没有 Lean 编译产物的源码重编，Lean 工具链本身保持锁定版本。在新产物上检查三个公开定理的完整类型并运行 `lake env lean Audit.lean` 均通过；三个公开结论均只列出上述三个标准公理。

全量日志含 54 条弃用或风格提示，没有编译错误或未完成证明。已检查项目辅助引理的多余 section 参数不会向最终结论引入前提；其余提示涉及旧 import/定理别名、未使用的 simp 参数及 tactic 写法。

正式项目根目录为 `output/`，工具链为 Lean 4.34.0，mathlib 固定到 `5ed2965256430c3649e86755f9576b54eca72435`。独立使用、依赖恢复及可选共享库配置见 [output/README.md](../output/README.md)。构建只需正式项目本身；不依赖 `input/`、`draft/` 或研究目录。共用依赖的 Lake 构建保持串行，独立叶模块可直接增量检查。

## 复核记录

源码复核已检查公开量词、隐藏前提、普通收敛、定义一致性、全部 import 闭包和证明逃逸。三个公开结论均为闭合定理；没有发现声明与所述数学结论不一致的情况。已修复一个项目定理及四个 vendor 定理的重复声明，移除库内调试命令，并将总入口的 218 个直接 import 精简为闭包完全相同的 44 个。完整正式源码与所需 vendor 源码均保留。

mathlib 和八个传递依赖的实际 Git 版本与锁文件一致。依赖源码、许可证及恢复配置齐全；两份 vendor 兼容补丁均已核对与当前源码一致。共享依赖缓存未改动。

整单元复扫后，已移除正式项目缓存、临时定位与检查文件、系统杂项及已被正式源码吸收的草稿副本。保留草稿的共用依赖直接引用正式接口。任务控制入口 `ENTRY.md` 已恢复为 `7ace402` 时的版本，撤销 `be7beb3` 对它的修改；当前完成情况与验证结果由本状态文件及交付文档记录。`output/` 仅保留正式 Lean 项目、必要第三方源码与许可证、锁定配置、核验入口和使用文档。

## 留存材料

`draft/` 保留七份积分二次型到空间核 Gram 正性的备选证明、两份通用热可和与极限辅助证明，以及一份独立计算的源码和原始结果。已吸收的 316 份 Lean 草稿在本轮清理中移除。各文件用途见 [draft/README.md](../draft/README.md)；它们不承担最终证明或正式构建依赖。

2026-09-22，保留草稿改用正式依赖接口后，九份 Lean 文件在隔离临时目录中逐一编译通过，无警告或错误；使用上述锁定工具链与全量构建已验证的正式项目及外部依赖产物。检查副本与保留源码逐字节一致，草稿 imports 和更新文档的链接均已复核。

解析路线与采用原文见 [input/source-map.md](../input/source-map.md)、[foundation.md](../input/foundation.md) 和 [construction.md](../input/construction.md)。原始参考材料按来源版本保留，其历史状态与链接不代表正式项目的当前状态。当前没有待补的实际反例构造环节或额外数学公理；最终陈述已整理供 Owner 审阅。
