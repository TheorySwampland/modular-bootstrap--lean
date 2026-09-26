# BTZ 熵证明架构

同一个 Lake 项目包含独立的 `ConjectureD` 与 `BTZEntropy` 库。Theorem 2.2 由 `ConjectureD` 交付，Proposition 2.3 由 `BTZEntropy` 交付；依赖方向为 `BTZEntropy` 到 `ConjectureD`。两库共用 Lean 工具链、mathlib、vendor 和编译缓存。

## 参数

所有谱族使用实参数 `a : ℝ`，`gapFamilyCharge a = 12 * a + 1`。门槛以 `a₀ : ℝ` 表示，覆盖全部 `a ≥ a₀`。谱选择接口、计数误差与最终展开均使用同一实参数，避免在构造和渐近层之间改变参数域。单元序号、矩阶和 descendant 层数保持自然数。

## 文件

| 文件或目录 | 职责 |
| --- | --- |
| `ConjectureD/GapFamilyContract.lean`、`GapFamilyLimit.lean` | 两族的实参数量词、精确 gap 和极限 |
| `ConjectureD/Construction/ProportionalSpectrum.lean`、`FixedGapSpectrum.lean` | Theorem 2.2 两类实际谱族 |
| `BTZEntropy/Observable.lean`、`Kernel.lean` | 真实非空平滑核、完整态计数与熵 |
| `BTZEntropy/Coefficient.lean` | 与离散谱无关的 BTZ 振幅、鞍点和有限阶系数 |
| `BTZEntropy/Contract.lean` | 固定 cutoff 谱族、实参数一致余项和熵展开的量词 |
| `BTZEntropy/Construction/` | 固定 cutoff 的初始单元、尾部启动、共同构造界和实际选择类 |
| `BTZEntropy/Comparison/` | 单元矩逼近、初始包、离散谱、完整整数自旋参考与 BTZ 比较 |
| `BTZEntropy/Analytic/` | 参考逆变换、精确 eta 因子、鞍点展开、轮廓余项及取对数 |
| `BTZEntropy/SmoothEntropy.lean` | 固定 cutoff 强结论和主 Proposition 2.3 的固定 gap 陈述 |
| `ConjectureD.lean`、`BTZEntropy.lean` | 两个库的公开入口 |
| `Audit.lean`、`GapAudit.lean`、`EntropyAudit.lean` | 公开陈述、实际类型与公理审计 |

## 构造

Theorem 2.2 的存在性可由独立 gap 构造交付。Proposition 2.3 需要保留更多构造信息：固定 \(B>0\)，对全部 \(\delta\in[0,B)\) 和具有共同界的节点选择建立统一估计。

`FixedFamilyData.lean` 保存实际参考 seed、初始化、单元矩、递归和永久谱。`FixedBandInitialCell.lean` 与 `FixedBandTailData.lean` 给出实参数固定端点启动；`FixedFamilyBound.lean` 控制初始包质量；`FixedFamilyActual.lean` 提供实际非空的可容许选择类。所有熵比较均作用于这些数据给出的同一个谱。

## 比较

`DiscreteReference.lean` 将有限矩匹配与多项式逼近接入真实递归，`ReferenceLowBandActual.lean` 纳入初始包、低带、后裔和真空贡献，并接到完整整数自旋参考计数。`SpinComparison.lean` 控制非中心自旋像，将它比较到实际 BTZ 平滑计数。误差定义在实参数族上，对固定正能量比紧区间、gap 带和可容许选择统一。

## 鞍点

`Coefficient.lean` 先以 BTZ 振幅定义系数，`SaddleExpansionUniform.lean` 证明真实积分的每个有限阶一致展开。`SaddleEntropyUniform.lean` 与 `LogComparison.lean` 提供严格正性和取对数控制。`SmoothEntropy.lean` 将实际谱比较与这些解析结果组合，先交付固定 cutoff 结论，再抽取每个固定 \(\delta\) 的主命题谱族。

完整观测量包括左右 descendant 和真空模；精确 cylinder shift 及物理中心荷 \(c=12a+1\) 在参考变换中保留。文件的当前构建与审计状态见 [STATE.md](STATE.md)。
