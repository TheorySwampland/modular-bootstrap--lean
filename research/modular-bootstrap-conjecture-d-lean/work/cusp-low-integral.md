# Low-region Fubini

[CuspLowIntegral](../ConjectureD/Analytic/CuspLowIntegral.lean) proves ordinary integration on the actual low fundamental domain. For a function continuous on the upper half-plane, its integral over `cuspLowRegion` is exactly the horizontal interval integral of the vertical integrals over `(sqrt(1-x²),1]`. The proof transports complex Lebesgue measure through `Complex.measurableEquivRealProd`, then applies ordinary product Fubini to the indicator of the actual variable-fiber region.

The containing compact rectangle `[-1/2,1/2]×[3/4,1]` is used only to prove integrability. The indicator restriction precedes Fubini, so both sides of the final identity contain only the actual fundamental-domain fibers.

Public endpoints are `cuspLow_integrable`, `cuspLow_fiber_intervalIntegrable`, `cuspLow_iterated_intervalIntegrable`, and `cuspLow_integral_eq_iterated`. The fiber statement includes the closed horizontal endpoints and the degenerate central fiber. The Fubini identity allows any complete real normed target space; the integrability statements have weaker target assumptions.

The targeted build passes without new warnings. Focused validation instantiated value-square integrability and Fubini for actual `smoothCore` functions, and outer integrability for their vertical derivative energy. Audited endpoint closures contain only `propext`, `Classical.choice`, and `Quot.sound`. The module makes no separate energy bound or global gap claim.
