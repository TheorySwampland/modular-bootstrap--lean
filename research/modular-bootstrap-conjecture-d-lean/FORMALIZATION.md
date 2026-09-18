# Astra Ultra 执行与 Lean 工程设计

本文件给执行负责人提供可调整的工程方案。任务目标和边界在 [ENTRY.md](ENTRY.md)；数学路线在 input/。不要求固定智能体人数、固定模型组合、固定文件数或把所有参考路线都实现一遍。

## 1. 真正交付什么

交付可重现的 Lean 工程、题面对应说明、实际最终存在定理与 ¬D、公理审计和构建记录。完整自然语言稿、API 层的条件定理、形式化报价或有限算例都不是终点。局部数学调整与 Lean 实现共同属于执行任务。

可以将 `lean/` 设为本单元独立 Lake 工程，命名空间例如 `ModularBootstrapD`，工程只在本单元内演进。具体名称和布局由执行者确定并在 README 中固定。不要初始化成另一个研究探索单元，也不要覆盖已归档 D 或 C 的文件。

首次安装使用 elan 管理工具链；锁定 Lean 版本、mathlib 和第三方仓库 commit，保留 lakefile 与 lake-manifest。选版本依据所需 API、缓存与第三方库的兼容性，不机械采用本对话里曾出现的版本号。先用真实的目标定义和一两个代表性导入做 compile smoke test，再扩大工程。

## 2. 对象表示先于大规模并行

协调者先确定最小公共接口：上半平面与 S/T；单位节点/谱类/HasGap；参考 measure dω；signed numerator 与 ordinary measure 的转换；有限低带 Hilbert 空间；完整 completion 的函数和谱两种表示；zero-moment residual 的类型。不要为每个 worker 复制一套这些对象。

可选设计原则：

* 原题 Z 在实际 eta/exp/character 上定义；证明 generic kernel/cell lemmas 时可抽象，但实例化层要接回同一个 Z。
* 谱施工使用允许重复的 unit-node blocks。最终合并用有限 fibres，不要求每次修改后都维护全局坐标去重或排序。对层 m 的自旋可用 `Fin (2*m+1)` 映射到整数 i−m，两槽用 `Fin 2`，避免反复证明自定义无穷整数枚举的性质。
* state 分开记录已有原子、剩余 signed density、front 与 invariants。不要把有限阶段 signed continuum 误装成正 Measure。可以用携带不变量的状态和每步存在性，再 Classical.choose 形成非计算性递归；不必计算巨大节点数组。
* ordinary compact seed、有限热倾斜、全正谱分别使用合适类型。查清当前库 SignedMeasure/ComplexMeasure 的有限性前提，勿将总质量无穷的全谱硬塞入全局有限 measure。
* 在密度等式中使用 ae equality，在 marker 和 nodes 中使用 measure/finite-sum equality。相同边界点对 Lebesgue measure 零质量，不代表对 dirac 零质量。
* 将实不等式与复函数值分开。Hermitian quadratic form 必要时通过实部表述；“内积非负”在 Lean 中要有正确的实数对象。实核与 conjugation 相容性单独证明。
* 使用 `HasSum`、`Summable`、`Integrable` 等带条件接口；任何定义为 `tsum` 的函数都不能因默认值恰好简化就被当作收敛了。

接口需有明确 domain、normalization、bounds 的量词、全自旋范围及 endpoint convention。可以在独立 interface 文件中先声明带参数定理；总控维护哪些实现已闭合，不能将未实例化的 assumptions 隐藏在 typeclass 或 scoped instance 中。

## 3. 库复用：先找真实声明，再锁定依赖

允许广泛 web/GitHub 搜索、官方文档与论文阅读。下列只是检索入口和关键词，不是本初始化包已编译通过的依赖：

| 功能 | 起点与搜索词 | 实际验收 |
|---|---|---|
| exp/Gamma/Beta/zeta/eta/上半平面 | [mathlib 文档](https://leanprover-community.github.io/mathlib4_docs/)，`UpperHalfPlane`、`DedekindEta`、`Gamma`、`Beta`、`riemannZeta` | 取到正确域与归一化的定理，不能因目录存在就认为完整 modularity/pretrace 已有 |
| 函数可和、积分、L²与measure | `MeasureTheory.Lp`、finite/complex/signed measure、dominated convergence、Bochner integral、ae | 明确函数或measure层；需要的有界线性映射实际可编译 |
| 正型、算子与逆 | `ContinuousLinearMap`、positive/self-adjoint、`IsUnit.one_sub_of_norm_lt_one`、`summable_geometric_of_norm_lt_one` | Neumann路线或已存在Lax–Milgram任选更低成本者，核对实/复类型 |
| 解析传播 | analytic series、Cauchy、`Polynomial.Chebyshev`、geometric remainder | 固定圆盘上的 quantitative statement，不只 qualitative uniqueness |
| variation | Lipschitz、`eVariationOn`、bounded variation | 核对 ENNReal/real 转换、Kane 的 Var 或 ∫|p′| 的关系 |
| 有限维凸性与fixed point | convex hull、Carathéodory、Vandermonde、Brouwer | 查已有 kernel-checked 项目；如需外部 Brouwer 库，核对完整 transitive imports 和版本 |
| algebraic certificate | `ring`、`norm_num`、`linarith`、`nlinarith`、polynomial identity | CAS输出证明证书；最终由Lean重放，不导入CAS真值 |

已有论文或仓库可以提供 proof idea；只有相同或足够强的实际声明通过当前工具链，才记为可复用。搜不到完整模块不等于整项任务不可做：缩小到所需专门结论、重写证明或选择另一构造，再继续实现。

对于 Q1/Q2、Neumann/Lax–Milgram、weighted L²/smooth compact density 等岔路，先实现最能暴露接口代价的小切片。记录选择依据，保留胜出路线，避免为了“比较充分”把两套基础全部实现。

## 4. 多智能体：公共类型、独立任务、单点集成

截至设计时核对的 [官方 subagent 文档](https://developers.openai.com/codex/multi-agent) 说明，当前 Codex 默认启用 subagent 工作流；Ultra 在适用客户端与账户下可以主动委派有益的并行任务。子智能体各自消耗模型和工具资源，并继承相关运行约束。实际启动时核对当前能力，不把这些说明当作已启动团队的证据。

以任务依赖分工，而非固定职位表。一个有效的初始组合可以包含公共题面/表示负责人、库与底层解析检索、有限维/递归实现、独立语义核对；确定接口后进一步按 foundation、moment、limit 模块拆分。总控同时承担实质实现工作，不只转发任务。

每个 worker 领取一个明确工作包，至少包含：输入定义与版本、要交付的完整 theorem type、许可新增的引理、所属文件、不得改动的公共文件、局部编译命令和需要返回的证据。返回声明名/路径、实际通过的命令、仍依赖的假设和最小剩余问题；不把长工具轨迹填满主线程。

签名未定时并行做只读检索和独立题面核对；签名稳定后并行写互不冲突的模块。共用 lakefile、manifest、核心定义和最终 Audit 由指定协调者管理。其他 agent 不覆盖它们，也不以添加新的隐式假设来使自己的模块编译。

审查者应直接读原题和被审声明，不先接受作者“通过”的标签。重点核对完整类型、实际定义、范围/量词、关键桥接和公理闭包，而不是重复运行同一算例。独立数学发现与完整信息审查分别安排；需要排错时共享完整推导，不人为屏蔽证据。

不需要修改根目录配置来强行启动固定 agent 数。若运行环境没有可调用多智能体工具，明确记录实际限制，按同一接口顺序串行推进；不要伪造 agent 审查。也不要在用户未授权时切换付费模型、增加账户预算或购买服务。

## 5. 先形成可验证增量，再持续闭合关键路径

推荐尽早形成以下增量，次序可并行调整：

1. 固定工程与题面定义；一个审查者完成类型级语义对应。证明单位节点到题面谱的公共转换、坐标pure等价和末端固定裕量。
2. 取得实际基础库/缺口清单，并构建空间核/继续的关键小切片；同时实现poly、moment及整数层预算。不能先把最难分析全部塞到一个以后再做的axiom文件。
3. 闭合canonical输出、正性、coercivity、inverse、anchor、full local repair的真实接口；将抽象construction逐块实例化。
4. 闭合reference、uniform constants、signed cell、层递归、热收敛和actual function=node transform等式；得到完整family与¬D。
5. 对最终提交做题面审查、transitive axiom审查和锁定环境的完整构建，满足ACCEPTANCE后交付。

一般定理和helper可以先以显式参数独立开发。只有它们实际用于最终端点且全部被实例化，才构成完成度；代码行数、模块数量或已通过的有限测试不适合代替进度。

## 6. 成本与上下文

[OpenAI 关于 Astra 提示设计的说明](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra) 建议用短入口按需加载细节，并明确任务的完成边界。本包因此把详细证明留在input里，不要求所有worker每次读取整个项目，也不固定过度细碎的tactic食谱。

保留稳定的公共定义和来源索引，按需传递相关引理与小范围错误，不反复把整部稿件和失败日志发给每个agent。共享经过验证的lemma和库检索结果；维护本地依赖缓存与增量build。公共签名频繁变化带来的重编译和上下文重复要计入选择成本。

Owner给定的94%–98%是token加权的input cache-read命中率乐观情景；缓存写入、未命中输入和全部输出分别计价，推理输出和所有子智能体用量不能遗漏。没有真实usage时标为未知，不从调用次数或最终代码长度伪造账单。历史预算与其他项目输入/输出比仅能作情景参考，不是本工程授权或保证。

用真实完成的代表性模块标定：库定位与环境、一个有限维lemma、一个measure/analytic桥接；记录模型、用量来源、缓存分类、编译/修复次数及实际通过的声明。若需要比较不同模型或改写方案，在相同验收标准下比较完成成本，不能只按单价或生成速度决定。整个任务不因缺少usage接口停止。

## 7. 构建、Git与交接

所有编译直接在当前执行环境。不要借GitHub Actions代算，不创建自动运行证明的workflow。需要TeX阅读时优先源文本；需要复算时Python依赖按仓库约定用uv，CAS辅助结果保留可复现输入。

在明确的工程根提供最短重现命令，例如 `lake build` 与实际Audit模块的 `lake env lean <路径>`。命令以最终文件布局为准并实际运行；不要留下无法执行的占位命令作为成功记录。默认build必须包含最终定理与审计所需模块，不得只编译空umbrella。

本任务可以有临时实验和显式假设接口，但在最终proof closure之外隔离，并准确标明。自然批次提交到main；协调者在提交前更新远端、检查scoped diff、整合他人新提交，不能force push或修改旧证据哈希。清理临时分支/worktree前先确认有用成果已整合。

接近上下文边界时，把新的定义决定、锁定版本、已检查声明、实际命令、首个未闭合lemma和下一条可执行操作写入work/STATE.md及必要的短工作记录。不要让下一session必须重读聊天才能判断状态。不要让此记录膨胀为全部失败史。
