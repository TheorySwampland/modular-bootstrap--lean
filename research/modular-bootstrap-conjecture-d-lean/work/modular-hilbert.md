# Modular Hilbert space

[ModularHilbert.lean](../ConjectureD/Analytic/ModularHilbert.lean) defines the actual complex `Lp` space with exponent two for hyperbolic volume restricted to mathlib's standard modular fundamental domain. [ModularVolume.lean](../ConjectureD/Analytic/ModularVolume.lean) proves that this measure is finite, positive, and has total mass `π/3`.

The constant function one is constructed with `MemLp.toLp`. Its inner product against any Hilbert vector is the ordinary integral, and every such vector is proved integrable. The constant vector has squared norm equal to the actual modular area. Dividing by its positive square root gives a unit vector, with its constant representative equality proved almost everywhere.

The constant projection is the library orthogonal projection onto the span of this vector. Its value is the ordinary average times the constant vector. The source proves idempotence, selfadjointness, operator norm one, and the ordinary integral kernel representation. The kernel is exactly `3/π`, with almost-everywhere factorization by the normalized constant vector in both variables. Multiplication by `-2π` gives `-6`; this arithmetic equality does not establish that the unconstructed spectral multiplier has that value.

The complementary mean-zero subspace consists exactly of vectors with zero ordinary integral. It is closed, and its orthogonal projection is identity minus the constant projection, is selfadjoint, has norm at most one, and has zero integral for every input.

Before implementation, the pinned `L2.inner_def`, `L2.integrable_inner`, `Submodule.starProjection_singleton`, and orthogonal-projection APIs were inspected. The construction reuses the library's actual `Lp` and Hilbert structures. It does not assume a supplied Hilbert space, unit vector, or feature representation.

The fundamental-domain Hilbert space does not yet equip smooth functions with the correct modular boundary matching. The closed Dirichlet form, automorphic core, differential operator, spectral resolution, and pretrace theorem remain separate obligations. In particular, compact support in the interior can give an ambient `L²` dense class but cannot by itself supply the modular energy core.

Verification uses `lake build ConjectureD.Analytic.ModularHilbert`, with the full source and axiom audit recorded by the unit verifier.
