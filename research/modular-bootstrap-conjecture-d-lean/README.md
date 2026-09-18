# Conjecture D — Lean formalization handoff

这是已填写的 research unit initialization template，可直接交给一个新的 Astra Ultra session。单入口为 [ENTRY.md](ENTRY.md)。本次仅完成任务设计和来源交接；Lean 实现由执行 session 开始。

## 直接启动

在新 session 选择可用的 Astra Ultra，并提供本仓库访问权限后，使用：

```text
@GitHub 在 ACACIA0047/modular-bootstrap 的 main 上，读取 research/modular-bootstrap-conjecture-d-lean/ENTRY.md，按入口直接开展 Conjecture D 反例的完整 Lean 形式化。使用可用的多智能体；允许 web search、库复用和为降低形式化成本而调整证明或构造。不要停在计划、条件定理或接口假设，按入口的验收合同持续推进并自然分批提交。
```

不需要提供本对话、旧 sandbox 附件或逐条补充启动指令。Ultra 的实际可用性由客户端与账户决定；这段提示词不设置账户权限或模型配置。

## 文件职责

| 文件 | 作用 |
|---|---|
| [ENTRY.md](ENTRY.md) | 任务、权限、执行与完成边界 |
| [input/statement.md](input/statement.md) | 原题语义、最终反例目标、允许的表示转换 |
| [input/source-map.md](input/source-map.md) | 三套材料的固定入口、定理标签和不可混用之处 |
| [input/foundation.md](input/foundation.md) | canonical 完成、算术、正性、逆和阈值的详细证明交接 |
| [input/construction.md](input/construction.md) | 单标记构造、有限矩、整数层递归、最终谱与否定 D |
| [FORMALIZATION.md](FORMALIZATION.md) | 表示选择、库搜索、团队接口、成本和构建建议 |
| [ACCEPTANCE.md](ACCEPTANCE.md) | 完整 Lean 成果的语义与内核验收 |
| [input/source-manifest.json](input/source-manifest.json) | 设计时实际读取的固定版本与来源身份 |
| [work/STATE.md](work/STATE.md) | 执行进度入口；当前未开始 Lean 实现 |

证明主线采用 issue 的单标记原子和整数层版本；扩写 TeX 负责补足解析与求积细节；C 单元用于复用准确适用的共同引理。扩写稿中的 theta 基准、闭低带和旧递归不是本单元默认构造，详见 source-map。

本单元与已归档的重复 D 研究初始化不同，是在已交付研究基础上的新形式化阶段。不修改根 STATUS.md 对 C、D 研究阶段的人工评价。
