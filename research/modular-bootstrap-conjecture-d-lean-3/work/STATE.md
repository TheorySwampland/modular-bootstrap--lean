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

源码目录、公开入口与库依赖见 [output/README.md](../output/README.md)，实参数构造和熵证明连接见 [work/entropy-architecture.md](entropy-architecture.md)。

## 验证

当前工具链为 Lean `v4.35.0-rc3`，mathlib 固定为 `c55e6e786f49471c72fbddbec5415808896aec1e`。2026-09-29 完成：

* `output/`：两个正式库及熵审计辅助模块构建通过；`Audit/Summary.lean`、`Audit/GapFamily.lean`、`Audit/BTZEntropy.lean` 的 54 次公理检查通过，仅涉及 `propext`、`Classical.choice`、`Quot.sound`。
* `draft/lean/`：补充库及聚合入口构建通过。
* `output/`：`lake check` 通过，检查两个默认库的声明及其依赖。
* `work/comparator/`：两个公开目标与单独编译的目标模块匹配，Lean 内核及 NanoDa 均接受证明；公理白名单为上述三个标准公理。

正式项目没有 `sorry` 或额外 CAS 公理。复现命令与目标模块说明见 [output/README.md](../output/README.md) 和 [work/comparator/README.md](comparator/README.md)。

## 发布版核验

2026-09-30 对发布基线 `de17606` 完成以下核验。交付版本 `e93b193` 的非注释源码与该基线一致；发布仓库后来重建，该提交已无法访问，现存版本为 [`fc56a26`](https://github.com/ReikoAntoneva/modular-bootstrap-lean/commit/fc56a26e5bbc4053884acf061ef5f2cd7facce93)。

* 发布源码干净构建通过，共 5,738 个构建任务；只复用锁定公共依赖的匹配缓存，未复制研究目录的项目编译产物。
* 发布版 53 项公理审计通过，公理与上节相同。
* macOS 上的 `lake check --inadvisably-no-sandbox` 非沙盒内核回放通过。

本单元保留发布版未纳入的 `ReferenceMassDescendant`，因此[核验脚本](../output/script/verify.sh)运行 54 项审计，比发布版多一项。发布材料回流后仅检查脚本语法和审计数量，未重跑本单元全量构建。

## 交付

当前目标没有未闭合的证明义务。`input/source/paper/` 保存一份完整当前论文源码，`output/` 保存独立构建所需源码和依赖配置。

## 补充证明

独立工程 `draft/lean/` 保存主命题之外可复用的证明，单向依赖 `output/`。模块分类、未纳入正式项目的原因及复用方式见 [draft/README.md](../draft/README.md)。
