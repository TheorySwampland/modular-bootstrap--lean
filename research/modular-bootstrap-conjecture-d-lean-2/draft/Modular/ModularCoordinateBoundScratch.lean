import ConjectureD.Analytic.Modular.Geometry.ModularTruncatedTransportWeight

noncomputable section

namespace ConjectureD.Analytic

open MeasureTheory
open scoped ENNReal

example : modularCoordinateMeasure ≤ (4 : ℝ≥0∞) • (volume : Measure ℂ) :=
  modularCoordinateMeasure_le_four_volume

example (p : ℂ → Prop) (h : ∀ᵐ z ∂(volume : Measure ℂ), p z) :
    ∀ᵐ z ∂modularCoordinateMeasure, p z :=
  modularCoordinateMeasure_absolutelyContinuous_volume.ae_le h

end ConjectureD.Analytic
