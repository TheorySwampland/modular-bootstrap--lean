# Cutoff-preserved actual local evaluation

[ModularCutoffCoordinate](../ConjectureD/Analytic/ModularCutoffCoordinate.lean) packages the genuine cutoff of a Laplacian-domain vector using the existing real smooth form multiplier and its proved Laplacian-domain membership. Its coordinate representative is the literal product χ times the original coordinate representative, almost everywhere for ordinary volume on modularInterior.

[ModularCutoffEvaluation](../ConjectureD/Analytic/ModularCutoffEvaluation.lean) identifies the existing continuous interior representative of that cutoff with χ times the original existing continuous representative. The proof uses continuity and AE uniqueness on the open modular interior; it assumes no new representative.

For every compact regular K contained in modularInterior, if χ=1 on K then the actual laplacianLocalRestriction into C(K) is unchanged. The rectangle specialization and actual bounded point-evaluation theorem include closed-rectangle edges and corners. The open-neighborhood version requested for physical continuation is a direct corollary. The weaker χ=1-on-K premise suffices for values and does not assert derivative or Laplacian equality.

All declarations are in ModularGradient.InteriorCutoff. The concrete domain vector is operatorCutoff χ hχ hc hs u; it is exactly the formEmbedding of formMultiplier applied to operatorForm u, with the existing proved domain certificate. The main local and rectangle results use gradientLift laplacian of that actual vector.

The two new modules build without new warnings; only existing vendored warnings were replayed. All eight public declarations have checked types and transitive axiom closures containing only propext, Classical.choice and Quot.sound. Independent read-only review found no normalization, representative or boundary-point gap. Targeted evidence and source/object hashes are recorded in .lake/cutoff-evaluation/. Earlier seven owned proof sources remain unchanged.
