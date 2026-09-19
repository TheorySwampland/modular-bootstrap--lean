# Compact Fourier cutoff forcing

`Analytic/CuspFourierCutoffForcing.lean` constructs the actual compact collar
source for the zero-energy integer Fourier cutoff. With
`χ(y) = Real.smoothTransition (y - 2)` and `s = 1/2 + κ`, its profile is
`bκ(y) = y^(s+2) χ''(y) + 2s y^(s+1) χ'(y)`.

The profile is smooth and supported in `[2,3]`. Its original normalized
full-SL₂ Fourier periodization belongs to the actual smooth core and, for
nonzero spin, to `cuspMeanZeroForm`. The source is entire in the genuine
modular Hilbert norm, has exact height-three support, and feeds the actual
analytic local `C(K)` Schur response with its physical inverse identity.
The literal coordinate derivative calculation includes the `(2πJ)²`
potential and proves the required algebraic plus sign for the compact source
after subtracting the cutoff seed.

The remaining shifted Poincaré forcing includes both the nonidentity tail and
the low-height direct remnant. This result does not supply their continuation
or identify the differentiated full Poincaré sum with the modular operator.

Six modules were promoted from `.lake/nonzero-forcing-next/source` by replacing
only scratch import lines with qualified durable imports and dropping the
filename suffix `Scratch`. `CuspFourierBoundedScratch` becomes
`ConjectureD.Analytic.CuspFourierBounded`; all public declaration names remain
unchanged. Reverse normalization reproduces every frozen source byte exactly.
The frozen package and its independent reviews remain intact.

The focused durable leaf build passes without warnings. All 67 public printed
types and axiom lists are byte-identical to the frozen audit and use only
`propext`, `Classical.choice`, and `Quot.sound`. The mapping, source hashes,
build log and signature comparison are in `.lake/nonzero-forcing-promotion`.
