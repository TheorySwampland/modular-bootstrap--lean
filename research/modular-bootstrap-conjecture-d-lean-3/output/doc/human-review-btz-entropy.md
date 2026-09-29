# BTZ 熵陈述核验

本文核验同一固定 gap 谱族的平滑 BTZ 熵展开，对应参考论文 [Proposition 2.3](https://github.com/chimingchang/modular-bootstrap/blob/9116027bf2876591a0283459e8a1dd0d26270f43/paper/sections/02-setup.tex)。谱参数是每个充分大的实数 \(a\)，\(c=12a+1\)，观测量和 BTZ 系数采用同版本 §6.1–6.2 及 Appendix F。形式化已完成，最终构建和公理结果见 [output/README.md](../README.md)。

## 公开陈述

库入口为 [output/BTZEntropy.lean](../BTZEntropy.lean)，最终熵定理集中于 [output/BTZEntropy/SmoothEntropy.lean](../BTZEntropy/SmoothEntropy.lean)。`smoothBTZFamily_fixedCutoff` 给出固定 \(B>0\) 的实际构造族；`smoothBTZFamily_exists` 给出非空节点选择类的存在性表述；`smoothBTZEntropy_fixedGap` 对应主命题的固定 gap 谱族，目标谓词为 `FixedGapSmoothEntropyFamilyExists`。

对每个 \(\delta\ge0\)，存在族 \(a\mapsto Z_{a,\delta}\)，在所有充分大的实数 \(a\) 上属于 \(\mathcal U_{12a+1}\) 并具有精确 shifted gap \(\delta\)。公开谓词还对这个同一谱族明确包含 Theorem 2.2(ii) 的两条极限：\(\widehat E_1\to\delta\) 和 \(\widehat E_1/a\to0\)。同一族对每个固定非负归一化紧支撑光滑核 \(\phi\) 都满足以下结论。对于每个 \(P\in\mathbb N\) 及 \(0<L\le U\)，存在 \(C>0\) 和实数 \(A\ge1\)，对所有实数 \(a\ge A\)、\(\lambda\in[L,U]\)，平滑计数严格为正且

\[
\left|S_\phi(\lambda c)-2\pi c\sqrt{\lambda/3}+\frac12\log c
-\sum_{m=0}^{P}\frac{C_{m,\phi}(\lambda)}{c^m}\right|
\le \frac C{c^{P+1}},\qquad c=12a+1.
\]

固定 cutoff 强结论的同一个门槛与误差常数还覆盖全部 \(\delta\in[0,B)\) 和允许类内的节点选择。取一个允许选择及固定 \(B>\delta\) 得到主命题。谱族在 \(\phi,P,L,U\) 之前选择，因此无需为不同核或阶数更换谱。

## 定义

`SmoothKernel` 是非负、积分一、紧支撑的 \(C^\infty\) 实函数，光滑条件为 `ContDiff ℝ ∞`。`standardKernel` 给出归一化 bump 见证。

`smoothCount` 对所有自旋、非真空 primary 的左右 descendant 和真空模计数。非真空 descendant 的分拆包含部件 1；真空的 `vacuumPartitionCount` 排除部件 1。`stateEnergy` 保持精确 cylinder shift：primary 后裔为 \(\Delta+n+\bar n-c/12\)，真空后裔为 \(n+\bar n-c/12\)。`smoothEntropy` 是该计数的自然对数，渐近计数正性作为公开展开条件明确保留。

`UniformRemainder` 先选常数和实数门槛，再量化具体节点选择、\(a\)、gap 和能量比。`UniformSmoothEntropyExpansion` 包含严格正性和每个有限阶的误差；`entropyTruncation` 使用预先给定的 `entropyCoefficient`。

## 系数

`output/BTZEntropy/Coefficient.lean` 以同一核的 \(K_\phi\)、边界引力子因子 \(V\)、振幅 \(A_\phi\) 和相位 \(\lambda\beta+\pi^2/(3\beta)\) 定义有限 Taylor–Gaussian 鞍点算法，再取有限形式对数。系数完全独立于离散谱、gap 和节点选择。

`constantCoefficient` 与 `firstEntropyCoefficient` 给出原文的显式 \(C_0,C_1\)，`entropyCoefficient_one` 连接算法与首阶公式。`output/BTZEntropy/Analytic/SaddleExpansionUniform.lean` 将一般系数接到实际 BTZ 逆 Laplace 积分及一致余项。这一积分使用精确物理中心荷 \(c\)，能量中心严格为 \(E=\lambda c\)。完整系数定义见 [output/BTZEntropy/Coefficient.lean](../BTZEntropy/Coefficient.lean)，其实际鞍点识别见 [output/BTZEntropy/Analytic/SaddleExpansionUniform.lean](../BTZEntropy/Analytic/SaddleExpansionUniform.lean)。

此处形式化的是主命题指定的实际 BTZ 鞍点展开。Appendix F 的闭式微分算子及其通用系数递推没有另行给出 Lean 等式；全阶系数的识别依据是上述实际积分的全阶一致展开。

## 证明连接

| 阶段 | 主要文件 | 数学内容 |
| --- | --- | --- |
| 实际族 | `output/BTZEntropy/Construction/FixedFamilyActual.lean` | 全部充分大实参数的非空选择类、精确 gap 与共同界 |
| 有限稳定化与矩 | `output/BTZEntropy/Construction/FixedFamilyData.lean` | 同一永久谱的实际递归、局部矩和保护性质 |
| 离散比较 | `output/BTZEntropy/Comparison/DiscreteReference.lean` | 单元矩匹配与任意有限阶光滑逼近 |
| 完整参考 | `output/BTZEntropy/Comparison/ReferenceLowBandActual.lean` | 初始包、低带、descendant 和真空贡献 |
| 自旋比较 | `output/BTZEntropy/Comparison/SpinComparison.lean` | 完整整数参考到 BTZ 计数的任意逆幂估计 |
| 真实积分 | `output/BTZEntropy/Analytic/ReferenceInversion.lean`、`output/BTZEntropy/Analytic/ReferenceAssembly.lean` | 参考逆变换和精确 eta/cylinder 因子 |
| 鞍点与熵 | `output/BTZEntropy/Analytic/SaddleExpansionUniform.lean`、`output/BTZEntropy/Analytic/SaddleEntropyUniform.lean`、`output/BTZEntropy/Analytic/LogComparison.lean` | 全阶一致展开、严格正性及对数余项 |
| 主命题 | `output/BTZEntropy/SmoothEntropy.lean` | 实际谱、指定系数和固定 gap 量词的组合 |

## 验证

从 Lake 项目根目录（`output/`）依次运行：

```sh
lake build BTZEntropy
lake build BTZEntropy.Comparison.ReferenceMassDescendant
lake env lean Audit/BTZEntropy.lean
```

默认 `lake build` 构建两个库；熵审计另需上述辅助模块。2026-09-29，Lean `v4.35.0-rc3` 下两个正式库及熵审计辅助模块构建通过，BTZ 熵审计入口成功执行。审计覆盖直接固定 gap 终点、固定 cutoff 强结论、真实非空核以及实际谱构造和比较接口。最终定理仅依赖 `propext`、`Classical.choice`、`Quot.sound`；没有 `sorry` 或额外 CAS 公理。完整记录见 [output/README.md](../README.md)。
