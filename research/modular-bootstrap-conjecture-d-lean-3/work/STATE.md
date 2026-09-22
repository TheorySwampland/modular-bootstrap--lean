# 当前状态

## 任务阶段

2026-09-23，已从 `modular-bootstrap-conjecture-d-lean-2` 完整复制并完成启动文档适配。当前处于 Theorem 2.2 的形式化启动阶段，尚未新增或修改 Lean 证明。具体目标见 [theorem.md](../input/theorem.md)，继承来源和旧验证记录见 [baseline.md](baseline.md)。

`output/` 已有三个闭合公开定理：`markerFamilyExists`、`counterexample_above_every_charge`、`not_uniformConjectureD`。它们证明旧固定整数比例反例族及 Conjecture D 的否定；它们不是完整 Theorem 2.2，也没有固定任意 shifted gap 或首能级单位重数的公开结论。

## 待完成

| 目标 | 当前差距 |
|---|---|
| Theorem 2.2(i) | 推广 `a = R * s² * n`、`b = n` 的参数与调度，覆盖 `a_K = 100K/31` 上每个充分小的固定实数 `κ`，保持辅助常数先于 `κ` 固定 |
| Theorem 2.2(ii) | 分离 marker 位置 `δ` 与固定 cutoff `B`，补齐固定 cutoff 的初始化、估计和递归；单独处理 `δ = 0` 的阈值原子 |
| 首能级 | 将节点严格位置约束传到最终有限纤维重数，证明唯一标量 primary 且重数为一 |
| 公开结论 | 将两族接入完整可容许性，证明原文精确 gap 与极限，核对定义及公理依赖 |

现有求积内部采用 midpoint quantile，但公开节点界主要是闭区间成员关系；可先检查能否加强接口取得严格内部节点。现有实参数解析估计、局部修补、有限状态、谱重组和热收敛框架应优先复用。具体实现顺序可随实际依赖调整。

## 来源

Theorem 2.2 以 upstream `c4e141e2159d44db5008f6993bbd9e0cd71212c9` 为准，新原文位于 `input/source/gap-paper/`，辅助说明位于 `input/source/gap-repair/`。从 `lean-2` 继承的旧论文和材料仍保留原路径，其旧“默认 marker 构造”说明是复用背景，不限定本任务目标。

新版本已经给出 §5.1–5.3 的全局控制、收敛及 gap 证明正文和 Appendix D 草稿；作者仍注明 A–C、F 附录未收入、组装后的独立证明仍待审查。参考原文是待形式化的数学论证，不能替代 Lean 证明。

## 初始化验证

复制后先逐文件比较完整副本，再仅适配控制文档并补充固定版本输入。`output/` 和 `draft/` 的 Lean 源码、第三方源码、工具链与锁文件保留继承版本。此次初始化不重跑 Lean 全量构建；旧构建和公理检查只作为 [继承记录](baseline.md) 保存，不冒充新目标验证。

初始化检查确认 1601 个原跟踪文件全部保留，仅适配其中 10 份 Markdown 控制文档；12 份适配或新增控制文档中的 103 个本地链接可定位，25 份新增参考文件逐字节吻合固定 upstream 提交，论文的本地 TeX 输入依赖齐全。原 `lean-2` 的跟踪文件保持不变。

当前 `Audit.lean` 仅覆盖旧三个公开定理。新目标有实际声明后，再补充其公开入口、人工核验说明及公理检查，并按开发模块进行增量构建。
