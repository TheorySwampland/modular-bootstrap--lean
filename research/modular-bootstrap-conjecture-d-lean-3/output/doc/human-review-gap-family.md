# Theorem 2.2：原题与 Lean 陈述对照解读

最相关的文档与 Lean 文件：

| 类型 | 文件 | 用途 |
| --- | --- | --- |
| 原题 | [02-setup.tex](../../input/source/paper/sections/02-setup.tex) | Definition 2.1 的谱类与 Theorem 2.2 的两族陈述 |
| 文档 | [input/gap-family.md](../../input/gap-family.md) | 两类 gap 的目标、参数与能量约定 |
| Lean | [GapFamily/GapFamily.lean](../GapFamily/GapFamily.lean) | 最终定理 `gap_families` |
| Lean | [GapFamily/GapFamilyContract.lean](../GapFamily/GapFamilyContract.lean) | 两族的完整命题、`RealizesGap` 与单位标量首态条件 |
| Lean | [GapFamily/Contract.lean](../GapFamily/Contract.lean) | 谱数据、谱类、character 配分函数与间隙定义 |

本文把 [Theorem 2.2](../../input/source/paper/sections/02-setup.tex#L155) 的要求与 Lean 陈述逐项放在一起：先对照第一族的量词，再展开其中的谱类和精确间隙，接回极限，最后对照第二族。每一步的解释都连接原题与实际代码，供 Owner 判断转换是否忠实。

原题内容按条款摘述，公式沿用原文符号；代码直接摘自源码，定理只展示证明体之前的声明。原题的谱族以配分函数 $Z$ 表示，Lean 的 `family` 则给出 primary 谱数据，再由 `partitionFunction` 生成 $Z$。这是首先需要留意的对象表示差异。

## 第一族：固定比例与充分大的实参数

[原题 (i)](../../input/source/paper/sections/02-setup.tex#L159) 要求一个共同的 $\kappa_0>0$：对每个固定的 $0<\kappa<\kappa_0$，存在族 $Z_{a,\kappa}\in\mathcal U_c$，对所有充分大的实数 $a$ 满足

$$
c=12a+1,\qquad b=\kappa a,\qquad
\widehat E_1(Z_{a,\kappa})=b,\qquad
\Delta_1(Z_{a,\kappa})=a+b,
$$

并有 $\Delta_1/c\to(1+\kappa)/12>1/12$。Lean 把两个分项合在一个最终声明中：

[`gap_families`（L19）](../GapFamily/GapFamily.lean#L19)：

```lean
theorem gap_families : ProportionalGapFamilyExists ∧ FixedGapFamilyExists
```

冒号后是已经证明的命题；`∧` 把两族的存在性连在一起。先展开左边：

[`ProportionalGapFamilyExists`（L38）](../GapFamily/GapFamilyContract.lean#L38)：

```lean
def ProportionalGapFamilyExists : Prop :=
  ∃ κ₀ : ℝ, 0 < κ₀ ∧ ∀ κ : ℝ, 0 < κ → κ < κ₀ →
    ∃ a₀ : ℝ, 1 ≤ a₀ ∧ ∃ family : ℝ → Spectrum,
      (∀ a, a₀ ≤ a → RealizesGap a (κ * a) (family a)) ∧
      Filter.Tendsto (fun a => firstDimension (family a) / gapFamilyCharge a)
        Filter.atTop (nhds ((1 + κ) / 12)) ∧ 1 / 12 < (1 + κ) / 12
```

原题中的“有一个共同的正范围”落在第一行 `∃ κ₀, 0 < κ₀ ∧ ∀ κ ...`；“对每个固定比例选择族”落在其内层的 `∃ a₀ ... ∃ family`。因而阈值和族可以依赖 `κ`，`κ₀` 则先于 `κ` 选定。

“所有充分大的实数”在代码中拆成 `family : ℝ → Spectrum` 与 `∀ a, a₀ ≤ a → ...`。这里的族定义在整个实线上，但只对阈值以上的部分要求谱性质；这方便后面直接写极限。代码把正阈值加强为 `1 ≤ a₀`，对“充分大”的存在性要求没有影响，因为原题的阈值可以增大。`family` 的函数类型也没有附加连续性条件。

原题把 $Z\in\mathcal U_c$ 与精确间隙分别写出，代码将两者合进 `RealizesGap a (κ * a) (family a)`。其中 `κ * a` 对应原题的 $b$。要判断这一行是否承接了原题的两个要求，需要展开：

[`RealizesGap`（L32）](../GapFamily/GapFamilyContract.lean#L32)、[`gapFamilyCharge`（L17）](../GapFamily/GapFamilyContract.lean#L17)：

```lean
def RealizesGap (a g : ℝ) (s : Spectrum) : Prop :=
  PureAdmissible (gapFamilyCharge a) s ∧ HasUnitScalarGap s (a + g)

def gapFamilyCharge (a : ℝ) : ℝ := 12 * a + 1
```

对应关系现在可分开看：`gapFamilyCharge a` 就是原题的 $c=12a+1$；`PureAdmissible ... s` 承接 $Z\in\mathcal U_c$；`HasUnitScalarGap s (a + g)` 承接首维数为 $a+b$，调用处取 `g = κ * a`。后一个名字还包含原题未要求的更强首态选择，下文会将它与精确间隙本身分开。

## 读谱类条件

原题的 $Z\in\mathcal U_c$ 调用 [Definition 2.1](../../input/source/paper/sections/02-setup.tex#L92)。其中非真空 primary 的权重、重数记为 $(h_\alpha,\bar h_\alpha)$、$d_\alpha$，并要求

$$
h_\alpha,\bar h_\alpha\ge \frac{c-1}{24}.
$$

代码先把这些数据编码成 `Spectrum`，再加上条件：

[`Spectrum`（L33）](../GapFamily/Contract.lean#L33)、[`PureAdmissible`（L71）](../GapFamily/Contract.lean#L71)、[`shift`（L21）](../GapFamily/Contract.lean#L21)：

```lean
structure Spectrum where
  support : Set (ℝ × ℝ)
  multiplicity : (ℝ × ℝ) → ℕ

def PureAdmissible (c : ℝ) (s : Spectrum) : Prop :=
  TorusAdmissible c s ∧
    ∀ p ∈ s.support, shift c / 2 ≤ p.1 ∧ shift c / 2 ≤ p.2

def shift (c : ℝ) : ℝ := (c - 1) / 12
```

`structure Spectrum` 是数据类型。`support` 是不同权重对的集合，`multiplicity` 是定义在所有权重对上的自然数函数；仅凭 `ℕ` 还不能排除零，正性要到下一段的字段中读。`p.1`、`p.2` 取权重对的两个分量。`∀ p ∈ s.support, ...` 是 `∀ p, p ∈ s.support → ...` 的简写。

因此原题的 $(h_\alpha,\bar h_\alpha)$ 在这里是 `p`，两条权重下界是 `shift c / 2 ≤ p.1` 与 `shift c / 2 ≤ p.2`。由紧邻的 `shift` 定义，代码里的 `shift c / 2` 正好是 $(c-1)/24$，端点也保留了等号。

Definition 2.1 的其余要求是：$d_\alpha\in\mathbb Z_{>0}$、$J_\alpha\in\mathbb Z$；每个有限维数以下按重数计的 primary 数有限；对每个 $t>0$ 有 $\sum_\alpha d_\alpha e^{-t\Delta_\alpha}<\infty$；$Z$ 在上半平面满足 $\mathsf S$、$\mathsf T$ 不变性。它们对应 `PureAdmissible` 的另一项：

[`TorusAdmissible`（L56）](../GapFamily/Contract.lean#L56)、[`dimension`（L24）](../GapFamily/Contract.lean#L24)、[`spin`（L27）](../GapFamily/Contract.lean#L27)：

```lean
structure TorusAdmissible (c : ℝ) (s : Spectrum) : Prop where
  charge_gt_one : 1 < c
  weight_pos : ∀ p ∈ s.support, 0 < p.1 ∧ 0 < p.2
  multiplicity_pos : ∀ p ∈ s.support, 0 < s.multiplicity p
  spin_integral : ∀ p ∈ s.support, ∃ j : ℤ, spin p = (j : ℝ)
  locally_finite : ∀ D : ℝ, {p ∈ s.support | dimension p ≤ D}.Finite
  thermal_summable : ∀ y : ℝ, 0 < y →
    Summable (fun p : s.support =>
      (s.multiplicity p : ℝ) * Real.exp (-2 * Real.pi * y * dimension p))
  invariant_S : ∀ τ : ℍ,
    partitionFunction c s (ModularGroup.S • τ) = partitionFunction c s τ
  invariant_T : ∀ τ : ℍ,
    partitionFunction c s (ModularGroup.T • τ) = partitionFunction c s τ

def dimension (p : ℝ × ℝ) : ℝ := p.1 + p.2

def spin (p : ℝ × ℝ) : ℝ := p.1 - p.2
```

这里 `structure ... : Prop where` 将字段中的命题同时作为要求。`charge_gt_one` 对应原文约定 $c>1$；`weight_pos` 将两权重的严格正性单独列出，它也由上面的 uncensored 下界与 $c>1$ 蕴含。其余字段与原题对应如下：

* `multiplicity_pos` 与前面的 `ℕ` 合起来规定正整数重数；`spin_integral` 中 `∃ j : ℤ` 和 `(j : ℝ)` 规定自旋是某个整数的实数像。
* 原题“按重数计有限”在 `locally_finite` 中先写成不同权重对的集合有限。重数是有限自然数，所以这是表示方式的变化；下方的 `PrimaryBelow` 与等价声明把这一步显式连接起来。
* 原题的热收敛条件对应 `thermal_summable` 的 `Summable`，代码把正参数 $t$ 写成 $2\pi y$。`s.support` 出现在类型位置时，是“权重对加上属于该集合的证明”的 subtype，所以函数只遍历实际支撑。下面也给出了两种热参数写法的等价声明。
* `invariant_S`、`invariant_T` 对每个 `τ : ℍ` 要求同一个 `partitionFunction` 的等式。`ℍ` 是 Mathlib 的上半平面类型；`•` 是模群对它的作用。真空的系数并没有在这些字段中另列，须继续打开配分函数。

现在对照 Definition 2.1 中实际要求模不变的函数，以及 [原文的 character 约定](../../input/source/paper/sections/02-setup.tex#L34)：

$$
Z(\tau,\bar\tau)=|\chi_0(\tau)|^2+
\sum_\alpha d_\alpha\chi_{h_\alpha}(\tau)\overline{\chi_{\bar h_\alpha}(\tau)},
\qquad
\chi_0=\frac{q^{-a/2}(1-q)}{\eta},\quad
\chi_h=\frac{q^{h-a/2}}{\eta},\quad q=e^{2\pi i\tau}.
$$

[`partitionFunction`（L50）](../GapFamily/Contract.lean#L50)、[`primaryCharacter`（L42）](../GapFamily/Contract.lean#L42)、[`vacuumCharacter`（L46）](../GapFamily/Contract.lean#L46)、[`qPower`（L38）](../GapFamily/Contract.lean#L38)：

```lean
def partitionFunction (c : ℝ) (s : Spectrum) (τ : ℍ) : ℂ :=
  vacuumCharacter c τ * star (vacuumCharacter c τ) +
    ∑' p : s.support, (s.multiplicity p : ℂ) *
      primaryCharacter c p.val.1 τ * star (primaryCharacter c p.val.2 τ)

def primaryCharacter (c h : ℝ) (τ : ℍ) : ℂ :=
  qPower (h - shift c / 2) τ / ModularForm.eta τ

def vacuumCharacter (c : ℝ) (τ : ℍ) : ℂ :=
  qPower (-shift c / 2) τ * (1 - qPower 1 τ) / ModularForm.eta τ

def qPower (r : ℝ) (τ : ℍ) : ℂ :=
  Complex.exp (2 * (Real.pi : ℂ) * Complex.I * (r : ℂ) * (τ : ℂ))
```

在 `partitionFunction` 的第一行，真空 character 乘其复共轭独立出现一次；后面的和才遍历 `s.support`。`star` 在复数上是共轭，`(s.multiplicity p : ℂ)` 把重数转为复数；`p.val.1`、`p.val.2` 从 subtype 的实际权重对中取分量。`ModularForm.eta` 是 Mathlib 的 Dedekind eta 函数。

原式中的 $q^{h-a/2}$ 对应 `qPower (h - shift c / 2) τ`；真空多出的 $(1-q)$ 对应 `1 - qPower 1 τ`。同一 `c` 用于左右 character，因此是原题的 $c_L=c_R=c$，不是把总中心荷 $2c$ 代入。原文的反全纯变量通过 `star` 对右侧 character 共轭来实现，所以代码只显式传一个 `τ : ℍ`。`qPower` 则直接采用原题的指数约定定义实幂。

`∑'` 是 Lean 的 `tsum`，即对整个索引类型求和的总定义。为确认这里在谱类条件下确实表示收敛级数，只需读下面已证定理的声明：

[`TorusAdmissible.character_norm_summable`（L53）](../GapFamily/Character.lean#L53)：

```lean
theorem TorusAdmissible.character_norm_summable {c : ℝ} {s : Spectrum}
    (h : TorusAdmissible c s) (τ : ℍ) :
    Summable (fun p : s.support =>
      ‖(s.multiplicity p : ℂ) * primaryCharacter c p.val.1 τ *
        star (primaryCharacter c p.val.2 τ)‖)
```

它的前提就是刚读过的 `TorusAdmissible c s`，结论是 character 各项范数可求和，没有再向谱族索取收敛假设。

接回 `locally_finite`：原文按重数计数，代码以如下类型显式列出有限维数以下的 primary occurrence：

[`Spectrum.PrimaryBelow`（L18）](../GapFamily/SpectralClass.lean#L18)：

```lean
def Spectrum.PrimaryBelow (s : Spectrum) (D : ℝ) :=
  (p : {p : ℝ × ℝ // p ∈ s.support ∧ dimension p ≤ D}) × Fin (s.multiplicity p)
```

`(p : ...) × Fin (s.multiplicity p)` 是依赖于 `p` 的配对类型；对每个支撑点，用 `Fin n` 的 `n` 个元素标记各份重数。两种有限性表述之间的声明是：

[`finite_primaryBelow_iff`（L39）](../GapFamily/SpectralClass.lean#L39)：

```lean
theorem finite_primaryBelow_iff {s : Spectrum} {D : ℝ}
    (hm : ∀ p ∈ s.support, 0 < s.multiplicity p) :
    Finite (s.PrimaryBelow D) ↔ {p ∈ s.support | dimension p ≤ D}.Finite
```

`↔` 两侧正是 occurrence 类型有限与支撑集合有限，前提 `hm` 已由 `multiplicity_pos` 提供。热参数在源码中写作 `2πy`，其与原文 `t` 的连接也可直接读声明：

[`thermal_summable_iff`（L45）](../GapFamily/SpectralClass.lean#L45)：

```lean
theorem thermal_summable_iff (s : Spectrum) :
    (∀ y : ℝ, 0 < y → Summable (fun p : s.support =>
      (s.multiplicity p : ℝ) * Real.exp (-2 * Real.pi * y * dimension p))) ↔
    (∀ t : ℝ, 0 < t → Summable (fun p : s.support =>
      (s.multiplicity p : ℝ) * Real.exp (-t * dimension p)))
```

至此可以回看 `PureAdmissible`：它所调用的配分函数、重数、局部有限性、收敛和模不变条件都已展开。接着读 `RealizesGap` 的另一半。

## 读精确间隙

回到原题 (i) 的 $\Delta_1=a+b$ 与 $\widehat E_1=b$。原文在 [间隙定义](../../input/source/paper/sections/02-setup.tex#L127) 中使用

$$
\Delta_1(Z)=\inf_\alpha\Delta_\alpha,\qquad
\widehat E_1(Z)=\Delta_1(Z)-a,
$$

并说明构造的间隙会被取得。代码把“下界且取得”作为 `HasGap`，再在外层指定首态的额外性质：

[`HasUnitScalarGap`（L24）](../GapFamily/GapFamilyContract.lean#L24)：

```lean
structure HasUnitScalarGap (s : Spectrum) (d : ℝ) : Prop where
  hasGap : HasGap s d
  scalar_mem : (d / 2, d / 2) ∈ s.support
  multiplicity_one : s.multiplicity (d / 2, d / 2) = 1
  eq_scalar : ∀ p ∈ s.support, dimension p = d → p = (d / 2, d / 2)
```

[`HasGap`（L76）](../GapFamily/Contract.lean#L76)、[`firstDimension`（L81）](../GapFamily/Contract.lean#L81)：

```lean
def HasGap (s : Spectrum) (g : ℝ) : Prop :=
  (∀ p ∈ s.support, g ≤ dimension p) ∧
    ∃ p ∈ s.support, dimension p = g

def firstDimension (s : Spectrum) : ℝ := sInf (dimension '' s.support)
```

`firstDimension` 对应原题的 $\Delta_1$：`dimension '' s.support` 是所有非真空 primary 维数的集合，`sInf` 取其下确界。重数不改变这个集合的下确界；这里也没有限制自旋。

原题的精确等式并未直接写进 `RealizesGap`，而是通过 `HasGap s (a + g)` 表达：第一项要求每个维数都不低于 $a+g$，第二项要求某个维数恰好等于它。与只写下确界相比，后者同时明确谱非空、间隙取得，避免了空集合下确界的约定。

外层另有三个字段：首态权重是 $(d/2,d/2)$、重数为一、所有达到首维数的权重对都是这一对。它们是对存在性见证的加强；Theorem 2.2 本身没有要求首态必须如此唯一。它们作为构造结果的一部分被证明，并未加成原题需要额外满足的前提。

把“取得的下界”接到极限里使用的 `firstDimension`，读以下声明即可：

[`RealizesGap.firstDimension_eq`（L64）](../GapFamily/GapFamilyContract.lean#L64)：

```lean
theorem RealizesGap.firstDimension_eq {a g : ℝ} {s : Spectrum}
    (h : RealizesGap a g s) : firstDimension s = a + g
```

这里花括号 `{a g : ℝ}`、`{s : Spectrum}` 是可由上下文推断的隐式参数；`(h : ...)` 是该定理的假设。将前文调用中的 `g` 取为 `κ * a`，就能在源码层面连接原文精确间隙与 `ProportionalGapFamilyExists` 的下一行。

## 接回第一族的极限

原题 (i) 还要求

$$
\lim_{a\to\infty}\frac{\Delta_1(Z_{a,\kappa})}{c}
=\frac{1+\kappa}{12}>\frac1{12}.
$$

回到 `ProportionalGapFamilyExists` 的末两行，其中 `firstDimension (family a) / gapFamilyCharge a` 对应这个比值，`nhds ((1 + κ) / 12)` 对应极限值，最后单独的 `1 / 12 < ...` 对应严格不等式。`fun a => ...` 是以 `a` 为自变量的函数；`Filter.Tendsto ... Filter.atTop (nhds ...)` 给出该函数在实数参数趋向正无穷时的极限。

此处再核对一次作用域：`κ` 在 `Tendsto` 外固定，`a` 是函数的变量，分子调用同一个 `family`，分母调用已展开的 `gapFamilyCharge`。

## 第二族：固定非负间隙

[原题 (ii)](../../input/source/paper/sections/02-setup.tex#L176) 先固定任意实数 $\delta\ge0$，再选择阈值和族，使所有充分大的实数 $a$ 都满足 $\widetilde Z_{a,\delta}\in\mathcal U_c$，并且

$$
\widehat E_1(\widetilde Z_{a,\delta})=\delta,\qquad
\lim_{a\to\infty}\widehat E_1(\widetilde Z_{a,\delta})=\delta,\qquad
\lim_{a\to\infty}\frac{\widehat E_1(\widetilde Z_{a,\delta})}{a}=0.
$$

它对应最终声明右侧的命题：

[`FixedGapFamilyExists`（L46）](../GapFamily/GapFamilyContract.lean#L46)、[`firstShiftedEnergy`（L20）](../GapFamily/GapFamilyContract.lean#L20)：

```lean
def FixedGapFamilyExists : Prop :=
  ∀ δ : ℝ, 0 ≤ δ → ∃ a₀ : ℝ, 1 ≤ a₀ ∧ ∃ family : ℝ → Spectrum,
    (∀ a, a₀ ≤ a → RealizesGap a δ (family a)) ∧
    Filter.Tendsto (fun a => firstShiftedEnergy (gapFamilyCharge a) (family a))
      Filter.atTop (nhds δ) ∧
    Filter.Tendsto
      (fun a => firstShiftedEnergy (gapFamilyCharge a) (family a) / a)
      Filter.atTop (nhds 0)

def firstShiftedEnergy (c : ℝ) (s : Spectrum) : ℝ := firstDimension s - shift c
```

原题的“每个固定 $\delta\ge0$”对应最外层 `∀ δ : ℝ, 0 ≤ δ → ...`，因此零端点也在范围内；阈值与族在其后选择。第一条精确间隙要求对应 `RealizesGap a δ (family a)`，它通过 `HasGap` 指定的首维数是 $a+\delta$。

原文带帽的 $\widehat E_1$ 对应 `firstShiftedEnergy`，不是 cylinder energy：它从首维数减去 `shift c = (c-1)/12`。在 $c=12a+1$ 时恰好减去 $a$；下面两条声明将这一步连接到代码：

[`shift_gapFamilyCharge`（L55）](../GapFamily/GapFamilyContract.lean#L55)、[`RealizesGap.firstShiftedEnergy_eq`（L68）](../GapFamily/GapFamilyContract.lean#L68)：

```lean
@[simp] theorem shift_gapFamilyCharge (a : ℝ) :
    shift (gapFamilyCharge a) = a

theorem RealizesGap.firstShiftedEnergy_eq {a g : ℝ} {s : Spectrum}
    (h : RealizesGap a g s) : firstShiftedEnergy (gapFamilyCharge a) s = g
```

因此 `RealizesGap a δ` 给出的精确值就是原题的 $\widehat E_1=\delta$。`FixedGapFamilyExists` 的第一条 `Tendsto` 对应它趋于 $\delta$，第二条在同一个函数外除以 `a`、趋于零；两条极限均使用此前选定的同一个 `family`。第一族与第二族由 `gap_families` 的 `∧` 合在一起，但各自有独立的阈值和族，代码没有额外声称它们是同一条族的两种参数极限。

`gap_families` 的公理依赖仅为 `propext`、`Classical.choice`、`Quot.sound`，没有 CAS 公理或 `sorry`。公理检查入口见 [Audit/Summary.lean](../Audit/Summary.lean#L7)。
