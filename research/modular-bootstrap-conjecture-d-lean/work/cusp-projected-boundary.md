# Projected-core boundary trace

`CuspProjectedEnergy.lean` and `CuspProjectedBoundary.lean` promote the reviewed
scratch proofs into `ConjectureD/Analytic/`. Their only changes are qualified
imports of the promoted modules and removal of “Scratch” from the boundary
module heading. An independent comparison confirmed that every public name
and proof body is preserved.

The verified preserved SHA-256 identities are:

* Energy: `9297cb26d097538d353117e64694e7bf9c1a536f1305eaa0078b7f9d1890ba83`.
* Boundary: `de1c412f00ffc6954b3cf8c6f5546602866930da75e349694e4adb673a62b335`.

The main endpoint `cuspProjected_boundary_trace_sq_le F` proves

```
∫ x in -1/2..1/2, ‖F(x+i) - cuspHorizontalAverage F 1‖²
  ≤ 2 * ‖formGradient (cuspMeanZeroFormPart (coreForm F))‖².
```

The gradient is that of the actual projected form vector. Only the genuine
smooth raw upper residual is differentiated. The companion module supplies
ordinary collar integrability and separate comparisons with the projected
horizontal and vertical component energies. Unit-interval trace, unit-row
Poincaré, genuine compact Fubini, exact height-square density cancellation, and
the Hilbert-product norm identity give constant `2`. No smoothness premise is
imposed on an arbitrary completed form vector.

The earlier complete 13-declaration type/axiom audit and independent semantic
review remain applicable because the proof bodies are unchanged; their record
is `/tmp/lacia-cusp-projected-boundary-audit.log`. Promotion validation from
base commit `47d4143` used
`lake build ConjectureD.Analytic.CuspProjectedBoundary`, which terminated with
exit 0, 3361 jobs, no warnings. A focused audit of the two component bounds
and the main trace endpoint also terminated with exit 0:
`lake env lean /tmp/CuspProjectedPromotionAudit.lean`, output
`/tmp/CuspProjectedPromotionAudit.log`. Complete types were printed; all three
transitive axiom sets contain only `propext`, `Classical.choice`, and
`Quot.sound`.

The promoted source SHA-256 identities are
`14a5fed044bc8793d691f2ee8e40c20d6eef5e77d83f43651df401583c135999`
for Energy and
`7f640f3b8fa13b9e653ba341a06e8b9ba293f498a080710a2da213ed083b15ce`
for Boundary. Root imports, state, scripts, and the lower fundamental-domain
estimate were not changed by this promotion. The global constrained gap and
whole-unit clean audit remain separate parent-owned work.
