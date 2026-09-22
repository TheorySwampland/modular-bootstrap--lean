# 当前状态

## 复核进度

Owner 要求必要的 Lean 复核、包含外部依赖的全量编译，以及最后清理 `output/`。源码复核已检查公开量词、隐藏前提、普通收敛、定义一致性、全部 import 闭包和证明逃逸；已修复一个项目定理及四个 vendor 定理的重复声明，移除库内调试命令，并将总入口的 218 个直接 import 精简为闭包完全相同的 44 个。完整正式源码与 vendor 源码均保留。

mathlib 和八个传递依赖的实际 Git 版本与锁文件一致，工作树均干净。正在临时隔离副本中执行 `LEAN_NUM_THREADS=6 lake --no-cache --rehash build ConjectureD`：项目和依赖均从没有 Lean 编译产物的源码副本重编，Lean 工具链本身保持锁定版本。隔离位置暂记于 `work/BuildLocation.txt`，完成后清理；共享依赖缓存未改动。完成后还需在新产物上运行 `Audit.lean`，再清除 `output/` 的缓存、历史 CAS 重复副本及系统杂项，并更新最终验证记录。

## 完成情况

实际反例族及原猜想的否定已经建立，唯一的 CAS 积分公理也已消去。[Counterexample.lean](../output/ConjectureD/Counterexample.lean) 给出三个只依赖标准公理、没有剩余构造前提的公开定理：

* `ConjectureD.markerFamilyExists : MarkerFamilyExists`：存在固定整数 `M > 100` 和 `n₀`，每个 `n ≥ n₀` 都存在中心荷 `c = 12Mn + 1`、精确 gap 为 `(M + 1)n` 的可容许 pure 谱。
* `ConjectureD.counterexample_above_every_charge`：存在固定正裕量，在任意中心荷门槛以上仍有违例。
* `ConjectureD.not_uniformConjectureD : ¬ UniformConjectureD`：原猜想的 uniform 表述不成立。

这里的中心荷是每个手征侧的中心荷，总中心荷为 `2c`。谱满足指定真空与 Virasoro character、非真空正权重、正整数重数、整数自旋、局部有限性、所有正温度的热收敛、完整 S/T 模不变性，以及包含边界的 pure 条件。`HasGap` 同时断言下界和实际取到该值，故不依赖空谱或下确界的约定。完整陈述供 Owner 对照原题审阅，见 [THEOREM.md](../output/THEOREM.md)。

## 证明入口

| 步骤 | 正式源码入口 |
|---|---|
| 公开定义与最后的固定裕量算术 | [Contract](../output/ConjectureD/Contract.lean)、[Arithmetic](../output/ConjectureD/Arithmetic.lean)、[Reduction](../output/ConjectureD/Reduction.lean) |
| 原 CAS 积分公式的完整 Lean 证明 | [SpatialPointFourierLaplace](../output/ConjectureD/Analytic/Spatial/SpatialPointFourierLaplace.lean)：实际复 Gamma 积分、普通锥换元与 Fourier 反演，无额外公理 |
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

积分恒等式 `pointKernel_real_fourier_eq_laplace` 和三个公开定理的 `#print axioms` 结果完全一致：仅有 `propext`、`Classical.choice`、`Quot.sound`。没有额外数学公理、`sorryAx` 或未满足的构造假设。原来的 `pointKernel_fourierLaplace_cas` 声明已删除。

积分证明先在右半平面内对复衰减率证明 Gamma–Laplace 公式，再把两个 Gamma 积分经过 `E = α + β, J = α − β` 换元组成实际点核。精确 Jacobian、复幂归一化、普通联合可积性和 Fubini 均已证明。最后在 `Re s > 1` 下证明频率密度处处连续和普通可积，由 Fourier 二次反演得到所有实频率（包括零频率）的公式。

相关模块是 [ComplexGammaLaplace](../output/ConjectureD/Analytic/Spatial/ComplexGammaLaplace.lean)、[SpatialPointGammaCone](../output/ConjectureD/Analytic/Spatial/SpatialPointGammaCone.lean)、[SpatialPointConeContinuity](../output/ConjectureD/Analytic/Spatial/SpatialPointConeContinuity.lean)、[SpatialPointConeIntegrable](../output/ConjectureD/Analytic/Spatial/SpatialPointConeIntegrable.lean) 和 [SpatialPointFourierDensity](../output/ConjectureD/Analytic/Spatial/SpatialPointFourierDensity.lean)。原 Wolfram [源码](../output/cas/SpatialPointFourierLaplace/ScalarFormula.wl) 和 [记录](../output/cas/SpatialPointFourierLaplace/ScalarFormula.json) 保留为历史独立核对材料，不参与证明或构建。

## 构建状态

2026-09-22，消去 CAS 公理后的 `LEAN_NUM_THREADS=6 lake build ConjectureD` 已通过，5610 jobs，退出码 0；包括公开最终定理及正式辅助模块。`lake env lean Audit.lean` 对积分恒等式及三个公开结论的公理审计也已通过，均只列出上述三个标准公理。

正式项目根目录为 `output/`，工具链为 Lean 4.34.0，mathlib 固定到 `5ed2965256430c3649e86755f9576b54eca72435`。独立使用、依赖恢复及可选共享库配置见 [output/README.md](../output/README.md)。构建只需正式项目本身；不依赖 `input/`、`draft/` 或研究目录。共用依赖的 Lake 构建保持串行，独立叶模块可直接增量检查。

## 留存材料

`draft/` 保存探索期间的 Lean 草稿、局部接口试验和必要计算材料；部分结果已有正式版本，草稿不承担最终证明或构建依赖。解析路线与采用原文见 [input/source-map.md](../input/source-map.md)、[foundation.md](../input/foundation.md) 和 [construction.md](../input/construction.md)。当前没有待补的实际反例构造环节或额外数学公理；最终陈述已整理供 Owner 审阅。
