# Zero-energy cusp kernel

`CuspMeanZeroConstant.lean` checks the constant channel against the actual cusp
average. The ordinary horizontal integral on the unit-width interval fixes the
constant smooth core, and hence the bounded cusp average fixes the restricted
modular constant. Its restriction above height one is nonzero because that
cusp has positive actual hyperbolic measure.

`CuspMeanZeroKernel.lean` applies the previously proved equality between the
closed modular-gradient kernel and the constant space. If
`u : cuspMeanZeroForm` has zero actual closed gradient, its embedded value is
`c • modularConstant`. The baseline cusp-average condition gives
`c • cuspRestrict 1 modularConstant = 0`, so `c = 0`; injectivity of the actual
form embedding then gives `u = 0`.

The restricted gradient `cuspMeanZeroGradient` is therefore injective. Testing
the actual constrained weak-solution equation against the solution shows that
a fixed vector of `cuspMeanZeroWeakResolvent` has zero gradient. Consequently

\[
 \operatorname{cuspMeanZeroWeakResolvent}(f)=f\quad\Longleftrightarrow\quad f=0.
\]

This uses neither density of the constrained form image in a separately
specified Hilbert subspace nor a presumed positive coercivity constant. It
supplies the absence of a unit eigenvalue for the already constructed compact
positive response; a quantitative spectral or coercivity conclusion belongs
to the subsequent compact-operator argument.

Validation:

- `lake build ConjectureD.Analytic.CuspMeanZeroKernel` succeeded, 3315 jobs;
  the new kernel module compiled in 2.7 seconds.
- All nine declarations in the constant and kernel modules passed
  `#print axioms`, with only `propext`, `Classical.choice`, and `Quot.sound`.
- Principal theorem types were checked. Audit files are
  `/tmp/CuspMeanZeroKernelAudit.lean` and `/tmp/CuspMeanZeroKernelAudit.out`.
- Placeholder and whitespace checks passed; no heartbeat override was added.

Both new source files are frozen for root integration. The earlier form and
truncation modules remain unchanged.
