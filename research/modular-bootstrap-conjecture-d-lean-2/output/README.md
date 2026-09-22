# Conjecture D Lean 项目

本目录是独立的 Lake 项目，以 `ConjectureD.lean` 为总入口。[Counterexample.lean](ConjectureD/Counterexample.lean) 已证明实际反例族存在及 `¬ UniformConjectureD`。完整数学陈述、自定义概念及额外假设见 [THEOREM.md](THEOREM.md)，公开谱定义见 [Contract.lean](ConjectureD/Contract.lean)。

结论给出固定整数 `M > 100` 和 `n₀`：每个 `n ≥ n₀` 都存在中心荷 `c = 12Mn + 1`、精确 gap 为 `(M + 1)n` 的可容许 pure 谱。实际单位节点、永久谱、正整数重数、热收敛和模不变性均已构造并证明；原先唯一的积分计算公理也已替换为 Lean 证明。

## 公理依赖

[SpatialPointFourierLaplace.lean](ConjectureD/Analytic/Spatial/SpatialPointFourierLaplace.lean) 现在证明 `pointKernel_real_fourier_eq_laplace`：单点空间核在 `Re s > 1`、正高度及任意实频率下的完整 Fourier–Laplace 公式。证明使用复衰减率的 Gamma 积分、正象限到锥的变量替换、普通 Fubini 以及 Fourier 反演；可积性、连续性和全部归一化常数都在 Lean 中证明。旧的 `pointKernel_fourierLaplace_cas` 声明已删除。

最终定理的公理依赖仅包含 `propext`、`Classical.choice` 和 `Quot.sound`，可用下面的 `Audit.lean` 命令核验。Wolfram 15.0 的 [计算源码](cas/SpatialPointFourierLaplace/ScalarFormula.wl) 和 [历史记录](cas/SpatialPointFourierLaplace/ScalarFormula.json) 继续保留供参考，不参与 Lean 证明或构建；使用 `WolframKernel -script cas/SpatialPointFourierLaplace/ScalarFormula.wl` 可重跑这项独立计算。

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

`Audit.lean` 打印积分恒等式和三个公开结论的实际公理依赖。日常开发可使用 `lake build +<module>` 只构建指定模块及其必要依赖，例如 `lake build +ConjectureD.Counterexample`。Lake 自动复用仍有效的编译结果；需要构建整个项目时，`lake build ConjectureD` 也采用增量方式。保留 `.lake/` 中的构建缓存即可，无需在每次改动后清理重建。

2026-09-22，消去额外公理后的完整构建通过（5610 jobs，退出码 0）；积分公式与三个公开定理的公理审计均仅列出 `propext`、`Classical.choice`、`Quot.sound`。

mathlib 固定为 `5ed2965256430c3649e86755f9576b54eca72435`，其余依赖版本见 `lake-manifest.json`。标准 Lake 命令按锁定配置取得依赖；本项目不依赖所在研究单元的其他目录。vendor 中的补丁已经应用，无需再次执行。

## 共享依赖

本机共享 mathlib 位于 `$HOME/.local/share/lean/mathlib/v4.34.0`。使用共享库时，先在选定目录准备上述版本及其锁定依赖，再按实际位置调整 `config/package-overrides.json`；可在共享 mathlib 目录运行 `lake exe cache get` 获取匹配缓存。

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
