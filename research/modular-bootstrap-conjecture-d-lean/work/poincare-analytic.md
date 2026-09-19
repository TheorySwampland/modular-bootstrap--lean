# Analytic energy correction

Later work constructs the full scalar-spin continuation in [theta-continuation.md](theta-continuation.md). The nonzero-spin base continuation, spatial smoothness and Fourier–Laplace output remain missing. The component scope below describes this module’s own declarations.

[PoincareAnalytic.lean](../ConjectureD/Analytic/PoincareAnalytic.lean) extends the actual cusp-quotient Poincaré construction to complex input energy and complex convergence exponent. It proves local normal convergence of the energy correction for `re s > 0`, uniformly on compact spatial sets, and proves entire energy dependence and holomorphic exponent dependence. The zero-energy spin seed's continuation remains missing, so this module does not claim a completed F1.

## Source correspondence

The source is X at commit `09655955244e982cae6344d1ccfdc423b6e14277`, path `notes/conjecture-d-counterexample/conjecture-d-counterexample.tex`, blob `5604c7c0aa916a4d6fbd91502ec3a73fb5736b9d`. The relevant formulas are `eq:poincare`, `eq:normal-E`, and the energy-subtraction argument in `app:poincare-continuation`. The preceding [Poincaré note](poincare.md) records the quotient correspondence and original source inspection.

`complexPointSeed E J s z` is exactly

\[
y^s\exp(-2\pi Ey+2\pi iJx),\qquad y>0,
\]

using mathlib's complex power of the positive real base `y`. Integer-spin translation invariance makes `complexPoincareTerm` well defined on the same actual `CuspCoset` as the real construction. The quotient is not replaced by a collection of assumed modular functions.

`complexPoincareSeries` sums these terms. `summable_norm_complexPoincareTerm` and `hasSum_complexPoincareTerm` certify its actual convergence for arbitrary complex `E` and `re s > 1`. The complex series agrees with the original real series on real parameters and is invariant under every `SL(2, ℤ)` action.

`complexPoincareEnergyDifference` sums the exact difference between the energy-`E` and energy-zero quotient terms. `complexPoincareEnergyDifference_eq_sub` proves that it equals the difference of the two original complex sums for `re s > 1`. `complexPoincareEnergyDifference_ofReal` identifies it with the previously implemented real correction. Thus the extension is connected to the original sums in their convergent domain.

## Normal convergence

The gained-height estimate is

\[
|f_{E,J,s}(z)-f_{0,J,s}(z)|
\le 2\pi|E|e^{2\pi|E|M}y^{\operatorname{Re}s+1}
\quad(0<y\le M).
\]

For a compact set of `(E,s)` with positive real part, the code constructs bounds `|E| ≤ B` and `0 < a ≤ re s ≤ b`. Every positive height obeys

\[
y^{\operatorname{Re}s+1}\le y^{a+1}+y^{b+1}.
\]

This argument covers heights on both sides of one. Each endpoint exponent is greater than one, so the actual cusp-height series supplies a summable majorant.

For spatial compact sets, `exists_cusp_height_compact_majorant` bounds every orbit height and its powers uniformly by an explicit summable primitive-row majorant. It uses mathlib's `UpperHalfPlane.subset_verticalStrip_of_isCompact`, `EisensteinSeries.summand_bound_of_mem_verticalStrip`, and `EisensteinSeries.summable_one_div_norm_rpow`. Combined with the bounded complex parameter estimate, it yields one majorant independent of energy, exponent, spatial point and integer spin on the specified compact parameter/spatial sets.

The resulting certificates are:

* `summable_norm_complexPoincareDifferenceTerm` and `hasSum_complexPoincareEnergyDifference`: actual absolute convergence for `re s > 0`.
* `complexPoincareDifferenceTerm_normal_on_compact_product`: one summable majorant for a compact complex parameter set times a compact spatial set, uniformly in integer spin.
* `complexPoincareDifferenceTerm_normal_on_compact_full`: the same assertion for arbitrary compact subsets of the full parameter/spatial domain.
* `complexPoincareEnergyDifference_tendstoLocallyUniformlyOn_full`: actual finite quotient partial sums converge locally uniformly jointly in complex energy, complex exponent, and the spatial point.

## Holomorphy and positive energy

Every quotient summand is jointly entire in its two complex parameters. The summed correction is proved holomorphic along every pair of holomorphic complex parameter curves staying in `re s > 0`, in `differentiableOn_complexPoincareEnergyDifference_comp`. The proof applies the pinned mathlib locally uniform limit theorem to the actual finite partial sums. In particular:

* `complexPoincareEnergyDifference_analyticAt_energy` proves entire dependence on `E` at each fixed `s` with positive real part and fixed spatial point.
* `complexPoincareEnergyDifference_analyticAt_exponent` proves analyticity in `s` throughout its positive-real-part domain.

For real `E,F ≥ 0`, exponential decay gives the sharper seed estimate

\[
|f_{E,J,s}(z)-f_{F,J,s}(z)|\le2\pi|E-F|y^{s+1}.
\]

`exists_poincareEnergyDifference_compact_lipschitz` proves that each fixed real `s > 0` and compact spatial set has one positive constant `C`, independent of integer spin and of nonnegative energies, such that the correction difference has norm at most `C|E-F|`. The corollary `exists_poincareEnergyDifference_compact_linear` gives the uniform `CE` bound, hence the source's local `O(1+E)` bound for the energy-dependent part. These estimates use convergent sums and do not rely on default `tsum` values.

## Verification and remaining scope

`lake env lean ConjectureD/Analytic/PoincareAnalytic.lean` and `lake build ConjectureD.Analytic.PoincareAnalytic` exited `0`. A separate Lean import printed complete types and axiom closures for the original complex convergence certificate, common-domain equality, full compact normal convergence, local uniform limit, curve holomorphy, separate analyticity, and compact positive-energy growth. Their axiom closures contain only `propext`, `Classical.choice`, and `Quot.sound`.

An independent agent reviewed the integrated quotient conventions, parameter ordering, compact majorants, common-region equality and holomorphy scopes, and compiled the complete module without warnings. Integrated scratch derivations are preserved under ignored `work/tmp/`; they are not delivered proof modules or imports.

No analytic assumption record, new mathematical axiom, `sorry`, or native evaluation is used. The module does not construct the zero-energy series for `re s ≤ 1`, its outgoing resolvent, regularity at `s = 1/2`, spatial smoothness, the Fourier–Laplace output, the continued zero-order arithmetic term, or the threshold atom. It proves an analytic correction that can be added to that missing zero-energy continuation. The local uniform result includes the spatial variable, but the holomorphy declarations concern complex energy and exponent; no holomorphic spatial dependence is claimed for these nonholomorphic point seeds.
