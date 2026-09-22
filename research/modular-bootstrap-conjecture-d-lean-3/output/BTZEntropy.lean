import BTZEntropy.Observable
import BTZEntropy.Kernel
import BTZEntropy.Coefficient
import BTZEntropy.Contract
import BTZEntropy.Descendant
import BTZEntropy.Analytic.ReferenceAssembly
import BTZEntropy.Analytic.Amplitude
import BTZEntropy.Analytic.ComplexKernel
import BTZEntropy.Construction.FixedFamilyActual

/-!
# Smooth BTZ entropy

This independent library exports the full-state observable and its exact
character transform, the continuous reference transform, the BTZ amplitude
and coefficient algorithm, an actual uniform fixed-cutoff family, and the
uniform target predicates. Proposition
2.3 has not yet been proved. The completed gap-family theorems remain in
the separate `ConjectureD` library.
-/
