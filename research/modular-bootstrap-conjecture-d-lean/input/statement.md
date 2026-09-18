# 题面合同与最终 Lean 端点

## S0. 权威范围

权威题面为 [yuriever/modular-bootstrap@755460af76c93d9468280a52d8010ad09aa78dc6 的 conjectures.tex](https://github.com/yuriever/modular-bootstrap/blob/755460af76c93d9468280a52d8010ad09aa78dc6/notes/conjectures/conjectures.tex)，第 3 节 `def:torus`、第 5 节 `def:pure`、`conj:D`。当前仓库中题面目录已经迁移；本任务的数学范围按上述固定定义核对，后续路径变化不改变命题。

本文件是形式化合同的可读重述。执行者须让独立核对者将实际 Lean 定义和最终定理类型逐项与原文比较；中文摘要、构造稿或状态标签不能替代这次语义核对。

## S1. 配分函数、字符及谱类

每一手征中心荷 c_L=c_R=c>1；总中心荷是 2c。令

\[
a=(c-1)/12,\qquad \xi=a/2,\qquad \Delta=h+\bar h,\qquad J=h-\bar h,\qquad E=\Delta-a.
\]

对 τ=x+iy∈ℍ，y>0，q=exp(2πiτ)，实指数 q^r 按 exp(2πirτ) 定义。字符为

\[
\chi_0^{(c)}(\tau)=q^{-a/2}(1-q)/\eta(\tau),\qquad
\chi_h^{(c)}(\tau)=q^{h-a/2}/\eta(\tau)\quad(h>0).
\]

配分函数必须具有

\[
Z(\tau,\bar\tau)=|\chi_0^{(c)}(\tau)|^2+
\sum_\alpha d_\alpha\chi_{h_\alpha}^{(c)}(\tau)
\overline{\chi_{\bar h_\alpha}^{(c)}(\tau)}.
\]

非真空权重对互异，hα,h̄α>0，dα 是严格正整数。必须证明：

* 真空模块恰为所写的单位真空项，没有额外真空或 chiral primary。真空的四项展开中有负号，不是四个负重数物理态。
* 任意有限 D 以下的权重对只有有限个；构造实际上可以证明连同重数的节点数有限。
* 对每个 y>0，∑α dα exp(−2πyΔα) 收敛。一个固定温度、有限阶导数方程或有限谱前缀不足以代替。
* 对每个 τ∈ℍ，Z(−1/τ,−1/τ̄)=Z(τ,τ̄)，Z(τ+1,τ̄+1)=Z(τ,τ̄)。可以直接证明 S、T 而不形式化整个生成群，但不能只证明虚轴 S crossing。

Pure 子类额外要求每个非真空 primary 满足

\[
h_\alpha,\bar h_\alpha\ge(c-1)/24.
\]

在 E,J 坐标中这等价于 E≥|J|，以及 Δ−|J|≥a。自旋取整数；维度与 E 不要求为整数。允许 E=|J| 的非零自旋边缘，也允许题面中 E=J=0 的非真空阈值态。构造将排除 E<b 的非真空态，但不得据此在原谱类定义中偷偷排除零能阈值。这里采用字符阈值 (c−1)/24，不是 c/24。

不要求 parity、OPE、Virasoro 表示范畴、实际 CFT 存在性或高亏格完成；字符公式本身就是题面数据。不要额外形式化这些与反例无关的物理结构。

## S2. Conjecture D 与最低必要目标

原文定义 Δ₁ 为最小非真空维度，G_pure(c)=sup({0}∪{Δ₁(Z):Z∈T_c^pure})，并猜想 limsup_{c→∞} G_pure(c)/c≤1/12。原文同时给出等价的统一表述：

\[
\forall\varepsilon>0\;\exists C_\varepsilon>1\;\forall c\ge C_\varepsilon\;\forall Z\in\mathcal T_c^{\mathrm{pure}},
\quad \Delta_1(Z)\le(1/12+\varepsilon)c.
\]

推荐直接否定该统一表述，避免为反例先实现整个谱类上确界理论。最低完整交付是忠实的谱定义、至少一条下列形式的无条件存在定理，以及到原文统一命题之否定的桥接：

\[
\exists\varepsilon>0\;\forall C>1\;\exists c\ge C\;\exists Z\in\mathcal T_c^{\mathrm{pure}},
\quad \Delta_1(Z)>(1/12+\varepsilon)c.
\]

也可先证明固定 κ>0、cₙ→∞ 和逐个 admissible 的 Zₙ，并证明 Δ₁(Zₙ)≥(1+κ)(cₙ−1)/12，再导出上式。只有一个有限 c 的违反或 κₙ→0 不够。

本任务的默认强化目标为

\[
\exists M\in\mathbb N,\ M>100,\ \exists n_0\in\mathbb N,\ \forall n\ge n_0,
\quad c_n=12Mn+1,\quad Z_n\in\mathcal T_{c_n}^{\mathrm{pure}},\quad
\Delta_1(Z_n)=(M+1)n.
\]

M 通过存在性选择，n₀ 可增大至至少 1；κ=1/M 固定。无需数值求出它们。若另一构造明显降低 Lean 成本，可放弃精确谱隙与此算术序列，只要最低完整目标保留；这种调整须有完整形式化桥接，不能把目标改成连续谱或条件命题。

## S3. 最低点的低成本表示

可以先避免 sInf/minimum API：用 `HasGap Z g` 表示全部非真空维度至少 g，而且某个节点的维度恰为 g。它既给出非空性，也给出达到者。明确证明这种关系等价于原文在本构造上的 Δ₁=g，或者将统一命题先写成对所有达到的 g 的表述，再证明与原题一致。

单标记原子 (E,J)=(b,0) 给出 g=a+b，省去额外的最小值存在论证。不得把 g 当作可随意赋值的结构字段而省略下界和达到性证明。

最终建议输出两个实际 Lean 声明（名字可调整）：

* `exists_pure_torus_counterexample_family`：给出谱族、全部 admissibility 条件和固定正裕量；实际对象与实际解析证明已接入。
* `not_conjectureD`：否定上述统一命题，没有额外 canonical、Gram、inverse、quadrature 或 convergence 假设。

这不是提供空壳 Lean 定理的许可。接口可以先抽象，完成状态只能授予闭合端点。

## S4. 节点与互异权重对的桥接

施工时推荐使用允许重复坐标的单位节点索引：一枚标记、有限初始节点块、按自然数层和有限槽位产生的有限节点块。每个索引权重为一，坐标为 (E,J)∈ℝ×ℤ。重复坐标不需要在每次递归时合并。

最终以坐标的 image/range 为互异权重对的索引，重数定义为其原像的有限基数。必须证明每个原像非空且有限、重数为正整数、重排不改变绝对收敛和式，以及有界能量范围内只有有限坐标对。标记即使与新节点重合，也只增加正整数。

自然数层局部稳定可以直接证明局部有限；也可用任意一个正温度的正项收敛排除有界区间内无穷多个单位节点。选实际库支持更好的路线。不能用有限元测试或浮点聚类代替坐标相等的数学关系。

## S5. 函数与节点公式必须一致

最后需证明完整模修正级数的极限，与节点级数定义的 Z 是同一个函数。节点公式为

\[
Z(x+iy)=\frac{e^{2\pi ay}|1-e^{2\pi i\tau}|^2+
\sum_\alpha e^{-2\pi yE_\alpha+2\pi iJ_\alpha x}}{|\eta(\tau)|^2}.
\]

非真空 numerator 不再乘一次 exp(−2πay)，因为 E 已包含中心荷平移。必须先证明所需 Summable/Integrable；Lean 中无收敛条件的 `tsum` 或 `integral` 默认值不能被用来伪造这一等式。

还需证明 eta 在 ℍ 无零点，及 √y|η|² 在 S/T 下不变，才能将约化函数的模不变性传回题面 Z。只把它声明为一个抽象非零因子，未证明对应实际 eta，并不完成题面。

## S6. 末端量词计算

默认构造有 a=Mn、b=n、c=12Mn+1、g=(M+1)n。取 ε=1/(24M)，则

\[
g-(1/12+\varepsilon)c
=\frac38+\frac{n-1}{2}+\frac{M-1}{24M}>0
\quad(M,n\ge1).
\]

借助自然数的 Archimedean 性和 M>0，为任意 C 选择同时满足 n≥n₀、12Mn+1≥C 的 n，即否定统一命题。无需先做谱函数的 limsup 运算。这一末端计算很短，但其输入谱的完整性是整个任务的核心，不能只形式化这一算式便宣告完成。
