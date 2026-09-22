import ConjectureD.GapFamily

/-! Readable statement and axiom audit for the complete two-family theorem.
The definitions display the full quantifiers; the checks identify the closed
proofs, and the axiom audit includes the actual construction. -/

#print ConjectureD.ProportionalGapFamilyExists
#print ConjectureD.FixedGapFamilyExists
#print ConjectureD.HasUnitScalarGap
#print ConjectureD.RealizesGap
#print ConjectureD.firstShiftedEnergy
#check ConjectureD.proportionalGapFamilyExists
#check ConjectureD.fixedGapFamilyExists
#print axioms ConjectureD.gap_families
#print axioms ConjectureD.nodeSpectrum_hasUnitScalarGap
#print axioms ConjectureD.proportionalGapFamilyExists_of_eventually_realizesGap
#print axioms ConjectureD.fixedGapFamilyExists_of_eventually_realizesGap
#print axioms ConjectureD.finite_primaryBelow_iff
#print axioms ConjectureD.thermal_summable_iff
#print axioms ConjectureD.summable_primary_copy_iff
