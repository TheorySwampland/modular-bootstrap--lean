# Finite-spin Laplace density

## Scope

[FiniteLaplaceDensity.lean](../ConjectureD/Analytic/FiniteLaplaceDensity.lean) assembles the proved row approximation into the finite-spin density required in [F5](../input/foundation.md#f5-finite-laplace-differences-and-controlled-density). Its only import is [LaplaceWeight.lean](../ConjectureD/Analytic/LaplaceWeight.lean), which already constructs the single-row approximation from the actual finite reference measure and the regularizer norm identity.

`finiteLaplaceSum c E` is the explicit sum `∑ k : Fin n, c k * (laplaceTest k.val E : ℂ)`. Thus its summands are the actual adjacent-height differences `exp(-(k+1)E) * (1-exp(-E))`. No formal linear span with unidentified generators substitutes for these tests.

## Endpoint

`exists_finite_spin_laplace_approximation` takes a finite type `ι`, a spin map `j : ι → ℤ`, complex functions `f : ι → ℝ → ℂ` with each row in `MemLp ... 2 (energySpaceMeasure (j i))`, and a real `ε > 0`. It constructs lengths `n : ι → ℕ` and coefficients `c : ∀ i, Fin (n i) → ℂ` such that:

* Every finite test and every residual belongs to its actual weighted energy `L²` space.
* Every residual's extended seminorm is explicitly less than infinity.
* The sum of all residual `L²` norms, expressed as `eLpNorm.toReal`, is strictly less than `ε`.
* Every finite test vanishes exactly at `E = 0`.

Here `energySpaceMeasure j` is `(1+E)^4 dω_j` on the physical open half-line. Finiteness is proved before passing to `ENNReal.toReal`; infinity cannot silently become a zero error.

The finite index type may be empty. Repeated spin labels give repeated copies of the corresponding row and cause no problem for the approximation theorem. For exactly the physical space `X_S` of a finite set of spins, instantiate `ι` with the subtype of `S : Finset ℤ` and `j` with the value map. The sum of row norms controls the usual finite Hilbert direct-sum norm.

## Proof

Each row is approximated with error less than `δ = ε / (Fintype.card ι + 1)`, using `exists_finite_laplaceTest_eLpNorm_sub_lt`. Finite classical choice produces the row-dependent lengths and coefficient lists. Subtraction preserves `MemLp`. The finite extended seminorms can then be converted to their real values, and

\[
\sum_i \|f_i-g_i\|_2
\le |\iota|\delta < \varepsilon.
\]

The final strict inequality also holds when the index type is empty. Scalar endpoint cancellation follows termwise from `laplaceTest_zero`, independently of the chosen coefficients. `finiteLaplaceSum_continuous` records continuity of every constructed test.

## Verification

From the unit root, `lake build ConjectureD.Analytic.FiniteLaplaceDensity` exits 0 (3027 jobs). Targeted axiom inspection of endpoint cancellation, test continuity, and simultaneous approximation reports only `propext`, `Classical.choice`, and `Quot.sound`. No new mathematical axiom, native evaluation, or computational certificate is introduced. The full unit verifier remains authoritative for the integrated manifest and clean build.

## Remaining integration

This proves the finite-spin approximation itself. Transferring nonnegativity to all weighted energy vectors still requires nonnegativity of the actual finite-test quadratic form and continuity of that form in the controlled norm. In particular, the continued spatial positivity and its Fourier–Laplace identity are not supplied by this density theorem.
