# Conjecture D 研究单元

从 [ENTRY.md](ENTRY.md) 了解任务与工作方式，从 [当前状态](work/STATE.md) 接续研究。下表列出各部分的位置。

实际反例族与 `¬ UniformConjectureD` 已完成 Lean 形式化；原先唯一的 CAS 积分公理也已替换为完整证明。最终陈述与标准公理依赖见 [THEOREM.md](output/THEOREM.md)。

| 位置 | 职责 |
|---|---|
| [output/](output/README.md) | 可独立分发的正式 Lean 工程：源码、第三方库、许可证、工具链与依赖配置 |
| [input/](input/source-map.md) | 题面、数学路线及采用的参考原文 |
| [draft/](draft/README.md) | 按主题组织的未整合源码与必要依赖 |
| [work/STATE.md](work/STATE.md) | 完成状态、证明入口、假设与构建记录 |

`output/` 是 Lake 项目根目录，环境准备与构建命令见其 README。单独复制该目录即可分发正式项目；研究笔记、参考输入和草稿不属于项目的构建依赖。
