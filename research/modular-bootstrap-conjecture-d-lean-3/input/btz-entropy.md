# 平滑 BTZ 熵

原文为 [input/source/paper/sections/02-setup.tex](source/paper/sections/02-setup.tex) 的 Proposition 2.3（`prop:btz-entropy`），标题 *BTZ entropy*。观测量与系数定义见 [§6.1–6.2](source/paper/sections/06-entropy.tex)，详细比较与鞍点证明见 [Appendix F](source/paper/appendices/F-spectral-asymptotics.tex)。采用版本见 [input/source-map.md](source-map.md)。

## 谱族

采用[实参数固定 gap 谱族](gap-family.md)（原文 Theorem 2.2(ii)），\(a\to\infty\)，\(c=12a+1\)。命题要求这些谱族可以选择得同时满足下述熵展开：对每个固定 \(\delta\ge0\)、每个固定非负整数 \(P\)，结论对能量比 \(\lambda\) 的任意正紧区间一致。

形式化使用更强的固定 cutoff 接口：先固定 \(B>0\)，对全部 \(\delta\in[0,B)\) 及满足共同构造界的可容许节点选择一致。所构造的首能级是唯一重数为一的标量 primary，其他非真空 primary 严格位于 \(\widehat E>B\)。取任意固定 \(B>\delta\) 即得到主命题的固定 gap 量词。谱族在选择平滑核与展开阶数之前固定。

## 观测量

固定非负核 \(\phi\in C_c^\infty(\mathbb R)\)，且 \(\int\phi=1\)。核的形状与宽度不随 \(a\) 改变。令 \(s\) 遍历完整态谱，\(d_s\) 为重数，定义

\[
N_\phi(E)=\sum_s d_s\phi(E_s-E),\qquad S_\phi(E)=\log N_\phi(E).
\]

求和包括所有总自旋、全部非真空 primary 的左右 Virasoro descendant 和唯一真空模。非真空 descendant 的能量与自旋为

\[
E_s=\widehat E_{\mathrm{prim}}-\frac1{12}+n+\bar n,
\qquad J_s=J_{\mathrm{prim}}+n-\bar n.
\]

真空 descendant 的能量为 \(-c/12+n+\bar n\)。非真空 descendant 的分拆允许部件 1，真空分拆从部件 2 开始，排除真空 level-one null state。最终渐近区间要求 \(N_\phi(\lambda c)>0\)，\(\log\) 为自然对数。

Lean 的 `SmoothKernel` 使用 `ContDiff ℝ ∞` 表达 \(C^\infty\)，并记录紧支撑、非负性和归一化。`output/BTZEntropy/Kernel.lean` 给出具体归一化 bump，因此该核类有实际见证。

## 一致展开

能量中心精确取 \(E=\lambda c\)。对每个固定整数 \(P\ge0\)，

\[
\begin{aligned}
S_\phi(\lambda c)
={}&2\pi c\sqrt{\lambda/3}-\frac12\log c+C_{0,\phi}(\lambda)\\
&+\sum_{m=1}^{P}\frac{C_{m,\phi}(\lambda)}{c^m}
+O_P(c^{-P-1}).
\end{aligned}
\]

具体地，对任意 \(0<L\le U\)，存在 \(C>0\) 与实数门槛 \(A\ge1\)，使每个实数 \(a\ge A\) 和 \(\lambda\in[L,U]\) 的计数为正，且上述有限展开的绝对误差不超过 \(C/(12a+1)^{P+1}\)。对固定 cutoff 接口，同一个 \(C,A\) 还适用于全部 \(\delta\in[0,B)\) 及可容许节点选择。常数可依赖 \(B,\phi,P,L,U\) 与固定构造界。

\(P=0\) 时求和为空，余项为 \(O(c^{-1})\)。特别地，每个固定 \(\lambda>0\) 满足

\[
\lim_{a\to\infty}\frac{S_\phi(\lambda(12a+1))}{12a+1}
=2\pi\sqrt{\lambda/3}.
\]

展开是逐个有限阶的渐近陈述。

## BTZ 系数

同一个核作用于单个 perturbative BTZ saddle。定义

\[
K_\phi(\beta)=\int_{\mathbb R}\phi(u)e^{\beta u}\,du,
\qquad V(u)=\prod_{m=2}^{\infty}(1-e^{-mu})^{-2},
\]

\[
A_\phi(\beta)=K_\phi(\beta)V(4\pi^2/\beta),\qquad
Z_{\mathrm{BTZ}}^{\mathrm{pert}}(\beta)
=e^{\pi^2c/(3\beta)}V(4\pi^2/\beta).
\]

零角势表示对所有自旋求和。平滑 BTZ 计数由同一逆 Laplace 积分给出：

\[
N_\phi^{\mathrm{BTZ}}(E)
=\int_{\gamma-i\infty}^{\gamma+i\infty}\frac{d\beta}{2\pi i}\,
 e^{\beta E}K_\phi(\beta)Z_{\mathrm{BTZ}}^{\mathrm{pert}}(\beta),
\qquad \gamma>0.
\]

令 \(r=\sqrt{12\lambda}\)、\(\beta_*=2\pi/r\)、\(\widetilde\beta_*=2\pi r\)。系数只依赖 \(\phi\) 与 \(\lambda\)，由振幅 \(A_\phi\) 在该鞍点的有限阶展开及形式取对数确定。前两项为

\[
C_{0,\phi}(\lambda)=\frac12\log6-\frac32\log r+
\log K_\phi(\beta_*)+\log V(\widetilde\beta_*),
\]

\[
C_{1,\phi}(\lambda)=-\frac{3\beta_*}{16\pi^2}
\left(3+12\beta_*\frac{A_\phi'(\beta_*)}{A_\phi(\beta_*)}
+4\beta_*^2\frac{A_\phi''(\beta_*)}{A_\phi(\beta_*)}\right).
\]

Appendix F 的等价算子表达为 \(\mathfrak D=\beta\partial_\beta\)、\(\mathcal L_0 A=A\)，

\[
(\mathcal L_mA)(\beta)=\frac{(-1)^m}{m!}
\left(\frac{3\beta}{16\pi^2}\right)^m
\left\{\prod_{j=1}^{m}\bigl[4(\mathfrak D+1)^2-(2j-1)^2\bigr]A\right\}(\beta).
\]

令 \(u_m=(\mathcal L_mA_\phi)(\beta_*)/A_\phi(\beta_*)\)，则

\[
C_m=u_m-\frac1m\sum_{j=1}^{m-1}jC_j u_{m-j}.
\]

Lean 的 `output/BTZEntropy/Coefficient.lean` 使用有限 Taylor 多项式、Gaussian 矩和有限形式对数定义同一鞍点展开的系数；`output/BTZEntropy/Analytic/SaddleExpansionUniform.lean` 将该系数算法接到实际逆 Laplace 积分及一致余项。系数的定义先于任何离散谱选择。

## 证明连接

实际谱与整数自旋参考谱通过精确单元矩匹配和光滑多项式逼近比较。固定 cutoff 下的初始包、首能级和真空模仅产生 \(\exp(O_B(\sqrt c))\) 级贡献；尾部、外部修补、自旋和 descendant 的统一估计给出任意指定的逆幂精度。

整数自旋参考计数通过完整自旋比较接到 BTZ 计数，再应用一致鞍点展开。精确能量与中心荷修正保留为

\[
Z_{\mathrm{ref,prim}}(\beta)=\frac{2\pi}{\beta}e^{4\pi^2a/\beta}
(1-e^{-4\pi^2/\beta})^2,
\quad G(\beta)=\prod_{m=1}^{\infty}(1-e^{-m\beta})^{-2},
\]

\[
e^{\beta/12}G(\beta)Z_{\mathrm{ref,prim}}(\beta)
=e^{\pi^2c/(3\beta)}V(4\pi^2/\beta),\qquad c=12a+1.
\]

最后使用严格正性和对数余项控制，将计数的任意逆幂比较转为相应阶的熵展开。源码架构见 [work/entropy-architecture.md](../work/entropy-architecture.md)，交付陈述核验见 [output/doc/human-review-btz-entropy.md](../output/doc/human-review-btz-entropy.md)。
