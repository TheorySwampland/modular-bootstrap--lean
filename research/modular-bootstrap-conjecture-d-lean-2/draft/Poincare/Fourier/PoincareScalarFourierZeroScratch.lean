import Poincare.PoincareScalarIdentificationScratch
import Poincare.Fourier.PoincareGeneralFourierScratch

noncomputable section

namespace ConjectureD.Analytic.PoincareEnergyFourierScratch

open PoincareCanonicalScratch PoincareFourierContinuationScratch
open PoincareEnergyContinuationScratch

/-- The actual zero-energy scalar threshold coefficient vanishes. -/
theorem thresholdFourierCoefficient_zero_zero (y : ℝ) (hy : 0 < y) :
    thresholdFourierCoefficient y hy 0 0 = 0 := by
  simp [thresholdFourierCoefficient, thresholdSeed_zero]

/-- The general-energy definition has the same zero-energy scalar normalization. -/
theorem generalThresholdFourierCoefficient_zero_zero_zero (y : ℝ) (hy : 0 < y) :
    generalThresholdFourierCoefficient y hy 0 0 0 = 0 := by
  simp [generalThresholdFourierCoefficient, generalThresholdSeed_zero_energy,
    thresholdSeed_zero]

end ConjectureD.Analytic.PoincareEnergyFourierScratch
