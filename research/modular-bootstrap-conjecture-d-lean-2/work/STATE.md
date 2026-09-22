# 当前状态

## 完成情况

目前仍缺实际反例族的存在性证明。[Reduction.lean](../output/ConjectureD/Reduction.lean) 中已有 `MarkerFamilyExists → ¬ UniformConjectureD` 的归约，但其前提 `MarkerFamilyExists` 尚未建立。目标族的量词与谱条件见 [题面](../input/statement.md)，对应的公开定义在 [Contract.lean](../output/ConjectureD/Contract.lean)。

## 已有证明源码

| 结果 | 正式源码入口 |
|---|---|
| 复能量、整数自旋的实际平滑阈值 seed | [PoincareGeneralThreshold](../output/ConjectureD/Analytic/Poincare/Seed/PoincareGeneralThreshold.lean)、[PoincareGeneralSeedSmooth](../output/ConjectureD/Analytic/Poincare/Seed/PoincareGeneralSeedSmooth.lean) |
| 紧集参数延拓及普通有限输入叠加 | [PoincareFiniteContinuation](../output/ConjectureD/Analytic/Poincare/Continuation/PoincareFiniteContinuation.lean)、[PoincareFiniteSuperposition](../output/ConjectureD/Analytic/Poincare/Continuation/PoincareFiniteSuperposition.lean) |
| 零能量 Fourier unfolding 与阈值延拓 | [PoincareFourierContinuation](../output/ConjectureD/Analytic/Poincare/Fourier/PoincareFourierContinuation.lean) |
| 非零整数自旋对的统一 central-zeta 界 `C |j J|` | [PoincareCentralJointBound](../output/ConjectureD/Analytic/Poincare/Arithmetic/PoincareCentralJointBound.lean) |
| 任意实输入能量（含负能量）的固定分母 Fourier–Laplace 恒等式，使用实际 `referenceMeasure` 并证明普通可积性 | [CosRootReferenceLaplace](../output/ConjectureD/Analytic/Transform/CosRootReferenceLaplace.lean)；其 12 个 cosRoot 变换模块已从草稿接入正式工程 |
| `Re s > 1` 的空间 orbit sum 收敛及质量公式 | [SpatialOrbitSummable](../output/ConjectureD/Analytic/Spatial/SpatialOrbitSummable.lean)、[SpatialOrbitReal](../output/ConjectureD/Analytic/Spatial/SpatialOrbitReal.lean) |
| 恰好指定数量的单位权节点 | [UnitNodes](../output/ConjectureD/Quadrature/UnitNodes.lean) 的 `exists_unit_nodes_of_variation_reserve` |

单位节点定理已经具备；实际 reference/tail cell 的整数质量和 variation reserve 仍需建立后接入递归。其余部件的数学接口按 [解析基础](../input/foundation.md) 和 [构造](../input/construction.md) 定位。

## 缺口

1. 组装完整 Fourier–Laplace 输出，识别 `Q_hol` / `Q_phys`、阈值原子和物理 support，将算术界接入同一输出。
2. 建立阈值修正空间核的正定性及能量侧配对。实数 `s > 1` 的正性不能代替阈值 `s = 1/2` 的结论。
3. 将实际 central-plus-rank-one response 接入 propagation、低能带 inverse、普通 L1 smoothing 和 signed anchor。
4. 构造实际 local repair，证明 vacuum/reference/initial-cell/tail density bounds，并选择满足条件的参数。
5. 实例化有限槽递归，建立永久原子谱、节点计数和完整模输出到同一谱变换的收敛，得到 `MarkerFamilyExists`。

## 续作

完整 Fourier–Laplace 输出已有几组可以衔接的材料：正式代码中的零能量 Fourier 延拓和固定分母 cosRoot 积分变换，以及 [草稿](../draft/README.md) 中的 general-energy Fourier 与 scalar normalization。固定分母恒等式的准确归一化为 `2 * sqrt y / c`；接入全部分母仍需证明 Laplace 侧 L1 范数的可和性及积分交换。它们还未组成 [解析基础 F1–F5](../input/foundation.md) 所需的完整输出。

空间核的 operator、domain 和实数 `s > 1` 正性也有未整合源码。加权解析性、点源恒等式和 mean-zero 分支的核对尚未完成，阈值修正核的正性仍是缺口。

## 构建状态

正式项目位于 `output/`。已通过增量构建：`CosRootReferenceLaplace`（含 12 个新接入的变换模块）、`HigherKernelResponseBound`、`LowBandOperator`。整个项目在目录重组后的总构建仍待确认。续作正在整合 general-energy Fourier、scalar normalization、完整 kernel 和空间 mean-zero continuation；尚未通过的源码不能视为已完成结论。
