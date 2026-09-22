# Proposition 2.3：平滑 BTZ 熵

目标原文是 `chimingchang/modular-bootstrap` 在提交 `c4e141e2159d44db5008f6993bbd9e0cd71212c9` 的 [paper/sections/02-setup.tex](source/gap-paper/sections/02-setup.tex)，标签 `prop:btz-entropy`，标题 *Smooth BTZ entropy*。观测量、单个 BTZ saddle 及证明展开在 [§6.1–6.2](source/gap-paper/sections/06-entropy.tex)，其中 `thm:entropy-smooth-matching` 是全阶比较定理。来源版本见 [source-map.md](source-map.md)。本文件展开数学目标及已有实现的适用范围，数学陈述以固定原文为准。

## 谱族

沿用 [Theorem 2.2](theorem.md) 的精确中心荷序列与能量约定：

\[
a_K=\frac{100K}{31},\qquad c_K=12a_K+1,\qquad K\in\mathbb Z_{>0},
\]

\[
\Delta=h+\bar h,\qquad J=h-\bar h,\qquad
\widehat E=\Delta-a_K,\qquad E=\Delta-c_K/12=\widehat E-1/12.
\]

这里 \(c_L=c_R=c_K\)，总中心荷是 \(2c_K\)。熵的能量变量 \(E\) 是 cylinder energy，不能与 primary 的 shifted energy \(\widehat E\) 混用。

先固定 \(B>0\)，再取 \(K\to\infty\)。使用论文固定 cutoff 构造的谱族 \(\widetilde Z_{K,\delta}\in\mathcal U_{c_K}\)，其中一个共同门槛 \(K_0(B)\) 对所有 \(\delta\in[0,B)\) 有效。每个谱在 \(\widehat E=\delta\) 有唯一重数为一的标量 primary，其余非真空 primary 严格位于 \(\widehat E>B\)。\(\delta=0\) 包括在内，此时该 primary 位于 shifted threshold，cylinder energy 为 \(-1/12\)。这里没有要求谱的选择对 \(\delta\) 连续。

熵结论使用这个构造的矩恒等式及一致估计；仅有上述 gap、模不变性及 \(\mathcal U_{c_K}\) 成员资格还不是论文给出的熵比较证明。

## 观测量

固定非负核 \(\phi\in C_c^\infty(\mathbb R)\)，满足

\[
\int_{\mathbb R}\phi(u)\,du=1.
\]

核的形状与宽度均独立于 \(K\)。令 \(s\) 标记完整态谱中的 cylinder energy 与总自旋，\(d_s\) 为其重数，定义

\[
N_{\phi,K,\delta}(E)=\sum_s d_s\,\phi(E_s-E),\qquad
S_{\phi,K,\delta}(E)=\log N_{\phi,K,\delta}(E).
\]

计数包括所有总自旋、所有非真空 primary 的 Virasoro descendant 和唯一真空模，\(\log\) 为自然对数。若以左右 descendant level \(n,\bar n\ge0\) 展开一个 primary，则

\[
E_s=\widehat E_{\mathrm{prim}}-\frac1{12}+n+\bar n,
\qquad J_s=J_{\mathrm{prim}}+n-\bar n.
\]

真空 descendant 的能量为 \(-c_K/12+n+\bar n\)，其重数排除了真空 level-one null state。因而对全自旋计数，非真空 descendant 的生成函数从 \(m=1\) 开始，真空的生成函数从 \(m=2\) 开始；两者不能共用同一个重数序列。相同 \((E_s,J_s)\) 的贡献可合并，也可按 primary 与 descendant 分别求和，二者需要对应同一 character 展开。

最终渐近区域中还包含 \(N_{\phi,K,\delta}(\lambda c_K)>0\) 的结论，使取对数具有原文所要求的正性依据。

## 完整展开

取精确中心 \(E=\lambda c_K\)。对每个固定整数 \(P\ge0\)，目标是

\[
\begin{aligned}
S_{\phi,K,\delta}(\lambda c_K)
={}&2\pi c_K\sqrt{\lambda/3}-\frac12\log c_K+C_{0,\phi}(\lambda)\\
&+\sum_{m=1}^{P}\frac{C_{m,\phi}(\lambda)}{c_K^m}
+O_P(c_K^{-P-1}).
\end{aligned}
\]

一致余项可展开为：给定 \(B\)、\(\phi\)、\(P\) 及紧集 \(L\subset(0,\infty)\)，存在常数 \(C\ge0\) 与整数门槛 \(K_*\ge K_0(B)\)，使对所有 \(K\ge K_*\)、\(\lambda\in L\)、\(\delta\in[0,B)\)，计数为正且

\[
\left|S_{\phi,K,\delta}(\lambda c_K)
-\left(2\pi c_K\sqrt{\lambda/3}-\frac12\log c_K
+C_{0,\phi}(\lambda)+\sum_{m=1}^{P}\frac{C_{m,\phi}(\lambda)}{c_K^m}\right)\right|
\le Cc_K^{-P-1}.
\]

等价地可用任意固定 \(0<\lambda_-\le\lambda_+\) 的闭区间 \([\lambda_-,\lambda_+]\) 表述。\(C\) 与 \(K_*\) 可以依赖 \(B\)、\(\phi\)、能量比紧集与 \(P\)，但不依赖正在量化的 \(K\)、\(\lambda\)、\(\delta\)。以共同的矩条件和构造估计界组织可容许 atom selector 类时，常数及门槛也可依赖这套固定界，并对类中具体 selector 一致；原文并未给出脱离构造界的任意 selector 结论。

当 \(P=0\) 时，有限和为空，余项是 \(O(c_K^{-1})\)。原文还推出固定 \(\lambda>0\) 的极限

\[
\lim_{K\to\infty}\frac{S_{\phi,K,\delta}(\lambda c_K)}{c_K}
=2\pi\sqrt{\lambda/3}.
\]

每个有限阶都应有相应的误差界；这不声称展开级数收敛，也不声称误差指数小。

## 系数来源

系数由同一个平滑核作用于单个 perturbative BTZ saddle 后的逆 Laplace 鞍点展开确定。其定义独立于离散谱及 atom selector。原文使用

\[
K_\phi(\beta)=\int_{\mathbb R}\phi(u)e^{\beta u}\,du,
\qquad
V(u)=\prod_{m=2}^{\infty}(1-e^{-mu})^{-2},
\]

\[
Z_{\mathrm{BTZ}}^{\mathrm{pert}}(\beta)
=e^{\pi^2c/(3\beta)}V(4\pi^2/\beta),
\]

\[
N_\phi^{\mathrm{BTZ}}(E)
=\int_{\gamma-i\infty}^{\gamma+i\infty}
\frac{d\beta}{2\pi i}\,
e^{\beta E}K_\phi(\beta)Z_{\mathrm{BTZ}}^{\mathrm{pert}}(\beta),
\qquad \gamma>0.
\]

零角势表示对所有自旋求和。设

\[
r=\sqrt{12\lambda},\quad
\beta_*=\frac{2\pi}{r},\quad
\widetilde\beta_*=2\pi r,\quad
b=\frac{\pi^2}{3},\quad
A_\phi(\beta)=K_\phi(\beta)V(4\pi^2/\beta).
\]

计数的鞍点展开为

\[
N_\phi^{\mathrm{BTZ}}(\lambda c)
\sim\frac{\sqrt6\,A_\phi(\beta_*)}{\sqrt c\,r^{3/2}}
e^{\pi cr/3}\left(1+\sum_{m\ge1}\frac{u_{m,\phi}(\lambda)}{c^m}\right).
\]

先从振幅 \(A_\phi\) 的鞍点展开定义 \(u_{m,\phi}\)，再通过形式取对数得到 \(C_{m,\phi}\)。原文明确给出

\[
C_{0,\phi}(\lambda)=\frac12\log6-\frac32\log r
+\log K_\phi(\beta_*)+\log V(\widetilde\beta_*),
\]

\[
C_{1,\phi}(\lambda)
=-\frac{\beta_*}{16b}
\left(3+12\beta_*\frac{A_\phi'(\beta_*)}{A_\phi(\beta_*)}
+4\beta_*^2\frac{A_\phi''(\beta_*)}{A_\phi(\beta_*)}\right),
\]

以及 \(C_{1,\phi}=u_{1,\phi}\)、\(C_{2,\phi}=u_{2,\phi}-u_{1,\phi}^2/2\)。全体系数依赖 \(\phi\) 与 \(\lambda\)，独立于 \(B\)、\(\delta\) 和满足共同矩恒等式及一致构造界的 atom selector。仅从谱熵事后选择一组展开系数，尚不能表达“系数等于 BTZ 系数”这一目标。

## 证明连接

§6.2 的全阶比较陈述是：对每个固定正整数 \(Q\)，

\[
\frac{N_{\phi,K,\delta}(\lambda c_K)}{N_\phi^{\mathrm{BTZ}}(\lambda c_K)}
=1+O_Q(c_K^{-Q}),
\]

在相同的 \(\lambda\)、\(\delta\) 参数范围内一致。熵展开到阶 \(P\) 时，应配合至少 \(Q=P+1\) 的比较精度及相应鞍点余项，才能得到目标的 \(c_K^{-P-1}\) 界。

论文的比较路线包括以下数学输入：

* 每个实际单元上原子替换与当前有符号测度的精确矩恒等式、相同总质量及总变差界；在 \(\sqrt{\widehat E-|J|}\) 的归一化坐标中用多项式逼近平滑核。
* 主导能区的单元宽度界、与 \(c\) 成比例的矩阶下界、光滑测试函数的各阶导数界，以及对所有单元求和后仍保持任意指定的逆幂精度。
* 连续参考谱的主导自旋区与 opening 附近的积分界、Poisson 求和、descendant 尾部及初始包和真空模的次主导估计。原文固定 cutoff 路线中，初始包和其 descendant 在这些能区只有 \(\exp(O_B(\sqrt c))\) 权重。
* 紧支撑观测量与有限稳定化的对应，参考变换的精确恒等式，以及逆 Laplace 鞍点展开与其余积分轮廓的估计。

精确参考变换保留两处有限中心荷修正：

\[
Z_{\mathrm{ref,prim}}(\beta)
=\frac{2\pi}{\beta}e^{4\pi^2a/\beta}(1-e^{-4\pi^2/\beta})^2,
\qquad G(\beta)=\prod_{m=1}^{\infty}(1-e^{-m\beta})^{-2},
\]

\[
Z_{\mathrm{ref}}(\beta)
=e^{\beta/12}G(\beta)Z_{\mathrm{ref,prim}}(\beta)
=e^{\pi^2c/(3\beta)}V(4\pi^2/\beta),\qquad 12a=c-1.
\]

\(e^{\beta/12}\) 来自 cylinder shift；它与 descendant 的 eta 变换一起完成 \(c-1\) 到物理中心荷 \(c\) 的精确转换，不能在展开前略去。

## 实现衔接

Theorem 2.2 的两项公开结论已经完成。现有 [FixedGapSpectrum.lean](../output/ConjectureD/Construction/FixedGapSpectrum.lean) 通过固定正 \(\kappa\)、增长清除 cutoff \(b_K=\kappa a_K\) 和独立 marker transfer 得到固定 \(\delta\) 的精确 gap。它证明了 Theorem 2.2(ii)，但没有给出上述固定 \(B\) 构造的全部一致熵估计。

现有 [RealTailData.lean](../output/ConjectureD/Construction/RealTailData.lean) 的实际尾部数据接口还使用固定 \(t>0\) 下的 \(t a\le T\)。当初始起点 \(T\) 随固定 \(B\) 保持固定而 \(a\to\infty\) 时，这个前提不能直接满足。固定 cutoff 的初始化、尾部启动及一致估计是新增证明工作，可以复用已有模块而不能只引用 `fixedGapFamilyExists` 的存在性见证。

新结果在同一个 Lake 项目的独立 `BTZEntropy` 库中组织，按需单向引用 `ConjectureD` 的谱、character、求积和构造基础；最终公开陈述与审计和 Theorem 2.2 分开。当前实现进度见 [STATE.md](../work/STATE.md)，工作方式及既有 CAS 许可见 [ENTRY.md](../ENTRY.md)。

## 原文完整性

固定快照已保存 §6，但只归档了 Appendix D，没有 Appendix F。原文 `draftnote` 明示 Appendix F 尚未收入，完整组装证明仍待审查；§6 将全阶系数的一般微分算子与递推、非主导逆变换轮廓、平滑 cutoff、自旋边缘、descendant 尾部等技术估计交给该附录。上述事项已在本项目的独立 `BTZEntropy` 库中推导并形式化，未把缺失附录视为已经证明的依赖。最终定理与完整核验说明见 [ENTROPY-REVIEW.md](../output/ENTROPY-REVIEW.md)。

这是来源现状，不是额外的任务边界或取材限制。§6 另有 Gaussian 核、sharp window 和固定总自旋的结果；它们与 Proposition 2.3 的非负紧支撑光滑核、全自旋目标具有不同的假设或精度，不能用来替换本命题的完整陈述。
