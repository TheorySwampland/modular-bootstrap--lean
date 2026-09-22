# 探索留存

这里按 Poincare、Spatial、Modular、Transform 等主题保存探索草稿、局部接口试验及其本地 import 依赖，每个模块仅保留一份。它们不在正式构建中；当前证明入口与验证结果见 [STATE.md](../work/STATE.md)。

最终反例证明已在 `output/` 完成。这里继续保留实际探索源码，包括 `Construction/` 中的递归接口试验、`Spatial/` 中的平均与延拓试验、`Foundation/` 中的算子辅助证明。正式版本与这些草稿可能并存；最终定理和独立构建不依赖草稿。

| 工作 | 源码入口 |
|---|---|
| 热可和级数的有限纤维重组 | [ThermalCellRegroup](Construction/ThermalCellRegroup.lean) |
| 一般能量 Fourier unfolding | [PoincareGeneralFourierScratch](Poincare/Fourier/PoincareGeneralFourierScratch.lean) |
| scalar normalization | [PoincareScalarThresholdIdentificationScratch](Poincare/PoincareScalarThresholdIdentificationScratch.lean)、[PoincareNonzeroScalarAsymptoticScratch](Poincare/PoincareNonzeroScalarAsymptoticScratch.lean) |
| cosRoot half-Laplace 与固定分母公式 | [CosRootHalfLaplaceScratch](Transform/CosRootHalfLaplaceScratch.lean)、[CosRootFixedDenominatorScratch](Transform/CosRootFixedDenominatorScratch.lean) |
| 空间核的 form domain、operator 和 `s > 1` 正性 | [SpatialOrbitFormOperatorScratch](Spatial/SpatialOrbitFormOperatorScratch.lean)、[SpatialOrbitPositiveGramScratch](Spatial/SpatialOrbitPositiveGramScratch.lean) |
| 加权参数解析性 | [SpatialOrbitWeightedAnalyticScratch](Spatial/SpatialOrbitWeightedAnalyticScratch.lean) |
| 点源恒等式与 mean-zero resolvent | [SpatialOrbitPointResolventScratch](Spatial/SpatialOrbitPointResolventScratch.lean)、[SpatialOrbitMeanZeroScratch](Spatial/SpatialOrbitMeanZeroScratch.lean) |

部分成果及依赖已有正式版本；这里保留使用 Scratch 命名空间的探索版本，以维持草稿之间的引用。它们不表示最终定理仍有待完成的证明环节。

使用时从表中的入口沿 imports 定位依赖；正式接口位于 `../output/ConjectureD/`。草稿的模块名相对于本目录，例如 `Spatial.SpatialOrbitPositiveGramScratch`；目录分组保留原有声明 namespace。
