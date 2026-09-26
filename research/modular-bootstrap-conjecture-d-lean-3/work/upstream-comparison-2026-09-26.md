# Upstream 陈述差异

2026-09-26，按 Owner 要求，将本项目采用的 `c4e141e2159d44db5008f6993bbd9e0cd71212c9` 与当天读取的 upstream/main `9116027bf2876591a0283459e8a1dd0d26270f43` 对照。最新提交时间为 2026-09-26 09:37:11 +08:00。通过远端 `git ls-remote`、独立 bare clone 的提交历史、原始 TeX 差分和正式 Lean 定义核验；本轮没有修改证明或重新构建。

现有形式化仍完成原固定版本。新版两个主声明的主要缺口是：从离散中心荷序列推广到全部充分大的实中心荷。没有发现熵展开公式、能量约定或误差阶数的冲突。

## 主声明

| 项目 | 最新 upstream | 现有 Lean 结论 |
| --- | --- | --- |
| Theorem 2.2 的参数域 | `c=12a+1`，对所有充分大的实数 `a` 成立，两族极限均为实参数极限 | `a_K=100K/31`，族和极限以 `K : ℕ` 索引；没有覆盖序列之间的中心荷 |
| Theorem 2.2 的首能级 | 主定理删除“一个标量 primary”的限制，只要求存在相应 gap 谱族 | 仍证明唯一单位标量首态；这是允许的更特殊选择，与新版存在性结论兼容 |
| Proposition 2.3 的参数域 | 与新版固定 gap 谱族一起，对实数 `a→∞` 给出熵展开 | 最终谱族与一致余项仍以 `K : ℕ` 索引；参考积分和鞍点分析已经支持实参数 |
| 熵公式 | `2πc√(λ/3) − (1/2)log c + C₀ + … + C_P/c^P + O(c^(-P-1))`，所有 `P≥0` | 公式、精度、正能量比紧区间一致性均已证明；有限 `1/12` shift 处理一致 |
| `δ` 和 selector 一致性 | 主命题改写为每个固定 `δ≥0`；较强的固定 `B`、`δ∈[0,B)` 和 selector 一致性仍在 §6 | 已有固定 `B` 的一致结论，可为任意固定 `δ` 选择 `B>δ`；这一改写没有造成额外缺口 |
| 谱类、核及完整态 | 谱类未变；仍为固定宽度、非负、归一化 `C_c^∞` 核，含所有自旋、左右后裔与真空模 | 与现有定义一致；没有新增核偶性或 Fourier 带宽条件 |

来源：[新版主声明](https://github.com/chimingchang/modular-bootstrap/blob/9116027bf2876591a0283459e8a1dd0d26270f43/paper/sections/02-setup.tex#L145)、[§6 的一致性条件](https://github.com/chimingchang/modular-bootstrap/blob/9116027bf2876591a0283459e8a1dd0d26270f43/paper/sections/06-entropy.tex#L15)。正式接口见 [GapFamilyContract.lean](../output/ConjectureD/GapFamilyContract.lean)、[Contract.lean](../output/BTZEntropy/Contract.lean) 和 [SmoothEntropy.lean](../output/BTZEntropy/SmoothEntropy.lean)。离散序列趋于无穷不能直接推出全部实中心荷处的谱存在性。

## 正文加强

新版 §2.4 允许在同一首能量预设有限非空整数自旋集合 `S`，满足 `|J|≤Ê_*`，并指定正整数重数 `d_J`，总数 `∑d_J≤M_*`。不要求 `J` 与 `−J` 配对；`δ=0` 时只能有标量，但重数可以大于一。固定 cutoff 的共同门槛和 §6 熵估计对这些有界首能级数据一致。现有构造固定 `S={0}`、`d₀=1`，未证明这项自由度。

这是正文中的构造与稳定性加强，不能与新版 Theorem 2.2、Proposition 2.3 的存在性主声明混为一谈。若只对齐两个主声明，可先保留单位标量首态并完成实参数推广。来源：[首能级数据](https://github.com/chimingchang/modular-bootstrap/blob/9116027bf2876591a0283459e8a1dd0d26270f43/paper/sections/02-setup.tex#L411)、[统一熵比较](https://github.com/chimingchang/modular-bootstrap/blob/9116027bf2876591a0283459e8a1dd0d26270f43/paper/sections/06-entropy.tex#L178)。

## 系数与附录

新版补入 A、B、C、F 附录并扩展 D。旧版本缺少 Appendix F 的记录仍是正确的版本事实。最新 `C₀` 未变，`C₁` 只是把 `b=π²/3` 代入旧表达式。Appendix F 新列出全部阶的微分算子闭式及对数递推；我们的有限 Taylor–Gaussian 算法已经证明是同一实际振幅与相位的渐近系数，没有发现不一致，但还没有直接对应这一新闭式的 Lean 等价引理。

新版关于整数自旋参考的说明强调比较平滑计数，不要求沿复轮廓的热变换相对误差。现有 [SpinComparison.lean](../output/BTZEntropy/Comparison/SpinComparison.lean) 由复参考恒等式证明计数差的绝对指数界，再转成归一余项；它没有声称完整离散配分函数等于单个 BTZ saddle，因此没有发现这里的冲突。来源：[Appendix F](https://github.com/chimingchang/modular-bootstrap/blob/9116027bf2876591a0283459e8a1dd0d26270f43/paper/appendices/F-spectral-asymptotics.tex#L298)、[系数算子](https://github.com/chimingchang/modular-bootstrap/blob/9116027bf2876591a0283459e8a1dd0d26270f43/paper/appendices/F-spectral-asymptotics.tex#L563)。

## 其他熵结果

* Gaussian 核的延伸在旧版已有提及，新版补齐尾部证明。现有 `SmoothKernel` 要求紧支撑，尚不包含 Gaussian；两个主声明仍使用紧支撑核。
* 新增 §6.3 的正比例 gap 熵：gap 下的真空整数采样因子、gap 附近与初始矩阶取整有关的振荡项、指数超过 BTZ 的能区，以及 `λ>ϑ/12` 时恢复全阶 BTZ 匹配。现有 `BTZEntropy` 没有这些 growing-cutoff 结论。
* 正比例 gap 的非 BTZ 行为不否定已有固定 `B` 结论：固定 `B` 的估计不能直接代入随 `a` 增长的 `B=κa`。
* sharp-window 和 fixed-spin 结果移入 Appendix F，仍不属于现有平滑全自旋最终定理。

来源：[新版 §6.3](https://github.com/chimingchang/modular-bootstrap/blob/9116027bf2876591a0283459e8a1dd0d26270f43/paper/sections/06-entropy.tex#L497)。

## 适配判断

优先完成两族及熵构造的实参数版本，再视目标范围扩展首能级数据。现有证明可大量复用，但不能只把 `K` 改名为 `a`。

* [ProportionalSpectrum.lean](../output/ConjectureD/Construction/ProportionalSpectrum.lean) 和 [FixedGapSpectrum.lean](../output/ConjectureD/Construction/FixedGapSpectrum.lean) 的底层谱组装已接受实参数；比例族的 [ProportionalInitialCell.lean](../output/ConjectureD/Construction/ProportionalInitialCell.lean) 与初始数据门槛仍显式沿 `100K/31` 陈述，需要推广。
* [FixedBandInitialCell.lean](../output/BTZEntropy/Construction/FixedBandInitialCell.lean) 和 [FixedBandTailData.lean](../output/BTZEntropy/Construction/FixedBandTailData.lean) 已有 `∀ᶠ a : ℝ in atTop` 的结果；[FixedFamilyActual.lean](../output/BTZEntropy/Construction/FixedFamilyActual.lean) 随后将其限制到整数索引。因此固定族较接近实参数版本，但 `FixedFamilyDatum`、selector、余项接口与最终组装仍需适配。
* [SaddleEntropy.lean](../output/BTZEntropy/Analytic/SaddleEntropy.lean) 和 [SaddleExpansionUniform.lean](../output/BTZEntropy/Analytic/SaddleExpansionUniform.lean) 的参考全阶展开本来就覆盖实数 `c`，这部分不因本次参数域扩展而失效。

本轮仅作差异审阅，采用版本仍为 `c4e141e`；尚未启动新版范围的证明修改。
