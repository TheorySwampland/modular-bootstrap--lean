ModelID: GPT-6 Astra Pro
Repository: https://github.com/CAMELLYA8000/modular-bootstrap--research--chimingchang
Branch: main

# Conjecture D 的单标记原子反例：完整构造、证明与基础依赖

数学证明稿。采用经典实数及存在性选择；未附 Lean 内核证书。

## 0. 基础依赖与约定

* **[S] 权威题面**：[conjectures.tex，Definition 3.1 与第 5 节](https://github.com/CAMELLYA8000/modular-bootstrap--research--chimingchang/blob/755460af76c93d9468280a52d8010ad09aa78dc6/notes/conjectures/conjectures.tex)。固定提交 `755460af76c93d9468280a52d8010ad09aa78dc6`。
* **[KM] Keller–Maloney**：[Poincaré Series, 3D Gravity and CFT Spectroscopy, arXiv:1407.6008v1](https://arxiv.org/html/1407.6008v1)，§3、§4、Appendix A。使用固定点种子的 canonical 正则化、光滑模不变性和逐个 Fourier 系数／阈值公式；全自旋增长界和有限测度扩张在本文证明。
* **[HX] Huang–Xu**：[The sup-norm bounds for Eisenstein series, arXiv:1508.02799v2](https://arxiv.org/pdf/1508.02799v2)，§2.3，(2.27) 后的非紧 pretrace 展开。先在其收敛范围使用，参数继续在 §2.5 证明。
* **[Xi] Ping Xi**：[An elementary proof of Selberg's identity for Kloosterman sums, arXiv:2306.16929v1](https://arxiv.org/html/2306.16929v1)，(1.1)、§2。使用对所有符号整数成立的有限除数恒等式。
* **[Q] Daniel M. Kane**：[Small Designs for Path Connected Spaces and Path Connected Homogeneous Spaces, arXiv:1112.4900v3](https://arxiv.org/html/1112.4900v3)，§2、§6 Proposition 20。使用满足严格界的每一个指定整数节点数；允许重复节点。

其他基础工具为 Gamma/Beta 积分、Gamma 递推与反射公式、标准 Eisenstein 功能方程及散射系数、Dedekind eta 的非零性和模变换、有限维分离与 Carathéodory、Weierstrass 与有限 Borel 测度的 L² 稠密性、Cauchy 估计及 Banach 代数中的几何级数。全自旋能量核正性、统一指数逆界、阈值补偿和无限整数谱构造均在正文给出。

全文 C 可在不同估计间增大；`poly` 表示固定次数的非负多项式 majorant。除明确注明外，常数只依赖已经固定的参数，不依赖尚待选择的 M、s、n 或未截断的输出自旋。固定 p、λ>0 后，(1+x)^p exp(−λ√x) 在充分大 x 上递减且趋零。参数选择顺序在 §8–10 固定。自然数在实数公式中使用自然嵌入；第 8 节之后 a、b、U、T 和各层的截断高度、矩阶数都是整数。

## 1. 完整题面与反例定理

取每一手征中心荷 `c_L=c_R=c>1`，总中心荷为 `2c`。令

$$
a=\frac{c-1}{12},\qquad \xi=\frac a2,\qquad q=e^{2\pi i\tau},\quad \tau\in\mathbb H.
$$

实指数约定为 `q^r=exp(2πirτ)`。使用 Dedekind eta 函数及 Virasoro 字符

$$
\chi_0^{(c)}(\tau)=\frac{q^{-a/2}(1-q)}{\eta(\tau)},\qquad
\chi_h^{(c)}(\tau)=\frac{q^{h-a/2}}{\eta(\tau)}\quad(h>0).
\tag{1}
$$

`T_c` 的元素具有分解

$$
Z(\tau,\bar\tau)=|\chi_0^{(c)}(\tau)|^2+
\sum_\alpha d_\alpha\chi_{h_\alpha}^{(c)}(\tau)
\overline{\chi_{\bar h_\alpha}^{(c)}(\tau)}.
\tag{2}
$$

真空唯一且重数一；非真空权重对互异，`h_α,h̄_α>0`，`d_α∈ℤ_{>0}`；任意有限 D 以下的权重对有限；每个 `y>0` 满足

$$
\sum_\alpha d_\alpha e^{-2\pi y(h_\alpha+\bar h_\alpha)}<\infty.
\tag{3}
$$

整个上半平面上要求

$$
Z(-1/\tau,-1/\bar\tau)=Z(\tau,\bar\tau),\qquad
Z(\tau+1,\bar\tau+1)=Z(\tau,\bar\tau).
\tag{4}
$$

本构造逐态具有整数自旋 `J=h−h̄`；维度 `Δ=h+h̄` 不要求整数。不假定 parity，不要求 OPE 或高亏格完成。整数自旋和虚轴 crossing 不能代替 (4)。

Pure 子类再要求所有非真空 primary 在每个有限 c、每个自旋上满足

$$
h,\bar h\ge\frac{c-1}{24}=\frac a2.
\tag{5}
$$

置 `E=Δ−a`，则 (5) 等价于 `E≥|J|`。允许等号，真空模块不受此限制；这里不是更强的 `c/24` 阈值。

定义

$$
\Delta_1(Z)=\min_\alpha(h_\alpha+\bar h_\alpha),\qquad
G_{\rm pure}(c)=\sup\bigl(\{0\}\cup\{\Delta_1(Z):Z\in\mathcal T_c^{\rm pure}\}\bigr).
$$

Conjecture D 是

$$
\limsup_{c\to\infty}\frac{G_{\rm pure}(c)}c\le\frac1{12}.
\tag{6}
$$

等价地，对每个 `ε>0`，存在 `C_ε>1`，使每个 `c≥C_ε` 和每个 `Z∈T_c^pure` 都满足 `Δ₁(Z)≤(1/12+ε)c`。空类使用零约定。D 不包含存在性；D-sharp 是包含 D 的另一个合取命题。

**反例定理。** 对下面定义的 canonical Poincaré 完成，存在固定整数 `M>100` 和整数 `n₀`，使每个整数 `n≥n₀` 都有

$$
\boxed{c_n=12Mn+1,\qquad Z_n\in\mathcal T_{c_n}^{\rm pure},\qquad
\Delta_1(Z_n)=(M+1)n.}
\tag{7}
$$

因而 `κ=1/M` 是固定正数，且 `Δ₁/c_n→(M+1)/(12M)>1/12`。下文给出谱族的存在性构造与证明。M 按严格不等式的固定顺序选取；不要求计算其数值或列举全部节点。

## 2. Canonical 基础与实际低带核

### 2.1 归一化与核

记 τ=x+iy，约化配分函数为 `F(τ)=√y|η(τ)|²Z(τ)`。普通谱测度 μ 的变换约定为

$$
\mathcal T\mu(x+iy)=\sqrt y\sum_{j\in\mathbb Z}\int e^{-2\pi yE+2\pi ijx}\,d\mu_j(E).
$$

真空四项单独记录，标量阈值原子的变换是其系数乘 √y。正能量物理锥为 `E≥|J|,E>0,J∈ℤ`。连续谱写为

$$
d\mu_j(e)=q_j(e)d\omega_j(e),\quad
w_0(e)=e,\quad w_j(e)=\sqrt{e^2-j^2}\ (j\ne0),\quad
 d\omega_j(e)=\frac{de}{w_j(e)}.
\tag{8}
$$

非零自旋边缘取可积单边意义。标量 `E=0` 原子单独记账。定义

$$
g_J(E)=\mathbf1_{J=0}\sqrt E,\quad
m_g(\sigma)=\int g\,d\sigma,\quad
\mathfrak a(\sigma)=\sum_J c_J\sigma_J(\mathbb R),
$$

$$
c_0=-1,\qquad c_J=2d(|J|)\ (J\ne0),\qquad
\|\sigma\|_c=\sum_J|c_J|\|\sigma_J\|_{\rm TV}.
\tag{9}
$$

`d(n)` 是正约数个数。`𝔞` 只用于已证明有普通有限质量的输入，不能当作整个 Hilbert 空间上的有界泛函。

取

$$
S(j,J;\ell)=\sum_{\substack{d\bmod\ell\\(d,\ell)=1}}
 e^{2\pi i(jd+Jd^{-1})/\ell},\qquad
Z_{j,J}(z)=\sum_{\ell\ge1}\frac{S(j,J;\ell)}{\ell^{2z}}.
\tag{10}
$$

后者先在绝对收敛半平面定义，`z=1/2` 使用与 Poincaré 完成相同的延拓；`S(j,J;1)=1`。完整诱导 numerator 为

$$
\begin{aligned}
Q_{jJ}(e,E)={}&2\mathbf1_{jJ\ne0}Z_{j,J}(1/2)\\
&+2\sum_{\ell\ge1}\frac{S(j,J;\ell)}\ell
\left[\cos\!\left(\frac{2\pi\sqrt{(E+J)(e+j)}}\ell\right)
\cos\!\left(\frac{2\pi\sqrt{(E-J)(e-j)}}\ell\right)-1\right],\\
R_{jJ}(e,E)={}&Q_{jJ}(e,E)+12g_j(e)g_J(E).
\end{aligned}
\tag{11}
$$

每个 `cos√z` 按偶整函数级数解释。continued central term 包含在内。

### 2.2 Canonical 点种子及核重求和

采用 [KM] §3 (38)–(44) 的解析正则化：

$$
\mathcal P_{E,J}(\tau;s)=\sum_{\gamma\in\Gamma_\infty\backslash\Gamma}
(\operatorname{Im}\gamma\tau)^s
\exp[-2\pi E\operatorname{Im}\gamma\tau+2\pi iJ\operatorname{Re}\gamma\tau],\qquad
\Gamma=PSL(2,\mathbb Z).
\tag{12}
$$

外部使用的结果为：每个固定实数 E、整数 J 的该族在 `s=1/2` 正则，所得函数光滑、全模不变；逐个 Fourier 模由 [KM] (40)–(44) 给出，零阶继续项见 (48)、(53)、(57)、(64)。以下推导不使用该文的真空正性主张或联合 Kloosterman 增长猜测。

在 `Re s>1`，

$$
\mathcal P_{E,J}(\tau;s)-\mathcal P_{0,J}(\tau;s)
=\sum_\gamma y_\gamma^s e^{2\pi iJx_\gamma}(e^{-2\pi E y_\gamma}-1).
\tag{F1}
$$

右边在 `Re s>0`、E 和 τ 的紧集上正常收敛：y_γ 在固定 τ 紧集上有界，括号在小 y_γ 时为 O(y_γ)，而 `∑y_γ^{Re s+1}` 绝对收敛。因此它给出同一 canonical 族的 E 整函数依赖。对实数 E≥0，`|1-e^{-2πEy_γ}|≤2πEy_γ` 给出局部于 τ、s 的 `|P_{E,J}|≤C(1+E)` 界。J 在这一步固定。

对一个 S 变换后的种子，令 `u=√(e+j),v=√(e−j)`。有 `de dj=2uv du dv`、`w=uv`。二维 Gaussian 积分给出

$$
\begin{aligned}
&\sqrt y\int_\mathbb R\int_{|j|}^\infty
\frac{2\cos(2\pi\sqrt{E+J}\sqrt{e+j})\cos(2\pi\sqrt{E-J}\sqrt{e-j})}{\sqrt{e^2-j^2}}
 e^{-2\pi ye+2\pi ixj}\,de\,dj\\
&\hspace{15mm}=\sqrt{\frac y{x^2+y^2}}
\exp\!\left[-\frac{2\pi(Ey+iJx)}{x^2+y^2}\right].
\end{aligned}
\tag{F2}
$$

先对物理实参数计算，再由解析性扩张。模分母 ℓ 使振荡参数除以 ℓ，并产生 1/ℓ；高阶部分先减去零阶再作平移周期化，其平移变量尾部至少按 O(|x|⁻²) 衰减，Fourier 变换合法；周期化产生 S(j,J;ℓ)。能量核中这正是每项减去常数 1，分母和在紧能量集上由 C/ℓ² 控制，故可以重求和，得到 (11) 的高阶部分。

未减常数的零阶按 [KM] 逐模继续：非零 j、J 为 `2Z_{j,J}(1/2)/w_j`；一方为零时非零自旋中央项为零；标量阈值为 `c_Jδ₀`。由此确定 (11) 的全部归一化；全自旋热可和性在下一节证明。

### 2.3 联合算术界

**引理 2.1。** 存在绝对 C，使所有非零整数 j、J 满足

$$
|Z_{j,J}(1/2)|\le C|jJ|.
\tag{16}
$$

**证明。** 使用辅助函数 `A=P_{1,1}(·;1/2)`。由 `|S|≤ℓ`，高阶核对全部物理输出满足 `|Q^{≥1}_{j1}(e,1)|≤C√e`，因为

$$
\sum_{\ell\ge1}\min(1,e/\ell^2)\le C\sqrt e.
$$

标量原点还满足 `Q^{≥1}_{01}(e,1)=O(e)`。这些界先构造所有正温度下光滑可和的高阶部分。将它、直接种子和标量部分从 A 减去，得到光滑周期函数，其第 j 个非零 Fourier 系数为

$$
2Z_{j,1}(1/2)\sqrt y\,\mathsf K(2\pi|j|y),\qquad
\mathsf K(t)=\int_1^\infty\frac{e^{-tv}}{\sqrt{v^2-1}}\,dv>0.
\tag{F3}
$$

置 v=1+u；对 t≥1，上界用 `√(u(u+2))≥√(2u)`，下界只积分 `0≤u≤1/t`，得到

$$
c\,t^{-1/2}e^{-t}\le\mathsf K(t)\le C\,t^{-1/2}e^{-t}.
\tag{F4}
$$

在固定高度 t，周期函数有界，因此 `|Z_{j,1}(1/2)|≤C_t√|j|e^{2πt|j|}`。对希望研究的高度 y，先取 t=y/2，便得到中央项在高度 y 的绝对收敛；导数使用更小的固定 t。这一步先于使用依赖 j 的高度。

完整 Fourier 展开于是给出，一致于 x，

$$
A(x+iY)=2\sqrt Y+O(Y^{-1/2})\quad(Y\to\infty).
$$

标量阈值给出主项，标量密度在原点有界，其余项指数衰减。标准基本域上的光滑性继而给出 `|A(x+iY)|≤C√Y`。将 x+iy、0<y≤1 模约化到基本域，高度不超过 1/y：非平移矩阵给出 `Y=y/|cτ+d|²≤1/(c²y)`；平移不改变高度。故

$$
\sup_x|A(x+iy)|\le Cy^{-1/2}.
\tag{F5}
$$

取 n=|j|、y=1/n。高阶部分的第 j 模绝对值至多

$$
n^{-1/2}\int_n^\infty\frac{C\sqrt e\,e^{-2\pi e/n}}{\sqrt{e^2-n^2}}\,de
=C\int_1^\infty\frac{\sqrt v\,e^{-2\pi v}}{\sqrt{v^2-1}}\,dv,
$$

为绝对常数；直接种子系数至多 n⁻¹/²。由 (F3)、(F5) 和 K(2π)>0，得到 `|Z_{j,1}(1/2)|≤Cn`，覆盖 j 的两种符号。

Selberg 恒等式 [Xi] 给出

$$
S(m,n;c)=\sum_{d\mid(m,n,c)}d\,S(1,mn/d^2;c/d),\qquad
Z_{m,n}(s)=\sum_{d\mid(m,n)}d^{1-2s}Z_{1,mn/d^2}(s).
\tag{F6}
$$

后式先在绝对收敛域求和，再继续。有限和中每项在 s=1/2 正则，故

$$
|Z_{m,n}(1/2)|\le C|mn|\sum_{d\mid(m,n)}d^{-2}\le C\zeta(2)|mn|.
$$

吸收常数得到 (16)。实性由 d↦−d、对称性由 d↦d⁻¹ 得到，并在相同继续下保留。证毕。

因此实际核满足

$$
\boxed{|R_{jJ}(e,E)|\le C\bigl(|jJ|+\sqrt{eE}\bigr)}
\quad(e\ge|j|,\ E\ge|J|,\ e,E>0).
\tag{17}
$$

标量高阶行／列保留 O(e)／O(E)，秩一项则为相应平方根。紧输入的诱导谱具有各正温度的绝对总变差：非零边缘可积，有限能量下只有多项式数量的自旋，输出增长为多项式。

对 B>0，定义开低带、复 Hilbert 空间及压缩算子

$$
\mathcal L_B=\{(E,J):0<E<B,\ J\in\mathbb Z,\ |J|\le E\},\qquad
\mathcal H_B=\bigoplus_{|j|<B}L^2((|j|,B),d\omega_j),
$$

$$
(R_Bf)_j(e)=\sum_{|J|<B}\int_{|J|}^{B}R_{jJ}(e,E)f_J(E)d\omega_J(E),\qquad
P_B=P_{B,H}=I+R_B.
\tag{17a}
$$

H_B 表示同一空间，内积在第一变量反线性；二次型不等式均比较其实部，自伴性保证相应虚部为零。R 对测度 σ 的作用按输入积分定义，记 Rσ；低带原子不作为 Hilbert 元素。由 (17)，R_B 有界、自伴，且不同 B 的压缩相容。标量 E=0 不属于这些空间。

### 2.4 普通有限种子的完成

**定理 2.2。** 设实符号种子 σ 支撑于 `0<E≤B,|J|≤E`，且普通总变差有限；允许有限原子、边缘原子和闭包接触标量原点的可积密度，零点本身无原子。定义

$$
\mathcal P_\sigma(\tau)=\int\mathcal P_{E,J}(\tau;1/2)d\sigma(E,J),\qquad
\mathcal C_R(\sigma)=\mathcal P_\sigma+\frac{12m_g(\sigma)}{\sqrt2}.
\tag{13}
$$

则该函数全模不变，普通谱恰为

$$
\boxed{\sigma+(R\sigma)d\omega+\mathfrak a(\sigma)\delta_0.}
\tag{14}
$$

**证明。** 有界物理能量只容许有限个输入自旋。(F1) 使点种子在输入闭紧区间、τ 紧集上有界连续；σ 的有限变差许可上述积分和模不变性逐点传递。(16)–(17) 及标量原点细化给出各热总变差的紧输入一致上界，普通 Fubini 因而许可将已完成的点种子谱公式积分。直接部分定义为 σ，密度部分用普通 Fubini，阈值按有限质量积分。这里不对 E↦δ_E 作总变差 Banach 空间的 Bochner 积分，也不交换未经正则化的 Poincaré 和。

σ 在零点无原子；有限变差保证其趋近零点的质量趋零，因此这次积分不产生新的零点原子或导数分布。点种子的阈值按 c_J 积分。最后

$$
\sqrt y\int_0^\infty e^{-2\pi ye}e^{-1/2}\,de=1/\sqrt2
$$

说明约化常数正好增加 12g⊗g 的密度，而非零能原子。证毕。

四个真空输入调用同一 canonical 点种子结果：

$$
F_{\rm MWK}=\mathcal P_{-a,0}-\mathcal P_{1-a,1}-\mathcal P_{1-a,-1}+\mathcal P_{2-a,0}.
\tag{15}
$$

其直接项为完整单位真空，阈值为 `−1−2−2−1=−6`；其余普通连续密度记为 `q^v_{a,j}dω_j`。逐模由 (11) 对四个输入继续给出；全自旋热收敛由 §7 的显式 cosh majorant 得到。

### 2.5 自守点对核的空间正性

使用标准非紧 pretrace 定理 [HX, §2.3, (2.27) 后]。置

$$
u(z,w)=\frac{|z-w|^2}{4yy'},\qquad k_s(u)=\frac14(1+u)^{-s},\qquad
\mathcal A_s(z,w)=\sum_{\gamma\in\Gamma}k_s(u(z,\gamma w)).
\tag{F7}
$$

此处首个符号为径向变量 u(z,w)。在 Re s>1，平移方向 Fourier–Laplace 分解给出

$$
\mathcal A_s(z,w)=C_s(y')^s\sum_{J\in\mathbb Z}e^{-2\pi iJx'}
\int_{|J|}^{\infty}(E^2-J^2)^{s-1}e^{-2\pi Ey'}\mathcal P_{E,J}(z;s)\,dE,
\quad C_s=\frac{2^{2s-1}\pi^{2s}}{\Gamma(s)^2}.
\tag{F8}
$$

Poincaré 参数正是 (12) 的 s。常数可由连续 Fourier–Laplace 积分核对：令 u=E+J、v=E−J，Jacobian 为 1/2，两个 Gamma 积分给出

$$
\int_{E>|J|}(E^2-J^2)^{s-1}e^{-2\pi A E+2\pi iXJ}\,dE\,dJ
=\frac{\Gamma(s)^2}{2\pi^{2s}(A^2+X^2)^s}.
\tag{F9}
$$

结合平移核中的 4^{s−1}(yy′)^s 即得 (F8)，特别是 C_{1/2}=1。

[HX] 的径向变量为 |z−w|²/(yy′)，是此处 u 的四倍；在该文记号下使用 (1/4)(1+u_HX/4)^(−s)。直接在基点 i 先积分 x、再对 y 用 Beta 积分，得到 Selberg 乘子

$$
h_s(r)=\pi\frac{\Gamma(s-1/2+ir)\Gamma(s-1/2-ir)}{\Gamma(s)^2}.
\tag{F10}
$$

采用双曲测度 dμ=dxdy/y²，标准基本域体积为 π/3，归一化常数特征函数为 √(3/π)。Eisenstein 系列的约定是

$$
\mathcal E(z,s)=\mathcal P_{0,0}(z;s),\qquad
\mathcal E(z,s)=y^s+\varphi(s)y^{1-s}+\text{非零 Fourier 模},
$$

$$
\varphi(s)=\frac{\xi(2s-1)}{\xi(2s)},\qquad
\xi(t)=\pi^{-t/2}\Gamma(t/2)\zeta(t).
$$

常数谱贡献为 `h_s(i/2)·3/π=3/(s−1)`，在 s=1/2 为 −6；非恒定实谱参数在极限有

$$
h_{1/2}(r)=|\Gamma(ir)|^2=\frac\pi{r\sinh\pi r}>0\quad(r\ne0).
\tag{F11}
$$

可以用几何估计排除 complementary cusp 谱。设标准基本域为 F，S={|x|≤1/2,y≥√3/2}。反演将 S\F 单射送入 F：像仍满足 |x|≤1/2，且模长至少一。Dirichlet 能量的共形不变性给出 D_S(f)≤2D_F(f)。Cusp 特征函数在每一高度水平平均为零，圆上 Poincaré 不等式给出

$$
2\lambda\|f\|_{L^2(F,d\mu)}^2
\ge4\pi^2\int_S|f|^2dxdy
\ge3\pi^2\|f\|_{L^2(F,d\mu)}^2.
\tag{F12}
$$

故 cusp 特征值至少为 3π²/2>1/4。非恒定 residual 谱也不存在：φ(s) 在 (1/2,1) 无极点，分母处于 zeta 的无零点绝对收敛域。

对实 s>1/2，所有非恒定乘子非负。下面控制参数继续。Gamma 递推与反射给出

$$
h_3(r)=\frac{\pi^2}{4}\frac{(r^2+1/4)(r^2+9/4)}{\cosh\pi r}.
\tag{F10a}
$$

其对角谱和是绝对收敛的 A_3(z,z)，在空间紧集上有界。令 x=s−1/2。对 0≤Re x≤1 的紧参数集，Beta 积分与 Gamma 递推给出

$$
\frac{\Gamma(x+ir)}{\Gamma(5/2+ir)}
=\frac{B(x+1+ir,3/2-x)}{(x+ir)\Gamma(3/2-x)}.
\tag{F10b}
$$

Beta 积分绝对值由正实指数积分控制，分母 Gamma 在所用紧集非零。因此 |r| 足够大时，`|h_s(r)|≤Ch_3(r)/(1+r²)`，一致于接近目标的 s；交叉空间点用 Cauchy–Schwarz。这也在 Re s>1 的重叠域验证 pretrace 所需的解析条带与衰减条件。由参数恒等式和高谱尾正常收敛，去掉常数项后得到 Re s>1/2 中的同一继续。

连续谱 r=0 由标准功能方程和 φ(1/2)=−1 控制：`E(z,1/2+ir)=O(r)`，一致于 z 的紧集，而 `h_{1/2+ε}(r)≤C/(ε²+r²)`。两个 Eisenstein 因子的乘积为 O(r²)，故可支配收敛；cusp 谱又与零参数有严格间隔。因此

$$
\boxed{\mathcal B(z,w):=\mathcal A_{1/2}(z,w)+6\text{ 是正定核。}}
\tag{F13}
$$

这里正定指每个有限点集的 Hermitian 矩阵半正定。有限低带的强制性在 §2.8 另证。

### 2.6 有限 Laplace 差分与实际能量核正性

将 (F13) 除以 √(yy′)，仍为正定核。对每个非负整数 k 定义 Fourier 模与有限高度差分

$$
\mathcal L_{j,k}H=\int_0^1e^{-2\pi ijx}
\left[H\!\left(x+i\frac{k+1}{2\pi}\right)
-H\!\left(x+i\frac{k+2}{2\pi}\right)\right]dx.
\tag{F14}
$$

对归一化点种子 P/√y，对应的直接能量测试是

$$
f_{j,k}(E)=e^{-(k+1)E}(1-e^{-E}),\qquad E>|j|.
\tag{F15}
$$

先在 Re s>1 把 (F8) 除以 y^s(y′)^s，再在输入变量作该差分。输入积分多出 1−e^{-E}，标量原点权重 E^{2s−2} 因而成为 O(E^{2Re s−1})，在 Re s>0 可积；非零自旋下端也可积。输入无穷远由正指数衰减和 (F1) 的 P_{E,J}=O(1+E) 控制。在无极点的紧参数邻域可用普通支配收敛，得到相同亚纯继续；s=1 的已知常数谱极点按亚纯恒等式处理，不跨越极点使用支配收敛。接近 s=1/2 时得到普通积分的有限极限。

再在输出高度作差分。标量阈值 c_Jδ₀ 的归一化 Laplace 值为常数，恰被消去。空间核的 +6 贡献满足

$$
\int_0^\infty g_0(E)e^{-2\pi yE}d\omega_0(E)=\frac1{\sqrt{2y}},
$$

故双边系数正是 12g⊗g。对有限个 j、k 的任意线性组合，正定性在 Fourier 积分和有限差分后保留，可用 Riemann 和及连续性检验。由上述恒等式得到

$$
\mathfrak Q(f):=\sum_j\int|f_j|^2d\omega_j
+\sum_{j,J}\iint\overline{f_j(e)}R_{jJ}(e,E)f_J(E)d\omega_j(e)d\omega_J(E)\ge0
\tag{F16}
$$

于所有有限自旋支持、形如

$$
f_j(E)=e^{-E}(1-e^{-E})p_j(e^{-E})
\tag{F17}
$$

的测试；多项式系数可为复数。

为延拓到全部低带函数，对有限自旋集 S 取

$$
X_S=\bigoplus_{j\in S}L^2\bigl((|j|,\infty),(1+E)^4d\omega_j(E)\bigr).
\tag{F18}
$$

由 (17) 和加权 Cauchy–Schwarz，(F16) 的二次型在 X_S 连续。所需矩只有 ∫|j||f_j|dω_j 和 ∫√E|f_j|dω_j；其对偶加权平方积分有限。标量原点第一项为零，第二项抵消 dE/E 的不可积性。

令 ψ(E)=e^{-E}(1−e^{-E})。测度 ψ²(1+E)^4dω_j 有限：标量原点为 O(E)dE，无穷远有指数衰减。换元 t=e^{-E} 后是闭区间 [0,e^{−|j|}] 的有限 Borel 测度。连续函数的 L² 稠密性和 Weierstrass 给出多项式稠密；乘回处处非零的 ψ 是该 L² 空间到 X_S 的等距满射。故 (F17) 在 X_S 稠密，(F16) 延拓到整个 X_S。

任取 f∈H_b，带外零延拓属于相应 X_S，从而

$$
\boxed{\langle f,P_bf\rangle\ge0.}
\tag{F19}
$$

整个传递控制了逼近尾部，没有假定逆 Laplace 算子连续，也没有未经说明删除阈值。

### 2.7 固定圆盘传播

**引理 2.3。** F 在闭圆盘 |z|≤16384 的邻域全纯，圆盘上 |F|≤A、A>0。令

$$
\delta=\left(\int_{\sqrt2}^{\sqrt3}|F(t)|^2dt\right)^{1/2}.
$$

则

$$
\boxed{\sup_{0\le t\le1}|F(t)|\le100\sqrt{A\delta}.}
\tag{F20}
$$

**证明。** I=[√2,√3] 的长度在 1/4 与 1 之间。次数 N 的复多项式 p 在 I 上的 Chebyshev 系数模至多 2sup_I|p|；I 的仿射坐标将 [0,1] 送入 [−10,1]，所以

$$
\sup_{[0,1]}|p|\le3\,20^N\sup_I|p|.
$$

同一展开给出 `sup_I|p′|≤4(N+1)^3sup_I|p|/|I|`。从最大值点向一侧取长度 |I|/[8(N+1)^3] 的区间，模至少为最大值的一半，故

$$
\sup_I|p|\le12(N+1)^{3/2}\|p\|_{L^2(I)},\qquad
\sup_{[0,1]}|p|\le36\,64^N\|p\|_{L^2(I)}.
\tag{F21}
$$

这里使用 (N+1)^3≤9^N。F 的 N 阶 Taylor 余项在 |z|≤2 上至多 2A·8192^{−N−1}。代入 (F21) 得

$$
\sup_{[0,1]}|F|\le36\,64^N\delta+A\,64^{-N}.
$$

δ=0 时令 N→∞；0<δ≤A 时选 `64^N≤√(A/δ)<64^{N+1}`，得到 (F20)；δ>A 时直接成立。证毕。

### 2.8 统一指数强制性与 Neumann 逆

**定理 2.4。** 存在绝对 C，使每个 b≥1 和 f∈H_b 满足

$$
\boxed{\langle f,P_bf\rangle\ge e^{-Cb}\|f\|^2.}
\tag{F22}
$$

因此 P_b 是有界同构，且

$$
\boxed{\|P_b^{-1}\|\le e^{Cb}.}
\tag{18}
$$

**证明。** (17) 给出 `‖P_B‖≤C(1+B)^3`。向量 u_j(e)=|j|、v_j(e)=√e 的平方 H 范数分别为 O(B³)、O(B²)，乘积核 majorant 的算子范数为多项式。

设 ‖f‖=1、q=⟨f,P_bf⟩≥0，零延拓至 H_{4b}。压缩相容使 q 不变。由 (F19) 及半正定型的 Cauchy–Schwarz，

$$
\|P_{4b}f\|\le Cb^{3/2}\sqrt q.
\tag{F23}
$$

在 b<e<4b 上 f=0，故 P_{4b}f=Rf。对每个 |j|<b，定义

$$
F_j(z)=(Rf)_j(|j|+bz^2),\qquad
G_j(z)=F_j(z)\ (j\ne0),\quad G_0(z)=F_0(z)/z.
\tag{F24}
$$

G_0 在零点可去：标量 Q 是 O(e)，秩一项是 O(√e)，其解析分支为 √b z。由正常余弦和，这些 G_j 在 |z|≤16384 上全纯，且一致满足

$$
\sup|G_j|\le e^{Cb}.
\tag{F25}
$$

具体地，输入 E≤b、复输出 |e±j|≤C_D b，余弦指数至多 C_D b/ℓ；乘积减一保留 C_D bE/ℓ²。对标量输入，E 因子使 H 配对可积；非零输入参考质量至多 log(2b)，自旋数为 O(b)。所有多项式损失吸收入 e^{Cb}，固定圆盘半径只改变 C。

t∈[√2,√3] 对应 e=|j|+bt²∈(b,4b)。非零自旋的 `dω_j=2√b dt/√(bt²+2|j|)` 与 dt 一致可比；标量 G_0=F_0/t 只引入有界因子。因此 (F23) 给出 `‖G_j‖_{L²(I)}≤Cb^{3/2}√q`。用 (F20)，

$$
\sup_{[0,1]}|G_j|\le e^{Cb}q^{1/4}.
\tag{F26}
$$

回到低带，非零行参考质量 arcosh(b/|j|)≤log(2b)，标量平方范数为 2∫₀¹t|G_0(t)|²dt。求和得到 `‖R_bf‖≤e^{Cb}q^{1/4}`。由 f=P_bf−R_bf，在 q≤1 时

$$
1\le Cb^{3/2}\sqrt q+e^{Cb}q^{1/4}\le e^{C'b}q^{1/4},
$$

故 q≥e^{−C''b}；q>1 时也成立。齐次化得到 (F22)。

现在直接在复 Hilbert 空间构造逆。记强制性常数为 `m_b=e^{-C_0b}>0`，取实数 `L_b≥max(1,m_b,‖P_b‖)`，并令

$$
A_b=I-L_b^{-1}P_b,\qquad r_b=1-\frac{m_b}{2L_b},\qquad \frac12\le r_b<1.
\tag{F27}
$$

半正定型的 Cauchy–Schwarz 给出 `‖P_bf‖²≤L_b⟨f,P_bf⟩`。展开平方范数，得到

$$
\begin{aligned}
\|A_bf\|^2
&=\|f\|^2-\frac{2}{L_b}\langle f,P_bf\rangle+\frac{1}{L_b^2}\|P_bf\|^2\\
&\le\left(1-\frac{m_b}{L_b}\right)\|f\|^2
\le r_b^2\|f\|^2.
\end{aligned}
\tag{F28}
$$

最后一步只用 `(1-t/2)²−(1−t)=t²/4≥0`，其中 `t=m_b/L_b∈(0,1]`。所以 `‖A_b‖≤r_b<1`，Banach 代数中的几何级数按算子范数收敛，且

$$
\boxed{P_b^{-1}=L_b^{-1}\sum_{r=0}^{\infty}A_b^r.}
\tag{F29}
$$

左右乘 P_b 都等于恒等算子。若 `f=P_b^{-1}h`，强制性和普通 Cauchy–Schwarz 给出 `m_b‖f‖²≤‖f‖‖h‖`，故 `‖P_b^{-1}‖≤m_b^{-1}=e^{C_0b}`。核为实数，所以 A_b 及其几何级数与复共轭交换，实输入的逆仍为实数。全程无需另做实 Hilbert 逆到复 Hilbert 逆的构造。证毕。

## 3. 普通质量与连续阈值补偿

### 3.1 所需右端的普通质量

令 ν 为支撑于 E≤B 的有限物理符号输入，r_ν=(Rν)|_{L_B}。由 (17)，

$$
\|u\|_H^2\le CB^3,\quad \|v\|_H^2\le CB^2,\quad
\|u\|_{L^1(d\omega)}\le CB^2,\quad
\|v\|_{L^1(d\omega)}\le CB^{3/2},
$$

其中 u_j(e)=|j|、v_j(e)=√e。于是

$$
\|r_\nu\|_H\le CB^{5/2}\|\nu\|_{\rm TV},\quad
\|r_\nu d\omega\|_{\rm TV}\le CB^3\|\nu\|_{\rm TV},\quad
\|(R_Bf)d\omega\|_{\rm TV}\le CB^{7/2}\|f\|_H.
\tag{19}
$$

令 u_ν=P_{B,H}^{−1}r_ν。由 u_ν=r_ν−R_Bu_ν，得到普通有限测度

$$
d\mu_{u_\nu}=u_\nu d\omega,\qquad
\|\mu_{u_\nu}\|_c\le e^{CB}\|\nu\|_{\rm TV}.
\tag{20}
$$

使用 |c_j|≤4√B 并吸收多项式因子。标量 numerator 为 O(√e)，非零边缘有界，故质量可积。输入含边缘原子时，只对平滑列 Rν 求逆。输入位于 E≤C_*B 时同样成立，常数依赖固定 C_*；下节使用 C_*=3。

初始右端若是普通可积密度 f∈H_B，由 `P^{-1}f=f−R_BP^{-1}f` 得到其普通质量。本文只使用这两类右端。

### 3.2 阈值种子

对物理点 p=(E,J)，定义

$$
u_p=P_{B,H}^{-1}(R_{\mathcal L_B,p}),\qquad
\zeta_B(E,J)=c_J-\mathfrak a(u_p d\omega).
\tag{21}
$$

此处 u_p 是上式定义的 Hilbert 向量。普通质量的解析性由 `u_p=R_p−R_Bu_p` 推出：第一项在 L¹ 解析，第二项经有界映射 R_B:H_B→L¹，再在 L¹ 应用 𝔞。

标量输入函数 `F_B(z)=ζ_B(Bz²,0)` 是整函数，秩一分支取 √B z。它满足 F_B(0)=−1，在 |z|≤16384 上有 |F_B(z)|≤e^{CB}。标量 central term 为零；(11) 的高阶和在圆盘内的低输出至多 poly(B)e^{CB}；(18)–(20) 将界传到普通质量。z=0 是输入列的解析极限，不涉及完成物理零能种子。

应用引理 2.3，令 A=e^{CB}、δ=‖F_B‖_{L²([√2,√3])}，得到

$$
1\le100\sqrt{A\delta},\qquad \delta\ge\frac1{10^4A}.
\tag{22}
$$

因此

$$
I_B=\int_{2B}^{3B}\zeta_B(E,0)^2\frac{dE}{E}\ge e^{-CB}>0.
\tag{23}
$$

定义

$$
d\psi_B=\mathbf1_{J=0}\mathbf1_{[2B,3B]}(E)
\frac{\zeta_B(E,0)}{I_B}\frac{dE}{E},\qquad
v_B=P_{B,H}^{-1}[(R\psi_B)|_{\mathcal L_B}],\qquad
\theta_B=\psi_B-v_Bd\omega.
\tag{24}
$$

普通 Fubini 和 (21) 给出

$$
\boxed{\mathfrak a(\theta_B)=1,\qquad
[\theta_B+(R\theta_B)d\omega]|_{\mathcal L_B}=0.}
\tag{25}
$$

(19)–(23) 还给出 ‖θ_B‖_c、半能量变差矩和 ψ_B numerator 的统一 e^{CB} 界。θ_B 无原子，允许带符号；外部完整输出包含 [2B,3B] 上的直接 ψ_B。

## 4. 精确区间修正与 Taylor 误差

固定自旋 J。令有限物理符号测度 ν 支撑在 [L,V]，L>0、L≥|J|、V<B；在 x=√(E−|J|) 坐标中消去 0,…,k 阶矩，k≥1。于是 𝔞(ν)=0 且 m_g(ν)=0。令

$$
u=P_{B,H}^{-1}[(R\nu)|_{\mathcal L_B}],\qquad
\mu_u=u\,d\omega,\qquad
\sigma_\nu=\nu-\mu_u+\mathfrak a(\mu_u)\theta_B,
$$

$$
\boxed{\mathcal D_B(\nu)=\mathcal C_R(\sigma_\nu).}
\tag{26}
$$

这里 u 是第一式定义的 Hilbert 向量。由 u+R_Bu=R_Bν，低带输出恰为 ν；阈值为 `0−𝔞(μ_u)+𝔞(μ_u)=0`。真空不变，e>B 仅有连续谱，包含直接项 𝔞(μ_u)ψ_B。

### 4.1 消矩 Taylor 引理

ν 在 I=[m−d/2,m+d/2] 上消去 0,…,k 阶矩；F 在闭圆盘 |z−m|≤r 的邻域解析且 |F|≤A；令 θ=d/(2r)<1。则

$$
\boxed{\left|\int F\,d\nu\right|
\le\|\nu\|_{\rm TV}\,A\frac{\theta^{k+1}}{1-\theta}.}
\tag{27}
$$

由 Cauchy 系数界和几何级数得到 Taylor 余项界；前 k 阶多项式积分为零。ν 不必为正。

### 4.2 完整外部响应

对 e>B，记 θ_B 的完整外部 numerator 为

$$
A_B(j,e)=(R\theta_B)_j(e)+\mathbf1_{j=0}\mathbf1_{[2B,3B]}(e)\frac{\zeta_B(e,0)}{I_B}.
$$

对 E=|J|+x²，令 u_E=P_{B,H}^{−1}(R_{L_B,(E,J)})。完整外部响应核为

$$
\mathcal K_{B,jJ}(e,x)=R_{jJ}(e,E)-(R(u_Ed\omega))_j(e)+\mathfrak a(u_Ed\omega)A_B(j,e),
\tag{27a}
$$

从而 `q_{D_B(ν),j}(e)=∫K_{B,jJ}(e,x)dν^x(x)`，ν^x 为平方根坐标下的像测度。

该核在输入 x 上解析：由 (11) 的列、固定有界逆、普通质量泛函及固定 θ_B 输出组成。对 m=|J|、z=u+iv，

$$
|\operatorname{Im}\sqrt{z^2+2m}|\le|v|;
$$

由 |z²+2m|≤|z|²+2m 即可验证。余弦仍按整函数解释；标量秩一分支为 x。输入圆盘半径 r 引起的输出增长至多 exp(4πr√e)。保留 cos cos−1 整体，由分母平方获得可和 majorant。

先估计低输出解析列，经 (18)–(25) 控制逆和普通阈值泛函，再估计外部诱导部分及直接 ψ_B。由 (27)，对固定整数 p 和绝对常数 C，有以下足够的界。

初始长区间取 r=η√a/2、γ=2πη、ρ=η√a/d_x≥2：

$$
|q_{\mathcal D_B(\nu),j}(e)|
\le C\|\nu\|_{\rm TV}(1+a+B+e)^p\rho^{-k}
\exp\!\left(CB+\gamma\sqrt{aB}+\gamma\sqrt{ae}\right),\quad e>B.
\tag{28}
$$

高能单位尺度区间 1/2≤V−L≤1 满足 d_x≤1；取 r=1，得到

$$
|q_{\mathcal D_B(\nu),j}(e)|
\le C\|\nu\|_{\rm TV}(1+B+e)^p2^{-k}
\exp(CB+C_1\sqrt e),\quad e>B.
\tag{29}
$$

这些界对全部物理输出自旋统一。标量低输出保留 O(e) 和 O(√e) 因子，因此 L²、普通 L¹ 估计均可积；未将 𝔞 作为整个 H 上的有界泛函。直接阈值修正已包含在 A_B 中。

## 5. 带符号有限矩与单位节点

### 5.1 显式多项式界

设 I=[u,u+d]，u≥0、d>0，p 在 I 上非负且次数≤k；令 r=k+1。则

$$
\boxed{\int_Ix^2p(x)dx\ge\frac{d^2}{8192r^6}\int_Ip(x)dx,\qquad
\operatorname{Var}_I(p)\le\frac{64r^6}{d}\int_Ip(x)dx.}
\tag{30}
$$

证明：缩放至 [−1,1]，Chebyshev 系数界及 |T′_m|≤m² 给出 `‖p′‖∞≤4r³‖p‖∞/d`。从最大值点向长度至少 d/2 的一侧走 d/(8r³)，p 至少为最大值的一半，故 `‖p‖∞≤16r³∫p/d`。删去 I 左端长度 d/(64r³)，损失至多总积分的 1/4；剩余 x 至少为该长度，得到第一式。

第二式直接由导数界得到：任意有序分割 `x₀<⋯<x_N` 满足

$$
\sum_{i=1}^N|p(x_i)-p(x_{i-1})|
\le\frac{4r^3\|p\|_\infty}{d}\sum_{i=1}^N(x_i-x_{i-1})
\le4r^3\|p\|_\infty
\le\frac{64r^6}{d}\int_Ip.
\tag{30a}
$$

对分割取上确界即可；不需要计算导数零点、分割单调区间或处理重根。零多项式和常数情形也包含。

若 A,B≥0，且可积实符号密度几乎处处满足 f(x)≥Ax²−B，则

$$
\mathcal L(p)=\int_Ipf\ge\left(\frac{Ad^2}{8192r^6}-B\right)\int_Ip.
\tag{31}
$$

括号严格正时，有限矩泛函严格正，并且

$$
\mathcal L(p)\ge\beta\operatorname{Var}_I(p),\qquad
\beta=\frac d{64r^6}\left(\frac{Ad^2}{8192r^6}-B\right).
\tag{32}
$$

该结论不要求原密度 f 处处非负。

### 5.2 指定质量的单位节点

设 L:Π_k→ℝ 对非零非负多项式严格正，m=L(1)∈ℤ_{>0}，并有 L(p)≥βVar(p)、β>1/2。

归一化矩向量属于紧曲线 x↦(x,…,x^k) 的凸包，否则有限维严格分离给出在 I 非负但 L 值为负的多项式。Carathéodory 给出至多 k+1 点的正概率表示 σ，满足 ∫p dσ=L(p)/m。其权重仅为辅助表示。

对整个区间的线性路径，Kane [Q] Proposition 20 保证每个整数 N>K_γ/2 都有恰好 N 个等权设计节点。这里

$$
K_\gamma=m\sup_{p\ge0,p\ne0}\frac{\operatorname{Var}(p)}{\mathcal L(p)}\le\frac m\beta.
$$

取 N=m，严格不等式成立。乘回质量得到

$$
Q=\sum_{i=1}^{m}\delta_{x_i},\qquad
\int p\,dQ=\mathcal L(p)\quad(\deg p\le k).
\tag{33}
$$

允许重复节点，合并后是正整数重数。Kane 定理作用于正辅助 σ，非原符号测度。

固定一个满足 (33) 的节点组即可。经典选择可以在每个有限递归步骤固定这个组；后续估计对所有符合条件的选择统一，不需要节点对输入测度的连续依赖、可测选择或逐坐标最小化。

## 6. 单标记原子的参考谱

取 2≤b<a/100，预置标量单位原子

$$
\delta_b=\delta_{(E,J)=(b,0)}.
$$

它位于开低带外。令

$$
f_b=-\mathbf1_{\mathcal L_b}\bigl(q^v_a+R_{\cdot0}(\cdot,b)\bigr),\qquad
s_b=P_{b,H}^{-1}f_b,\qquad d\mu_b=s_b\,d\omega,
$$

$$
t_b=7-\mathfrak a(\mu_b),\qquad
\boxed{F^{\rm ref}_{a,b}=F_{\rm MWK}+\mathcal C_R\bigl(\delta_b+\mu_b+t_b\theta_b\bigr).}
\tag{34}
$$

q^v_{a,0}=O(e)，标记原子的 R 列为 O(√e)，故 f_b∈H_b 且普通质量有限；§3 保证 μ_b 满足定理 2.2。辅助种子全部位于物理锥，能量不超过 3b。

低带连续谱精确消去：

$$
q^v_a+R\delta_b+P_{b,H}s_b+t_b\cdot0=0.
\tag{35}
$$

阈值精确消去：

$$
-6+\mathfrak a(\delta_b)+\mathfrak a(\mu_b)+t_b
=-6-1+\mathfrak a(\mu_b)+7-\mathfrak a(\mu_b)=0.
\tag{36}
$$

系数 7 包含标量单位 seed 的 −1 阈值贡献。约化常数由 R 密度记账。

除标记原子外，参考谱所有正能量部分均为密度；真空不变，E<b 无非真空谱。后续仅替换连续部分，保留标记。新节点与标记重合时只增加整数重数。

由 (18)–(25)，

$$
\|\mu_b\|_c+\|\delta_b+\mu_b+t_b\theta_b\|_c
\le\operatorname{poly}(a,b)e^{4\pi\sqrt{ab}+Cb}.
\tag{37}
$$

对 e>b 的密度，包括远处直接 t_bψ_b，

$$
|q^{\rm ref}_{a,b,j}(e)-q^v_{a,j}(e)|
\le\operatorname{poly}(a,b)(1+e)^p e^{4\pi\sqrt{ab}+Cb}.
\tag{38}
$$

参考连续谱允许带符号。标记原子将提供最低维度的达到者。

## 7. 真空主项与统一误差

四个真空输入在模分母一处精确因式分解为

$$
q^{(1)}_{a,j}(e)=2D_a(e+j)D_a(e-j),\qquad
D_a(t)=\cosh(2\pi\sqrt{at})-\cosh(2\pi\sqrt{(a-2)t}).
\tag{39}
$$

对 a≥100，

$$
\frac{2\pi^4}{625}(e^2-j^2)e^{8\sqrt{ae}}
\le q^{(1)}_{a,j}(e)\le2e^{4\pi\sqrt{ae}}.
\tag{40}
$$

核对下界：设 A=π(√a+√(a−2))、B=π(√a−√(a−2))，则 AB=2π²，D_a(t)=2sinh(A√t)sinh(B√t)。对 r≥0，有 sinh r≥(r/100)e^{19r/20}：r≤1 用 sinh r≥r 和 e<3；r≥1 用 sinh r≥e^r/3 及 e^{r/20}≥r/20。另一因子用 sinh r≥r，得到 `D_a(t)≥(π²/25)t exp((19/20)A√t)`。再用 √(e+j)+√(e−j)≥√(2e)。指数系数大于 8 可由 π>31/10、√0.98≥49/50、√2≥7/5 精确检查。边缘因子 e²−j² 始终保留。上界用相反的平方根和不等式。

分母 ℓ≥2 的完整乘积减一，连同 |S|/ℓ≤1 和 (16)，给出

$$
|q^v_{a,j}(e)-q^{(1)}_{a,j}(e)|\le Cae\,e^{2\pi\sqrt{ae}},
\qquad e\ge\max(1,|j|).
\tag{41}
$$

设

$$
H_a(e)=e^{7\sqrt{ae}},\qquad 2\pi<7<8.
\tag{42}
$$

由 (38)、(41) 及 b≤√(ab)/10，可先固定足够大的整数 R₀>3，使随后在固定比例 b/a、充分大 a 下，对全部物理自旋统一有

$$
|q^{\rm ref}_{a,b,j}(e)-q^{(1)}_{a,j}(e)|\le H_a(e)/2,
\qquad e\ge T:=R_0b.
\tag{43}
$$

R₀ 先于最终比例选择。多项式因子用严格指数差吸收；全 e≥T 的一致性由 `(1+e)^p exp(−λ√(ae))` 最终递减保证。

普通绝对连续质量满足

$$
\sum_j|\mu^{\rm ref}_j|([\max(b,|j|),W])
\le\operatorname{poly}(a,b,W)
\left[e^{4\pi\sqrt{aW}}+e^{4\pi\sqrt{ab}+Cb}\right],\quad W\ge b.
\tag{44}
$$

|j|≤T 的有限行在 e≥T+1 上密度为正，由 (40)、(43) 得到。这些行的负变差总量 N_- 因而满足

$$
\log(2+N_-)\le C_N\sqrt{ab}+O(\log a)
\tag{45}
$$

于随后固定的比例序列上，C_N 只依赖 R₀。高自旋负边缘仍由后续有限矩论证处理。

## 8. 整数参数与初始有限行

先固定 η=1/100，γ=2πη，故 2γ<7。取整数 R≥16R₀，并增大至 C_N/√R≤1。尾部整数 K 在 §9 选择，只依赖已固定的分析常数。

随后取足够大的固定整数 s，定义

$$
\boxed{M=Rs^2,\quad a=Mn,\quad b=n,\quad U=Rn,\quad
k_{\rm init}=Rsn=\sqrt{aU}.}
\tag{46}
$$

最后让整数 n→∞。此时 b/a=1/M、U/a=1/s²，初始阶数为整数。s 选到满足 M>100、U+1≤η²a 及下述严格误差不等式。

对每个 |j|≤T，连续初始区间为 [L_j,V]，L_j=max(b,|j|)，V∈[U,U+1]。令 I_j(V) 为对应 x 区间。上半区间长度至少 √V/4，且其中 E≥V/4、E−|j|≥cV。由 (40)、(43)，普通 x 密度在那里至少为 cV⁻¹/²exp(4√(aV))。

对整个 I 上非负、次数≤k 的 p，令 S 为其上半区间最大值。Chebyshev 外推、导数界和 (30a) 的分割估计给出

$$
\sup_Ip\le C6^kS,\quad
\operatorname{Var}_I(p)\le C(k+1)^3 6^kS,\quad
\int_{I_{\rm upper}}p\,dx\ge c\sqrt V(k+1)^{-3}S.
\tag{47}
$$

外推使用上半区间的仿射坐标将全区间送入 [−3,1]。所以符号矩泛函满足

$$
\mathcal L_{j,V}(p)\ge S\left[c(k+1)^{-3}e^{4\sqrt{aV}}-CN_-6^k\right].
\tag{48}
$$

取 (46) 的 k。由 (45) 和 R 的选择，负项对数至多 (1+log6)k+O(log a)，正项至少 4k−O(log a)。故对全部初始行和 V∈[U,U+1] 一致严格正，并有

$$
\mathcal L_{j,V}(p)\ge\beta_a\operatorname{Var}(p),\qquad
\beta_a\ge c(k+1)^{-6}e^{(4-\log6)k}\longrightarrow\infty.
\tag{49}
$$

末端 [U,U+1] 的密度为正且质量超过一，连续端点质量的中间值性质保证存在 V_j 使总质量 m_j 为正整数。固定任意一组这样的端点和整数质量，§5.2 给出恰好 m_j 个单位节点，匹配 0,…,k 阶 x 矩。令

$$
\nu_j=Q_j-\mu^{\rm ref}_j|_{[L_j,V_j]}.
$$

符号测度残差使用

$$
\|\nu_j\|_{\rm TV}\le m_j+|\mu^{\rm ref}_j|([L_j,V_j])
\le2|\mu^{\rm ref}_j|([L_j,V_j]).
\tag{50}
$$

标记原子不在待替换的连续测度中。

初始修正共同使用 B₀=2U+4，每个完整修正低于 B₀ 只改变自己的区间。由 (28) 除以 H，并用 e>B₀、2γ<7，

$$
\sup_{e>B_0,j}\frac{|q_{\mathcal D_{B_0}(\nu_j),j}(e)|}{H_a(e)}
\le\|\nu_j\|_{\rm TV}\operatorname{poly}(a,B_0)e^{CB_0}\rho_*^{-k},
$$

$$
\rho_*\ge\eta\sqrt{a/(U+1)}\ge\eta s/\sqrt2,\qquad
\frac{B_0}{k}\le\frac6s.
\tag{51}
$$

又由 (44)，log‖ν_j‖≤Ck+CU+O(log a)。先取 s 使 log(ηs/√2) 足够大，再取 n 足够大，就使 O(a) 个初始修正的总外部误差不超过 H/8。初始阶段之后，未处理连续区域全部位于 e≥T。

## 9. 尾区间的统一有限矩正性与整数层参数

假设当前未处理连续区域满足

$$
|q_j(e)-q^{(1)}_{a,j}(e)|\le H_a(e).
\tag{52}
$$

对任意自旋 j、L≥T、|j|≤L 和 V−L∈[1/2,1]，令 ℓ=|j|、x=√(E−ℓ)。x 区间长度 d 满足

$$
\frac1{4\sqrt{L+1}}\le d\le1,\qquad
\frac{d\mu^x_j}{dx}=\frac{2q_j(\ell+x^2)}{\sqrt{x^2+2\ell}}.
$$

由 (40)、(52)，包括 x=0 的自旋开启点，有

$$
\frac{d\mu^x_j}{dx}\ge
c\sqrt L\,x^2e^{8\sqrt{aL}}-CL^{-1/2}e^{7\sqrt{a(L+1)}}.
\tag{53}
$$

应用 (30)–(32)，得到

$$
\mathcal L(p)\ge\frac1{\sqrt{L+1}}
\left[\frac{c e^{8\sqrt{aL}}}{(k+1)^6}-Ce^{7\sqrt{a(L+1)}}\right]\int_Ip.
\tag{54}
$$

取固定正整数 K。第 m 个整数能量层处理 m≤L<m+1，其中 m≥T，统一使用自然数矩阶数

$$
\boxed{k_m=K(a+m+1).}
\tag{55}
$$

a=Mn 是整数，因此没有实数取整。每个该层区间满足

$$
K(a+L)\le k_m,\qquad k_m+1\le2(K+1)(a+L).
\tag{55a}
$$

当 L≥10 时，8√(aL)−7√(a(L+1))≥√(aL)/2，且

$$
\frac d{dL}\left(\frac12\sqrt{aL}-6\log(a+L)\right)
=\frac{\sqrt a}{4\sqrt L}-\frac6{a+L}>0\quad(a>12),
\tag{56}
$$

由 a+L≥2√(aL) 得到。固定 R₀、R、K、s 后，区间 L≥T=(R₀/M)a 的左端值趋于无穷；(55a) 因而保证 (54) 对所有层和全部自旋同时严格正。结合 d 的下界及 (32)，有

$$
\mathcal L(p)\ge\beta_{a,L}\operatorname{Var}_I(p),\qquad
\beta_{a,L}\ge\frac{c e^{8\sqrt{aL}}}{(L+1)(k_m+1)^{12}},\qquad
\inf_{\substack{m\ge T\\m\le L<m+1}}\beta_{a,L}\longrightarrow\infty.
\tag{57}
$$

后一结论由 a+L≤C_M L、(55a) 和 e^{8√(aL)}/L¹³ 在该区间最终递增得到。这是同一个中心荷阈值下的全自旋、全能量结论。

末半区间 [L+1/2,L+1] 满足 E−|j|≥1/2；实际密度为正且质量超过一。端点质量连续，故存在 V∈[L+1/2,L+1] 使区间总质量为正整数。固定任意一组这样的端点和质量，§5.2 给出恰好该数量的单位节点，匹配 0,…,k_m 阶矩。对残差 ν=Q−μ_current|_[L,V]，(50) 及 |μ_current|≤(q^(1)+H)dω 给出 log(2+‖ν‖)≤C(a+L)。

同一层所有修正使用固定整数截断

$$
\boxed{B_m=U+m+4.}
\tag{58}
$$

因为 U≤a、m≤L<m+1，有 V<m+2<B_m≤a+L+4。由 (29) 除以 H，在充分大 a 时，全部固定多项式损失吸收入指数，得

$$
\sup_{e>B_m,j}\frac{|q_{\mathcal D_{B_m}(\nu),j}(e)|}{H_a(e)}
\le\exp\bigl(C(a+m+1)-k_m\log2\bigr).
\tag{59}
$$

定义每个执行步骤的预算

$$
\boxed{\epsilon_m=\frac1{512(2m+1)(m+1)(m+2)}.}
\tag{60}
$$

其对数倒数至多是 log1024+3log(m+2)。故可先于 s 选择一次足够大的 K，使 (59) 对每层均不超过 ε_m。K 的选择只使用 U≤a，不依赖最终 κ=1/M。参数顺序为：分析常数和 η；R₀、R、K；s；最后充分大的 n。

## 10. 有限槽位的逐层递归、节点保护和望远镜预算

初始阶段后，为所有自旋定义未处理起点 ℓ_j：当 |j|≤T 时为 V_j，当 |j|>T 时为 |j|。均满足 ℓ_j≥max(T,|j|)。从自然数层 m=T 开始，依次处理 m=T,T+1,…。

**每层的有限操作。** 按整数顺序遍历 j=−m,…,m。对每个 j 依次执行两个槽位。每个槽位检查该行当前起点 L：若 L≥m+1，就不作修改；若 L<m+1，按 §9 选取 [L,V]、单位节点 Q 和残差 ν，仅作一次更新

$$
F_{\rm new}=F_{\rm old}+\mathcal D_{B_m}(\nu),\qquad \ell_j\gets V.
\tag{60a}
$$

其他行的起点保持不变。跳过的槽位记为零修正、零个节点。每层只有 2(2m+1)=4m+2 个槽位，内层递归的长度预先固定。

**层不变量。** 第 m 层开始时，每行起点满足 ℓ_j≥max(m,|j|)。实际执行的槽位因此有 m≤L<m+1，满足 §9 的全部输入条件。每次前进至少 1/2，所以两个槽位足以把这一行推进到 m+1 或更高。|j|>m 的行从未被前面各层处理，起点为 |j|≥m+1。因此第 m 层结束后，对全部 j 都有 ℓ_j≥max(m+1,|j|)。归纳成立。

**节点保护。** 当前层任何新节点满足 E≤V<m+2。较早尾层的节点也低于 m+2；初始节点不超过 U+1，标记为 b。故 B_m=U+m+4 高于所有已放置节点和当前区间终点。(26) 表明低于 B_m 的完整谱差恰为当前 ν；ν 只减去尚未处理的连续部分，不减去任何旧原子。于是所有旧节点、标记及已处理区域都被保护。层内不同槽位不需要按起点大小重新排序。

**预算。** 对每个自然数 m，精确有

$$
(4m+2)\epsilon_m
=\frac1{256(m+1)(m+2)}
=\frac1{256}\left(\frac1{m+1}-\frac1{m+2}\right).
\tag{61a}
$$

因此对任何 N≥T，

$$
\sum_{m=T}^{N}\sum_{\text{第 }m\text{ 层执行槽位}}\epsilon_m
\le\frac1{256}\left(\frac1{T+1}-\frac1{N+2}\right)
\le\frac1{256}.
\tag{61}
$$

这是有限望远镜恒等式，取极限即得全部尾修正可和。基准、初始修正和全部尾修正的总误差比例至多

$$
\frac12+\frac18+\frac1{256}=\frac{161}{256}<1.
$$

所以在每个槽位之后，(52) 在尚未处理的区域归纳成立；已处理区域的连续谱为零，不要求继续满足该点态比较。所有节点选择只需逐槽位的存在性选择，不涉及对连续参数的选择定理。

## 11. 无限极限及题面全部条件

定义正比较测度

$$
d\Lambda_{a,j}(e)=\bigl(q^{(1)}_{a,j}(e)+H_a(e)\bigr)
\mathbf1_{e\ge\max(T,|j|)}d\omega_j(e).
\tag{62}
$$

对固定 a 和每个 t>0，

$$
\sum_j\int e^{-te}d\Lambda_{a,j}(e)<\infty.
\tag{63}
$$

其 numerator 至多按 exp(C√(ae)) 增长；单位能量段中只有 O(e+1) 个自旋；非零自旋边缘逆平方根可积，标量区间远离零。先对单位能量段求和即可证明 (63)。

每个尾区间 I 宽度≤1，Q 节点仍位于 I，且其总质量等于当前符号输入总质量。因此

$$
\|Q-\mu_{\rm current}|_I\|_t
\le(1+e^t)\int_I e^{-tE}d\Lambda_{a,j}(E),\qquad
\|\sigma\|_t=\sum_j\int e^{-tE}d|\sigma_j|(E).
\tag{64}
$$

各行区间内点不重叠，连续测度不计共享端点，所以直接残差的热总变差可求和。外部完整输出受对应 ε_m H dω 控制，由 (61)、(63) 同样可求和。有限初始修正及参考函数也有所有正温度的普通绝对收敛。

所以级数求和的是完整模输出，在每个热总变差范数中绝对收敛；不对未经控制的无限裸种子和使用 Poincaré 算子。

第 m 层结束后，每行起点至少为 m+1，因此所有 E<m+1 的连续谱均已消失，且以后保持不变。每层只产生有限个节点；第 m 层的节点还满足 E≥m。故每个有限能区只遇到有限个层以及有限个初始节点，谱局部有限。

可把最终的单位节点索引直接取为

$$
A_n=\{\star\}\sqcup\operatorname{Fin}(N_{\rm init})
\sqcup\bigsqcup_{r\in\mathbb N}\operatorname{Fin}(N_r),
\tag{64a}
$$

其中 N_r 是第 T+r 层全部槽位产生的节点总数，均为有限自然数。星号对应标记。每个层节点满足 T+r≤E<T+r+2。这是一个显式可数的有限块不交并。

每个 Q 自身的热质量还直接满足

$$
\|Q\|_t\le e^t\int_Ie^{-tE}d\Lambda_{a,j}(E).
\tag{64b}
$$

因为 Q 的节点在 I 内、质量等于符号输入的正整数总质量、区间宽度至多一。同一行各区间内点不重叠，所以 (63) 保证全部尾节点的热质量可和。加上有限初始节点和标记，得到最终原子谱的全温度收敛。局部稳定与完整修正的热总变差收敛保证该原子谱的变换等于 F 的极限。重合坐标的索引纤维有限，合并后重数是正整数。

热收敛给出每个 τ 和上半平面紧集上的绝对一致收敛。有限阶段全模不变，分别在 τ、Sτ、Tτ 取极限，得到极限 F 的精确 S,T 不变性。标准公式

$$
|\eta(\tau+1)|^2=|\eta(\tau)|^2,\qquad
|\eta(-1/\tau)|^2=|\tau|\,|\eta(\tau)|^2,\qquad
\operatorname{Im}(-1/\tau)=y/|\tau|^2
$$

及 eta 在上半平面无零点，保证 `Z=F/(√y|η|²)` 也全模不变。

单位真空始终不变，标量零能阈值始终为零。每个非真空节点满足

$$
E\ge b,\quad E\ge|J|,\qquad
h=\frac{a+E+J}{2}\ge\frac a2>0,\quad
\bar h=\frac{a+E-J}{2}\ge\frac a2>0.
\tag{65}
$$

使用 (64a) 的带重数索引，完整谱函数为

$$
\boxed{Z_n(x+iy)=\frac{e^{2\pi a_n y}|1-e^{2\pi i(x+iy)}|^2+
\sum_{\alpha\in A_n}e^{-2\pi yE_\alpha+2\pi iJ_\alpha x}}{|\eta(x+iy)|^2}.}
\tag{65a}
$$

该级数在每个 y>0 绝对收敛。每个坐标对的索引纤维有限，将相同 (E,J) 合并后就是题面要求的互异权重对与正整数重数；对应非真空项恰好是 (2) 的字符乘积。

标记 (b,0) 始终保留，且所有节点 E≥b，所以

$$
\boxed{\Delta_1=a+b=(M+1)n.}
\tag{66}
$$

最低点总重数可以大于一，但至少包含保留的单位标记；不要求最低 primary 唯一。至此 (1)–(5) 的全部条件均满足。

取固定 ε=1/(24M)，有

$$
\begin{aligned}
\Delta_1-\left(\frac1{12}+\frac1{24M}\right)c_n
&=\frac n2-\frac1{12}-\frac1{24M}\\
&=\frac38+\frac{n-1}{2}+\frac{M-1}{24M}>0\qquad(M,n\ge1).
\end{aligned}
\tag{67}
$$

构造所需 n≥n₀ 保留。因 c_n=12Mn+1→∞，这反驳 D 的统一 ε–C 表述，并且 Δ₁/c_n→(M+1)/(12M)>1/12。

## 12. 定理依赖与形式化分解

依赖链为：固定点种子正则化及逐模公式，经联合算术界得到普通有限种子输出；标准 pretrace 经乘子继续、有限差分与加权稠密性，得到实际低带正性；固定圆盘传播给出统一强制性，(F27)–(F29) 的算子几何级数给出逆；普通质量估计给出连续阈值补偿和精确区间修正；真空指数差、有限矩正性和指定节点数设计给出单位节点；有限槽位的整数层递归、望远镜预算及热收敛完成反例。

可独立形式化的通用模块包括：正定核的有限线性测试、加权 L² 多项式稠密性、固定圆盘定量传播、强制正算子的 Neumann 逆、有限符号测度变换、导数上界到变差上界、指定质量单位节点，以及有限块原子谱的局部稳定极限。

现有 mathlib 的几何级数接口 `IsUnit.one_sub_of_norm_lt_one`、`geom_series_mul_neg`、`summable_geometric_of_norm_lt_one` 可承接 (F29)；变差接口 `LipschitzOnWith.comp_eVariationOn_le` 配合 `eVariationOn_id_Icc` 可承接 (30a)。完整形式化还必须证明本稿各对象满足相应接口的全部条件；上述名称不是外部公理。

第 10 节可表示为外层自然数递归、内层 `Fin (2m+1) × Fin 2` 有限槽位的顺序遍历；同层的 B_m、k_m 固定。对跳过的槽位使用空节点组。第 11 节的 A_n 可用 Unit、Fin 与依赖和类型表示。没有全体整数自旋上取最小值的递归，也不需要节点选择对参数连续或可测。

经典选择只用于固定常数、端点和符合有限矩条件的节点。最终 Lean 端点可以由 (67) 直接否定题面的统一 ε–C 命题；标记给出谱隙达到者。离散性、整数性、全温度收敛、全模不变性和逐态 pure 条件均属于最终定理。

§5.2 只需 [Q] 的紧区间多项式专门情形。其多面体零点步骤可用 Brouwer：若有界 P={x:ℓ_i(x)≤1} 含原点于内部，连续 F 在激活面满足 ℓ_i(F(x))>0，假设 F 无零点，则 m(v)=max_iℓ_i(v)>0 对非零 v 成立。T(x)=−F(x)/m(−F(x)) 是 P 的连续自映射；Brouwer 不动点位于某个激活面，却有 ℓ_i(F(x))=−m(−F(x))<0，矛盾。指定节点数的其余论证仍使用完整 Proposition 20。