import GapFamily.GapFamilyContract
import BTZEntropy.Contract

/-!
# Gap-family and smooth-entropy verification target

The imported contracts fix the spectral class, gap quantifiers, full-state
observable and BTZ coefficients. This module is the trusted statement input;
its proof placeholders are not imported by the submitted solution.
-/

theorem GapFamily.gap_families :
    GapFamily.ProportionalGapFamilyExists ∧ GapFamily.FixedGapFamilyExists := by
  sorry

theorem BTZEntropy.smoothBTZEntropy_fixedGap :
    BTZEntropy.FixedGapSmoothEntropyFamilyExists := by
  sorry
