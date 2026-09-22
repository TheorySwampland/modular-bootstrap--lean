# Theorem 2.2 Lean 项目

本目录是可独立分发的 Lake 项目。本文件说明源码入口、依赖恢复、构建和公理核验；原题与形式化命题的人工核验指引见 [HUMAN-REVIEW.md](HUMAN-REVIEW.md)。

当前已闭合的谱族存在性仍是继承的旧反例族与 Conjecture D 否定。[Theorem 2.2 的两类 gap 谱族](../input/theorem.md) 已有精确的公开目标定义、极限归约和单位首能级的有限纤维证明；新的谱族存在性仍待闭合，不能把归约定理当作最终存在性定理。进展见 [STATE.md](../work/STATE.md)。项目沿用 `ConjectureD` 模块名、Lake 配置和锁定依赖。

## 源码

| 位置 | 内容 |
|---|---|
| `ConjectureD.lean` | 正式项目总入口 |
| `ConjectureD/` | 公共定义、character、重数整理、实际反例和最终否定 |
| `ConjectureD/Analytic/` | 按 Cusp、Poincare、Modular、Bessel、Spatial 等主题分组的解析证明 |
| `ConjectureD/Quadrature/` | 有限矩与指定数量单位节点 |
| `ConjectureD/Construction/` | 局部修补、整数层和谱构造部件 |
| `vendor/` | 已适配的第三方源码、许可证和兼容补丁 |
| `config/package-overrides.json` | 可选的共享库位置模板 |

继承结果的公开入口是 [Counterexample.lean](ConjectureD/Counterexample.lean)，导出 `ConjectureD.markerFamilyExists`、`ConjectureD.counterexample_above_every_charge` 和 `ConjectureD.not_uniformConjectureD`。主要源码入口如下：

| 入口 | 内容 |
|---|---|
| [Contract.lean](ConjectureD/Contract.lean) | 公开谱定义、可容许条件、间隙与猜想 |
| [Reduction.lean](ConjectureD/Reduction.lean)、[Arithmetic.lean](ConjectureD/Arithmetic.lean) | 反例族陈述、固定裕量算术与猜想否定的归约 |
| [CanonicalCounterexample.lean](ConjectureD/Construction/CanonicalCounterexample.lean) | 参数、递归构造及永久谱的最终连接 |
| [CanonicalTailParameterChoice.lean](ConjectureD/Construction/CanonicalTailParameterChoice.lean) | 同一整数参数族和共同阈值的存在性 |
| [CanonicalPermanentSpectrumState.lean](ConjectureD/Construction/CanonicalPermanentSpectrumState.lean) | 永久谱、重数与精确间隙 |
| [PermanentSpectrumRemainderStateEndpoint.lean](ConjectureD/Construction/PermanentSpectrumRemainderStateEndpoint.lean) | 热余项极限与完整可容许性 |

目录组织不改变声明的 namespace，import 使用实际文件路径对应的模块名。分发时排除 `.lake/` 缓存；本目录的 `.gitignore` 已包含该规则。

## 使用

新目标的可阅读入口是 [GapFamilyContract.lean](ConjectureD/GapFamilyContract.lean)：`ProportionalGapFamilyExists` 和 `FixedGapFamilyExists` 保留精确中心荷序列和完整量词，`HasUnitScalarGap` 同时要求达到的最小值、标量支撑、重数为一以及首能级唯一性。[GapFamilyLimit.lean](ConjectureD/GapFamilyLimit.lean) 从每个充分大整数处的实际谱见证推出所需极限；其谱存在性前提还不是已证明结论。[NodeFirstPrimary.lean](ConjectureD/NodeFirstPrimary.lean) 从唯一最低节点证明真实有限纤维的重数为一。

使用 elan 管理工具链。从本目录运行：

```sh
elan toolchain install leanprover/lean4:v4.34.0
lake build ConjectureD
lake env lean Audit.lean
```

`Audit.lean` 目前打印继承的三个公开结论的实际公理依赖。[继承验证记录](../work/baseline.md) 中，这三个结论均只列出 `propext`、`Classical.choice`、`Quot.sound`，没有额外数学公理或 `sorryAx`。这是旧结果的验证记录；本任务的 CAS 使用与交付约定见 [ENTRY.md](../ENTRY.md)。

`lake env lean GapAudit.lean` 打印新目标的实际类型，并核验已完成的极限归约、首态纤维和谱计数接口的公理依赖；当前六项检查也只依赖上述标准公理。它检查的是明确带谱存在性前提的归约，不能代替最终两族存在性证明。

日常开发可使用 `lake build +<module>` 只构建指定模块及其必要依赖，例如 `lake build +ConjectureD.Counterexample`。Lake 自动复用仍有效的编译结果；需要构建整个项目时，`lake build ConjectureD` 也采用增量方式。保留 `.lake/` 中的构建缓存即可，无需在每次改动后清理重建。

mathlib 固定为 `5ed2965256430c3649e86755f9576b54eca72435`，其余依赖版本见 `lake-manifest.json`。标准 Lake 命令按锁定配置取得依赖；本项目不依赖所在研究单元的其他目录。vendor 中的补丁已经应用，无需再次执行。

## 共享依赖

可将 `$HOME/.local/share/lean/mathlib/v4.34.0` 用作共享 mathlib 位置。使用共享库时，先在选定目录准备上述版本及其锁定依赖，再按实际位置调整 `config/package-overrides.json`；可在共享 mathlib 目录运行 `lake exe cache get` 获取匹配缓存。

Lake 不展开 JSON 中的环境变量。首次使用共享配置时，在本目录生成可再生成的本机配置：

```sh
uv run python - <<'PYTHON'
import json, os
from pathlib import Path
p = json.loads(Path("config/package-overrides.json").read_text())
for package in p["packages"]:
    package["dir"] = os.path.expandvars(package["dir"])
Path(".lake").mkdir(exist_ok=True)
Path(".lake/package-overrides.json").write_text(json.dumps(p, indent=2) + "\n")
PYTHON
```

随后使用相同的 `lake build` 命令，Lake 会自动读取 `.lake/package-overrides.json`。
