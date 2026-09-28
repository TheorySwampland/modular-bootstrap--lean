# 谱族构造

构造以实参数 \(a>0\)、中心荷 \(c=12a+1\) 为输入。自然数只标记有限矩阶、初始单元和递归步骤。目标谱类和能量见 [input/statement.md](statement.md)。

## 初始化

先用零阈值局部修补清除指定正能带，并以 anchor 控制阈值系数。正比例 gap 在 \(b=\kappa a\) 放置单位标量首能级，固定 gap 在 \(\delta\ge0\) 放置单位标量首能级。\(\delta=0\) 通过 anchor 处理，正能带逆不作用于原点原子。

[output/GapFamily/Construction/ProportionalParameter.lean](../output/GapFamily/Construction/ProportionalParameter.lean) 固定小比例范围与辅助参数。[output/GapFamily/Construction/ProportionalInitialData.lean](../output/GapFamily/Construction/ProportionalInitialData.lean) 和 [output/GapFamily/Construction/FixedCutoffInitialData.lean](../output/GapFamily/Construction/FixedCutoffInitialData.lean) 提供实际初始单元、整数矩节点与外部修补预算。[output/GapFamily/Construction/FixedCutoffReference.lean](../output/GapFamily/Construction/FixedCutoffReference.lean) 将清除 cutoff 与指定 gap 分别参数化。

## 单元与递归

每个自旋行中的单元为半开区间 \((L,V]\)，在 \(u=\sqrt{\widehat E-|J|}\) 中匹配有限阶矩。选择上端点使总质量为正整数，再以指定数量的单位节点实现这些矩。闭区间上的紧性选择将节点严格保持在原单元内。

局部修补将单元测度精确替换为整数原子，并保护已经固定的低能谱。定量矩消去控制修补的外部误差；调度保证每个有界能区在有限步后稳定。`output/GapFamily/Construction/RealTailData.lean`、`output/GapFamily/Construction/RealTailRecurrence.lean` 和 `output/GapFamily/Construction/RealConstructionEndpoint.lean` 连接实际单元、递归状态、永久谱、热极限与完整可容许性。

## Gap

[output/GapFamily/Construction/ProportionalSpectrum.lean](../output/GapFamily/Construction/ProportionalSpectrum.lean) 和 [output/GapFamily/Construction/FixedGapSpectrum.lean](../output/GapFamily/Construction/FixedGapSpectrum.lean) 分别组装两类谱族。保护首能级后，所有新 primary 严格位于首能级之上，`HasUnitScalarGap` 给出精确第一维数，`output/GapFamily/GapFamilyLimit.lean` 给出实变量极限。

## 固定 cutoff 熵族

平滑 BTZ 熵的构造使用固定 \(B>0\)，对全部 \(\delta\in[0,B)\) 保持共同的初始化几何和构造界。`output/BTZEntropy/Construction/FixedBandInitialCell.lean` 与 `output/BTZEntropy/Construction/FixedBandTailData.lean` 建立固定端点的实参数启动；`output/BTZEntropy/Construction/FixedFamilyData.lean` 保存同一个谱的矩、递归、有限稳定化和质量信息；`output/BTZEntropy/Construction/FixedFamilyActual.lean` 给出实际非空的可容许节点选择类。

这些结构使熵比较作用于真正构造出来的谱，并给出独立于 \(\delta\) 和具体可容许节点选择的一致估计。文件连接见 [work/entropy-architecture.md](../work/entropy-architecture.md)，原文为 [§4](source/paper/sections/04-construction.tex)、[§5](source/paper/sections/05-global-consistency.tex) 及 Appendix C–F。
