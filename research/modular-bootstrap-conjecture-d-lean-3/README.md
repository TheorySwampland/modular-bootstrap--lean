# Gap 与 BTZ 熵研究单元

本单元已完成参考论文的 Theorem 2.2 与 Proposition 2.3 的 Lean 形式化，统一使用实参数 \(a\to\infty\) 及中心荷 \(c=12a+1\)。当前执行入口为 [ENTRY.md](ENTRY.md)，进度及验证状态见 [work/STATE.md](work/STATE.md)。

正式交付在同一个 Lake 项目中分为两个库：`ConjectureD` 证明两类精确 gap 谱族；`BTZEntropy` 单向引用其数学基础，证明固定 gap 谱族的完整态平滑 BTZ 熵展开。项目的构建和依赖恢复见 [output/README.md](output/README.md)。

| 位置 | 内容 |
| --- | --- |
| [ENTRY.md](ENTRY.md) | 任务目标与长期工作约定；随目标或工作方式变化作必要适配 |
| [work/STATE.md](work/STATE.md) | 当前结果、剩余问题和实际验证记录 |
| [input/theorem-2-2.md](input/theorem-2-2.md) | Theorem 2.2 的实参数谱族与极限 |
| [input/proposition-2-3.md](input/proposition-2-3.md) | Proposition 2.3 的观测量、系数和一致余项 |
| [input/source-map.md](input/source-map.md) | 当前论文版本和源码定位 |
| [input/statement.md](input/statement.md) | 谱类、character 与能量约定 |
| [input/foundation.md](input/foundation.md) | 解析基础 |
| [input/construction.md](input/construction.md) | 两类谱族的构造连接 |
| [work/entropy-architecture.md](work/entropy-architecture.md) | 独立熵库的文件职责及依赖 |
| [output/HUMAN-REVIEW.md](output/HUMAN-REVIEW.md) | Theorem 2.2 的陈述核验 |
| [output/ENTROPY-REVIEW.md](output/ENTROPY-REVIEW.md) | Proposition 2.3 的陈述核验 |
| [draft/](draft/README.md) | 可复用的补充证明、备选路线与未完成材料 |
