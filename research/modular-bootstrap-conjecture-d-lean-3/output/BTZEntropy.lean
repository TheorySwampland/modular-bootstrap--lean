import BTZEntropy.Observable
import BTZEntropy.Kernel
import BTZEntropy.Coefficient
import BTZEntropy.Contract
import BTZEntropy.Descendant
import BTZEntropy.Analytic.ReferenceAssembly
import BTZEntropy.Analytic.Amplitude
import BTZEntropy.Analytic.ComplexKernel
import BTZEntropy.Construction.FixedFamilyActual
import BTZEntropy.Comparison.CellMomentSupport
import BTZEntropy.Comparison.SpectrumTestSmooth
import BTZEntropy.Comparison.ReferenceMassDescendant
import BTZEntropy.Comparison.InitialPacketFamily
import BTZEntropy.Analytic.SaddleExpansionUniform
import BTZEntropy.Analytic.SaddleRelative
import BTZEntropy.Analytic.ReferenceInversion
import BTZEntropy.Comparison.ReferenceTestActivePrefix
import BTZEntropy.Comparison.CellMassTotal
import BTZEntropy.Comparison.DensityErrorUniform
import BTZEntropy.Comparison.DensityErrorCell
import BTZEntropy.Comparison.DiscreteReference
import BTZEntropy.Comparison.ReferenceLowBandActual

/-!
# Smooth BTZ entropy

This independent library exports the full-state observable and its exact
character transform, the continuous reference transform, the BTZ amplitude
and coefficient algorithm, an actual uniform fixed-cutoff family, smooth
cell comparison bounds, and the actual all-order BTZ saddle expansion.
Proposition
2.3 has not yet been proved. The completed gap-family theorems remain in
the separate `ConjectureD` library.
-/
