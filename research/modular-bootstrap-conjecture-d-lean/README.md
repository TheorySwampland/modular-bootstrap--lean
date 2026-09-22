# Conjecture D: archived Lean formalization

This unit preserves the first formalization attempt through commit `bd33d69` (2026-09-20). Its result is **incomplete**: substantial analytic and construction components were proved, but the actual counterexample family and unconditional negation of D remain absent. Subsequent work is in [lean-2](../modular-bootstrap-conjecture-d-lean-2/README.md).

## Material

| Location | Retained content |
|---|---|
| [ENTRY.md](ENTRY.md) | Archive scope and original task |
| [ConjectureD.lean](ConjectureD.lean), `ConjectureD/` | Original formal project: 904 proof modules and the import root |
| [OWNER-REVIEW.md](OWNER-REVIEW.md) | Implemented statements, mathematical meaning and remaining limitations |
| [work/STATE.md](work/STATE.md) | Archived progress, verification scope and cleanup record |
| `work/` | Mathematical notes, selected historical verification records and port background |
| [draft/](draft/README.md) | Distinct unintegrated proof sources recovered from temporary workspaces |
| [input/source-map.md](input/source-map.md) | Original source references, frozen comment and construction differences |
| `vendor/` | Pinned third-party proof sources, provenance, licence and compatibility patch |
| [ACCEPTANCE.md](ACCEPTANCE.md), [FORMALIZATION.md](FORMALIZATION.md) | Original acceptance criteria and engineering guidance, retained as history |

The 2026-09-23 cleanup keeps the formal source layout and proof contents. Build caches, repeated reports, temporary logs and the retired full-export verification framework have been removed after extracting useful drafts. Original tracked process records remain available in Git at `bd33d69`; earlier checkpoints include `1872447` and `096483a`. Historical notes may mention those removed artifacts or commands; these are records of earlier work, not current usage instructions.

## Build

The Lake project remains at this unit's root. It uses `leanprover/lean4:v4.34.0`, mathlib `5ed2965256430c3649e86755f9576b54eca72435`, and the dependency versions in [lake-manifest.json](lake-manifest.json). From this directory:

```sh
elan toolchain install leanprover/lean4:v4.34.0
lake build ConjectureD
```

Lake obtains the locked external dependencies. The vendored compatibility patches are already applied. The formal build does not import `draft/` or depend on historical reports. Successful compilation establishes the implemented statements, including their hypotheses; it does not supply the missing counterexample.

To reuse an existing matching shared mathlib checkout, adjust the paths in [config/package-overrides.json](config/package-overrides.json), then generate the local configuration:

```sh
uv run python - <<'PYTHON'
import json, os
from pathlib import Path
data = json.loads(Path("config/package-overrides.json").read_text())
for package in data["packages"]:
    package["dir"] = os.path.expandvars(package["dir"])
Path(".lake").mkdir(exist_ok=True)
Path(".lake/package-overrides.json").write_text(json.dumps(data, indent=2) + "\n")
PYTHON
lake build ConjectureD
```

The shared checkout must match the pinned versions. The template is optional; it is not required for a normal Lake build.

## Source check

`uv run python script/check-source.py` checks the frozen comment's identity and bytes against its metadata. The original source manifest and snapshot are preserved. This small check does not compile Lean or assess the mathematics.
