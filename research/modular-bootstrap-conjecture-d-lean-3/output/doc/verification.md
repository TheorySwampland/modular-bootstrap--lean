# 核验

本说明随研究单元保留，核验命令适用于独立的 [Lean 发布仓库](https://github.com/ReikoAntoneva/modular-bootstrap-lean)。

[English](verification.en.md) · [项目首页](../README.md)

发布基线由干净构建、公理依赖审计和论文陈述的人工对照组成。这几项回答不同的问题，应分别报告。

## 环境

安装 Git、Bash 和 [elan](https://github.com/leanprover/elan)，确保命令行可调用 `elan`、`lean`、`lake`。工具链由 `lean-toolchain` 固定，mathlib 由 `lakefile.toml` 与 `lake-manifest.json` 固定。Lean 版本为 `leanprover/lean4:v4.35.0-rc3`，复核时保留这些版本。获取工具链、依赖及对应的公共依赖缓存需要网络。

克隆到新的工作目录，不复制其他 checkout 的 `.lake` 目录或项目 `.olean` 文件，然后运行：

```sh
git clone https://github.com/ReikoAntoneva/modular-bootstrap-lean.git
cd modular-bootstrap-lean
./script/verify.sh
```

仓库已公开，可直接克隆。允许获取精确固定版本的公共依赖缓存；本项目证明必须从此 checkout 的源码构建。完全从源码编译依赖是更强但成本更高的复核选择，并非普通流程的前提。

## 构建与公理审计

`./script/verify.sh` 构建项目并运行审计入口，拒绝被审计结果依赖 `propext`、`Classical.choice`、`Quot.sound` 以外的公理，尤其不接受 `sorryAx` 或新增数学公理。公开主定理的检查入口为 [Audit/Summary.lean](../Audit/Summary.lean)。

两个主声明为 `GapFamily.gap_families` 与 `BTZEntropy.smoothBTZEntropy_fixedGap`。应检查完整类型并展开陈述指南中的定义，不能仅凭声明名称判断与论文是否对应。

构建成功表明 Lean 证明符合声明的类型，公理审计报告这些声明使用的基础假设；它们都不能单独确认类型忠实表达了目标数学命题。[Theorem 2.2](human-review-gap-family.md) 与 [Proposition 2.3](human-review-btz-entropy.md) 的人工对照用于检查这一层。

## 内核回放

Lake 的 `check` 命令提供对已编译声明的额外内核回放。它与默认核验脚本分开，因为固定 Lean 版本的沙盒执行依赖 Linux `bubblewrap`。

在支持该沙盒的 Linux 环境中运行：

```sh
lake check
```

可在构建与公理审计后运行这项可选检查。macOS 不具备该 Linux 沙盒，显式选择非沙盒执行时可运行：

```sh
lake check --inadvisably-no-sandbox
```

应将该结果明确记录为**非沙盒内核回放**，不描述成沙盒检查或与不可信代码的隔离。仅对有意评估的源码及依赖执行。这一区别涉及执行隔离，不改变源码编码的论文命题。

## 陈述复核

至少检查以下内容：

* 充分大的实参数、两类间隙谱族以及 $\delta=0$ 端点。
* 完整谱类与实际 character 配分函数。
* 取得的精确 primary 间隙、shifted energy 约定与更强的标量见证。
* 先选同一个固定间隙族，再量化平滑核与有限展开阶数。
* 所有自旋、真空与后裔状态，以及精确中心 $E=\lambda c$。
* 正能量比紧区间上的一致余项。
* 系数算法及其与指定 BTZ 参考积分的连接。

论文链接为 [arXiv:2609.39930](https://arxiv.org/abs/2609.39930)。对照说明指出编码差异及支持这些连接的声明；陈述复核仍以实际采用的原文版本和 Lean 源码为依据。

## 附加检查器

Comparator 及其他试验性检查器集成不属于发布验收标准。复用实现端定义的比较可能保留双方共有的陈述编码错误；即使使用独立实现的内核检查器，也不能单独认证 Lean 定义与论文一致。将来若加入可选集成，必须说明检查输入、共享定义边界以及结果实际能说明什么。

## 结果记录

复现报告应记录 checkout commit、工具链、操作系统、完整命令、退出状态和公理输出，并区分默认构建审计、沙盒内核回放、非沙盒内核回放。成功结果适用于被检查的版本与环境；本说明不认证未测试的未来版本。论文计划链接仓库首页，复核记录仍可标明实际检查的精确 commit。
