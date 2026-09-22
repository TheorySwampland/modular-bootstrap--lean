# Conjecture D Lean 项目

本目录是独立的 Lake 项目，以 `ConjectureD.lean` 为总入口。[Counterexample.lean](ConjectureD/Counterexample.lean) 已证明实际反例族存在及 `¬ UniformConjectureD`。完整数学陈述、自定义概念及公理依赖见 [THEOREM.md](THEOREM.md)，公开谱定义见 [Contract.lean](ConjectureD/Contract.lean)。

结论给出固定整数 `M > 100` 和 `n₀`：每个 `n ≥ n₀` 都存在中心荷 `c = 12Mn + 1`、精确 gap 为 `(M + 1)n` 的可容许 pure 谱。实际单位节点、永久谱、正整数重数、热收敛和模不变性均已构造并证明。

## 公理依赖

最终定理的公理依赖仅包含 `propext`、`Classical.choice` 和 `Quot.sound`，可用下面的 `Audit.lean` 命令核验。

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

目录组织不改变声明的 namespace，import 使用实际文件路径对应的模块名。分发时排除 `.lake/` 缓存；本目录的 `.gitignore` 已包含该规则。

## 使用

使用 elan 管理工具链。从本目录运行：

```sh
elan toolchain install leanprover/lean4:v4.34.0
lake build ConjectureD
lake env lean Audit.lean
```

`Audit.lean` 打印三个公开结论的实际公理依赖。日常开发可使用 `lake build +<module>` 只构建指定模块及其必要依赖，例如 `lake build +ConjectureD.Counterexample`。Lake 自动复用仍有效的编译结果；需要构建整个项目时，`lake build ConjectureD` 也采用增量方式。保留 `.lake/` 中的构建缓存即可，无需在每次改动后清理重建。

2026-09-22，项目、vendor、mathlib 及实际使用的传递依赖从源码全量构建通过（5611 jobs，退出码 0）。三个公开定理的类型与公理依赖均已使用新产物核验。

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
