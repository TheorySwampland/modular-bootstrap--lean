# Modular bootstrap Lean 项目

本目录是 Lake 包 `modular_bootstrap` 的项目根目录，可独立构建和分发。项目证明两类精确 gap 谱族的存在性和平滑 BTZ 熵展开，分别对应参考论文提交 `9116027bf2876591a0283459e8a1dd0d26270f43` 的 Theorem 2.2 与 Proposition 2.3。谱族覆盖每个充分大的实数 \(a\)，中心荷为 \(c=12a+1\)。完整陈述见 [output/doc/human-review-gap-family.md](doc/human-review-gap-family.md) 和 [output/doc/human-review-btz-entropy.md](doc/human-review-btz-entropy.md)。

`GapFamily` 库交付两类 gap 谱族的构造与存在性结论；`BTZEntropy` 库依赖 `GapFamily` 的数学基础，交付同一固定 gap 谱族的平滑熵展开。最终定理没有额外构造或解析前提；没有采用 CAS 公理或 `sorry`，实际公理仅为 `propext`、`Classical.choice`、`Quot.sound`。

## 公开入口

| 入口 | 声明与含义 |
| --- | --- |
| [output/GapFamily/GapFamily.lean](GapFamily/GapFamily.lean) | `gap_families`：正比例 gap 与固定 gap 两类谱族存在性的合并结论 |
| [output/GapFamily/Construction/ProportionalSpectrum.lean](GapFamily/Construction/ProportionalSpectrum.lean) | `proportionalGapFamilyExists`：任意充分小固定正实比例的精确 gap 谱族 |
| [output/GapFamily/Construction/FixedGapSpectrum.lean](GapFamily/Construction/FixedGapSpectrum.lean) | `fixedGapFamilyExists`：任意固定非负 shifted gap，含零端点 |
| [output/BTZEntropy/SmoothEntropy.lean](BTZEntropy/SmoothEntropy.lean) | `smoothBTZEntropy_fixedGap`：同一固定 gap 谱族对每个平滑核的全阶 BTZ 熵展开 |
| [output/BTZEntropy/SmoothEntropy.lean](BTZEntropy/SmoothEntropy.lean) | `smoothBTZFamily_fixedCutoff`、`smoothBTZFamily_exists`：固定 cutoff、gap 带与非空可容许节点选择类的一致强结论 |

gap 谱族的公开量词和谱定义见 [output/GapFamily/GapFamilyContract.lean](GapFamily/GapFamilyContract.lean)。熵的完整量词见 [output/BTZEntropy/Contract.lean](BTZEntropy/Contract.lean)，完整态观测量见 [output/BTZEntropy/Observable.lean](BTZEntropy/Observable.lean)，指定 BTZ 系数见 [output/BTZEntropy/Coefficient.lean](BTZEntropy/Coefficient.lean)。

## 源码

| 位置 | 内容 |
| --- | --- |
| `output/GapFamily.lean`、`output/GapFamily/` | 谱类、character、解析基础、矩匹配、递归与两类 gap 谱族 |
| `output/BTZEntropy.lean`、`output/BTZEntropy/` | BTZ 熵库的构造、比较、真实 BTZ 积分与一致熵展开 |
| `output/Audit/Summary.lean` | 六个公开终点的公理检查 |
| `output/Audit/GapFamily.lean` | gap 谱族的完整类型、构造接口与公理检查 |
| `output/Audit/BTZEntropy.lean` | BTZ 熵的完整类型、构造与解析接口及公理检查 |
| `output/doc/` | gap 谱族与 BTZ 熵的人工陈述核验说明 |
| `output/vendor/` | 适配后的第三方源码、许可证和必要补丁 |
| `output/lean-toolchain`、`output/lake-manifest.json` | 工具链与依赖锁定 |
| `output/config/package-overrides.json` | 可选的共享依赖位置模板 |

分发时排除可再生成的 `.lake/` 缓存。本目录构建不依赖研究单元中的其他目录，vendor 补丁已经应用。

## 构建

工具链由 [output/lean-toolchain](lean-toolchain) 指定，mathlib 与其余依赖由 [output/lake-manifest.json](lake-manifest.json) 锁定。使用 elan，从 Lake 项目根目录（`output/`）运行：

```sh
elan toolchain install "$(cat lean-toolchain)"
lake build
lake build BTZEntropy.Comparison.ReferenceMassDescendant
lake env lean Audit/Summary.lean
lake env lean Audit/GapFamily.lean
lake env lean Audit/BTZEntropy.lean
```

默认构建包含两个库。熵审计还导入辅助模块 `BTZEntropy.Comparison.ReferenceMassDescendant`，需按上述顺序单独构建。日常可用 `lake build GapFamily`、`lake build BTZEntropy`，或 `lake build <module>` 进行增量构建，例如 `lake build BTZEntropy.SmoothEntropy`。Lake 会复用仍然有效的缓存。

可另运行 `lake check --inadvisably-no-sandbox`，复核两个默认库的声明及其依赖。

## 共享依赖

共享包位置见 [output/config/package-overrides.json](config/package-overrides.json) 模板。使用共享库时，先在对应目录准备锁定版本的 mathlib 及其依赖，再按本机位置调整模板；可在共享 mathlib 目录运行 `lake exe cache get` 获取匹配缓存。

Lake 不展开 JSON 中的环境变量。首次使用共享配置时，在 Lake 项目根目录生成可再生成的本机配置：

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
