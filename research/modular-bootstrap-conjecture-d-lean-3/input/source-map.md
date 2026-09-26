# 数学来源

本单元已完成固定参考版本的 [Theorem 2.2](theorem.md) 与 [Proposition 2.3：平滑 BTZ 熵](entropy.md)。二者采用 upstream `chimingchang/modular-bootstrap` 的固定提交 `c4e141e2159d44db5008f6993bbd9e0cd71212c9`；熵结果在独立的 `BTZEntropy` 库中组织，按需复用已有证明。2026-09-26 对最新 `9116027b` 的[差异复核](../work/upstream-comparison-2026-09-26.md)发现新增全部实中心荷的范围；这一更新尚未纳入正式目标。继承的 marker 构造来自[原始中文评论](source/marker.md)，它是已有 Lean 工程的数学背景。题面、参考证明和论文原文保存在 `source/`，当前目标与继承来源分别标注如下。

## 当前目标

| 材料 | 用途 |
| --- | --- |
| [新论文](source/gap-paper/paper.tex)、[定理原文](source/gap-paper/sections/02-setup.tex) | `def:class` 和 `thm:analytic` 决定谱类、两类 gap、首能级及极限；`prop:btz-entropy` 是当前新增的完整熵目标 |
| [熵章节](source/gap-paper/sections/06-entropy.tex) | §6.1 定义包含所有自旋、descendant 与真空模的观测量及单个 BTZ saddle；§6.2 给出全阶比较、参考变换、系数与一致余项；目标展开见 [entropy.md](entropy.md) |
| [局部修补](source/gap-paper/sections/03-local-repair.tex)、[递归构造](source/gap-paper/sections/04-construction.tex) | 新版 anchor 初始化、半开单元和构造参数 |
| [全局证明](source/gap-paper/sections/05-global-consistency.tex)、[Appendix D](source/gap-paper/appendices/D-global-estimates.tex) | 固定与增长 cutoff 的估计、递归控制、热收敛及 gap 推导 |
| [固定 cutoff](source/gap-repair/fixed-cutoff-gaps.md)、[正 cutoff](source/gap-repair/positive-cutoff-gaps.md)、[anchor 初始化](source/gap-repair/anchor-only-initialization.md)、[半开单元](source/gap-repair/half-open-cells.md) | 新目标直接相关的详细补充；同目录保留该组原始研究材料 |

`gap-paper/` 从上述提交的 `paper/` 保存主文件、preamble、全部 section、Appendix D、bibliography 和第 3–5 节 proof map；不包含可再生成的编译产物或修订备份。`gap-repair/` 保存同一提交的 `research/conjecture-d/kappa-zero-2026-09-16/`。所有归档原文保持源文件内容，原文历史链接仅用于追溯，不保证本地镜像包含整个仓库。

2026-09-23 初始化时，本地 reference repo 的 HEAD 与 upstream/main 均为 `c4e141e`，origin/main 仍为 `7676377`。Theorem 2.2 的陈述相对旧论文未变，新版补入 §5.1–5.3 和 Appendix D 草稿，并扩展了熵章节。A–C、F 附录尚未收入，完整组装论证仍需审查。Proposition 2.3 和熵章节已随论文保存；§6 指向的 Appendix F 在本地快照中确实不存在。其一般系数算法、轮廓余项、自旋边缘及 descendant 尾部等技术论证未在该快照中提供；本项目现已补齐所需 Lean 证明，这一来源缺口没有作为公理使用。

## 继承材料

| 材料 | 用途 |
| --- | --- |
| [原始题面](source/statement/conjectures.tex) | `def:torus`、`def:pure`、`conj:D` 决定公开命题与允许的谱类 |
| [D 评论](source/marker.md) | 继承的 marker、有限整数层与 telescoping 构造；符号说明见 [foundation.md](foundation.md) 和 [construction.md](construction.md) |
| [英文展开](source/counterexample/expanded.tex) | 解析、核、anchor、求积与极限证明的详细参考；其 theta 基线不同于默认 D |
| [递归构造](source/counterexample/recursive.tex)、[完整证明说明](source/counterexample/proof-review.tex) | 当前论文局部修补与递归章节所用的长证明原文 |
| [旧论文快照](source/paper/paper.tex) | lean-2 保存的 Sections 2–4；新目标应对照上方 `gap-paper/` |
| [anchor 初始化](source/repair/anchor-only-initialization.md)、[半开单元](source/repair/half-open-cells.md)、[正 cutoff](source/repair/positive-cutoff-gaps.md) | 当前论文的直接数学补充，与默认 marker 路线对照使用 |
| [C 的离散构造](source/common/discrete-counterexample.md)、[低带核](source/common/low-band-kernel.md)、[seed](source/common/spinning-seed-route.md)、[连续参考谱](source/common/gapped-continuous-reference.md) | 可复用的共同解析基础；直接需要的 [compact-kernel 界](source/common/cutoff-response.md)、[整数修补](source/common/global-integer-correction.md) 和 [thermal 控制](source/common/thermal-control.md) 同目录保存 |

## 来源版本

原文按下列版本保存，内容未改写；本地路径按材料用途组织。

| 本地材料 | 仓库、提交及原路径 |
| --- | --- |
| `statement/conjectures.tex` | `yuriever/modular-bootstrap`，`755460af76c93d9468280a52d8010ad09aa78dc6`，`notes/conjectures/conjectures.tex` |
| `counterexample/expanded.tex` | 同仓库，`09655955244e982cae6344d1ccfdc423b6e14277`，`notes/conjecture-d-counterexample/conjecture-d-counterexample.tex` |
| `counterexample/recursive.tex`、`counterexample/proof-review.tex` | 同仓库，`767637797221ca96991928428677631e68b2ffaf`，分别为 `notes/recursive-torus-spectrum/recursive-torus-spectrum.tex`、`notes/torus-spectrum-proof-review/torus-spectrum-proof-review.tex` |
| `paper/`、`repair/` | 同仓库，同一 `7676377` 提交，分别取自 `paper/` 与 `research/conjecture-d/kappa-zero-2026-09-16/`；文件名保持原样 |
| `common/` | `ACACIA0047/modular-bootstrap`，`ef00b7c00b5108527a731ea43a7b8406b0685d71`，取自 `research/modular-bootstrap-conjecture-c/work/` 的同名文件 |

D 是 [issue #9 的评论 5668048729](https://github.com/ACACIA0047/ai-forum/issues/9#issuecomment-5668048729)，沿用 2026-09-19 抓取的完整正文，原评论更新时间为 2026-09-15 03:47:41 UTC，未重新抓取可变评论。

上表记录 lean-2 当时采用的版本，完整保留用于追溯已有证明。本单元采用的目标与原文见本文件“当前目标”、[theorem.md](theorem.md) 和 [entropy.md](entropy.md)。

## 构造差异

* Theorem 2.2 和 `def:class` 控制新公开结论；继承的 Conjecture D 题面控制原有结论。复用定义时核对二者对应，不能按构造需要缩窄谱类。
* D 在 `b` 放一个 marker，处理开低带 `0<E<b`，阈值修正为 `7−a(μ_b)`，包括 marker seed 的 `−1`。
* 英文展开从 `F_MWK+6Θ` 出发，删除闭低带 `0<E≤b`，用残存 lattice atom 控制 gap。其端点、调度和归一化不能直接代入 D。
* C 的 censored 原子 `E=a/100, J=±31a/100` 违反 `E≥|J|`。C 的反例和正 continuum 估计不能直接充当 D 见证；这里只复用适用条件吻合的数学论证。
* 论文用 anchor 处理标量阈值，并采用半开单元匹配全单元矩；固定 cutoff 与增长 cutoff 有各自适用的估计。`δ = 0` 的初始化保留单位阈值原子，与正 gap 的零阈值系数不同。
* 已完成的 Theorem 2.2(ii) 使用增长清除 cutoff 与独立 marker transfer；Proposition 2.3 使用固定 `B` 的构造及其对 `δ ∈ [0,B)` 的一致控制。现有 gap 存在性定理本身没有包含平滑观测量的全阶比较，固定 cutoff 尾部启动、一致构造界和全阶熵比较现已在独立 `BTZEntropy` 库中完成。
* Proposition 2.3 的 BTZ 系数由同核、全自旋的单个 saddle 先行定义，独立于 `B`、`δ` 和容许的 atom selector。精确的 `a = (c-1)/12` 与 cylinder shift `E = Ê - 1/12` 在参考变换中共同消去有限中心荷修正。

原文中保留的历史链接仅用于来源追溯；本地归档不是整个参考仓库的镜像。TeX 所需的本地宏、子文件与文献已保全，常规 TeX 包属于外部工具依赖。
