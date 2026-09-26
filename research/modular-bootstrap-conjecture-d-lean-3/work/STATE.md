# 当前状态

## Upstream 复核

2026-09-26 已对照最新 upstream/main `9116027bf2876591a0283459e8a1dd0d26270f43`，详见 [版本差异](upstream-comparison-2026-09-26.md)。下方完成记录对应固定版本 `c4e141e`。新版 Theorem 2.2 和 Proposition 2.3 将中心荷从离散序列扩展到全部充分大的实数；现有最终接口尚未覆盖这一范围。正文另加入有界首能级自旋与重数的统一自由度。熵公式、误差阶数及原有参数范围内的证明未发现冲突；本轮没有修改 Lean 证明或变更采用版本。

## 当前任务

2026-09-23，Proposition 2.3 的最终 Lean 定理已闭合并直接编译通过。入口为 [SmoothEntropy.lean](../output/BTZEntropy/SmoothEntropy.lean)，公开声明是 `BTZEntropy.smoothBTZFamily_fixedCutoff` 与 `BTZEntropy.smoothBTZFamily_exists`。前者给出明确的实际 selector 类和谱族，后者给出存在性表述；二者只要求固定 cutoff 为正，没有待调用者提供的构造或解析前提。

`BTZEntropy` 保持独立的目录、库、命名空间和审计入口，单向引用已完成 Theorem 2.2 的 `ConjectureD`。Owner 要求的自然批次提交已覆盖构造、完整态参考、单元比较、鞍点分析、反演和误差组装；最终整库验证、公理审计及交付文档已完成。原有工作方式及 CAS 许可继续按 [ENTRY.md](../ENTRY.md) 执行。

## 熵陈述

* 每个 `B>0` 都有实际非空 selector 类和谱族，统一门槛覆盖全部允许 selector、充分大整数 `K` 及 `δ∈[0,B)`，包含零端点。
* 精确中心荷沿用 `a_K=100K/31`、`c_K=12a_K+1`。谱有唯一单位标量首态，其他 primary 严格高于固定 cutoff，并满足完整 character 可容许性。
* 平滑计数包含全部整数自旋、左右 Virasoro 后裔和去除一级 null state 的真空模。核非负、归一化、紧支撑且真实 `C∞`；核类已有实际见证。
* 对每个核、每个 `P≥0` 及每个正能量比紧区间，熵具有指定 BTZ 系数的展开，余项精确为 `O(c_K^(-P-1))`，常数对 selector、gap 和能量比一致。
* 系数独立于 `B`、`δ` 和 selector，由同一实际 BTZ 振幅的 Taylor–Gaussian 算法及有限对数定义。大中心荷正计数由实际参考比较证明。

完整公式、自定义概念和来源对应见 [ENTROPY-REVIEW.md](../output/ENTROPY-REVIEW.md)。原题定位见 [entropy.md](../input/entropy.md)，文件职责见 [entropy-architecture.md](entropy-architecture.md)。

## 熵证明

| 连接 | 已闭合入口 |
| --- | --- |
| 实际固定 cutoff 谱族及非空选择类 | [FixedFamilyActual.lean](../output/BTZEntropy/Construction/FixedFamilyActual.lean) |
| 完整态与 character 的精确热和 | [Descendant.lean](../output/BTZEntropy/Descendant.lean) |
| 真正连续自旋参考的精确 BTZ 变换及平滑反演 | [ReferenceAssembly.lean](../output/BTZEntropy/Analytic/ReferenceAssembly.lean)、[ReferenceInversion.lean](../output/BTZEntropy/Analytic/ReferenceInversion.lean) |
| 真实永久谱、单元矩、相关支撑及有符号质量汇总 | [ReferenceTestActivePrefix.lean](../output/BTZEntropy/Comparison/ReferenceTestActivePrefix.lean)、[CellMassTotal.lean](../output/BTZEntropy/Comparison/CellMassTotal.lean) |
| 实际密度、初始包及全部后裔的统一误差 | [DensityErrorUniform.lean](../output/BTZEntropy/Comparison/DensityErrorUniform.lean)、[InitialPacketFamily.lean](../output/BTZEntropy/Comparison/InitialPacketFamily.lean) |
| 离散谱到完整整数自旋参考 | [DiscreteReference.lean](../output/BTZEntropy/Comparison/DiscreteReference.lean)、[ReferenceLowBandActual.lean](../output/BTZEntropy/Comparison/ReferenceLowBandActual.lean) |
| 真实复参数 Poisson 恒等式及非中心模像误差 | [SpinComplexPoisson.lean](../output/BTZEntropy/Comparison/SpinComplexPoisson.lean)、[SpinComparison.lean](../output/BTZEntropy/Comparison/SpinComparison.lean) |
| 实际逆 Laplace 全阶一致鞍点展开及指定系数 | [SaddleExpansionUniform.lean](../output/BTZEntropy/Analytic/SaddleExpansionUniform.lean) |
| 正计数、一致取对数及最终组装 | [SaddleEntropyUniform.lean](../output/BTZEntropy/Analytic/SaddleEntropyUniform.lean)、[SmoothEntropy.lean](../output/BTZEntropy/SmoothEntropy.lean) |

单元铺排从真实 `initial.front` 开始，低能边界带已显式计入。固定 cutoff 与完整锥域之间的差包含全部后裔，并使用标量原点的真实真空抵消证明可积性。自旋比较使用实际复参数恒等式和计数反演，没有以正实热轴的估计替代微正则结论。固定原文缺少 Appendix F 的部分已由本项目的分析证明补齐。

## 熵验证

最终 `lake build` 成功，同时构建两个库，共 5866 个任务。`lake env lean EntropyAudit.lean`、`lake env lean Audit.lean` 和 `lake env lean GapAudit.lean` 均通过。熵审计检查 40 个声明，包括两个最终定理；实际公理全部仅含 `propext`、`Classical.choice`、`Quot.sound`。正式源码没有采用 CAS 公理或 `sorry`。相关文档的本地链接均可定位，旧库没有反向引用 `BTZEntropy`。

一次独立只读陈述检查已核对原文与正式定义的量词顺序、核和 selector 非空性、零端点、固定 cutoff、完整态内容、有限能量偏移、系数独立性及 `P+1` 阶余项，未发现具体数学不一致；Owner 的原题对应核验仍以最终完整陈述为准。

## 核类型修正

初始化曾将 `SmoothKernel.smooth` 写为 `ContDiff ℝ ⊤`。当前 mathlib 的阶数类型是 `ℕ∞ω`，其中 `⊤` 表示解析阶 `ω`，结合紧支撑和归一条件会使核类型为空。正式实现已改为真正的 `ContDiff ℝ ∞`，并在 [Kernel.lean](../output/BTZEntropy/Kernel.lean) 构造归一化 bump `standardKernel`，给出 `Nonempty SmoothKernel`。全部正式熵证明使用修正后的核条件。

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
