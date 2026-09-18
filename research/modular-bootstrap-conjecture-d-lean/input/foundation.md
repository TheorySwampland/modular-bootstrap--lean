# 解析基础的形式化交接

本文件拆解默认反例实际使用的基础命题，给出 source 的推导路径与 Lean 接口边界。来源和精确标签见 [source-map.md](source-map.md)。这里的“需证明”是执行任务，不是允许把该命题增加为最终公理；设计者没有为这些命题提供编译证书。

## F0. 先固定类型与普通测度

输入为 (E,J)，输出为 (e,j)，整数自旋，物理锥 E≥|J|。对正能量连续部分使用

\[
w_0(e)=e,\quad w_j(e)=\sqrt{e^2-j^2}\ (j\ne0),\quad d\omega_j=\mathbf1_{e>|j|}\,de/w_j(e).
\]

标量原点不放入参考测度；非零自旋边缘无参考原子。普通密度是 q_j(e)/w_j(e)，q_j 是相对于 dω 的 numerator。全谱的阈值原子 δ_(0,0) 独立记录。

定义

\[
g_j(e)=\mathbf1_{j=0}\sqrt e,\quad m_g(\sigma)=\int g\,d\sigma,\quad
\mathfrak a(\sigma)=\sum_J c_J\sigma_J(\mathbb R),\qquad
c_0=-1,\quad c_J=2d(|J|)\;(J\ne0).
\]

有界能量种子只有有限个物理自旋。可为它建立有限 signed measure / complex measure 的局部类型；对整个无限谱使用非负 Measure，或先逐行与逐层定义再证明可和。不要把一般有界 H_B 向量自动当成有限 signed measure：标量 L²(de/e) 并不嵌入普通 L¹(de/e)。

对 B≥1，默认开低带为 L_B={0<E<B, |J|≤E}，

\[
H_B=\bigoplus_{|j|<B}L^2((|j|,B),d\omega_j).
\]

有限行集合可用带证明的整数有限类型实现。若所选等价表示是固定总空间上的支持子空间，应证明 restriction 和 zero-extension 是等距嵌入、算子压缩相容。只需要实际构造用到的截断时，不必为所有实 B 建立参数连续性或可微性。

## F1. Canonical 点种子、完整核与继续

采用 Γ=PSL(2,ℤ)、Γ∞ 为平移子群。先在 Re s_reg>1 定义

\[
\mathcal P_{E,J}(\tau;s_{reg})=
\sum_{\Gamma_\infty\backslash\Gamma}
(\Im\gamma\tau)^{s_{reg}}
\exp[-2\pi E\Im\gamma\tau+2\pi iJ\Re\gamma\tau].
\]

所需结论是同一族在 s_reg=1/2 正则、光滑、模不变，并具有下述完整 Fourier–Laplace 输出。issue 引用 KM 点种子结果；扩写稿 `app:poincare-continuation` 用 subtracted seed 的 Laplace 方程与 continued outgoing resolvent 给出证明细节。检索是否已有可直接复用的正式定理；没有时该基础需落实，不能仅把外文论文放进 bibliography。

对固定 J，有

\[
\mathcal P_{E,J}-\mathcal P_{0,J}
=\sum_\gamma y_\gamma^{s_{reg}}e^{2\pi iJx_\gamma}
(e^{-2\pi E y_\gamma}-1).
\]

额外的小 yγ 因子使差在 Re s_reg>0 和 E、τ 紧集上正常收敛，给出 E 整函数依赖及实 E≥0 时局部空间上的 O(1+E) 界。不要让“固定 E 存在继续”承担未证明的紧参数一致性。

完整核为

\[
Q_{jJ}(e,E)=2\mathbf1_{jJ\ne0}\mathcal Z_{j,J}(1/2)
+2\sum_{\ell\ge1}\frac{S(j,J;\ell)}\ell
\left[\cos\frac{2\pi\sqrt{(E+J)(e+j)}}\ell
\cos\frac{2\pi\sqrt{(E-J)(e-j)}}\ell-1\right],
\]

\[
S(j,J;\ell)=\sum_{d\in(\mathbb Z/\ell\mathbb Z)^\times}
e^{2\pi i(jd+Jd^{-1})/\ell},\quad
\mathcal Z_{j,J}(s)=\sum_{\ell\ge1}S(j,J;\ell)\ell^{-2s}.
\]

ℓ=1 的相位约定为 1。`cos(sqrt(z))` 用偶整函数级数定义整个延拓，可定义 `cosRoot z=∑r (-1)^r z^r/(2r)!`，先证明与实物理余弦一致，再用于复解析估计。不要全局使用错误的 Complex.sqrt(z²)=z。

核验证可按以下具体顺序分解：primitive 下行给出 coset；右平移展开 Fourier 积分；Gaussian 双积分和 (u,v)→((u²+v²)/2,(u²−v²)/2) 给出 Jacobian 与物理锥；先减指数的零阶，再对高阶部分求和；零阶单独按同一参数继续。高阶括号是整体，分开 summing −1 会产生伪发散表达式。

标量零阶计算必须得到 c₀=−1、c_J=2d(|J|)，非零 j 的零阶为 2Z_{j,J}(1/2)/w_j(e)。继续的高阶部分在物理锥内绝对连续，不产生非零边缘原子。负能量四个真空 seed 通过同一解析族覆盖；对它们不能使用“物理实余弦有界”的估计。

## F2. 只求所需的弱联合算术界

目标是

\[
|\mathcal Z_{j,J}(1/2)|\le C|jJ|\quad(jJ\ne0),\qquad
|R_{jJ}(e,E)|\le C(|jJ|+\sqrt{eE}),\quad R=Q+12g\otimes g.
\]

默认避免更强 bound 引入的 theta。高阶核只需 |S|≤ℓ 和 ∑ℓ min(1,eE/ℓ²)≤C√(eE)。标量行/列保留 O(e)/O(E)，供原点可积性使用。

issue 的弱算术证明从 A=P_{1,1} 出发：先扣除直接种子、标量部分和正常收敛高阶部分；剩余第 j 个 Fourier 系数为

\[
2\mathcal Z_{j,1}(1/2)\sqrt y\,K_0(2\pi|j|y).
\]

可把 K₀仅作为积分 ∫₁∞e^(−tv)/√(v²−1)dv，不必发展全部 Bessel 理论。固定高度的有界 Fourier 系数及该积分的 c t^(−1/2)e^(−t) 下界，先给出热收敛；再从 cusp A(x+iY)=2√Y+O(Y^(−1/2)) 和基本域约化得到 sup_x|A(x+iy)|≤Cy^(−1/2)。最后在 y=1/|j| 比较，得到 C|j|。此顺序避免在未知全自旋可和性时使用依赖 j 的高度。

Selberg 的有限除数恒等式为

\[
\mathcal Z_{m,n}(s)=\sum_{d\mid(m,n)}d^{1-2s}\mathcal Z_{1,mn/d^2}(s).
\]

先在收敛域证明，再以有限和继续，得到 joint bound。可取 Xi 的加法特征初等证明，也可用 X 的 `app:selberg-proof` prime-power/CRT 证明；比较 ZMod、CRT、有限和在选定 mathlib 的实际支持。无需证明一个强于本任务所需的 Kloosterman 猜测。

## F3. 普通有限种子与约化常数

所需输出定理：对物理锥中、有界能量且普通总变差有限、零点无原子的实际种子 σ，

\[
\mathcal C_R(\sigma)=\int\mathcal P_{E,J}\,d\sigma+12m_g(\sigma)/\sqrt2
\]

是模不变函数，其谱恰为

\[
\sigma+(R\sigma)d\omega+\mathfrak a(\sigma)\delta_{(0,0)}.
\]

证明紧输入 uniform bound、普通 Fubini 与各温度下的绝对可积。直接项的积分就定义为 σ；无需对 E↦δ_E 在总变差范数下做可能不合法的 Bochner 积分。边缘原子仅属于直接输入。

关键归一化为

\[
\sqrt y\int_0^\infty E^{-1/2}e^{-2\pi yE}\,dE=1/\sqrt2.
\]

因而加常数替换 Q 为 R；一个阈值原子则变换成 √y。分别证明这两个等式，不让抽象模块混同其类型。

四个真空输入为 (−a,0)、(1−a,1)、(1−a,−1)、(2−a,0)，系数 1,−1,−1,1。它们保留完整单位真空，诱导标量阈值为 −6；其余普通 continuum 在物理锥。该结果随后与单标记修正结合。

## F4. 空间正性：明确其真正依赖

空间点对核取

\[
u(z,w)=|z-w|^2/(4yy'),\quad k_s(u)=\tfrac14(1+u)^{-s},\quad
A_s(z,w)=\sum_{\gamma\in\Gamma}k_s(u(z,\gamma w)).
\]

它与 Poincaré 族的 Fourier–Laplace 分解使用同一个 s：

\[
A_s=C_s(y')^s\sum_J e^{-2\pi iJx'}
\int_{|J|}^\infty(E^2-J^2)^{s-1}e^{-2\pi Ey'}P_{E,J}(z;s)\,dE,
\quad C_s=2^{2s-1}\pi^{2s}/\Gamma(s)^2.
\]

C_(1/2)=1，归一化可用两个 Gamma 积分核对。标准 pretrace 的乘子应为

\[
h_s(r)=\pi\Gamma(s-1/2+ir)\Gamma(s-1/2-ir)/\Gamma(s)^2.
\]

常数谱的贡献是 3/(s−1)→−6，非恒定实参数在极限为 π/(r sinh πr)>0。需证明适用谱没有非恒定 complementary/residual 干扰；source 用零水平平均、圆上 Poincaré 不等式和反演将标准条带外片送入基本域，给 cusp λ≥3π²/2；scattering coefficient 的正则性排除相应 residual 谱。

继续到 1/2 不能仅凭“乘子正”。issue 用收敛的 A₃ 对角谱和作 majorant，Beta 公式比较 h_s/h₃；连续谱 r≈0 用 Eisenstein E(z,1/2+ir)=O(r) 抵消 h≈1/(ε²+r²)。最终所需结论是 B(z,w)=A_(1/2)(z,w)+6 是有限点测试意义下的正定核。

这里有两种可选基础路线：复用真正已形式化的预迹/谱结果及其精确归一化；或落实 X 的 `app:spectral-resolution`、`app:poincare-continuation`。后者包含自伴 Laplacian、cusp open-channel gluing、resolvent jump、局部椭圆估计等大模块。它是材料提供的证明，不意味着 Lean 已有这些定理；也不应机械要求把整个附录翻译完，若能用较小的现有正式接口完成同一结论。

把此块列为关键路径，尽早做一个真实的接口和可编译小切片，以免下游全部完成后才发现底层差异。库检索、数学调整、实现可并行，但禁止通过增加 `SpatialPositivity` 公理结束工作。

## F5. 有限 Laplace 差分把正性传到能量空间

需要证明 ⟨f,(I+R_B)f⟩≥0，不能声称任意 inverse Laplace 保正。

将空间 B 除以 √(yy')，在每侧取有限高度差并作水平 Fourier 投影。高度为 (k+1)/(2π) 与 (k+2)/(2π)，对应能量测试

\[
f_{j,k}(E)=e^{-(k+1)E}(1-e^{-E}).
\]

输入侧因子消去标量原点的 endpoint 问题；输出侧差分消去阈值原子；空间 +6 正好变成 +12g⊗g。须在收敛域先得恒等式，证明带差分的可积 majorant，再继续至1/2。对有限组合由正定核得到

\[
\sum_j\int|f_j|^2d\omega_j+
\sum_{j,J}\iint\overline{f_j(e)}R_{jJ}(e,E)f_J(E)d\omega_jd\omega_J\ge0.
\]

issue 的稠密性方案：固定有限自旋集 S，在 X_S=⊕L²((1+E)^4dω_j) 上证明上述型连续。所需 weighted moments 只有 ∫|j||f|dω 与 ∫√E|f|dω。ψ=e^(−E)(1−e^(−E)) 使 ψ²(1+E)^4dω 为有限测度；t=e^(−E) 推到闭区间后用连续函数和多项式的 L² 稠密性；乘回 ψ 是等距满射。低带 f 零延拓属于 X_S。

X 的 `app:laplace-positivity` 给另一条具体路径：先光滑紧支持测试，写为 t h(t) 或标量 t(1−t)h(t)，用一致多项式逼近同时控制 L² 与 weighted L¹，再密到整个 H_B。选择库更适配的一条即可，不必同时构建两个稠密性框架。两者均必须控制带外逼近尾部和标量原点。

## F6. 定量传播、强制性与同一个复空间中的逆

issue 的固定圆盘引理是：F 在 |z|≤16384 的邻域全纯，|F|≤A，δ=‖F‖_(L²[√2,√3])，则

\[
\sup_{[0,1]}|F|\le100\sqrt{A\delta}.
\]

证明只需 Chebyshev 多项式外推与导数界、Cauchy/Taylor 余项，并选择自然数 N 平衡 64^Nδ 与 A64^(−N)。可以换用 X 的 disk1000、14 A^(2/3)δ^(1/3) 版本；后续幂次要整体替换。常数的精确最优值不重要，正的固定传播指数重要。

对 ‖f‖=1，q=⟨f,P_bf⟩≥0，零延拓到4b。正型 Cauchy–Schwarz 和 weak kernel 给 ‖P_(4b)f‖≤Cb^(3/2)√q。带外 f=0，故观测到 Rf。令

\[
F_j(z)=(Rf)_j(|j|+bz^2),\quad G_j=F_j\ (j\ne0),\quad G_0=F_0/z.
\]

标量除法零点可去，rank branch 是 √b z。固定圆盘上 |G_j|≤e^(Cb)，且分母平方收敛的整核给统一界。t∈[√2,√3] 对应位于 b 与4b之间的外带，参考 measure 与 dt 可比，观测的 L² 范数小。传播回低带得到 ‖R_bf‖≤e^(Cb)q^(1/4)。由 f=P_bf−R_bf 得

\[
\langle f,P_bf\rangle\ge e^{-Cb}\|f\|^2.
\]

这里尚未调用 P_b 的逆，避免循环。全自旋和整数 spin opening 的统一性必须在这个 C 中体现。

取得 m_b=e^(−C₀b)>0 后，选 L_b≥max(1,m_b,‖P_b‖)，A_b=I−P_b/L_b，r_b=1−m_b/(2L_b)。由 ‖P_bf‖²≤L_b⟨f,P_bf⟩，

\[
\|A_bf\|^2\le(1-m_b/L_b)\|f\|^2\le r_b^2\|f\|^2,\quad r_b<1.
\]

故在同一个复 Banach operator algebra 中定义

\[
P_b^{-1}=L_b^{-1}\sum_{r\ge0}A_b^r.
\]

左右逆由几何级数，最优于所需量级的逆范数由强制性直接给出 ≤1/m_b。实核与复共轭交换，实输入的逆仍实。若已固定版本的 Lax–Milgram 接口更直接，也允许替换；不要为同一目标重复形式化两条逆路线。

## F7. Smoothing 后再回普通质量

对 ν 支撑于物理 E≤B，令 rν=(Rν)|_L_B。weak kernel 可导出

\[
\|r_\nu\|_{H_B}\le CB^{5/2}\|\nu\|_{TV},\quad
\|r_\nu d\omega\|_{TV}\le CB^3\|\nu\|_{TV},\quad
\|(R_Bf)d\omega\|_{TV}\le CB^{7/2}\|f\|_{H_B}.
\]

u=P_B^(−1)rν 只先作为 Hilbert 向量。使用 u=rν−R_Bu 才证明 u dω 是普通有限测度，且 divisor-weighted TV≤e^(CB)‖ν‖TV。同样处理已知属于 L¹∩H_B 的初始右端。输入包含边缘原子也没关系：进入 Hilbert 逆的是它的 kernel column。

这是默认的最小映射接口。只有实际复用需要时才构造整个有限测度 Banach 空间的 inverse-M 定理；其存在不应迫使所有模块采用比任务所需更重的对象。

## F8. 阈值 anchor 的构造

对物理点 p=(E,J) 定义 u_p=P_B^(−1)R_(L_B,p)，

\[
\zeta_B(E,J)=c_J-\mathfrak a(u_p d\omega).
\]

从 F7 的 L¹ 表示得到参数解析性，不在全 H_B 上直接调用质量泛函。标量列 F_B(z)=ζ_B(Bz²,0) 整，F_B(0)=−1，固定圆盘 bound e^(CB)。F6 传播给

\[
I_B=\int_{2B}^{3B}\zeta_B(E,0)^2\,dE/E\ge e^{-CB}>0.
\]

定义 ψ_B 为标量 numerator 1_[2B,3B]ζ_B/I_B，v_B=P_B^(−1)(Rψ_B)|_L_B，θ_B=ψ_B−v_Bdω。得到

\[
\mathfrak a(\theta_B)=1,\qquad
[\theta_B+(R\theta_B)d\omega]_{L_B}=0.
\]

普通质量、half-energy moment 与 direct ψ numerator 都≤e^(CB)。θ_B 无原子但可带符号；它不是一个正谱 reserve。只需对 B≥实际最小截断建立，非必要的小 B 和 real-parameter differentiation 均可省去。

交给 construction 的输出必须包括：明确 seed 定义、实际完整模输出等式、局部 cancellation、阈值、support、全温度有限变差，以及后续 moment-cancelled estimates 使用的 quantitative bounds。不要只交一个抽象 `RepairExists` 而不实例化。
