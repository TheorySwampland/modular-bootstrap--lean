# BTZ 熵证明架构

Lake 包 `modular_bootstrap` 包含 `GapFamily` 与 `BTZEntropy` 两个库。`GapFamily` 交付两类精确 gap 谱族；`BTZEntropy` 依赖其数学基础，交付固定 gap 谱族的平滑 BTZ 熵展开。两库共用 Lean 工具链、mathlib、vendor 和编译缓存。

## 参数

所有谱族使用实参数 `a : ℝ`，`gapFamilyCharge a = 12 * a + 1`。门槛以 `a₀ : ℝ` 表示，覆盖全部 `a ≥ a₀`。谱选择接口、计数误差与最终展开均使用同一实参数，避免在构造和渐近层之间改变参数域。单元序号、矩阶和 descendant 层数保持自然数。

## 文件

| 文件或目录 | 职责 |
| --- | --- |
| `output/GapFamily/GapFamilyContract.lean`、`output/GapFamily/GapFamilyLimit.lean` | 两族的实参数量词、精确 gap 和极限 |
| `output/GapFamily/Construction/ProportionalSpectrum.lean`、`output/GapFamily/Construction/FixedGapSpectrum.lean` | 正比例 gap 与固定 gap 两类实际谱族 |
| `output/BTZEntropy/Observable.lean`、`output/BTZEntropy/Kernel.lean` | 真实非空平滑核、完整态计数与熵 |
| `output/BTZEntropy/Coefficient.lean` | 与离散谱无关的 BTZ 振幅、鞍点和有限阶系数 |
| `output/BTZEntropy/Contract.lean` | 固定 cutoff 谱族、实参数一致余项和熵展开的量词 |
| `output/BTZEntropy/Construction/` | 固定 cutoff 的初始单元、尾部启动、共同构造界和实际选择类 |
| `output/BTZEntropy/Comparison/` | 单元矩逼近、初始包、离散谱、完整整数自旋参考与 BTZ 比较 |
| `output/BTZEntropy/Analytic/` | 参考逆变换、精确 eta 因子、鞍点展开、轮廓余项及取对数 |
| `output/BTZEntropy/SmoothEntropy.lean` | 固定 cutoff 的一致强结论与单个固定 gap 谱族的熵展开 |
| `output/GapFamily.lean`、`output/BTZEntropy.lean` | 两个库的公开入口 |
| `output/Audit/Summary.lean`、`output/Audit/GapFamily.lean`、`output/Audit/BTZEntropy.lean` | 公开陈述、实际类型与公理审计 |

## 构造

两类 gap 谱族的存在性由 `GapFamily` 库交付。平滑 BTZ 熵需要保留更多构造信息：固定 \(B>0\)，对全部 \(\delta\in[0,B)\) 和具有共同界的节点选择建立统一估计。

`output/BTZEntropy/Construction/FixedFamilyData.lean` 保存实际参考 seed、初始化、单元矩、递归和永久谱。`output/BTZEntropy/Construction/FixedBandInitialCell.lean` 与 `output/BTZEntropy/Construction/FixedBandTailData.lean` 给出实参数固定端点启动；`output/BTZEntropy/Construction/FixedFamilyBound.lean` 控制初始包质量；`output/BTZEntropy/Construction/FixedFamilyActual.lean` 提供实际非空的可容许选择类。所有熵比较均作用于这些数据给出的同一个谱。

## 比较

`output/BTZEntropy/Comparison/DiscreteReference.lean` 将有限矩匹配与多项式逼近接入真实递归，`output/BTZEntropy/Comparison/ReferenceLowBandActual.lean` 纳入初始包、低带、后裔和真空贡献，并接到完整整数自旋参考计数。`output/BTZEntropy/Comparison/SpinComparison.lean` 控制非中心自旋像，将它比较到实际 BTZ 平滑计数。误差定义在实参数族上，对固定正能量比紧区间、gap 带和可容许选择统一。

## 鞍点

`output/BTZEntropy/Coefficient.lean` 先以 BTZ 振幅定义系数，`output/BTZEntropy/Analytic/SaddleExpansionUniform.lean` 证明真实积分的每个有限阶一致展开。`output/BTZEntropy/Analytic/SaddleEntropyUniform.lean` 与 `output/BTZEntropy/Analytic/LogComparison.lean` 提供严格正性和取对数控制。`output/BTZEntropy/SmoothEntropy.lean` 将实际谱比较与这些解析结果组合，先交付固定 cutoff 结论，再抽取每个固定 \(\delta\) 的平滑熵谱族。

完整观测量包括左右 descendant 和真空模；精确 cylinder shift 及物理中心荷 \(c=12a+1\) 在参考变换中保留。文件的当前构建与审计状态见 [work/STATE.md](STATE.md)。
