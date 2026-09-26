# 解析基础

谱构造使用 reduced partition function

\[
F(\tau)=\sqrt{\operatorname{Im}\tau}\,|\eta(\tau)|^2Z(\tau).
\]

预因子模不变。shifted energy 为 \(\widehat E\)、整数自旋为 \(J\) 的单位原子向 \(F\) 贡献 \(\sqrt y\,e^{-2\pi y\widehat E+2\pi ixJ}\)。此约定将模不变性与谱测度上的局部修改连接起来。

## 参考谱

论文的 canonical vacuum completion 给出带正确真空模的模函数。非真空部分包含阈值系数 \(-6\) 和支撑于 \(\widehat E\ge|J|\) 的有符号连续测度。Appendix A 推导 canonical completion、核估计及对有限有符号种子的热延拓。

Lean 的 `ConjectureD/Analytic/` 按 Bessel、Poincare、Cusp、Modular、Spatial 等数学主题组织这些基础。连续密度和核估计对实数 \(a\) 直接陈述；自然数指标用于级数、矩阶和递归步骤。

## 局部修补

对固定 \(B>0\)，有限带上的逆将目标有符号测度变为可模完成的种子。threshold anchor 在 \((\widehat E,J)=(0,0)\) 的系数为一，在 \(0<\widehat E\le B\) 没有谱测度。二者组合得到精确局部修补：目标有限带被精确修改，阈值由 anchor 单独控制，外部误差具有定量密度与热界。

原文为 [§3](source/paper/sections/03-local-repair.tex) 和 [Appendix B](source/paper/appendices/B-inversion-repair.tex)。这些输入由 `ConjectureD/Construction/` 中的参考谱、局部修补和尾部数据接口使用。

## 极限

每步修补均为完整模函数。单元保护保证有界能量区间在有限步后稳定；正整数重数、局部有限性与绝对热收敛则把永久原子谱的 character 展开与模函数极限相认。完整可容许性属于该同一个谱。

[Theorem 2.2](theorem-2-2.md) 的最后一步只使用精确 gap 和 \(c=12a+1\) 的实变量极限。[Proposition 2.3](proposition-2-3.md) 另用精确参考变换、eta 模变换和逆 Laplace 鞍点展开。原文的全局证明位于 [§5](source/paper/sections/05-global-consistency.tex) 与 [Appendix D](source/paper/appendices/D-global-estimates.tex)。
