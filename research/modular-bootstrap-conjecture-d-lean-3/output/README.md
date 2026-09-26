# Gap 与 BTZ 熵 Lean 项目

本目录是可独立构建和分发的 Lake 项目，完成参考论文提交 `9116027bf2876591a0283459e8a1dd0d26270f43` 的 Theorem 2.2 两部分及 Proposition 2.3。谱族覆盖每个充分大的实数 \(a\)，中心荷为 \(c=12a+1\)。完整陈述见 [HUMAN-REVIEW.md](HUMAN-REVIEW.md) 和 [ENTROPY-REVIEW.md](ENTROPY-REVIEW.md)。

Theorem 2.2 由独立库 `ConjectureD` 交付，Proposition 2.3 由独立库 `BTZEntropy` 交付。依赖方向为 `BTZEntropy` 到 `ConjectureD`。最终定理没有额外构造或解析前提；没有采用 CAS 公理或 `sorry`，实际公理仅为 `propext`、`Classical.choice`、`Quot.sound`。

## 公开入口

| 入口 | 声明与含义 |
| --- | --- |
| [GapFamily.lean](ConjectureD/GapFamily.lean) | `gap_families`：Theorem 2.2 两部分的合并结论 |
| [ProportionalSpectrum.lean](ConjectureD/Construction/ProportionalSpectrum.lean) | `proportionalGapFamilyExists`：任意充分小固定正实比例的精确 gap 谱族 |
| [FixedGapSpectrum.lean](ConjectureD/Construction/FixedGapSpectrum.lean) | `fixedGapFamilyExists`：任意固定非负 shifted gap，含零端点 |
| [SmoothEntropy.lean](BTZEntropy/SmoothEntropy.lean) | `smoothBTZEntropy_fixedGap`：主 Proposition 2.3 的实参数谱族与每个平滑核的全阶展开 |
| [SmoothEntropy.lean](BTZEntropy/SmoothEntropy.lean) | `smoothBTZFamily_fixedCutoff`、`smoothBTZFamily_exists`：固定 cutoff、gap 带与非空可容许节点选择类的一致强结论 |

Theorem 2.2 的公开量词和谱定义见 [GapFamilyContract.lean](ConjectureD/GapFamilyContract.lean)。熵的完整量词见 [BTZEntropy/Contract.lean](BTZEntropy/Contract.lean)，完整态观测量见 [Observable.lean](BTZEntropy/Observable.lean)，指定 BTZ 系数见 [Coefficient.lean](BTZEntropy/Coefficient.lean)。

## 源码

| 位置 | 内容 |
| --- | --- |
| `ConjectureD.lean`、`ConjectureD/` | 谱类、character、解析基础、矩匹配、递归与 Theorem 2.2 |
| `BTZEntropy.lean`、`BTZEntropy/` | 独立熵库的构造、比较、真实 BTZ 积分与一致熵展开 |
| `Audit.lean`、`GapAudit.lean`、`EntropyAudit.lean` | 最终声明、实际定义及公理审计 |
| `vendor/` | 适配后的第三方源码、许可证和必要补丁 |
| `lean-toolchain`、`lake-manifest.json` | 工具链与依赖锁定 |
| `config/package-overrides.json` | 可选的共享依赖位置模板 |

分发时排除可再生成的 `.lake/` 缓存。本目录构建不依赖研究单元中的其他目录，vendor 补丁已经应用。

## 构建

使用 elan 管理 Lean 工具链，从本目录运行：

```sh
elan toolchain install leanprover/lean4:v4.34.0
lake build
lake env lean Audit.lean
lake env lean GapAudit.lean
lake env lean EntropyAudit.lean
```

默认构建包含两个库。日常可用 `lake build ConjectureD`、`lake build BTZEntropy`，或 `lake build <module>` 进行增量构建，例如 `lake build BTZEntropy.SmoothEntropy`。Lake 会复用仍然有效的缓存。

2026-09-26，默认 `lake build` 通过，共 5725 个任务；上述三个审计入口均成功执行。最终 Theorem 2.2 两项、合并定理和 Proposition 2.3 的直接固定 gap 终点及固定 cutoff 终点均仅依赖三个标准公理。此次构建复用了有效缓存。

mathlib 固定为 `5ed2965256430c3649e86755f9576b54eca72435`，其余依赖版本见 `lake-manifest.json`。标准 Lake 命令按锁定配置恢复依赖。完整数学陈述和证明连接分别见本目录两份核验说明。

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
