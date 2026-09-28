# 当前状态

状态：已完成。交付内容为两类精确 gap 谱族和平滑 BTZ 熵，分别对应 upstream `9116027bf2876591a0283459e8a1dd0d26270f43` 的 Theorem 2.2 与 Proposition 2.3。所有谱族覆盖每个充分大的实数 \(a\)，中心荷为 \(c=12a+1\)。

## 结果

| 结果 | 最终声明 | 已证明内容 |
| --- | --- | --- |
| 正比例 gap 谱族（Theorem 2.2(i)） | `GapFamily.proportionalGapFamilyExists` | 每个充分小固定 \(\kappa>0\) 的实参数族，精确 shifted gap \(\kappa a\)，维数比趋于 \((1+\kappa)/12>1/12\) |
| 固定 gap 谱族（Theorem 2.2(ii)） | `GapFamily.fixedGapFamilyExists` | 每个固定 \(\delta\ge0\) 的实参数族，精确 shifted gap \(\delta\)，含零端点及两个实变量极限 |
| 两类 gap 谱族（Theorem 2.2） | `GapFamily.gap_families` | 两部分合并结论 |
| 平滑 BTZ 熵（Proposition 2.3） | `BTZEntropy.smoothBTZEntropy_fixedGap` | 每个固定 \(\delta\ge0\) 的同一谱族满足两条 gap 极限，且对所有平滑核均有完整态计数正性、指定 BTZ 系数及每个有限阶的一致余项 |
| 固定 cutoff 强结论 | `BTZEntropy.smoothBTZFamily_fixedCutoff`、`smoothBTZFamily_exists` | 对整个 gap 带 \([0,B)\) 及实际非空可容许节点选择类一致 |

目标量词及原文分别见 [gap 谱族](../input/gap-family.md)、[BTZ 熵](../input/btz-entropy.md) 和 [input/source-map.md](../input/source-map.md)。实现以唯一重数为一的标量首能级作为存在性见证。完整公开定义及其数学含义见 [gap 谱族核验说明](../output/doc/human-review-gap-family.md) 和 [BTZ 熵核验说明](../output/doc/human-review-btz-entropy.md)。

## 结构

Lake 包 `modular_bootstrap` 包含两个库。`GapFamily` 交付谱类、character、局部修补、整数矩匹配、递归和两类 gap 谱族。`BTZEntropy` 单向依赖它，交付完整态观测量、固定 cutoff 谱族、离散到参考谱的比较、真实 BTZ 鞍点与平滑熵展开。

公共中心荷为 `gapFamilyCharge (a : ℝ) = 12 * a + 1`。存在门槛及渐近门槛均为实数；单元编号、矩阶与 descendant 层级为自然数。实际构造、误差接口、参考比较和最终极限使用同一实参数。证明连接见 [work/entropy-architecture.md](entropy-architecture.md)。

## 验证

2026-09-29，在 Lake 项目根目录 `output/` 执行以下检查，均成功：

* `lake build GapFamily BTZEntropy BTZEntropy.Comparison.ReferenceMassDescendant`：两个正式库及熵审计辅助模块构建通过，共 5726 个任务。
* `lake env lean Audit/Summary.lean`：六个公开终点的公理检查通过。
* `lake env lean Audit/GapFamily.lean`：完整实参数 gap 类型、构造接口与公理审计通过。
* `lake env lean Audit/BTZEntropy.lean`：实参数熵类型、实际谱族、计数比较与最终声明审计通过。

三个审计入口共执行 54 次公理检查，输出仅涉及 `propext`、`Classical.choice`、`Quot.sound`。正式项目没有 `sorry` 或额外 CAS 公理。Lean 为 `v4.34.0`，mathlib 固定为 `5ed2965256430c3649e86755f9576b54eca72435`。构建复用了锁定外部依赖的有效缓存；本次检查范围为构建与声明、公理审计。构建和分发说明见 [output/README.md](../output/README.md)。

## 交付

当前目标没有未闭合的证明义务。`input/source/paper/` 保存一份完整当前论文源码，`output/` 保存独立构建所需源码和依赖配置。

## 补充证明

[draft/lean/](../draft/README.md) 是包名为 `spectral_supplement` 的独立 Lake 工程，包含 110 个可复用证明模块：93 个解析模块、7 个通用构造辅助模块、3 个 BTZ 比较辅助模块，以及 7 个积分正性到有限 Gram 正性的备选证明模块。它们提供当前两个主命题之外的独立结果或通用接口；用途、未进入正式项目的原因和复用方式见该目录 README。

补充模块使用 `Supplement.` 模块前缀，单向引用当前 `output/`，复用相同工具链和依赖。2026-09-29，从 `draft/lean/` 运行 `lake build` 成功（5651 个构建任务），全部补充模块及聚合入口通过编译。正式交付源码和两个库的默认构建入口保持不变。`draft/` 也可继续保存明确标注缺口的未完成研究材料。
