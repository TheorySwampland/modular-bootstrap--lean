# Finite-height constant gradient

[CuspConstantLocalGradient](../ConjectureD/Analytic/CuspConstantLocalGradient.lean) constructs the actual finite-height vertical-gradient Hilbert vector from the continuous collar profile

gκ(t) = exp(−κt)/(κ+1/2) = vκ′(t)+vκ(t)/2.

The genuine source isometry applies the square-root coordinate factor. [CuspConstantGradientProfile](../ConjectureD/Analytic/CuspConstantGradientProfile.lean) proves the actual physical identity y·uκ′(y)=sqrt(y)·gκ(log y) and its equality to the existing closed vertical-gradient representative.

The H-valued API is cuspConstantLocalVerticalGradient L κ. Its parameter map is analytic in Hilbert norm for κ≠−1/2, including κ=0 and the removable κ=1/2. For L≥0 and Reκ>0 it equals modularLowCut(exp L) applied to the vertical component of formGradient(cuspConstantForm hκ). The eq_pencil_lowCut corollary gives the same exact identity for the actual scalar pencil response on modularConstant.

The full GradientSpace-valued cuspConstantLocalGradient packages zero horizontal component with this vertical component and proves the corresponding analytic and physical identities. At threshold its local vertical profile is 2sqrt(y). These are restrictions of actual closed gradient components on the physical domain; no derivative of a sharp cutoff or global threshold form membership is asserted.

Both new modules build warning-free. Nineteen public definitions/theorems have checked types and axiom closures containing only propext, Classical.choice and Quot.sound. Independent read-only review found no normalization or scope gap. Targeted evidence and exact source/object hashes are retained in .lake/constant-local-gradient/. The earlier five constant-continuation modules remain unchanged; the integrated root audit is separate.
