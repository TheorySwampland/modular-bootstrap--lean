# 谱与 character 约定

本单元使用论文 [Definition 2.1](source/paper/sections/02-setup.tex) 的谱类 \(\mathcal U_c\)，以单侧中心荷 \(c_L=c_R=c>1\) 表示完整 torus partition function。

## 谱

非真空 primary 由左右权重 \(p=(h,\bar h)\) 及正整数重数 \(d_p\) 给出。定义

\[
\Delta(p)=h+\bar h,\qquad J(p)=h-\bar h,\qquad
 a=\frac{c-1}{12},\qquad \widehat E(p)=\Delta(p)-a.
\]

每个 primary 满足 \(h,\bar h\ge a/2\) 及 \(J\in\mathbb Z\)，等价于 \(\widehat E\ge |J|\)。真空模单独加入，重数恰为一。每个有限维数界下的非真空 primary 数量按重数计数有限，并且对每个 \(t>0\)，\(\sum_p d_p e^{-t\Delta(p)}<\infty\)。

## Character

对 \(\tau\) 在上半平面，令 \(q=e^{2\pi i\tau}\)。非真空及真空 Virasoro character 分别为

\[
\chi_h(\tau)=\frac{q^{h-(c-1)/24}}{\eta(\tau)},\qquad
\chi_{\mathrm{vac}}(\tau)=\frac{q^{-(c-1)/24}(1-q)}{\eta(\tau)}.
\]

完整展开为

\[
Z(\tau,\bar\tau)=|\chi_{\mathrm{vac}}(\tau)|^2+
\sum_p d_p\chi_h(\tau)\overline{\chi_{\bar h}(\tau)}.
\]

同一个展开满足 \(Z(\tau+1)=Z(\tau)\) 和 \(Z(-1/\tau)=Z(\tau)\)，并具有由热收敛给出的绝对收敛。纯谱条件是以上非真空权重下界。

## Lean 对应

| 数学概念 | Lean 定义 |
| --- | --- |
| 非真空 primary 支撑与重数 | `GapFamily.Spectrum` |
| 维数、自旋、shifted energy | `dimension`、`spin`、`energy` |
| 纯谱与完整可容许性 | `PureAdmissible` |
| 第一非真空维数与精确 gap | `firstDimension`、`HasGap` |
| 单位标量首能级 | `HasUnitScalarGap` |
| 实参数中心荷 | `gapFamilyCharge (a : ℝ) = 12 * a + 1` |
| 精确 shifted gap 的谱 | `RealizesGap a g s` |

定义位于 [output/GapFamily/Contract.lean](../output/GapFamily/Contract.lean)、[output/GapFamily/SpectralClass.lean](../output/GapFamily/SpectralClass.lean) 和 [output/GapFamily/GapFamilyContract.lean](../output/GapFamily/GapFamilyContract.lean)。非真空 primary 的 cylinder energy 为 \(\widehat E-1/12\)，完整后裔的能量与真空项见[平滑 BTZ 熵的观测量说明](btz-entropy.md)。
