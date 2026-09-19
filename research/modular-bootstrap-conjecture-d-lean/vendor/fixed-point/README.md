# Fixed-point proof

This is the five-module source closure of `brouwer_fixed_point` from [harfe/fixed-point-theorems-lean4](https://github.com/harfe/fixed-point-theorems-lean4/tree/770940ddf9878cf61952ed53d910b92bca841838), pinned at `770940ddf9878cf61952ed53d910b92bca841838`. The [MIT license](LICENSE) is preserved. The unit's Lake configuration compiles these sources against its pinned Lean 4.34 and mathlib.

[PROVENANCE.json](PROVENANCE.json) records original Git blob and SHA-256 identities, resulting file hashes, and the [compatibility patch](../../work/brouwer-port.patch). The patch changes proof elaboration and noncomputable annotations; `brouwer_fixed_point` and its theorem statement are unchanged. See [the port note](../../work/brouwer-port.md) for complete type, patch rationale, and scratch verification.

The unit verifier independently checks the exact upstream commit's blobs, reapplies the patch to the original bytes and compares the result with the delivered files, rebuilds all imported vendored modules, and checks their transitive axioms. To prepare the upstream object store on another checkout, run from the unit root:

```sh
git clone --no-checkout https://github.com/harfe/fixed-point-theorems-lean4.git .lake/vendor-source/fixed-point
uv run python script/verify.py --module ConjectureD
```

The basic project application is [Quadrature/FixedPoint.lean](../../ConjectureD/Quadrature/FixedPoint.lean): a continuous map uniformly close enough to the identity on a closed ball hits the ball's centre. The complete prescribed-count application in [Quadrature/UnitNodes.lean](../../ConjectureD/Quadrature/UnitNodes.lean) constructs the actual continuous quantile map on its compact convex variation domain and obtains exactly the required number of unit nodes.
