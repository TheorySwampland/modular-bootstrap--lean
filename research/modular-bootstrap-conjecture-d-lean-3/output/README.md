# Gap 与 BTZ 熵 Lean 项目

本目录是可独立分发的 Lake 项目。本文件说明源码入口、依赖恢复、构建和公理核验。Theorem 2.2 的人工核验指引见 [HUMAN-REVIEW.md](HUMAN-REVIEW.md)，已完成 Proposition 2.3 的完整陈述与证明见 [ENTROPY-REVIEW.md](ENTROPY-REVIEW.md)。

项目实现 [Theorem 2.2](https://github.com/chimingchang/modular-bootstrap/blob/c4e141e2159d44db5008f6993bbd9e0cd71212c9/paper/sections/02-setup.tex) 的两类精确 gap 谱族。公开入口 [GapFamily.lean](ConjectureD/GapFamily.lean) 导出 `ConjectureD.gap_families`；两部分分别为 `ConjectureD.proportionalGapFamilyExists` 和 `ConjectureD.fixedGapFamilyExists`。它们没有额外解析前提，采用精确序列 `a_K = 100K/31`，包括全部充分大的整数 `K`、唯一重数为一的标量首态、完整 character 可容许性及所述极限；固定 gap 包含 `δ = 0`。

上述 gap 证明没有采用 CAS 公理或 `sorry`。实际公理依赖为 Lean 的 `propext`、`Classical.choice`、`Quot.sound`。完整陈述和自定义概念的解释见 [HUMAN-REVIEW.md](HUMAN-REVIEW.md)。

`BTZEntropy` 是同一项目中的独立 Lean 库，按需引用 `ConjectureD`；`ConjectureD` 不反向依赖它。Proposition 2.3 已完成，公开入口 [SmoothEntropy.lean](BTZEntropy/SmoothEntropy.lean) 导出 `BTZEntropy.smoothBTZFamily_fixedCutoff` 与 `BTZEntropy.smoothBTZFamily_exists`。定理覆盖实际非空 selector 类、固定 cutoff、零 gap 端点、全部后裔与真空模，以及每个平滑核的全阶一致熵展开；没有额外构造或解析前提。

## 源码

| 位置 | 内容 |
|---|---|
| `ConjectureD.lean` | 已完成的 gap 库入口 |
| `BTZEntropy.lean`、`BTZEntropy/` | 已完成 Proposition 2.3 的独立库入口、构造、观测量、系数及一致展开 |
| `ConjectureD/` | 公共定义、character、重数整理、两类 gap 谱族及继承结果 |
| `ConjectureD/Analytic/` | 按 Cusp、Poincare、Modular、Bessel、Spatial 等主题分组的解析证明 |
| `ConjectureD/Quadrature/` | 有限矩与指定数量单位节点 |
| `ConjectureD/Construction/` | 局部修补、整数层和谱构造部件 |
| `vendor/` | 已适配的第三方源码、许可证和兼容补丁 |
| `config/package-overrides.json` | 可选的共享库位置模板 |

主要源码入口如下：

| 入口 | 内容 |
|---|---|
| [Contract.lean](ConjectureD/Contract.lean) | 公开谱定义、可容许条件、间隙与猜想 |
| [GapFamilyContract.lean](ConjectureD/GapFamilyContract.lean)、[GapFamilyLimit.lean](ConjectureD/GapFamilyLimit.lean) | 两族完整量词、精确序列和极限 |
| [ProportionalSpectrum.lean](ConjectureD/Construction/ProportionalSpectrum.lean) | 固定辅助常数后的任意小实数比例族 |
| [FixedGapSpectrum.lean](ConjectureD/Construction/FixedGapSpectrum.lean) | 任意固定非负 shifted gap，含零端点 |
| [ProportionalInitialData.lean](ConjectureD/Construction/ProportionalInitialData.lean)、[FixedCutoffInitialData.lean](ConjectureD/Construction/FixedCutoffInitialData.lean) | 有序参数选择、实际初始单位节点及外部修补预算 |
| [FixedCutoffReference.lean](ConjectureD/Construction/FixedCutoffReference.lean) | marker 与清除 cutoff 分离的实际模参考 seed |
| [RealTailData.lean](ConjectureD/Construction/RealTailData.lean)、[RealTailRecurrence.lean](ConjectureD/Construction/RealTailRecurrence.lean) | 实参数的实际 tail cell 和有限状态递归 |
| [RealConstructionEndpoint.lean](ConjectureD/Construction/RealConstructionEndpoint.lean) | 同一递归的永久谱、热极限和完整可容许性 |
| [NodeFirstPrimary.lean](ConjectureD/NodeFirstPrimary.lean) | 真正有限纤维计数给出的唯一单位首态 |
| [SpectralClass.lean](ConjectureD/SpectralClass.lean)、[GapSpectrumConvention.lean](ConjectureD/GapSpectrumConvention.lean) | 按重数计数的局部有限性和热和约定 |

继承结果仍由 [Counterexample.lean](ConjectureD/Counterexample.lean) 导出：`markerFamilyExists`、`counterexample_above_every_charge` 和 `not_uniformConjectureD`。

目录组织不改变声明的 namespace，import 使用实际文件路径对应的模块名。分发时排除 `.lake/` 缓存；本目录的 `.gitignore` 已包含该规则。

## 使用

使用 elan 管理工具链。从本目录运行：

```sh
elan toolchain install leanprover/lean4:v4.34.0
lake build ConjectureD
lake env lean Audit.lean
lake env lean GapAudit.lean
lake build BTZEntropy
lake env lean EntropyAudit.lean
```

`Audit.lean` 打印两族最终定理、合并定理和继承结果的实际公理依赖。`GapAudit.lean` 展开两族命题的完整类型以及 `RealizesGap`、`HasUnitScalarGap` 等定义，并核验完整构造和关键接口的公理依赖。

2026-09-23，gap 库的 `lake build ConjectureD`、`Audit.lean` 与 `GapAudit.lean` 均成功执行；当时整库构建完成 5672 个任务。两个最终定理、合并定理和三个继承定理的实际公理依赖均为 `propext`、`Classical.choice`、`Quot.sound`。

默认 `lake build` 构建两个库；也可按上方命令分别构建。`EntropyAudit.lean` 打印 Proposition 2.3 的两个最终定理、实际定义及关键接口的公理。新库的完整陈述与验证见 [ENTROPY-REVIEW.md](ENTROPY-REVIEW.md)。

2026-09-23，包含最终 Proposition 2.3 的默认 `lake build` 成功，共 5866 个任务；`EntropyAudit.lean`、`Audit.lean` 和 `GapAudit.lean` 均通过。熵审计的 40 项声明包括两个最终定理，实际公理均仅标准三项。正式熵证明没有 `sorry` 或新增 CAS 公理。

日常开发可使用 `lake build +<module>` 只构建指定模块及其必要依赖，例如 `lake build +ConjectureD.GapFamily`。Lake 自动复用仍有效的编译结果；保留 `.lake/` 中的构建缓存即可。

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
