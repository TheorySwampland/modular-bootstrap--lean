# Theorem 2.2：两类精确 gap 谱族

目标原文是 `chimingchang/modular-bootstrap` 在提交 `c4e141e2159d44db5008f6993bbd9e0cd71212c9` 的 [paper/sections/02-setup.tex](source/gap-paper/sections/02-setup.tex)，标签 `thm:analytic`，标题 *Gap families from the recursive construction*。该定义与定理系统共用编号，`def:class` 是 Definition 2.1，`thm:analytic` 是 Theorem 2.2。来源与辅助材料见 [source-map.md](source-map.md)。本文件展开目标含义；原文决定数学陈述，实际 Lean 定义及量词仍须逐项核对。

## 约定

单侧中心荷为 \(c_L=c_R=c>1\)，总中心荷为 \(2c\)。令

\[
a_K=\frac{100K}{31},\qquad c_K=12a_K+1,\qquad K\in\mathbb Z_{>0},
\]

\[
\Delta=h+\bar h,\qquad J=h-\bar h,\qquad
\widehat E=\Delta-a_K,\qquad E_{\mathrm{cyl}}=\Delta-c_K/12=\widehat E-1/12.
\]

继承代码及 [旧题面](statement.md) 中的能量 `E` 通常对应这里的 \(\widehat E\)，不是 cylinder energy。不要混用两个 gap。

## 谱类

谱类 \(\mathcal U_c\) 由原文 `def:class` 定义：唯一真空模且重数为一；非真空 primary 满足 \(h,\bar h\ge(c-1)/24\)，正整数重数和整数自旋；每个有限维数界下按重数计数的 primary 有限；对每个 \(t>0\)，\(\sum_\alpha d_\alpha e^{-t\Delta_\alpha}<\infty\)；同一 character 展开在整个上半平面满足完整 S/T 模不变性。

复用 `Spectrum`、`PureAdmissible`、`firstDimension` 和 `HasGap` 前，核对这些定义与上述条件的对应，包括有限重数下局部有限的等价表述。目标是 genus-one 谱数据，不要求完整 CFT 或高亏格完成。原题 character、pure 条件和重数组合的展开仍见 [statement.md](statement.md)。

## 正比例 gap

存在一组固定可容许辅助常数及 \(\kappa_0>0\)，使对每个固定实数 \(0<\kappa<\kappa_0\)，存在整数门槛 \(K_0(\kappa)\ge1\)，对所有整数 \(K\ge K_0(\kappa)\)，递归构造给出

\[
Z_{K,\kappa}\in\mathcal U_{c_K},\qquad
b_K=\kappa a_K,\qquad
\widehat E_1(Z_{K,\kappa})=b_K,\qquad
\Delta_1(Z_{K,\kappa})=a_K+b_K.
\]

首能级恰有一个重数为一的标量 primary，并且

\[
\lim_{K\to\infty}\frac{\Delta_1(Z_{K,\kappa})}{c_K}
=\frac{1+\kappa}{12}>\frac1{12}.
\]

辅助常数先于 \(\kappa\) 和 \(K\) 固定，门槛可以依赖 \(\kappa\)。只证明一个 \(\kappa=1/M\)、只覆盖某个整数子序列，或把 \(\kappa\) 改成随 \(K\) 趋零，都不满足这部分目标。

## 固定 gap

对每个固定实数 \(\delta\ge0\)，存在整数门槛 \(K_\delta\ge1\)，使对所有整数 \(K\ge K_\delta\)，构造给出

\[
\widetilde Z_{K,\delta}\in\mathcal U_{c_K},\qquad
\widehat E_1(\widetilde Z_{K,\delta})=\delta,
\qquad \Delta_1(\widetilde Z_{K,\delta})=a_K+\delta.
\]

首能级同样恰有一个重数为一的标量 primary，并且

\[
\lim_{K\to\infty}\widehat E_1(\widetilde Z_{K,\delta})=\delta,
\qquad
\lim_{K\to\infty}\frac{\widehat E_1(\widetilde Z_{K,\delta})}{a_K}=0.
\]

必须包含 \(\delta=0\)：这时保留一个 \(\widehat E=J=0\) 的阈值 primary，其左右权重为 \(a_K/2>0\)。不能沿用正 gap 构造的“标量阈值系数为零”作为所有谱的要求。

原文随后给出的较强构造接口是：固定 \(B>0\) 后，一个 \(K_0(B)\) 对所有 \(\delta\in[0,B)\) 有效，其余 primary 严格位于 \(\widehat E>B\)。它可用来统一证明本部分；状态记录应区分这个较强接口与定理本身。原文不要求选择的谱对 \(\delta\) 连续。

## 首能级与交付

对于给定 shifted gap \(g\)，不仅要有 `HasGap s (a_K + g)`，还要证明点 \(p=((a_K+g)/2,(a_K+g)/2)\) 在支撑中、重数为一，并且所有达到最小总维数的支撑点均等于 \(p\)。正整数重数来自真实有限纤维计数，热和及模不变性属于同一谱的 character 展开。

目标定理应闭合实际构造、参数选择和收敛性，不把这些目标性质留作前提。完整类型、所用定义和公理依赖需要可以人工阅读与复核。旧公开定理继续保留为已实现结论。Proposition 2.3、BTZ 熵、有效数值门槛和未指定能级表不属于当前目标。
