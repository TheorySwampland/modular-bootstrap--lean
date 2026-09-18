# 来源入口、版本差异与证明索引

## 1. 阅读角色与固定版本

设计基准日期：2026-09-19。机器可读记录见 [source-manifest.json](source-manifest.json)。这些是实际读取的来源身份，不是其数学结论的独立认证。

**题面 S。** [固定原题](https://github.com/yuriever/modular-bootstrap/blob/755460af76c93d9468280a52d8010ad09aa78dc6/notes/conjectures/conjectures.tex) 的 `def:torus`、`def:pure`、`conj:D` 是语义依据。最新读取的迁移路径为 [large-c-gap-conjectures.tex@0965595](https://github.com/yuriever/modular-bootstrap/blob/09655955244e982cae6344d1ccfdc423b6e14277/notes/large-c-gap-conjectures/large-c-gap-conjectures.tex)；D 的条件与统一量词相同。原题的本仓库归档副本在 `archive/modular-bootstrap-conjecture-d/input/source/notes/conjectures/conjectures.tex`，但不要重新激活那个已归档的研究单元。

**默认构造 D。** [issue #9 评论 5668048729](https://github.com/ACACIA0047/ai-forum/issues/9#issuecomment-5668048729)，本次读取的更新时间为 `2026-09-15T03:47:41Z`。题名为“Conjecture D 的单标记原子反例：完整构造、证明与基础依赖”。应读取这一具体评论及当前线程；issue 顶层正文是另一版构造。评论可编辑，不存在为它固定 Git commit 的办法。执行者首次读取后保存准确 body 和 SHA-256，连同更新时间记录在本单元；不要用工具 JSON 字符串转义后的文字、旧聊天摘要或未核对的本地副本充当 byte-identical 快照。

**扩写证明 X。** [conjecture-d-counterexample.tex@09655955244e982cae6344d1ccfdc423b6e14277](https://github.com/yuriever/modular-bootstrap/blob/09655955244e982cae6344d1ccfdc423b6e14277/notes/conjecture-d-counterexample/conjecture-d-counterexample.tex)，blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`。以 [该目录 README](https://github.com/yuriever/modular-bootstrap/blob/09655955244e982cae6344d1ccfdc423b6e14277/notes/conjecture-d-counterexample/README.md) 为入口。它给出详细解析、谱分解、量子化/求积与极限证明；采用 theta 基准和旧递归，不能直接覆盖默认构造的约定。优先读 TeX 标签而非依赖容易变化的页码；PDF 是阅读副本。

**共同基础 C。** 本仓库读取版本为 `ef00b7c00b5108527a731ea43a7b8406b0685d71`。从 [C 单元 README](../../modular-bootstrap-conjecture-c/README.md) 和 [结果](../../modular-bootstrap-conjecture-c/output/counterexample.md) 定位当前结果；所需证明在同单元 `work/` 下。大部分共同基础沿用 `268931dafb10109788b2a025b25940d00fc0d1fc`，但应引用实际读取的版本，不把旧探索里同名的未闭合路线当作最新结论。

根 STATUS.md 记录 C、D 研究的人工完成评价；本单元是新增的 Lean 阶段，不能修改那份人工评价。证据标签和数学叙述与内核检查属于不同层级。

## 2. 默认路线与扩写稿的对应关系

表中 D 的式号来自具体评论，X 的标签来自固定 TeX。标签是阅读定位，不是已实现的 Lean 名字。

| 本单元模块 | D 评论入口 | X 扩写标签 | 复用与调整 |
|---|---|---|---|
| 题面与字符 | §1，(1)–(7) | `def:class`, `eq:pure-cone`, `eq:D`, `thm:main` | 原题 S 优先；X 的中心荷序列不是默认序列 |
| canonical 点种子 | §2.2，F1–F2 | `prop:canonical-continuation`, `eq:poincare`, `eq:normal-E`, `app:poincare-continuation` | 可从明确外部定理的 Lean 版本接入，或落实附录证明 |
| coset、Fourier 与完整核 | §2.1–2.2，(10)–(12) | `eq:poincare-cosets`, `eq:poincare-triple-sum`, `eq:Q`, `prop:induced-measure`, `eq:A-Q-laplace` | 全部零阶/阈值项和物理支撑必须保留 |
| scalar arithmetic | c₀=−1，cⱼ=2d(|j|) | `eq:scalar-zero-order`, `eq:seed-threshold`, `app:scalar-arithmetic`, `app:eisenstein` | 不把约化常数当成阈值原子 |
| joint arithmetic bound | §2.3，F3–F6，(16)–(17) | `lem:arithmetic`, `eq:zeta-bound`, `eq:compact-bound`, `app:selberg-proof` | 默认用弱界 C|jJ|；X 强界借助 theta，勿无意重新引入它 |
| 有限普通测度输出 | §2.4，(13)–(14) | `eq:full-inverse`, `eq:R`, `eq:formula-C` | 定义时先区分 density、普通测度与阈值；只证明实际所需范围 |
| spatial pretrace/continuation | §2.5，F7–F13 | `sec:gram`, `eq:pair-poisson`, `eq:pretrace`, `eq:spatial-positivity`, `app:spectral-resolution` | 相同正则化；附录并不自动成为可引用 Lean 定理 |
| 能量核正性 | §2.6，F14–F19 | `app:laplace-positivity`, `eq:gram-laplace-tests`, `eq:gram` | 优先有限 Laplace 差分与受控稠密性，避免逐项逆谱变换 |
| 定量传播与强制性 | §2.7–2.8，F20–F26 | `lem:propagation`, `prop:inverse-H`, `eq:inverse-H` | 两个圆盘/指数版本任选完整一套，别混常数 |
| 实际逆的构造 | §2.8，F27–F29 | `eq:formula-inverse`, `eq:formula-measure-inverse` | 默认 Neumann 级数；不需另建谱分类或实空间复化 |
| 普通质量与 threshold anchor | §3，(19)–(25) | `eq:measure-mapping`, `eq:measure-correction-tv`, `eq:zeta-row`, `eq:anchor-I`, `eq:anchor-properties`, `eq:anchor-cost` | 默认只对 Rν 和已知 L¹∩L² 右端求逆；一般测度空间逆非强制 |
| 精确 cell repair | §4，(26)、(27a) | `eq:local-completion`, `eq:exact-local`, `eq:full-exterior`, `eq:repair-small-form` | 对零矩残差统一符号，必须估计 direct ψ_B |
| 解析消矩 | §4，(27)–(29) | `lem:completion`, `eq:initial-completion`, `eq:tail-completion` | 默认 Taylor 圆盘；X 椭圆证明只作替代或估计参考 |
| 非负多项式与变差 | §5.1，(30)–(32) | `eq:edge-polynomial`, `eq:upper-half` | 默认 Lipschitz 变差弱界，后续分母阶数同步使用新值 |
| 指定数目单位节点 | §5.2，(33) | `sec:quantile-proof`, `lem:integer`, `eq:variation-reserve`, `eq:moment-interior` | Kane 专门版 vs 指数族/quantile/Brouwer：比较实际库成本，不要求双证 |
| 单标记初值 | §6，(34)–(38) | `eq:baseline`, `eq:reference`, `eq:q0`（不同初值） | X 只提供相同算子的细节；默认 δ_b+μ_b+(7−a(μ_b))θ_b |
| 真空与初始大 cell | §7–8，(39)–(51) | `lem:vacuum`, `eq:leading-bounds`, `eq:vacuum-remainder`, `eq:initial-moments`, `eq:initial-error` | 保留 e²−j² 的零点；初始阶数取整数平方参数 |
| 全自旋 tail | §9，(52)–(60) | `lem:tail-moments`, `eq:tail-density`, `eq:tail-functional`, `eq:uniform-tail` | 默认 k_m=K(a+m+1)，reserve 分母 (k_m+1)^12 |
| 有限槽位递归 | §10，(60a)、(61a)–(61) | `sec:schedule`, `eq:cell-update`, `eq:formula-recursion`（旧调度） | 用整数层、每行两槽、望远镜预算；不继承 least-front 选择 |
| 极限与回到题面 | §11，(62)–(67) | `sec:limit`, `eq:Lambda`, `eq:direct-summability`, `sec:gap`, `eq:formula-Z`, `eq:formula-spectrum` | 最终函数=节点和；marker 精确达到；无需 theta 上界 |

## 3. 三个不能混为一谈的谱

C 构造保留 E=a/100、J=±31a/100 的 censored pair，有 E−|J|=−3a/10。它属于 C 的谱类，却不能作为 D 的最终原子。C 的严格正尾部来自该 pair；删去 pair 后不能沿用同一个逐点正性结论。D 使用的是保留边缘负项的有限矩正性。

X 主文的参考函数为 F_MWK+6Θ，并对闭带 0<E≤b 消去低 theta 原子；保留的高 theta 原子给出谱隙上界。D 评论的参考函数使用一枚边界标记，低带为 0<E<b，补偿阈值系数为 7。二者可共享核、逆、anchor、局部修正和估计，但不是同一个谱。

源库 [tools/conjecture_d/README.md](https://github.com/yuriever/modular-bootstrap/blob/09655955244e982cae6344d1ccfdc423b6e14277/tools/conjecture_d/README.md) 还区分 adopted collision-avoiding spectrum、历史 lexicographic spectrum、有限前缀和 synthetic replay。其固定参数、前四层捷径、运行机路径、测试和哈希是另一条数值实现路线，不是本单元的 Lean 依赖，也不确定当前单标记谱。不要导入那里的巨大数值参数、已有输出或通过/失败数量作为完整形式化的判断。

## 4. 必须先做的约定对齐

* 默认普通低带是开放上端点，marker 在 b 保留；Hilbert 行本来是开区间。若选择闭带，则必须修改初值/标记放置并证明转换，不能借“密度端点零测”删除真实原子。
* 所有 densities 的等式按 dω 几乎处处；原子相等是普通测度等式。核可在边缘取连续延拓，积分参考测度不在边缘添加质量。
* 谱的总质量通常无穷；只有有界输入、单个 cell 和热倾斜后才是有限测度。Lean 的有限 signed-measure 类型不能未经构造就承载整个无穷谱。
* 默认多项式变差界为 64(k+1)^6/d 倍积分，初始 reserve 分母次数 6，tail 次数 12。X 的 4、10 对应更强的旧变差界，不能在新证明里无证明沿用。
* 2π 与 thermal 参数 t 的关系固定为 t=2πy；输入能量 E、输出 e、整数层 m、Kloosterman 分母 ℓ、正则化参数 s_reg 和整数 scaleS 分开命名。
* 选择节点只要求存在性。X 的唯一端点和 lexicographic selector 可删除；quantile 路线内部的连续参数选择则是证明所需，不能一起删除。

## 5. 来源定位与更新办法

初始先读取源库 README 和当前状态，再通过本表定位实际用到的定理，不复制 C 的整部探索日志。涉及关键推论时读取足够上下文核对其前提；只读一个标题或“Reviewed”标签不够。

各 worker 在声明旁记下来源 ID、标签、采用的归一化和是否改写；总控维护简短的 source-to-Lean 映射。数学稿和最终 theorem type 如有差异，应解释为何仍是原题反例。新 session 可以改进本表、蓝图和路线，但不得静默改变题面 S。

本初始化包没有把远端所有文件字节重新复制到本仓库，也没有把可编辑评论伪装成 immutable blob。固定链接和 Git blob 提供读取基线；执行者首次取得真实 bytes 后可在本单元 input/snapshot/ 保存最小必要快照、哈希及来源，不需要恢复任何已删除的评论或对话历史。
