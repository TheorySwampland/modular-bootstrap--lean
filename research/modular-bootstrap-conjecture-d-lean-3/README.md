# Gap 与 BTZ 熵研究单元

`modular-bootstrap-conjecture-d-lean-3` 基于 `lean-2` 完成参考论文 Theorem 2.2 的两类精确 gap 谱族，包括任意充分小的固定正实数比例以及任意固定非负 shifted gap。正式项目及使用说明见 [output/README.md](output/README.md)，完整陈述见 [output/HUMAN-REVIEW.md](output/HUMAN-REVIEW.md)，验证记录见 [STATE.md](work/STATE.md)。任务入口为 [ENTRY.md](ENTRY.md)。

Proposition 2.3 的平滑 BTZ 熵形式化也已完成，最终入口为 [SmoothEntropy.lean](output/BTZEntropy/SmoothEntropy.lean)。在同一个 Lake 项目中使用独立的 `BTZEntropy` 库，按需依赖 `ConjectureD`。完整目标见 [entropy.md](input/entropy.md)，文件职责和证明连接见 [entropy-architecture.md](work/entropy-architecture.md)。最终声明、证明连接与验证记录见状态文档。

| 位置 | 职责 |
|---|---|
| [input/theorem.md](input/theorem.md) | Theorem 2.2 的目标陈述、量词及与继承结果的差别 |
| [input/entropy.md](input/entropy.md) | Proposition 2.3 的完整量词、观测量及一致性要求 |
| [work/entropy-architecture.md](work/entropy-architecture.md) | 独立熵库的文件架构、依赖方向及证明接口 |
| [output/HUMAN-REVIEW.md](output/HUMAN-REVIEW.md) | 已完成 Theorem 2.2 的完整陈述与继承定义的说明 |
| [output/ENTROPY-REVIEW.md](output/ENTROPY-REVIEW.md) | Proposition 2.3 的完整陈述、定义与证明连接 |
| [output/README.md](output/README.md) | 正式 Lean 工程的源码入口、依赖恢复、构建与公理核验 |
| [input/](input/source-map.md) | 题面、数学路线及采用的参考原文 |
| [draft/](draft/README.md) | 未采用的备选证明、通用辅助接口与独立计算记录 |
| [work/STATE.md](work/STATE.md) | 当前完成状态与已执行的验证记录 |
| [work/baseline.md](work/baseline.md) | 复制来源与继承的构建、公理及草稿验证记录 |
