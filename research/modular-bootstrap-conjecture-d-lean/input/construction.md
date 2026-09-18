# 面向 Lean 的单标记反例构造主线

本文件把 [默认 D 评论](https://github.com/ACACIA0047/ai-forum/issues/9#issuecomment-5668048729) 的构造整理成可分工的证明流程；解析输入的实际建立见 [foundation.md](foundation.md)，所有 source 对应关系见 [source-map.md](source-map.md)。这是给执行者的数学交接，不是已经编译的证明。允许选择更低成本的等价路线，但最终须闭合 [statement.md](statement.md) 的目标。

## C0. 依赖与输出

主线为：实际 canonical 核与模完成 → 弱联合界 → 空间正性及有限 Laplace 测试 → 低带指数强制性与 inverse → 普通质量及 threshold anchor → 精确局部修正 → 单标记初值 → signed finite moments → 指定质量单位节点 → 整数层递归 → 完整模输出的热极限 → faithful pure spectrum → ¬D。

其中非负多项式估计、单位节点存在性、整数层调度和最终量词可与解析基础并行实现。临时的抽象接口应具有完整类型，最终由 foundation 的实际定义实例化。使用单独的 module 去连接抽象构造与实际核，不允许把该连接留给未经证明的 instance。

## C1. 先证明一个精确 cell repair

固定输入自旋 J，有限物理实符号测度 ν 支撑在 [L,V]，0<L、|J|≤L<V<B。在 x=√(E−|J|) 坐标下，要求

\[
\int x^r\,d\nu=0\quad(0\le r\le k),\qquad k\ge1.
\]

零阶消去总质量，因而 a(ν)=0；J=0 时一阶还消去 m_g(ν)，J≠0 时该标量矩本来为零。定义

\[
u=P_B^{-1}[(R\nu)|_{L_B}],\quad \mu_u=u\,d\omega,\quad
\sigma_\nu=\nu-\mu_u+\mathfrak a(\mu_u)\theta_B,
\qquad \mathcal D_B(\nu)=\mathcal C_R(\sigma_\nu).
\]

这里第一项 u 是 Hilbert 向量，μ_u 通过 foundation 的普通质量引理获得；若源文的 u 与 ν 排版混淆，必须以此类型区分。由 u+R_Bu=R_Bν，完整低带输出等于 ν；由 a(θ_B)=1，阈值等于零。seed 全部位于物理锥、能量≤3B；真空不变；e>B 的输出只有连续谱。

**外部不能遗漏的直接项：**记

\[
A_B(j,e)=(R\theta_B)_j(e)+\mathbf1_{j=0}\mathbf1_{[2B,3B]}(e)\zeta_B(e,0)/I_B.
\]

对 E=|J|+x²，u_E=P_B^(−1)R_(L_B,(E,J))，完整外响应核为

\[
\mathcal K_{B,jJ}(e,x)=R_{jJ}(e,E)-(R(u_Ed\omega))_j(e)
+\mathfrak a(u_Ed\omega)A_B(j,e),\quad e>B.
\]

因此 q_D(e,j)=∫K(e,x)dνˣ。此 kernel 的输入解析性和 bounds 必须包含 A_B 的 direct ψ_B；只估计 Rθ_B 会漏掉一块真实输出。

交付的 local repair 引理应同时给出低带 measure equality、零阈值、模不变性、support/nonatomic exterior、热变差有限以及 quantitative exterior bounds。只证明某个 finite matrix 方程不能替代它。

## C2. 用 Taylor 余项做消矩估计

若 νˣ 支撑于中心 x₀、长度 d 的区间，F 在闭圆盘 |z−x₀|≤r 的邻域全纯，|F|≤A，θ=d/(2r)<1，则

\[
\left|\int F\,d\nu^x\right|
\le\|\nu\|_{TV}\,A\frac{\theta^{k+1}}{1-\theta}.
\]

先由零矩把 Taylor 前 k 阶积分消掉，再对余项用 Cauchy 与 geometric series。非正 ν 完全允许。固定非退化区间的像 measure、中心化矩由二项式展开处理，不必重建一般矩问题理论。

对复 z 与 m≥0，|Im√(z²+2m)|≤|Im z|，所以输入圆盘半径 r 只带来 exp(4πr√e) 的输出增长。此不等式不授权全局选解析 sqrt 分支；核本身依照 cosRoot 整函数定义。通过普通质量映射与有界逆的线性组合，可对完整 K 得到以下足够弱的统一 bounds，p 为固定整数：

\[
|q_{D_B\nu,j}(e)|\le C\|\nu\|_{TV}(1+a+B+e)^p\rho^{-k}
 e^{CB+\gamma\sqrt{aB}+\gamma\sqrt{ae}},\quad e>B,
\]

其中初始长 cell 使用 r=η√a/2、γ=2πη、ρ=η√a/d≥2。

任意高能 cell 宽度 1/2≤V−L≤1 时 d≤1，使用 r=1，得到

\[
|q_{D_B\nu,j}(e)|\le C\|\nu\|_{TV}(1+B+e)^p2^{-k}
 e^{CB+C_1\sqrt e},\quad e>B.
\]

这两套 estimate 都要证明，不得把初始 V≤τ₀a 的假设应用到无限高能 tail。允许放宽多项式次数与常数，只需保留后续指数预算和常数选择的无循环性。

## C3. 非负多项式的有限维控制

对 I=[u,u+d]⊂[0,∞)、d>0、p≥0、deg p≤k，置 r=k+1。默认使用

\[
\|p'\|_\infty\le4r^3\|p\|_\infty/d,\qquad
\|p\|_\infty\le16r^3d^{-1}\int_Ip,
\]

\[
\int_Ix^2p(x)\,dx\ge\frac{d^2}{8192r^6}\int_Ip,
\qquad
\operatorname{Var}_I(p)\le\frac{64r^6}{d}\int_Ip.
\]

第一条由 Chebyshev 展开及 |T′_m|≤m²，第二条积分最大值附近的单侧短段。去掉 I 左端长度 d/(64r³)，其贡献≤1/4，总积分的其余部分都在 x≥d/(64r³)，给第三条。最后一条直接将导数界变成 Lipschitz 常数，再对任意有序分割求和；无需导数根计数或单调区间分类。零多项式与常数单独由相同不等式覆盖。

若 ordinary x-density f≥Ax²−B、A,B≥0，则

\[
\mathcal L(p)\ge\left(\frac{Ad^2}{8192r^6}-B\right)\int_Ip.
\]

括号严格正时得到正的有限矩泛函与 variation reserve，reserve 可以取括号乘 d/(64r⁶)。后续统一采用初始分母次数 6、tail 分母次数 12，不依赖更强旧界。

实际 Lean 中可以用 total variation，也可以用 ∫|p′| 并证明它控制需要的 variation；若引用 Kane，必须核对其 Var 定义和两者关系。不要因为符号相似就把两种变差偷换。

## C4. 恰好整数质量个单位节点

所需的有限维引理是：非退化紧区间 I、k≥1、线性泛函 L:Π_k→ℝ，N=L(1)∈ℕ 且 N>0，对非负 p 有 L(p)≥βVar_I(p)，β>1/2，并具有相应严格正性，则存在 x:Fin N→I，使

\[
\sum_{i<N}p(x_i)=L(p)\quad(\deg p\le k).
\]

常数 moment 由节点数保证，其余 moment 可只对1,…,k的 monomial 证明再线性推广。节点可以重合；不要求代数数、有理数或可有效算出。

**路线 Q1：Kane 的专门版本。** 归一化矩向量位于紧矩曲线 x↦(x,…,x^k) 的凸包，有限维分离反证即可；Carathéodory 给正概率表示。对线性遍历路径，Kγ=N sup_(p≥0,p≠0) Var(p)/L(p)≤N/β。Kane Proposition 20 对每个指定整数数目 n>Kγ/2 给 design，取 n=N。若有精确匹配的已编译 Lean 结果可复用；否则只需形式化紧区间多项式版本，不能把整条存在定理改作公理。

**路线 Q2：扩写稿的 quantile/Brouwer 证明。** 下述细节供比较 formalization cost，不要求同时做 Q1、Q2。

令 v(x)=(x,…,x^k)，a*=L(v)/N，C=conv(v(I))。Vandermonde 给 C 的非空内部。对 u≠0 的非负多项式 max_I(u·v)−u·v，reserve 给 supporting-plane 余量至少 βVar(u·v)/N。定义 displacement norm

\[
\|w\|_* =\sup_{u\ne0}|u\cdot w|/\operatorname{Var}_I(u\cdot v),
\]

取1/2<r<β，D={z:‖z−a*‖_*≤r/N} 位于 int C。

对 z∈int C，最小化 H_z(θ)=log∫_Iexp(θ·v(x))dx−θ·z。内点余量、max 附近长度 c/(1+‖θ‖) 的短段给 coercivity；Hessian 是 covariance，非零方向对应非恒定多项式，故严格凸。取得唯一 θ(z) 后，局部 uniform coercivity 加极限点唯一性给其连续性，不一定需要隐函数定理。正 density f_z=exp(θ(z)·v)/∫exp(θ(z)·v) 的 moments 是 z。

令 q_z 是其 CDF 的 inverse，在 mid-quantiles (i+1/2)/N 取节点。需要证明 q_z 的合适联合连续性与 substitution；由 cell-wise midpoint error，

\[
\left\|\frac1N\sum_i v(q_z((i+1/2)/N))-z\right\|_*\le\frac1{2N}.
\]

所以 z↦a*+z−Q_N(z) 是 D 的连续自映射。Brouwer 给 fixed point，于是 Q_N(z)=a*，产生精确 N 个单位节点。这里的辅助正密度不是最后谱的一部分。

Q2 避免一般 design 定理，却引入指数族、连续最小化与 quantile 分析；不能只按纸面字数判断它更便宜。先核对实际 Lean 库，做能暴露主要接口成本的小切片再定路线。已有完整 Brouwer 形式化可检索复用；不强制自己重写 Sperner/triangulation。

对于 Kane 证明中单独的多面体零点步骤，可用径向 Brouwer 简证：P={x:ℓ_i(x)≤1} 有界且0在内部，F在激活面满足ℓ_i(F(x))>0；若无零，T(x)=−F(x)/max_iℓ_i(−F(x)) 是 P 自映射。不动点处实现最大值的面给符号矛盾。它只替换该拓扑步骤，不自动完成指定节点数的其余论证。

## C5. 单标记初值与真空 bounds

固定 a≥100，2≤b<a/100，δ_b=δ_(b,0)，并采用开低带 L_b。令

\[
f_b=-[q^v_a+R\delta_b]_{L_b},\quad
\mu_b=(P_b^{-1}f_b)d\omega,\quad t_b=7-\mathfrak a(\mu_b),
\]

\[
F^{ref}_{a,b}=F_{MWK}+\mathcal C_R(\delta_b+\mu_b+t_b\theta_b).
\]

q^v_a 是 vacuum 的 ordinary numerator；标量 near0 为 O(e)，Rδ_b 为 O(√e)，所以右端在 H_b 且普通可积。μ_b 的 L¹ 属性由实际 inverse 方程得到。低带 cancellation 为 q^v_a+Rδ_b+P_b(P_b^(−1)f_b)=0。阈值账本恰为

\[
-6-1+\mathfrak a(\mu_b)+7-\mathfrak a(\mu_b)=0.
\]

除 δ_b 外仅有密度；真空未动；e<b 无非真空质量。δ_b 在后续始终作为独立 unit atom，不参与 continuum 的减法。没有 θ lattice 基准，θ_b 则仍是连续 threshold anchor；二者名称不能混淆。

真空 denominator-one numerator 为

\[
q^{(1)}_{a,j}(e)=2D_a(e+j)D_a(e-j),\quad
D_a(t)=\cosh(2\pi\sqrt{at})-\cosh(2\pi\sqrt{(a-2)t}).
\]

四项相乘给准确 null subtraction。对 a≥100，

\[
\frac{2\pi^4}{625}(e^2-j^2)e^{8\sqrt{ae}}\le q^{(1)}_{a,j}(e)
\le2e^{4\pi\sqrt{ae}},
\]

\[
|q^v_{a,j}(e)-q^{(1)}_{a,j}(e)|\le Cae\,e^{2\pi\sqrt{ae}},\quad e\ge\max(1,|j|).
\]

source 用 sinh 的两个 lower bounds 与 √(e+j)+√(e−j)≥√(2e)；所有严格常数可以用有理界与已证明的 π bounds，CAS 可以生成证书但不是前提。保留 e²−j² 因子：它在边缘为零，不允许替换成统一正常数。

取 H_a(e)=exp(7√ae)，2π<7<8。inverse 和 anchor bounds 使修正 error≤poly(a,b,e)exp(4π√ab+Cb)。先固定足够大的整数 R₀>3，T=R₀b，则在随后固定 b/a、足够大 a 下，全 e≥T 与全部物理 j 有

\[
|q^{ref}_{a,b,j}(e)-q^{(1)}_{a,j}(e)|\le H_a(e)/2.
\]

|j|≤T 的有限旧行在 e≥T+1 连续密度为正；其负变差总量 N_- 只需算至T+1，满足 log(2+N_-)≤C_N√ab+O(log a)，C_N 先于下一个 cell 尺度固定。所有行的绝对质量到W有 poly(a,b,W)[exp(4π√aW)+exp(4π√ab+Cb)] 上界。高自旋的负边缘仍由后续有限矩处理，不要求参考函数成为正 measure。

## C6. 无循环的常数与整数参数

先固定实际解析估计常数、η=1/100、γ=2πη，2γ<7；再选整数 R₀>3、R≥16R₀ 且 C_N/√R≤1；再选 tail 所需固定整数 K；最后选充分大的固定整数 scaleS=s。定义

\[
M=Rs^2>100,\quad a=Mn,\quad b=n,\quad U=Rn,\quad T=R_0n,
\quad k_{init}=Rsn=\sqrt{aU}.
\]

之后仅让整数 n≥n₀ 增大。b/a=1/M、U/a=1/s²；k_init 是自然数，ρ*≥ηs/√2，B₀/k_init≤6/s，其中B₀=2U+4。初始 logarithmic gain log(ηs/√2) 随s增大，压过固定 C 及 O(1/s)；tail K 的选取只用 U≤a，因此不能依赖后来才选的小 κ=1/M。

Lean 证明每个 existential 常数选择时写清依赖。可以定义记录保存所有已证不等式，再证明该记录非空并选取；不能把“存在一个好参数记录”作为未实例化假设。巨大阈值数值不是必要输出。

## C7. 有限初始长 cell

对 |j|≤T，在连续部分选 [L_j,V]，L_j=max(b,|j|)，V∈[U,U+1]。平方根坐标 x=√(E−|j|) 的上半段长度≥√V/4，且 E≥V/4、E−|j|≥cV，所以其 ordinary x-density≥cV^(−1/2)e^(4√aV)。

对整个 x 区间非负、deg≤k 的 p，S为上半段最大值。Chebyshev 外推给 sup_I p≤C6^kS；积分下界≥c√V(k+1)^(−3)S；导数/Lipschitz 给所需 variation bound。于是

\[
L_{j,V}(p)\ge S[c(k+1)^{-3}e^{4\sqrt{aV}}-CN_-6^k].
\]

k=k_init，R 的选择使负项对数≤(1+log6)k+O(log a)，正项≥4k−O(log a)。获得所有 V 和初始行一致的正性及

\[
L_{j,V}(p)\ge\beta_a\operatorname{Var}(p),\quad
\beta_a\ge c(k+1)^{-6}e^{(4-\log6)k}\to\infty.
\]

[U,U+1] 的连续质量严格正且超过一，积分端点函数连续，因此可选 V_j 使整段质量 N_j 为正整数。C4 给恰好 N_j 个 unit nodes。只需 Classical.choose 合格端点和节点；不用唯一端点或 lexicographic minimality。

令 ν_j=Q_j−μ_ref,j|_[L_j,V_j]。必须使用

\[
\|\nu_j\|_{TV}\le N_j+|\mu_{ref,j}|([L_j,V_j])\le2|\mu_{ref,j}|([L_j,V_j]),
\]

不可写成2N_j，因为原测度可带符号。共同截断B₀=2U+4让全部初始修正只改变各自的 cell，marker 和其他初始 cell 不变。

C2 的初始 bound除以 H，得到每项≤‖ν_j‖ poly(a,B₀)e^(CB₀)ρ*^(−k)。log‖ν_j‖≤Ck+CU+O(log a)。选s足够大、再选n₀后，总共O(a)项的 exterior error≤H/8。所有剩余未处理连续区域位于e≥T。

## C8. 无穷高能 tail 的统一 moment lemma

假设当前未处理连续谱满足 |q_current−q1|≤H。在任意自旋j、L≥T、|j|≤L、V−L∈[1/2,1]上，平方根坐标区间长度d满足

\[
\frac1{4\sqrt{L+1}}\le d\le1,\qquad
\frac{d\mu^x_j}{dx}=\frac{2q_j(|j|+x^2)}{\sqrt{x^2+2|j|}}.
\]

因此包括spin opening x=0的 lower bound为

\[
f(x)\ge c\sqrt L\,x^2e^{8\sqrt{aL}}
-CL^{-1/2}e^{7\sqrt{a(L+1)}}.
\]

由C3，

\[
L(p)\ge\frac1{\sqrt{L+1}}
\left[\frac{c e^{8\sqrt{aL}}}{(k+1)^6}-C e^{7\sqrt{a(L+1)}}\right]\int_Ip.
\]

整数层m≤L<m+1统一使用k_m=K(a+m+1)。有K(a+L)≤k_m及k_m+1≤2(K+1)(a+L)。L≥10时8√aL−7√a(L+1)≥(1/2)√aL，而

\[
\frac d{dL}[(1/2)\sqrt{aL}-6\log(a+L)]
=\frac{\sqrt a}{4\sqrt L}-\frac6{a+L}>0\quad(a>12).
\]

于是固定M后，一个n₀同时覆盖全部L≥(R₀/M)a、全部层及自旋。得到严格正性和

\[
\beta_{a,L}\ge\frac{c e^{8\sqrt{aL}}}{(L+1)(k_m+1)^{12}},\qquad
\inf_{L\ge T}\beta_{a,L}\to\infty.
\]

最后一步可用a+L≤C_M L及e^(8√aL)/L^13最终递增。不能先固定j或限制L=O(a)再称其统一。

末半能量区间[L+1/2,L+1]中E−|j|≥1/2，密度实际为正且mass>1。由端点连续性选V使整段质量是正整数，然后C4给unit nodes，残差仍匹配0…k_m阶矩，log(2+‖ν‖TV)≤C(a+L)。

固定整数截断B_m=U+m+4，V<m+2<B_m≤a+L+4。完整repair exterior error除以H后≤exp(C(a+m+1)−k_m log2)。选固定K足够大，使该值不超过

\[
\epsilon_m=\frac1{512(2m+1)(m+1)(m+2)}.
\]

其log inverse只是O(log(m+2))，因而与线性k_m相容。所有quantitative bounds同时适用于每个执行槽位，而非预先固定的有限数量cell。

## C9. 整数层与固定有限槽位的递归

初始化front(j)：|j|≤T取V_j，其他取|j|。从自然数层m=T开始，每层按整数顺序j=−m,…,m，每行安排两个槽位。检查该行当前L：若L≥m+1则跳过（零修正，零新节点）；否则按C8选cell、节点与ν，仅做

\[
F_{new}=F_{old}+D_{B_m}(\nu),\qquad front(j):=V.
\]

不要再额外添加一次ν；完整模修正本身的low output就是该替换。每层预先有4m+2个槽位，可以用finite fold而无需在无限自旋上求min。

需要作为状态不变量落实的性质：

* 层开始front(j)≥max(m,|j|)；执行槽位时m≤L<m+1；每次前进≥1/2，所以两槽之后该行≥m+1；|j|>m的行未动且本来≥m+1。下一层的同一不变量成立。
* 已有原子全部单独记录。旧tail和当前层的新原子低于m+2，初始原子≤U+1，marker=b，均低于B_m。低带完整输出仅为当前ν，而ν只减continuum，因此旧原子完全保留。
* 密度在已处理区域为零；|q_current−q1|≤H只施加到未处理区域，不能要求最终纯原子谱继续具有这个点态density比较。
* 原子support、integer spin、单位质量、阈值零、完整vacuum和modularity随每步保持。front只是调度工具，不等于模完成的截断高度。

预算是精确望远镜：

\[
(4m+2)\epsilon_m=\frac1{256}
\left(\frac1{m+1}-\frac1{m+2}\right).
\]

有限层求和后取极限，总误差≤1/[256(T+1)]≤1/256。加reference的H/2和初始H/8仍小于H，闭合C8的前提。整个因果链是finite-stage induction，不是先假定无穷谱存在。

## C10. 热收敛、局部稳定及最终Z

定义正比较measure

\[
d\Lambda_{a,j}=(q^{(1)}_{a,j}+H_a)\mathbf1_{e\ge\max(T,|j|)}d\omega_j.
\]

对每个固定a和t>0，∑j∫e^(−te)dΛ<∞。可用completing-square将exp(C√ae)吸入exp(te/2)，再按能量单元求和；或用e=|j|cosh u和Gaussian界求每个j的边缘积分。选择最少新special-function依赖的证明。

每个tail cell宽≤1，其正unit measure Q质量等于原signed mass，≤原TV；节点留在同一cell。因此

\[
\|Q-\mu_{current}|_I\|_t
\le(1+e^t)\int_Ie^{-tE}d\Lambda_{a,j},\quad
\|\sigma\|_t=\sum_j\int e^{-tE}d|\sigma_j|.
\]

每行cell内部不重叠，共享端点对continuum无质量。直接残差的热TV可和；外部完整输出由ε_m H dω及slot count同样可和；初始有限修正也各有有限热TV。求和对象必须是完整D_B(ν)，不是无限裸seed、单独的rank-one常数或单独的振荡密度。

层m结束时所有front≥m+1，因此固定能量窗口有限层后永久原子化。最终索引可取marker+finite initial blocks+∑_(m≥T)∑_(slot<4m+2)Fin N_(m,slot)，skip对应N=0。每个节点有限能量、整数spin、质量1。不要求迭代时构建全空间的坐标商。

证明节点measure的变换等于完整modular-function极限。热TV收敛给每个τ的绝对收敛及所需紧集一致收敛；逐点在τ、Sτ、Tτ取极限已足以保留S/T。不要额外要求高阶导数收敛。

由eta无零和模变换，Z=F/(√y|η|²)满足题面。support E≥|J|、E≥b给h=(a+E+J)/2≥a/2、h̄=(a+E−J)/2≥a/2；vacuum模块不变；节点重排给互异权重对及正整数重数；任意有限D下有限节点；全部y>0热收敛。

marker(b,0)始终存在，所以Δ₁=a+b=(M+1)n。最后用statement.md的严格裕量等式与无界c_n否定统一Conjecture D。务必把此最后实例化与所有admissibility proofs接到同一个最终定义，不能一份Z证明modularity、另一份Z证明positive spectrum却缺少相等性。

## C11. 工作拆分建议而非固定施工顺序

可独立开发的自然块是：faithful statement与node regrouping；poly/variation/propagation；指定质量节点；整数slot recursion与telescoping；热函数极限；canonical/arithmetic；spatial positivity；inverse与anchor；actual reference与全局参数选择。模块名、文件数、开发顺序由执行者按真实库和依赖调整。

先共享每个边界所需的完整签名，后续实现可改写；关键路径上缺少的analysis不得无限期推迟。优先复用已经证明的弱结论，不同时形式化强/弱bound、两套求积、两套inverse及两套调度。另一方面，经过局部比较确定更便宜的路线后，不必继续寻找“绝对不可改进”的版本才开始Lean。
