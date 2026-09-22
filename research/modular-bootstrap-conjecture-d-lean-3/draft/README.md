# 探索留存

本目录完整继承 `lean-2` 的备选证明、通用辅助接口与独立计算记录，也用于保存 gap 构造和 Proposition 2.3 熵证明的后续草稿。继承材料的验证记录见 [baseline.md](../work/baseline.md)，当前进展见 [STATE.md](../work/STATE.md)。下文介绍当前继承材料的用途与复用方式。

## 备选证明

`Kernel/` 的四份文件从积分二次型正性推出测度支撑点上的有限 Gram 矩阵正性，`Spatial/` 的三份文件将这条路线用于空间核。它们保留了一套独立的证明接口；正式项目采用的路线见 [SpatialOrbitPointGram.lean](../output/ConjectureD/Analytic/Spatial/SpatialOrbitPointGram.lean)。

| 内容 | 源码 |
|---|---|
| 乘积支撑与局部二次型 | [KernelSupportProductScratch](Kernel/KernelSupportProductScratch.lean)、[KernelLocalizedQuadraticScratch](Kernel/KernelLocalizedQuadraticScratch.lean) |
| 积分正性到点态 Gram 正性及紧支撑推广 | [KernelIntegralGramScratch](Kernel/KernelIntegralGramScratch.lean)、[KernelCompactGramScratch](Kernel/KernelCompactGramScratch.lean) |
| 空间算子到积分二次型 | [SpatialOrbitQuadraticPositiveScratch](Spatial/SpatialOrbitQuadraticPositiveScratch.lean) |
| 空间核的有限 Gram 正性 | [SpatialOrbitGramScratch](Spatial/SpatialOrbitGramScratch.lean)、[SpatialOrbitPositiveGramScratch](Spatial/SpatialOrbitPositiveGramScratch.lean) |

## 辅助接口

* [ThermalCellRegroup.lean](Construction/ThermalCellRegroup.lean)：一般可和级数的有限纤维重组。
* [ThermalTailLimitProbe.lean](Construction/ThermalTailLimitProbe.lean)：指数上界下的实参数、自然数截断及平移截断极限。

这些通用表述未被正式源码引用；最终构造所需的具体应用已在正式项目中证明。

## 计算记录

[ScalarFormula.wl](SpatialPointFourierLaplace/ScalarFormula.wl) 与 [ScalarFormula.json](SpatialPointFourierLaplace/ScalarFormula.json) 保存一份独立符号计算及其原始结果。

## 熵草稿

[LogSqrtHint.lean](LogSqrtHint.lean) 保存固定 cutoff 启动时使用的平方根与对数增长比较。[SaddleCauchyCheck.lean](SaddleCauchyCheck.lean)、[SaddleRealDerivativeCheck.lean](SaddleRealDerivativeCheck.lean) 和 [SaddleWholeCheck.lean](SaddleWholeCheck.lean) 保存实际鞍点分析的 mathlib 接口探查；[SaddleCauchyAudit.lean](SaddleCauchyAudit.lean) 保留相应定向公理检查。正式证明已进入 `output/BTZEntropy/Analytic/`，这些探查文件不属于项目构建入口，个别 `#check` 可记录当时不存在的接口。

## 使用

本目录的 Lean 文件均位于正式 Lake 构建之外。复用时使用正式项目锁定的工具链和依赖，并将正式项目的编译产物及草稿编译目录加入 Lean 的模块搜索路径。草稿模块名相对于本目录，例如 `Spatial.SpatialOrbitPositiveGramScratch`；按 imports 顺序编译即可。共用辅助引理直接引用正式接口，不再保留依赖副本。

最终定理与独立分发的 `output/` 不依赖本目录。
