# 公开目标核验

本目录使用 Comparator，核验 `GapFamily.gap_families` 与 `BTZEntropy.smoothBTZEntropy_fixedGap`。配置要求 Lean 默认内核和 NanoDa 都接受证明，允许的公理为 `propext`、`Classical.choice`、`Quot.sound`。

[work/comparator/Challenge.lean](Challenge.lean) 引用已审阅的目标定义，以 `sorry` 留出待证位置；[work/comparator/Solution.lean](Solution.lean) 导入现有证明。两份模块分别编译，正式证明不导入 Challenge。目标及相关定义的数学含义见 [gap 谱族核验说明](../../output/doc/human-review-gap-family.md) 和 [BTZ 熵核验说明](../../output/doc/human-review-btz-entropy.md)。

从本目录运行：

```sh
lake build Challenge Solution
lake env lake comparator --inadvisably-no-sandbox
```

工程单向依赖 `output/`，使用相同工具链并复用构建结果；共享依赖配置见 [output/README.md](../../output/README.md#共享依赖)。缓存保存在忽略的 `.lake/` 中，临时导出与运行日志不纳入交付。实际结果见 [work/STATE.md](../STATE.md#验证)。
