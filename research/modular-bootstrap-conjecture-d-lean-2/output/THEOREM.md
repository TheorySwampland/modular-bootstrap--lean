# Conjecture D 反例定理

本项目证明：存在一个固定整数 $M>100$，使每个充分大的自然数 $n$ 都对应一个满足下述完整环面谱条件的纯谱，其单侧中心荷为 $c_n=12Mn+1$，首个非真空主态的总维数恰为 $(M+1)n$。因此，Conjecture D 的一致渐近上界不成立。

这是 **Lean/Mathlib 标准逻辑基础上的形式化定理，无额外数学计算公理**。证明中使用的标量 Fourier–Laplace 积分恒等式也已在 Lean 中证明；本文“已形式化的积分恒等式”一节给出其完整公式、定义域和证明来源。

公开入口是 [ConjectureD/Counterexample.lean](ConjectureD/Counterexample.lean)，包含以下三个定理：

* `ConjectureD.markerFamilyExists`：同一个固定 $M$ 给出所有充分大 $n$ 的实际谱及其精确、可达到的间隙。
* `ConjectureD.counterexample_above_every_charge`：存在一个固定正裕量，在任意中心荷截断以上都有违反上界的实际谱。
* `ConjectureD.not_uniformConjectureD`：否定下文定义的 `UniformConjectureD`。

## 谱与中心荷

这里 $c>1$ 是左右各自的中心荷，即 $c_L=c_R=c$；左右中心荷之和为 $2c$。定义

$$
a=\frac{c-1}{12},\qquad
\Delta=h+\bar h,\qquad J=h-\bar h,\qquad E=\Delta-a.
$$

符号 $\bar h$ 表示右手权重，是一个实数；配分函数中的上划线才表示复共轭。反向换算为

$$
h=\frac{a+E+J}{2},\qquad
\bar h=\frac{a+E-J}{2}.
$$

Lean 中的 `Spectrum` 由非真空权重对的集合 $\mathcal S\subseteq\mathbb R^2$ 及自然数值重数函数 $d$ 组成。集合中的每个元素是一个不同的权重对 $(h,\bar h)$；在本定理的可容许谱中，其重数 $d_{h,\bar h}$ 必须是正整数。同一权重对的多个态由这个重数表示。真空单独写入配分函数，重数固定为 $1$。

这些定义以及下文的全部可容许性条件见 [ConjectureD/Contract.lean](ConjectureD/Contract.lean)。

## 实际配分函数

设 $\tau=x+iy\in\mathbb H$，其中 $y>0$，并令

$$
q=e^{2\pi i\tau},\qquad q^r:=e^{2\pi i r\tau}\quad(r\in\mathbb R).
$$

使用实际 Dedekind eta 函数

$$
\eta(\tau)=e^{\pi i\tau/12}\prod_{m=1}^{\infty}(1-e^{2\pi i m\tau})
$$

及以下指定的 Virasoro 特征标（character）：

$$
\chi^{(c)}_0(\tau)=\frac{q^{-a/2}(1-q)}{\eta(\tau)},\qquad
\chi^{(c)}_h(\tau)=\frac{q^{h-a/2}}{\eta(\tau)}\quad(h>0).
$$

`partitionFunction c s` 就是

$$
Z_{c,\mathcal S}(\tau)
=\left|\chi^{(c)}_0(\tau)\right|^2
+\sum_{(h,\bar h)\in\mathcal S}
d_{h,\bar h}\,\chi^{(c)}_h(\tau)\,
\overline{\chi^{(c)}_{\bar h}(\tau)}.
$$

这里的 $\eta$ 在 Lean 中是 Mathlib 的 `ModularForm.eta`，不是一个另行假设的形式符号。等价的能量—自旋表达式为

$$
Z_{c,\mathcal S}(x+iy)
=\frac{
e^{2\pi ay}|1-e^{2\pi i(x+iy)}|^2
+\displaystyle\sum_{(h,\bar h)\in\mathcal S}
d_{h,\bar h}\,e^{-2\pi yE+2\pi iJx}
}{|\eta(x+iy)|^2}.
$$

真空因子 $(1-q)(1-\bar q)$ 展开产生的负号属于真空特征标中的零范数后裔态扣除；谱的每个非真空重数仍是正整数。

## 可容许性与纯性

`TorusAdmissible c s` 要求 $c>1$，并同时满足：

* **正权重与正整数重数。** 每个 $(h,\bar h)\in\mathcal S$ 都有 $h>0$、$\bar h>0$、$d_{h,\bar h}\in\mathbb Z_{>0}$。
* **整数自旋。** 每个 $J=h-\bar h$ 都属于 $\mathbb Z$。总维数 $\Delta$ 与平移后的能量 $E$ 可以是实数。
* **局部有限。** 对每个实数 $D$，集合 $\{(h,\bar h)\in\mathcal S:h+\bar h\le D\}$ 有限。
* **所有温度下的热收敛。** 对每个 $y>0$，都有

    $$
    \sum_{(h,\bar h)\in\mathcal S}
    d_{h,\bar h}\,e^{-2\pi y(h+\bar h)}<\infty.
    $$

* **完整的 $S$、$T$ 不变性。** 对每个 $\tau\in\mathbb H$，同一个上述配分函数满足

    $$
    Z(-1/\tau)=Z(\tau),\qquad Z(\tau+1)=Z(\tau).
    $$

`PureAdmissible c s` 在这些条件上进一步要求，每个非真空权重对满足

$$
h\ge\frac{c-1}{24},\qquad
\bar h\ge\frac{c-1}{24}.
$$

此条件等价于 $E\ge|J|$。边界等号包含在定义中；特别地，公共可容许类允许 $E=J=0$。纯性条件只约束非真空谱。其阈值是 $(c-1)/24$。

## 精确间隙与存在定理

`HasGap s g` 的含义是：所有非真空总维数都至少为 $g$，且至少一个非真空权重对的总维数恰好等于 $g$。因此谱非空，且这个下界被实际达到。定义

$$
\Delta_1(\mathcal S)=\inf\{h+\bar h:(h,\bar h)\in\mathcal S\},
$$

即 Lean 中的 `firstDimension s`；`HasGap s g` 蕴含 $\Delta_1(\mathcal S)=g$。

`MarkerFamilyExists` 的完整量词结构是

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

公开定理的类型为

```lean
ConjectureD.markerFamilyExists : ConjectureD.MarkerFamilyExists
```

这里的 $M$ 在选择 $n$ 之前一次固定，随后适用于所有 $n\ge n_0$。谱 $\mathcal S_n$ 可以随 $n$ 改变。定理给出的是存在性，没有给出 $M$、$n_0$ 的具体数值或逐项谱表。对于这族谱，$a_n=Mn$，所以精确的最小平移能量是 $E_{\min}=n$，而物理总维数间隙是 $\Delta_1=(M+1)n$。

该命题的定义及其到猜想否定的逻辑归约见 [ConjectureD/Reduction.lean](ConjectureD/Reduction.lean)。

## 对一致渐近上界的否定

本项目的 `UniformConjectureD` 是下述命题：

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

这是原题 Conjecture D 的一致上界表述；其渐近形式是纯谱间隙上确界与 $c$ 的比值的上极限至多为 $1/12$。公开 Lean 结论直接否定上述量词命题。

对存在定理给出的同一个 $M$，取固定裕量

$$
\varepsilon=\frac1{24M}>0.
$$

对所有 $n\ge\max\{n_0,1\}$，精确算术恒等式给出

$$
\begin{aligned}
\Delta_1(\mathcal S_n)
-\left(\frac1{12}+\varepsilon\right)c_n
&=(M+1)n-
\left(\frac1{12}+\frac1{24M}\right)(12Mn+1)\\
&=\frac38+\frac{n-1}{2}+\frac{M-1}{24M}>0.
\end{aligned}
$$

又因 $c_n\to\infty$，每个实数截断 $C$ 之上都有这样的反例。这正是 `counterexample_above_every_charge` 的结论：

$$
\exists\varepsilon>0,\quad
\forall C\in\mathbb R,\quad
\exists c\ge C,\ \exists\mathcal S,\quad
\operatorname{PureAdmissible}(c,\mathcal S)
\quad\text{且}\quad
\left(\frac1{12}+\varepsilon\right)c<\Delta_1(\mathcal S).
$$

因此得到

```lean
ConjectureD.not_uniformConjectureD : ¬ ConjectureD.UniformConjectureD
```

相关精确算术见 [ConjectureD/Arithmetic.lean](ConjectureD/Arithmetic.lean)。

## 已形式化的积分恒等式

证明使用以下已经形式化的标量积分恒等式：

```text
ConjectureD.Analytic.SpatialPoint.pointKernel_real_fourier_eq_laplace
```

其证明位于 [SpatialPointFourierLaplace.lean](ConjectureD/Analytic/Spatial/SpatialPointFourierLaplace.lean)。以下完整写出其内容。

令 $s\in\mathbb C$ 且 $\operatorname{Re}s>1$，$y>0$，$w=u+iv\in\mathbb H$，以及任意实频率 $J\in\mathbb R$。对 $z\in\mathbb H$，定义实际点核

$$
K_s(z,w)
=\frac14\left(1+\frac{|z-w|^2}{4\operatorname{Im}z\operatorname{Im}w}\right)^{-s}.
$$

两侧被积函数普通绝对可积，并且

$$
\boxed{
\begin{aligned}
&\int_{\mathbb R}e^{-2\pi iJx}K_s(x+iy,u+iv)\,dx\\
&\quad=
\frac{2^{2s-1}\pi^{2s}}{\Gamma(s)^2}\,
(yv)^s e^{-2\pi iJu}
\int_{|J|}^{\infty}
(E^2-J^2)^{s-1}e^{-2\pi(y+v)E}\,dE.
\end{aligned}
}
$$

右侧积分的正式定义域为开区间 $E>|J|$。所有出现的实底数复幂都在严格正底数上取值，采用 $r^s=e^{s\log r}$；两侧积分均为关于 Lebesgue 测度的普通复值 Bochner 积分。该定理同时覆盖正、负及零实频率，参数 $s$ 为上述半平面中的复数。

形式化证明分为以下步骤：

* **复衰减率的 Gamma 积分。** 对 $\operatorname{Re}s>0$、$\operatorname{Re}r>0$，证明

    $$
    \int_0^\infty t^{s-1}e^{-rt}\,dt=r^{-s}\Gamma(s).
    $$

    积分关于 $r$ 在右半平面上解析；由正实 $r$ 的 Gamma 积分公式与解析函数唯一性，得到整个右半平面的公式。这里 $r^{-s}$ 使用主支，右半平面避开其分支切线。证明见 [ComplexGammaLaplaceAnalytic.lean](ConjectureD/Analytic/Spatial/ComplexGammaLaplaceAnalytic.lean) 与 [ComplexGammaLaplace.lean](ConjectureD/Analytic/Spatial/ComplexGammaLaplace.lean)。
* **正象限到能量锥的精确换元。** 将点核写成两个普通 Gamma 积分的乘积，再使用 $E=\alpha+\beta$、$J=\alpha-\beta$，其中 $\alpha,\beta>0$。该线性映射把正象限映到 $E>|J|$，Jacobian 的绝对值为 $2$，且 $E^2-J^2=4\alpha\beta$。换元及复幂常数运算给出公式中的精确归一化系数。证明见 [SpatialPointGammaLaplace.lean](ConjectureD/Analytic/Spatial/SpatialPointGammaLaplace.lean) 与 [SpatialPointGammaCone.lean](ConjectureD/Analytic/Spatial/SpatialPointGammaCone.lean)。
* **普通可积性与换序。** 证明象限及锥上的联合绝对可积性，并以 Fubini 定理得到实频率积分表示。锥积分关于频率的边缘函数也普通可积。频率可积性的直接估计见 [SpatialPointConeIntegrable.lean](ConjectureD/Analytic/Spatial/SpatialPointConeIntegrable.lean)。
* **连续密度与 Fourier 反演。** 在 $\operatorname{Re}s>1$ 时，把能量密度用正部 $\max\{0,E^2-J^2\}$ 延拓到固定正能量区间，通过普通控制收敛证明频率密度处处连续，包括 $J=0$。结合频率密度与点核水平截面的普通可积性，Fourier 二次反演给出每个实频率处的上述等式。证明见 [SpatialPointConeContinuity.lean](ConjectureD/Analytic/Spatial/SpatialPointConeContinuity.lean) 与 [SpatialPointFourierDensity.lean](ConjectureD/Analytic/Spatial/SpatialPointFourierDensity.lean)。

此外，两侧原始被积函数的普通绝对可积性分别由 `integrable_pointKernel_fourier` 与 `integrableOn_pointFourierLaplaceDensity` 给出，见 [SpatialPointFourierLaplaceBasic.lean](ConjectureD/Analytic/Spatial/SpatialPointFourierLaplaceBasic.lean)。整个积分恒等式及其收敛性均由 Lean 证明。

项目还保留以下历史上的独立计算核对材料：

* [cas/SpatialPointFourierLaplace/ScalarFormula.wl](cas/SpatialPointFourierLaplace/ScalarFormula.wl)：Wolfram 计算源文件。
* [cas/SpatialPointFourierLaplace/ScalarFormula.json](cas/SpatialPointFourierLaplace/ScalarFormula.json)：Wolfram 15.0 的完整计算结果。

这些文件记录了中心化积分及归一化常数的 CAS 核对。它们不属于形式化证明的依赖，也不属于构建依赖；核验本项目无需运行 Wolfram 或信任其输出。

## 结论范围

定理构造的是具有唯一真空、正整数非真空重数、局部有限性、所有正温度热收敛、指定实际特征标展开及整个上半平面模不变性的纯环面谱。这正是本文定义的 `PureAdmissible` 对象。

该结论涉及这些环面谱数据及其配分函数。它不额外断言存在实现这些数据的完整共形场论，也不提供算符乘积代数、关联函数或高亏格相容性。

## 构建与公理核验

在本目录运行 `lake build ConjectureD` 构建整个正式项目，运行 `lake env lean Audit.lean` 打印上述积分恒等式及三个公开定理的实际公理依赖。工具链、锁定依赖与独立恢复方式见 [README.md](README.md)。

标准逻辑依赖为 Lean 的 `propext`、`Classical.choice`、`Quot.sound`。证明不依赖额外数学公理或 `sorryAx`。

2026-09-22，完整构建通过（5610 jobs，退出码 0）。`Audit.lean` 对上述积分恒等式及三个公开定理的公理审计均通过，实际输出恰为这三个标准公理。
