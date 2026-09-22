# 当前状态

## 任务阶段

2026-09-23，已从继承工程进入实际证明阶段。Theorem 2.2 两族完整存在性尚未闭合。具体目标见 [theorem.md](../input/theorem.md)，继承来源和旧验证记录见 [baseline.md](baseline.md)。

`output/` 的三个旧闭合公开定理继续保留：`markerFamilyExists`、`counterexample_above_every_charge`、`not_uniformConjectureD`。它们证明旧固定整数比例反例族及 Conjecture D 的否定，不是完整 Theorem 2.2。

## 已验证推进

* [GapFamilyContract.lean](../output/ConjectureD/GapFamilyContract.lean) 定义精确的 `a_K = 100K/31`、`c_K = 12a_K+1`、两族完整谱性质及极限量词。`HasUnitScalarGap` 显式包含达到的 gap、标量首态、重数一及首态唯一性。这里的两族命题仍是目标定义。
* [GapFamilyLimit.lean](../output/ConjectureD/GapFamilyLimit.lean) 证明精确序列上的全部所需极限，并由每个充分大整数处的实际谱见证选取完整谱族。归约保留未消去的谱存在性前提，不能据此宣告目标完成。
* `Quantile`、`MomentMatching`、`UnitNodes` 已证明严格内部单位节点；`InitialCellMoment`、`InitialCellEndpoint`、`InitialCellPhysical`、`CellCoordinateNodes` 将严格性传到实际能量节点，`InitialReferenceCell` 新增 `node_strict` 字段并保留闭区间接口。
* [NodeFirstPrimary.lean](../output/ConjectureD/NodeFirstPrimary.lean) 从严格最低的标量 marker 推出 `HasUnitScalarGap`。重数一来自真实节点纤维的 `Nat.card = 1`，没有另选重数。
* [SpectralClass.lean](../output/ConjectureD/SpectralClass.lean) 和 [GapSpectrumConvention.lean](../output/ConjectureD/GapSpectrumConvention.lean) 核对按重数计数的有限性、正热参数的两种约定以及重复 primary 与加权支撑热和的等价性。

上述模块已通过定向构建。`lake env lean GapAudit.lean` 已通过，六项公理检查均只列出 `propext`、`Classical.choice`、`Quot.sound`。初次接手时本单元没有 `.lake/`，已按模板恢复本机共享依赖覆盖；继承主证明的首次缓存构建正在进行。构建命令及新增公理检查见 [output/README.md](../output/README.md) 与 [GapAudit.lean](../output/GapAudit.lean)。本批新增证明未引入 CAS 公理或 `sorry`。

## 待完成

| 目标 | 当前差距 |
|---|---|
| Theorem 2.2(i) | 实参数初始 cell、精确中心荷和取整 degree 已有新模块；仍需闭合有序辅助参数、初始预算及实际递归的连接 |
| Theorem 2.2(ii) | 正在实现 marker 转移：在 cutoff `2B` 修补 `marker δ − marker B`；零端点省去直接原点输入，通过阈值系数保留单位原子。仍需完整参考密度估计、初始化和递归 |
| 首能级 | 通用真实有限纤维证明已完成；正在把实际构造的严格节点界传到最终永久谱 |
| 递归与极限谱 | 实参数 tail cell、预算、通用有限状态调度、永久节点及参考 seed 的 Fourier 接口正在推广，最终全部前提尚未消去 |
| 公开结论 | 极限算术归约已完成；仍须给出两族实际谱存在性、完整可容许性和最终公理审计 |

实参数推广采用固定辅助比例、实数能量和自然数取整 moment degree；不能把 `κ` 限制为整数倒数。固定 gap 可以先使用随中心荷增长的清除 cutoff 再转移 marker，只要对每个固定 `δ` 覆盖所有充分大 `K`；原文较强的固定 cutoff 统一门槛接口不等同于 Theorem 2.2(ii)，尚未完成。

## 来源

Theorem 2.2 以 upstream `c4e141e2159d44db5008f6993bbd9e0cd71212c9` 为准，新原文位于 `input/source/gap-paper/`，辅助说明位于 `input/source/gap-repair/`。从 `lean-2` 继承的旧论文和材料仍保留原路径，其旧“默认 marker 构造”说明是复用背景，不限定本任务目标。

新版本已经给出 §5.1–5.3 的全局控制、收敛及 gap 证明正文和 Appendix D 草稿；作者仍注明 A–C、F 附录未收入、组装后的独立证明仍待审查。参考原文是待形式化的数学论证，不能替代 Lean 证明。

## 初始化验证

复制后先逐文件比较完整副本，再仅适配控制文档并补充固定版本输入。`output/` 和 `draft/` 的 Lean 源码、第三方源码、工具链与锁文件保留继承版本。此次初始化不重跑 Lean 全量构建；旧构建和公理检查只作为 [继承记录](baseline.md) 保存，不冒充新目标验证。

初始化检查确认 1601 个原跟踪文件全部保留，仅适配其中 10 份 Markdown 控制文档；12 份适配或新增控制文档中的 103 个本地链接可定位，25 份新增参考文件逐字节吻合固定 upstream 提交，论文的本地 TeX 输入依赖齐全。原 `lean-2` 的跟踪文件保持不变。

`Audit.lean` 继续覆盖旧三个公开定理。`GapAudit.lean` 打印新目标实际类型并检查已经完成的通用归约和重数证明；它尚不证明两族存在性。后续应把最终闭合的 Theorem 2.2 加入主入口和公理检查。
