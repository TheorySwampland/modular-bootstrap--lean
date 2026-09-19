# Actual projected constrained core

`CuspProjectedCore` identifies the actual value and gradient representatives
of `cuspMeanZeroFormPart (coreForm F)` for every genuine `smoothCore` vector
`F`. Its value is `F(x,y) − avg F(y)` above height one and
`F(x,y) − avg F(1)` below it. The horizontal gradient class is exactly
`xComponent F`; the vertical representative is
`y * (F_y − if 1 < y then (avg F)'(y) else 0)`.

These are equalities for the genuine modular `L²` representatives. The value
formulas agree at height one; the chosen derivative value on that null line
is an almost-everywhere convention. The projected vector is an actual
completed form vector and is not asserted to be smooth across that line.

`exists_cuspMeanZeroFormPart_core_tendsto` proves that every constrained form
vector is a limit of these projected core vectors in the inherited form norm.
It applies the bounded form projection to the existing genuine graph-core
approximants and uses its proved identity on the constrained subspace.
No smoothness assumption is imposed on the limiting vector.

The nine declaration names and proofs are unchanged from the reviewed scratch
source preserved under `.lake/scalar-gluing-next/`. The source SHA-256 is
`0cb189be0707bc14931197a526f784f908bb9bc3f4e3746d22e864de46bbe43d`;
its stored audit source and output hashes are respectively
`670e2b0777a87aa514aafc0ce8dba1e66d784b5cea7119c72f66b7f6c098f5db` and
`52e9854349db81e315a4b0e045d1b25e22ec3ad748edf4e52560d5e413dc9eb7`.
All three match the preservation manifest. Promotion adds only the module
scope documentation. The existing complete-type/axiom evidence checks all
nine endpoints, with only `propext`, `Classical.choice`, and `Quot.sound`.
Independent review checked the piecewise convention, actual gradients and
density passage. The promoted target builds without warnings:
`lake build ConjectureD.Analytic.CuspProjectedCore` (3359 jobs, exit zero).

These representatives support the separate boundary and lower-fiber estimates.
This module alone does not establish an explicit global spectral gap.
