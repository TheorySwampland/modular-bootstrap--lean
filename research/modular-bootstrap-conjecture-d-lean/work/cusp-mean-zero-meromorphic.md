# Actual constrained meromorphic cusp solution

The actual constrained source family is now proved meromorphic on the entire complex plane in its source-to-form operator norm. Write H=ModularHilbert, V=cuspMeanZeroForm, i=meanZeroCuspEmbedding, S=cuspMeanZeroWeakSolution and R=cuspMeanZeroWeakResolvent. These are the genuine previously constructed maps, with R=iS.

## Family

`cuspMeanZeroPencil` and `cuspMeanZeroPencilSolution` are literally

\[
Q(z)=I-(z+1)R,\qquad U(z)=S\,\mathrm{Ring.inverse}(Q(z)):H\to V.
\]

`cuspMeanZeroPencilSolution_meromorphic` proves `Meromorphic cuspMeanZeroPencilSolution` with no mathematical hypothesis. The target uses the canonical operator-norm `NormedSpace` instance, exposed directly as `ContinuousLinearMap.toNormedSpace`; no weaker topology is substituted.

This is a specialization of the proved generic compact selfadjoint pencil theorem, followed by bounded postcomposition by S. The generic proof removes the actual finite-dimensional eigenspace, proves invertibility of the complementary pencil through compact Fredholm, and uses the resulting punctured polar formula. It is not merely analyticity where invertibility is already known.

## Weak equation

At every actual unit parameter, `cuspMeanZeroPencilSolution_equation` gives

\[
\langle Gv,GU(z)f\rangle-z\langle iv,iU(z)f\rangle
=\langle iv,f\rangle
\]

for every actual modular Hilbert source f and every completed constrained form test vector v. The inner product is complex-linear in the second argument. The separately exported solution-first equation therefore has conjugate(z) in its mass term.

`cuspMeanZeroPencilSolution_unique` proves uniqueness among all constrained form vectors satisfying this same test equation at a unit parameter. The proof identifies their ambient pencil equations and uses actual pencil invertibility and embedding injectivity. It does not assume density of the constrained range in the full ambient Hilbert space.

The exact special values are U(−1)=S and U(0)=cuspMeanZeroEnergySolution.

## Regular domain

`cuspMeanZeroPencilRegularSet` is exactly the unit set of Q and is open. The source family is operator-norm analytic on this set. Every nonreal parameter and every parameter in the closed left half-plane is a unit. Consequently every nonunit parameter has zero imaginary part and positive real part.

These facts use actual compactness, selfadjoint positivity, the proved strict response norm bound, and compact Fredholm. They do not assume a spectrum-containment record.

## Pole and null channel

For each z₀≠−1 the actual solution has the punctured-neighborhood identity

\[
U(z)=(z-z_0)^{-1}C(z_0)+A_{z_0}(z),
\]

where A is operator-norm analytic at z₀, and the literal coefficient is

\[
C(z_0)=-(z_0+1)S P_{(z_0+1)^{-1}}.
\]

P is the genuine orthogonal projection onto the response eigenspace. The code states the formula only on punctured neighborhoods; it does not impose this expression at the center of a genuine pole.

The actual ambient null channel is retained. U(z) annihilates ker R for every z, and at unit parameters its kernel is exactly i.rangeᗮ. At nonunit parameters, `Ring.inverse` is totalized to zero, so U(z) is zero as a function value; no weak inverse identity or exact null-channel kernel equality is asserted there. Meromorphy is insensitive to this isolated center convention through its punctured congruence theorem.

## Scope

This is the actual constrained weak source family, not a full modular resolvent continuation. No independently specified constrained ambient density, unbounded-operator domain, scalar-cusp gluing, boundary trace compatibility, or full modular spectral theorem is inferred. All possible singular parameters are positive real, so the result alone does not exclude a constrained pole at the threshold z=1/4.

## Verification

`lake build ConjectureD.Analytic.CuspMeanZeroMeromorphic` passes cleanly (3336 jobs). Fourteen concrete principal endpoints were checked with `#print axioms`; every closure contains only `propext`, `Classical.choice` and `Quot.sound`. The complete weak equation, uniqueness, exact regular-parameter kernel, global meromorphy and punctured formula types were printed, together with the actual pencil, solution, canonical normed-space instance, and polar/regular definitions. Independent read-only review passed the convention, invertibility premises, norm topology, totalized center, meromorphy and application scope. The generic meromorphic theorem has a separate complete declaration and axiom audit. No new mathematical axiom, `sorry`, native evaluation, external isolation adoption, root/script/state edit or commit was introduced by this worker.
