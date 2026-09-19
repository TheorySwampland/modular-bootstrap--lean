# Half-line Laplace family

The four modules `CuspHalfLineLaplaceNorm`, `CuspHalfLineLaplace`,
`CuspHalfLineLaplacePairingBound` and `CuspHalfLineLaplaceTail` now provide the
actual exponential and ordinary bilinear Laplace functional on
`Lp ℂ 2 (volume.restrict (Ioi 0))`. The exponential has squared norm
`(2*β.re)⁻¹`; both families are norm-holomorphic for `0 < β.re`.
The literal source-tail functional has norm at most
`exp(-β.re*T)/sqrt(2*β.re)` for T≥0. For α>0 and ‖κ‖≤α/2, its shifted family
is uniformly bounded by `exp(-(α/2)*T)/sqrt α`.

Promotion from the frozen `.lake/weighted-source-next/laplace/` and
`laplace-tail/` packages changes only imports, removes `Scratch` from the agreed
namespaces, and removes trailing scratch audit commands. Public short names
and mathematical hypotheses are unchanged. The preserved source fingerprints
were validated; the exact mapping and promoted hashes are recorded in
`/tmp/CuspHalfLinePromotionNormalization.json`. Preserved full-type, axiom and
independent review evidence remains in those immutable packages.

The combined targeted build, also including height coherence, passed with exit
0 (3755 jobs); the new modules emitted no warnings. Seven principal renamed
endpoint signatures were checked in `/tmp/CuspHalfLinePromotionCheck.lean` with
exit 0. No full export or audit was repeated. These results assert neither a
weighted Green continuation nor membership in a scalar form domain.
