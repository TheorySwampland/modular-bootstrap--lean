# Fixed-point proof

Five modules from [harfe/fixed-point-theorems-lean4](https://github.com/harfe/fixed-point-theorems-lean4/tree/770940ddf9878cf61952ed53d910b92bca841838), commit `770940ddf9878cf61952ed53d910b92bca841838`, with the [MIT license](LICENSE).

The included source is adapted to this unit's pinned Lean/mathlib. [lean434.patch](lean434.patch) records proof-elaboration and noncomputable-annotation changes; the statement of `brouwer_fixed_point` is unchanged. The patch is already applied.

[Quadrature/FixedPoint.lean](../../ConjectureD/Quadrature/FixedPoint.lean) supplies the centre-attainment application. [Quadrature/UnitNodes.lean](../../ConjectureD/Quadrature/UnitNodes.lean) applies it to obtain exactly the prescribed number of unit nodes. These sources build with the normal Lake project.
