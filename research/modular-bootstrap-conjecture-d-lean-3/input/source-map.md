# 数学来源

当前数学目标是[两类精确 gap 谱族](gap-family.md)与[平滑 BTZ 熵](btz-entropy.md)，分别对应原文的 Theorem 2.2 与 Proposition 2.3。采用仓库 [chimingchang/modular-bootstrap](https://github.com/chimingchang/modular-bootstrap) 的提交 `9116027bf2876591a0283459e8a1dd0d26270f43`。本地 [input/source/paper/](source/paper/paper.tex) 保存该提交的论文主文件、preamble、abstract、全部章节、Appendix A–D 与 F、bibliography 及 Makefile，共 17 个文件，字节内容与源提交一致。

论文题为 *Large gaps and BTZ entropy in modular spectra with positive integer degeneracies*。谱参数为所有充分大的实数 \(a\)，单侧中心荷为 \(c=12a+1\)。当前形式化的数学目标由主定理和主命题决定，具体证明可以复用已完成的解析构造。

| 原文位置 | 内容与用途 |
| --- | --- |
| [§2](source/paper/sections/02-setup.tex)，`def:class` | Definition 2.1 的谱类 \(\mathcal U_c\) |
| [§2](source/paper/sections/02-setup.tex)，`thm:analytic` | Theorem 2.2 的正比例 gap 与固定 gap 实参数谱族 |
| [§2](source/paper/sections/02-setup.tex)，`prop:btz-entropy` | Proposition 2.3 的平滑 BTZ 熵全阶展开 |
| [§3](source/paper/sections/03-local-repair.tex)、[Appendix A](source/paper/appendices/A-canonical-completion.tex)、[Appendix B](source/paper/appendices/B-inversion-repair.tex) | canonical completion、有限带逆、threshold anchor 和局部修补 |
| [§4](source/paper/sections/04-construction.tex)、[Appendix C](source/paper/appendices/C-integer-moments.tex) | 整数矩匹配、半开单元、节点选择与递归 |
| [§5](source/paper/sections/05-global-consistency.tex)、[Appendix D](source/paper/appendices/D-global-estimates.tex) | 初始化、全局误差、热收敛、模极限与 gap |
| [§6.1–6.2](source/paper/sections/06-entropy.tex)、[Appendix F](source/paper/appendices/F-spectral-asymptotics.tex) | 完整态观测量、平滑比较、参考变换、鞍点系数与一致余项 |

快照只保存当前论文源码，不包含修订目录、编辑审阅记录和可再生成的编译产物。原文中的标签和跨节引用保持不变。其他研究扩展仍可在完整论文中查阅；本单元的公开目标及实际证明范围由 [gap 谱族](gap-family.md)、[BTZ 熵](btz-entropy.md)的输入说明和相应人工核验文档陈述。
