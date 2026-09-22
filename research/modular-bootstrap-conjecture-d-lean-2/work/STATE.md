# 当前状态

## 完成情况

实际反例族及原猜想的否定已经建立。[Counterexample.lean](../output/ConjectureD/Counterexample.lean) 给出三个没有剩余构造前提的公开定理：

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

## 计算假设

三个公开定理的 `#print axioms` 结果完全一致：`propext`、`Classical.choice`、`Quot.sound`，以及唯一额外公理 `ConjectureD.Analytic.SpatialPoint.pointKernel_fourierLaplace_cas`。没有 `sorryAx`，也没有另设存在性、正性、可逆性、模性或收敛公理。

该计算公理在 [SpatialPointFourierLaplace](../output/ConjectureD/Analytic/Spatial/SpatialPointFourierLaplace.lean) 中只断言 `Re s > 1`、正高度、实频率下的单点标量 Fourier–Laplace 积分恒等式，带两个普通可积性前提；这两个前提由 Lean 独立证明。计算源码及 Wolfram 15.0 记录保存在 [ScalarFormula.wl](../output/cas/SpatialPointFourierLaplace/ScalarFormula.wl) 与 [ScalarFormula.json](../output/cas/SpatialPointFourierLaplace/ScalarFormula.json)。消去这一已获准的计算公理属于后续可选工作，不是本次交付的未完成构造。

## 构建状态

2026-09-22，最终 `LEAN_NUM_THREADS=6 lake build ConjectureD` 已通过，5598 jobs，退出码 0；包括公开最终定理及正式辅助模块。随后可用 `lake env lean Audit.lean` 复现三个公开结论的公理依赖；该审计已通过，结果如上。

正式项目根目录为 `output/`，工具链为 Lean 4.34.0，mathlib 固定到 `5ed2965256430c3649e86755f9576b54eca72435`。独立使用、依赖恢复及可选共享库配置见 [output/README.md](../output/README.md)。构建只需正式项目本身；不依赖 `input/`、`draft/` 或研究目录。共用依赖的 Lake 构建保持串行，独立叶模块可直接增量检查。

## 留存材料

`draft/` 保存探索期间的 Lean 草稿、局部接口试验和必要计算材料；部分结果已有正式版本，草稿不承担最终证明或构建依赖。解析路线与采用原文见 [input/source-map.md](../input/source-map.md)、[foundation.md](../input/foundation.md) 和 [construction.md](../input/construction.md)。当前没有待补的实际反例构造环节；如继续工作，应围绕 Owner 的陈述审阅或上述计算公理的消去展开。
