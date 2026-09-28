# 两类精确 gap 谱族

原文为 [input/source/paper/sections/02-setup.tex](source/paper/sections/02-setup.tex) 的 Theorem 2.2（`thm:analytic`），标题 *Gap families*，采用版本见 [input/source-map.md](source-map.md)。本文件展开主定理的量词和能量约定，数学陈述以原文为准。

## 参数

令 \(a>0\) 为实数，单侧中心荷 \(c_L=c_R=c=12a+1\)，总中心荷为 \(2c\)。对 primary，设

\[
\Delta=h+\bar h,\qquad J=h-\bar h,\qquad
\widehat E=\Delta-a,\qquad E_{\mathrm{cyl}}=\Delta-c/12=\widehat E-1/12.
\]

\(\widehat E_1\) 为最小非真空 primary 的 shifted energy，\(\Delta_1=a+\widehat E_1\)。中心荷参数和渐近极限均在实数上量化。

## 谱类

\(\mathcal U_c\) 包含唯一重数一的真空模；非真空 primary 满足 \(h,\bar h\ge(c-1)/24\)，具有整数自旋和正整数重数。按重数计数的 primary 在每个有界维数区间内有限，对每个 \(t>0\) 的热和收敛，完整 character 展开在整个上半平面满足 S/T 模不变性。定义与 Lean 对应见 [input/statement.md](statement.md)。

## 正比例 gap

存在实数 \(\kappa_0>0\)，使对每个固定实数 \(0<\kappa<\kappa_0\)，存在实数门槛 \(A_\kappa>0\) 和谱族 \(Z_{a,\kappa}\)，对每个实数 \(a\ge A_\kappa\) 有

\[
Z_{a,\kappa}\in\mathcal U_{12a+1},\qquad
\widehat E_1(Z_{a,\kappa})=\kappa a,\qquad
\Delta_1(Z_{a,\kappa})=(1+\kappa)a,
\]

并且

\[
\lim_{a\to\infty}\frac{\Delta_1(Z_{a,\kappa})}{12a+1}
=\frac{1+\kappa}{12}>\frac1{12}.
\]

\(\kappa\) 在取极限时固定，门槛允许依赖 \(\kappa\)。

## 固定 gap

对每个固定实数 \(\delta\ge0\)，存在实数门槛 \(A_\delta>0\) 和谱族 \(\widetilde Z_{a,\delta}\)，对每个实数 \(a\ge A_\delta\) 有

\[
\widetilde Z_{a,\delta}\in\mathcal U_{12a+1},\qquad
\widehat E_1(\widetilde Z_{a,\delta})=\delta,
\qquad \Delta_1(\widetilde Z_{a,\delta})=a+\delta,
\]

并且

\[
\lim_{a\to\infty}\widehat E_1(\widetilde Z_{a,\delta})=\delta,
\qquad
\lim_{a\to\infty}\frac{\widehat E_1(\widetilde Z_{a,\delta})}{a}=0.
\]

\(\delta=0\) 包含在内。此时阈值 primary 满足 \(h=\bar h=a/2>0\)，属于非真空谱。

## 构造见证

形式化选用单位标量首能级：在 \(p=((a+g)/2,(a+g)/2)\) 放置一个重数为一的 primary，所有达到最小维数的支撑点都等于 \(p\)。这给出主定理要求的精确 gap 存在性。原文主定理不要求指定额外首能级数据。

平滑 BTZ 熵结论（原文 Proposition 2.3）使用固定 \(B>0\) 的更强构造：一个共同实数门槛对全部 \(\delta\in[0,B)\) 有效，除首能级外的非真空 primary 均严格位于 \(\widehat E>B\)。实现与公开类型的对应见 [output/doc/human-review-gap-family.md](../output/doc/human-review-gap-family.md)，当前状态见 [work/STATE.md](../work/STATE.md)。
