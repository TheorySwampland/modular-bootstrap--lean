# Theorem 2.2 陈述核验

本项目的目标是参考论文 [Theorem 2.2](https://github.com/chimingchang/modular-bootstrap/blob/9116027bf2876591a0283459e8a1dd0d26270f43/paper/sections/02-setup.tex)，覆盖每个充分大的实参数 \(a\)，中心荷为 \(c=12a+1\)。形式化已完成，构建与公理结果登记于 [项目说明](README.md)。本文件供 Owner 核对完整数学含义。

## 公开陈述

公开入口为 [ConjectureD.lean](ConjectureD.lean) 和 [GapFamily.lean](ConjectureD/GapFamily.lean)。`gap_families` 合并 `proportionalGapFamilyExists` 与 `fixedGapFamilyExists`。详细类型位于 [GapFamilyContract.lean](ConjectureD/GapFamilyContract.lean)。

正比例部分为：存在 \(\kappa_0>0\)，使对每个实数 \(0<\kappa<\kappa_0\)，存在实数门槛 \(A\ge1\) 和族 \(a\mapsto Z_a\)，对所有实数 \(a\ge A\)，\(Z_a\in\mathcal U_{12a+1}\)，且

\[
\widehat E_1(Z_a)=\kappa a,\qquad \Delta_1(Z_a)=(1+\kappa)a,
\qquad \lim_{a\to\infty}\frac{\Delta_1(Z_a)}{12a+1}=\frac{1+\kappa}{12}>\frac1{12}.
\]

固定 gap 部分为：对每个实数 \(\delta\ge0\)，存在实数门槛 \(A\ge1\) 和族 \(a\mapsto\widetilde Z_a\)，对所有实数 \(a\ge A\)，\(\widetilde Z_a\in\mathcal U_{12a+1}\)，且

\[
\widehat E_1(\widetilde Z_a)=\delta,\qquad \Delta_1(\widetilde Z_a)=a+\delta,
\]

\[
\lim_{a\to\infty}\widehat E_1(\widetilde Z_a)=\delta,
\qquad \lim_{a\to\infty}\frac{\widehat E_1(\widetilde Z_a)}a=0.
\]

谱族在门槛以下可以任意补全为总函数；所有数学条件及实数 `atTop` 极限只依赖其最终有效部分。

## 谱条件

`PureAdmissible c s` 包含非真空左右权重下界 \((c-1)/24\)、正整数重数、整数自旋、局部有限性、所有正温参数的绝对热收敛，以及加入唯一重数一真空模后的完整 S/T 模不变性。`Spectrum` 的 primary 支撑按不同权重对合并，重数记录每个点的总贡献。character 与谱类的完整定义见 [Contract.lean](ConjectureD/Contract.lean)。

`RealizesGap a g s` 表示 `PureAdmissible (12*a+1) s`，且第一维数为 \(a+g\)。实际见证还满足 `HasUnitScalarGap`：首点恰为 \(((a+g)/2,(a+g)/2)\)，重数为一，所有达到第一维数的点等于该点。这个具体选择满足主定理的谱族存在性。

\(\delta=0\) 时首点是 \((a/2,a/2)\)，仍是非真空 primary；其 shifted energy 为零，cylinder energy 为 \(-1/12\)。

## 证明连接

`ProportionalInitialData.lean` 和 `FixedCutoffInitialData.lean` 为全部充分大的实数 \(a\) 提供实际初始单元。`RealTailRecurrence.lean` 和 `RealConstructionEndpoint.lean` 将矩匹配递归接到永久谱及热模极限。`ProportionalSpectrum.lean` 与 `FixedGapSpectrum.lean` 组装精确 gap，`GapFamilyLimit.lean` 证明实变量极限。

## 验证

从本目录运行 `lake build ConjectureD`、`lake env lean Audit.lean` 和 `lake env lean GapAudit.lean`。2026-09-26，默认两库构建通过（5725 个任务），上述两个审计入口均成功。最终两项及合并定理仅依赖 `propext`、`Classical.choice`、`Quot.sound`；没有 `sorry` 或额外 CAS 公理。完整记录见 [README.md](README.md)。
