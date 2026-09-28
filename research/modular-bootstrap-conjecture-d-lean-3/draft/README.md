# 补充证明

本目录保存有独立研究价值的解析结论、构造辅助结果和备选证明。[draft/lean/](lean/lakefile.toml) 是 Lake 包 `spectral_supplement`，库名为 `Supplement`，收录 110 个证明模块；[draft/lean/Supplement.lean](lean/Supplement.lean) 导入全部证明模块。两类 gap 谱族与平滑 BTZ 熵的正式交付为 `output/` 中的 `modular_bootstrap` 包。

## 内容

| 类别 | 模块数 | 用途 | 未纳入 `output/` 的原因 |
| --- | ---: | --- | --- |
| [Eisenstein 分析](lean/Supplement/GapFamily/Analytic/Eisenstein/EisensteinThresholdEquation.lean) | 39 | Fourier 系数与重建、空间导数、Laplace 本征方程和全阶光滑性 | 主证明使用所需的估计和参考输出接口，不需要这套完整的展开及正则性结论。 |
| [Bessel 与算术界](lean/Supplement/GapFamily/Analytic/Bessel/BesselODE.lean) | 9 | 实际积分的 Bessel ODE、导数、光滑性，以及零频 Kloosterman 界 | 提供更细的特殊函数和算术信息，当前谱构造未调用这些强化结论。 |
| [谱算子与椭圆正则性](lean/Supplement/GapFamily/Analytic/Foundation/CompactSelfAdjointPencil.lean) | 19 | 紧 form 谱分解、紧自伴 pencil 的亚纯逆与有限秩极点、Laplacian 核、内区紧性和弱 Hessian | 完整谱描述、极点展开和部分强化算子性质超出了两条主命题实际需要的解算子及正则性接口。 |
| [Cusp、Green 与 Schur 估计](lean/Supplement/GapFamily/Analytic/Cusp/Green/CuspGreenBoundaryIdentity.lean) | 20 | 边界通量、弱导数、阈值源矩、加权 Schur 局部解析评价及一致性 | 最终谱构造无需这些更完整的边界、加权和参数解析结论。 |
| [核与 Poincaré 输出](lean/Supplement/GapFamily/Analytic/Kernel/FullKernelSmoothingMeasure.lean) | 6 | 平滑输出的向量测度与算子界、紧输入解析叠加及实际物理评价 | 属于输出结构的进一步描述；当前定理使用其中所需的具体输出与估计。 |
| [通用构造辅助](lean/Supplement/GapFamily/Construction/RealTailResidualThermal.lean) | 7 | 矩体紧致、通用热可和性、有限状态的显式 Fourier/积分重建、全部尾部 slot 的残差热界及多项式吸收 | 正式构造已有满足目标的具体矩匹配、参考输出和热收敛证明；这些模块提供更通用或更显式的接口。 |
| [BTZ 比较辅助](lean/Supplement/BTZEntropy/Analytic/IntegerReferenceInversionImage.lean) | 3 | 初始包通用界、非中心自旋像的一致抑制、包含全部 descendant 的精确 image contour 恒等式 | 正式证明使用实际谱族界与复轮廓比较，无需这些额外通用界或显式表示。 |
| [积分正性的备选路线](lean/Supplement/Alternative/Kernel/KernelIntegralGramScratch.lean) | 7 | 从积分二次型正性推出测度支撑上的有限 Gram 正性，并应用于 \(s>1\) 的空间 orbit 核 | 提供通用的积分局部化方法及未修正核的结果；正式构造采用针对修正阈值核的点态 Gram 证明。 |

`output/` 按 gap 谱族与平滑 BTZ 熵主结论的实际证明依赖组织。这些补充结论已完成证明，分别用于进一步研究完整 Fourier 结构、算子谱、其他核/测度模型或备选证明方法。简单的导入汇总、可直接由同对象更强正则性降阶得到的包装、已被实参数构造覆盖的专用自然数调度，以及纯接口探针无需收录。

## 构建

从本目录运行：

```sh
cd lean
lake build
```

工程固定 Lean `v4.34.0`，依赖正式项目 `output/` 中的 `modular_bootstrap` 包，mathlib 与其余包版本由 `draft/lean/lake-manifest.json` 锁定。它可复用正式项目的编译结果；本机 `.lake/package-overrides.json` 可复用 [正式项目的共享依赖配置](../output/README.md)。本机配置与缓存不纳入分发。

补充模块使用 `Supplement.GapFamily`、`Supplement.BTZEntropy` 与 `Supplement.Alternative` 三组模块路径；其中 gap 谱族与 BTZ 熵的补充声明分别使用 `GapFamily` 与 `BTZEntropy` 下的数学命名空间。补充模块之间通过 `Supplement.` 前缀导入；正式模块通过 `GapFamily` 或 `BTZEntropy` 前缀导入。正式项目不导入补充工程，补充模块也没有复制正式源码。

复用时可以定向导入所需模块，例如：

```lean
import Supplement.GapFamily.Analytic.Foundation.CompactSelfAdjointPencil
import Supplement.BTZEntropy.Analytic.IntegerReferenceInversionImage
```

2026-09-29，补充工程的 `lake build` 通过，共 5651 个构建任务，覆盖全部 110 个证明模块及聚合入口；正式项目和第三方依赖复用有效缓存。当前状态见 [work/STATE.md](../work/STATE.md)。新增未完成的研究材料应另行说明其缺口，保持与已验证补充模块的区别。
