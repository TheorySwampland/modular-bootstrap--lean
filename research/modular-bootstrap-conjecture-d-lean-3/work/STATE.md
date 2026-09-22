# 当前状态

## 交付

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

目标以 upstream `c4e141e2159d44db5008f6993bbd9e0cd71212c9` 的 Theorem 2.2 为准，本地固定版本见 `input/source/gap-paper/`，辅助材料见 `input/source/gap-repair/`。原题见 [theorem.md](../input/theorem.md)，构造差异见 [source-map.md](../input/source-map.md)。原文论证不替代 Lean 证明。

初始化与 lean-2 继承记录见 [baseline.md](baseline.md)。[control-update.md](control-update.md) 记录本轮撤回额外初始化限制的控制文档更新；本任务按更新后的 ENTRY 执行。`draft/` 保留继承的研究草稿，正式闭合结果以 `output/` 为准。
