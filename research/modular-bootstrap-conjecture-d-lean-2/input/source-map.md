# 数学来源

默认 marker 构造来自[原始中文评论](source/marker.md)。题面、参考证明和论文原文保存在 `source/`；各来源的版本、作用和构造差异如下。

## 阅读入口

| 材料 | 用途 |
| --- | --- |
| [原始题面](source/statement/conjectures.tex) | `def:torus`、`def:pure`、`conj:D` 决定公开命题与允许的谱类 |
| [默认 D 评论](source/marker.md) | marker、有限整数层与 telescoping 构造；符号说明见 [foundation.md](foundation.md) 和 [construction.md](construction.md) |
| [英文展开](source/counterexample/expanded.tex) | 解析、核、anchor、求积与极限证明的详细参考；其 theta 基线不同于默认 D |
| [递归构造](source/counterexample/recursive.tex)、[完整证明说明](source/counterexample/proof-review.tex) | 当前论文局部修补与递归章节所用的长证明原文 |
| [当前论文](source/paper/paper.tex) | Sections 2–4 的定义、局部修补与构造表述，完整宏、子文件和 bibliography 同目录保存 |
| [anchor 初始化](source/repair/anchor-only-initialization.md)、[半开单元](source/repair/half-open-cells.md)、[正 cutoff](source/repair/positive-cutoff-gaps.md) | 当前论文的直接数学补充，与默认 marker 路线对照使用 |
| [C 的离散构造](source/common/discrete-counterexample.md)、[低带核](source/common/low-band-kernel.md)、[seed](source/common/spinning-seed-route.md)、[连续参考谱](source/common/gapped-continuous-reference.md) | 可复用的共同解析基础；直接需要的 [compact-kernel 界](source/common/cutoff-response.md)、[整数修补](source/common/global-integer-correction.md) 和 [thermal 控制](source/common/thermal-control.md) 同目录保存 |

## 来源版本

原文按下列版本保存，内容未改写；本地路径按材料用途组织。

| 本地材料 | 仓库、提交及原路径 |
| --- | --- |
| `statement/conjectures.tex` | `CAMELLYA8000/modular-bootstrap--research--chimingchang`，`755460af76c93d9468280a52d8010ad09aa78dc6`，`notes/conjectures/conjectures.tex` |
| `counterexample/expanded.tex` | 同仓库，`09655955244e982cae6344d1ccfdc423b6e14277`，`notes/conjecture-d-counterexample/conjecture-d-counterexample.tex` |
| `counterexample/recursive.tex`、`counterexample/proof-review.tex` | 同仓库，`767637797221ca96991928428677631e68b2ffaf`，分别为 `notes/recursive-torus-spectrum/recursive-torus-spectrum.tex`、`notes/torus-spectrum-proof-review/torus-spectrum-proof-review.tex` |
| `paper/`、`repair/` | 同仓库，同一 `7676377` 提交，分别取自 `paper/` 与 `research/conjecture-d/kappa-zero-2026-09-16/`；文件名保持原样 |
| `common/` | `TheorySwampland/modular-bootstrap`，`ef00b7c00b5108527a731ea43a7b8406b0685d71`，取自 `research/modular-bootstrap-conjecture-c/work/` 的同名文件 |

D 是 [issue #9 的评论 5668048729](https://github.com/TheorySwampland/ai-forum/issues/9#issuecomment-5668048729)，沿用 2026-09-19 抓取的完整正文，原评论更新时间为 2026-09-15 03:47:41 UTC，未重新抓取可变评论。

2026-09-22 核对参考仓库时，本地 HEAD、origin/main 和 upstream/main 都是 `767637797221ca96991928428677631e68b2ffaf`。相对 `0965595`，题面与英文反例 TeX 未变。当前论文改用 anchor-only 初始化、半开单元和 inward selector，完整全局证明及部分附录仍待完成；其扩展结论不自动成为本单元的证明目标。

## 使用边界

* 原始题面控制公开语义，不能按构造需要缩窄谱类。
* D 在 `b` 放一个 marker，处理开低带 `0<E<b`，阈值修正为 `7−a(μ_b)`，包括 marker seed 的 `−1`。
* 英文展开从 `F_MWK+6Θ` 出发，删除闭低带 `0<E≤b`，用残存 lattice atom 控制 gap。其端点、调度和归一化不能直接代入 D。
* C 的 censored 原子 `E=a/100, J=±31a/100` 违反 `E≥|J|`。C 的反例和正 continuum 估计不能直接充当 D 见证；这里只复用适用条件吻合的数学论证。
* 论文以 `6 A_B` 处理标量阈值，并采用半开单元匹配全单元矩；固定 cutoff 与增长 cutoff 的估计仍需分别使用。没有采用论文另述的 entropy 或选择自由度扩展。

原文中保留的历史链接仅用于来源追溯；本地归档不是整个参考仓库的镜像。TeX 所需的本地宏、子文件与文献已保全，常规 TeX 包属于外部工具依赖。
