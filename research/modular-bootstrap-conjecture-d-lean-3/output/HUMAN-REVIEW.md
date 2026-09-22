# Theorem 2.2 人工核验指南

本单元目标是 [Theorem 2.2](../input/theorem.md)，当前闭合的谱族存在性仍是继承的 Conjecture D 反例结果。新目标的实际类型已写入 [GapFamilyContract.lean](ConjectureD/GapFamilyContract.lean)，两族构造仍在推进；定义一个命题及证明其极限归约不表示该命题已经证明。

`gapFamilyShift K = 100 K / 31`，`gapFamilyCharge K = 12 * gapFamilyShift K + 1`；`K` 用自然数表示，门槛显式至少为一，因此结论覆盖所有充分大的正整数。`RealizesGap K g s` 要求同一个谱 `s` 完整可容许，并在总维数 `gapFamilyShift K + g` 有唯一重数为一的标量首能级。`firstShiftedEnergy` 是 `firstDimension - shift c`，不是 cylinder energy。

`ProportionalGapFamilyExists` 先取正实数 `κ₀`，再遍历每个 `0 < κ < κ₀`，然后取门槛与谱族；`FixedGapFamilyExists` 遍历全部 `δ ≥ 0`，没有排除零。两者中的谱族定义在所有自然数上，仅在门槛以后要求可容许性；有限的前缀不影响极限。具体辅助构造常数的固定次序还须随最终构造定理核对，不能只由这两个谱性质命题推出。

## 新目标核验

* 原文为 [gap-paper/sections/02-setup.tex](../input/source/gap-paper/sections/02-setup.tex) 的 `def:class` 和 `thm:analytic`，版本见 [source-map.md](../input/source-map.md)。
* 中心荷严格采用 `a_K = 100K/31`、`c_K = 12a_K + 1`，两部分都覆盖所有充分大的整数 `K`。
* (i) 辅助常数与正数 `κ₀` 先固定，结论适用于每个实数 `0 < κ < κ₀`，门槛可依赖 `κ`；核对精确 shifted gap `κ a_K` 和 dimension-gap 比值极限。
* (ii) 任意固定实数 `δ ≥ 0` 都要覆盖，尤其 `δ = 0`；核对阈值原子、精确 gap 及两个极限。若导出统一 `K₀(B)`，还要核对它在 `δ ∈ [0,B)` 上的一致性。
* 两部分均核对完整谱类、首能级标量性、唯一性和重数为一；`HasGap` 单独不足以证明后两项。
* 核对新结论的完整类型及实际公理依赖。下面旧反例族的量词不能替代新目标，旧 `Audit.lean` 通过也不能证明新目标完成。

## 继承结果

本文指导人类核对原题与形式化命题之间的对应：谱的定义是否忠实，约定和量词是否一致，最终结论是否回答原题。Lean 检查从形式化定义到结论的证明；原题含义与这些定义的对应需要人工判断。

## 核验入口

对照原文是 `yuriever/modular-bootstrap` 在提交 `755460af76c93d9468280a52d8010ad09aa78dc6` 的 [conjectures.tex](https://github.com/yuriever/modular-bootstrap/blob/755460af76c93d9468280a52d8010ad09aa78dc6/notes/conjectures/conjectures.tex)。按下表核对原文、本文展开的含义和实际 Lean 定义；源码中的声明名称仅用于定位。

| 核对对象 | 原文位置 | 形式化入口 |
|---|---|---|
| 中心荷、特征标及可容许谱 | 中心荷约定、`eq:characters`、`def:torus` | [Contract.lean](ConjectureD/Contract.lean) 的 `Spectrum`、`qPower`、`primaryCharacter`、`vacuumCharacter`、`partitionFunction`、`TorusAdmissible` |
| pure 条件与 dimension gap | `def:pure`、`eq:xi-pure`、`eq:Gtorus` | 同文件的 `PureAdmissible`、`HasGap`、`firstDimension` |
| 被否定的猜想 | `conj:D` 中明写的 uniform 表述 | 同文件的 `UniformConjectureD` |
| 最终反例与否定结论 | 上述猜想的反例要求 | [Reduction.lean](ConjectureD/Reduction.lean) 的 `MarkerFamilyExists` 与 [Counterexample.lean](ConjectureD/Counterexample.lean) 的三个公开定理 |

## 谱与配分函数

核对中心荷和谱的表示是否与原题一致。这里 $c_L=c_R=c>1$，$c$ 是单侧中心荷，左右之和为 $2c$。非真空谱是不同权重对组成的集合 $\mathcal S\subseteq\mathbb R^2$，配有重数 $d_{h,\bar h}$；同一权重对的多个态由重数表示。真空单独写入配分函数，重数为 $1$。

令

$$
a=\frac{c-1}{12},\qquad \Delta=h+\bar h,\qquad J=h-\bar h.
$$

对 $\tau=x+iy\in\mathbb H$，使用

$$
q=e^{2\pi i\tau},\qquad q^r=e^{2\pi i r\tau}\quad(r\in\mathbb R),
$$

以及原题指定的特征标

$$
\chi^{(c)}_0(\tau)=\frac{q^{-a/2}(1-q)}{\eta(\tau)},\qquad
\chi^{(c)}_h(\tau)=\frac{q^{h-a/2}}{\eta(\tau)}\quad(h>0).
$$

这里 $\eta$ 是 Dedekind eta 函数，在源码中使用 Mathlib 的 `ModularForm.eta`。`partitionFunction c s` 定义为同一个特征标展开

$$
Z_{c,\mathcal S}(\tau)
=\left|\chi^{(c)}_0(\tau)\right|^2
+\sum_{(h,\bar h)\in\mathcal S}
d_{h,\bar h}\,\chi^{(c)}_h(\tau)\,
\overline{\chi^{(c)}_{\bar h}(\tau)}.
$$

核对真空项、指数平移和左右配对。$\bar h$ 是实数右手权重，特征标外的上划线表示复共轭；下文的模不变性约束的就是这个 $Z_{c,\mathcal S}$。

## 可容许性与 pure 条件

将 `TorusAdmissible c s` 的各字段与原文 `def:torus` 对照，确认没有遗漏条件或缩窄原题允许的谱类。

| 条件 | 形式化定义的含义 |
|---|---|
| 中心荷与权重 | $c>1$；每个非真空权重对满足 $h>0$、$\bar h>0$ |
| 重数 | 每个支撑点的 $d_{h,\bar h}$ 都是正整数 |
| 自旋 | $J=h-\bar h\in\mathbb Z$；$\Delta$ 无须是整数 |
| 局部有限 | 对每个实数 $D$，满足 $h+\bar h\le D$ 的权重对只有有限个 |
| 热收敛 | 对每个 $y>0$，级数 $\sum_{(h,\bar h)\in\mathcal S}d_{h,\bar h}e^{-2\pi y(h+\bar h)}$ 收敛 |
| 完整模不变性 | 对每个 $\tau\in\mathbb H$，$Z(-1/\tau)=Z(\tau)$ 且 $Z(\tau+1)=Z(\tau)$ |

源码显式要求整数自旋；原文在 `def:torus` 后将它说明为 $T$ 不变性的等价条件。核对时也要确认热收敛覆盖所有正温度，$S$、$T$ 等式覆盖整个上半平面。

`PureAdmissible c s` 在上述全部条件上要求，对每个非真空权重对都有

$$
h\ge\frac{c-1}{24},\qquad \bar h\ge\frac{c-1}{24}.
$$

核对阈值中的 $c-1$、包含等号的边界，以及条件适用于每个非真空态的左右权重。真空特征标保持原题给定的形式。

## 间隙与量词

原题的 $\Delta_1$ 是非真空主态的最小总维数 $h+\bar h$。源码用 `firstDimension` 表示总维数集合的实数下确界；反例族同时满足 `HasGap s g`，其定义明确要求所有总维数至少为 $g$，并存在一个总维数恰为 $g$ 的非真空态。`HasGap.firstDimension_eq` 已证明两种表述对这些谱一致。人工核对的重点是这里度量的是原题的 dimension gap，以及 `HasGap` 的含义包含最小值实际取到。

原文 `conj:D` 明写了以下 uniform 表述，源码中的 `UniformConjectureD` 直接采用它：

$$
\forall\varepsilon>0,\quad
\exists C_\varepsilon>1,\quad
\forall c\ge C_\varepsilon,\quad
\forall\mathcal S,\quad
\operatorname{PureAdmissible}(c,\mathcal S)
\Longrightarrow
\Delta_1(\mathcal S)\le
\left(\frac1{12}+\varepsilon\right)c.
$$

核对这里的 $c$ 遍历实数，同一 $C_\varepsilon$ 适用于其后的所有中心荷和所有可容许 pure 谱。原文已给出这个量词版本，可直接逐项对照。

公开定理 `counterexample_above_every_charge` 的陈述为

$$
\exists\varepsilon>0,\quad
\forall C\in\mathbb R,\quad
\exists c\ge C,\ \exists\mathcal S,\quad
\operatorname{PureAdmissible}(c,\mathcal S)
\quad\text{且}\quad
\left(\frac1{12}+\varepsilon\right)c<\Delta_1(\mathcal S).
$$

核对正裕量 $\varepsilon$ 在选择任意门槛 $C$ 之前固定，反例的中心荷可以随 $C$ 改变。这是任意大中心荷处的违例；最终 `not_uniformConjectureD` 的类型是上述 `UniformConjectureD` 的否定。

公开定理 `markerFamilyExists` 还给出具体参数族：

$$
\begin{aligned}
&\exists M\in\mathbb N,\quad M>100,\quad
\exists n_0\in\mathbb N,\quad
\forall n\in\mathbb N,\ n\ge n_0,\quad
\exists\mathcal S_n,\\
&\hspace{1cm}
\operatorname{PureAdmissible}(12Mn+1,\mathcal S_n)
\quad\text{且}\quad
\operatorname{HasGap}(\mathcal S_n,(M+1)n).
\end{aligned}
$$

其参数定义见 [Arithmetic.lean](ConjectureD/Arithmetic.lean) 的 `familyCharge` 和 `familyGap`。核对 $M$ 在 $n$ 之前一次固定、谱可随 $n$ 改变，以及这是存在性结论，不承诺给出 $M$、$n_0$ 的数值或逐项谱表。

## 结论范围

最后对照原文 `def:torus` 与 `def:pure` 后的范围说明：对象是上述环面谱数据及其配分函数。没有额外要求 OPE 系数、关联函数或高亏格相容性，结论也不声称这些谱由完整 CFT 实现。确认这个对象范围与所要判断的 Conjecture D 一致。
