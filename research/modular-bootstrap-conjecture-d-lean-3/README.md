# Gap 谱族与 BTZ 熵研究单元

本单元已完成两类精确 gap 谱族与平滑 BTZ 熵的 Lean 形式化，分别对应参考论文的 Theorem 2.2 与 Proposition 2.3。两者统一使用实参数 \(a\to\infty\) 及中心荷 \(c=12a+1\)。当前执行入口为 [ENTRY.md](ENTRY.md)，进度及验证状态见 [work/STATE.md](work/STATE.md)。

正式交付为 Lake 包 `modular_bootstrap`，包含两个库：`GapFamily` 证明两类精确 gap 谱族；`BTZEntropy` 单向引用其数学基础，证明固定 gap 谱族的完整态平滑 BTZ 熵展开。项目的构建和依赖恢复见 [output/README.md](output/README.md)。

独立发布仓库为 [ReikoAntoneva/modular-bootstrap-lean](https://github.com/ReikoAntoneva/modular-bootstrap-lean)，只保留主结果及其依赖；本研究单元保留完整研究材料和补充证明。发布版的核验结果见 [work/STATE.md](work/STATE.md#发布版核验)。

| 位置 | 内容 |
| --- | --- |
| [ENTRY.md](ENTRY.md) | 任务目标与长期工作约定；随目标或工作方式变化作必要适配 |
| [work/STATE.md](work/STATE.md) | 当前结果、剩余问题和实际验证记录 |
| [input/gap-family.md](input/gap-family.md) | 两类实参数 gap 谱族、精确 gap 与极限 |
| [input/btz-entropy.md](input/btz-entropy.md) | 平滑 BTZ 熵的观测量、系数和一致余项 |
| [input/source-map.md](input/source-map.md) | 当前论文版本和源码定位 |
| [input/statement.md](input/statement.md) | 谱类、character 与能量约定 |
| [input/foundation.md](input/foundation.md) | 解析基础 |
| [input/construction.md](input/construction.md) | 两类谱族的构造连接 |
| [work/entropy-architecture.md](work/entropy-architecture.md) | BTZ 熵库的文件职责及其对 gap 谱族库的依赖 |
| [output/doc/human-review-gap-family.md](output/doc/human-review-gap-family.md) | gap 谱族的人工陈述核验 |
| [output/doc/human-review-btz-entropy.md](output/doc/human-review-btz-entropy.md) | BTZ 熵的人工陈述核验 |
| [work/comparator/](work/comparator/README.md) | 两个公开目标的 Comparator 比较与独立内核检查 |
| [draft/](draft/README.md) | 可复用的补充证明、备选路线与未完成材料 |
