# Analytic local Schur evaluation through threshold

[CuspLocalSchurEvaluation](../ConjectureD/Analytic/CuspLocalSchurEvaluation.lean) composes the actual continued cutoff graph with the genuine bounded continuous restriction operator. The resulting operator family takes modular Hilbert sources to C(K) and is analytic at κ=0 in operator norm. Every fixed point in K also gives an analytic bounded scalar source functional.

For Reκ>0 sufficiently near zero, the actual full Schur inverse supplies domain membership and its operator equation, uniformly in the source. The cutoff graph therefore equals the canonical graph lift of the true cutoff of that inverse. The proved cutoff evaluation identity removes χ on K. No separate representative or PDE premise is used in the final result.

The endpoint exists_analytic_localSchurEvaluation quantifies over every compact K contained in modularInterior with K⊆closure(interior K), and every nonnegative logarithmic source-height bound T. It constructs E : ℂ → (ModularHilbert →L[ℂ] C(K,ℂ)) and ε>0 such that E is analytic at zero and, for every ‖κ‖<ε with Reκ>0 and every Hilbert source f,

E(κ)f = localRestriction_K(gradientLift(actualSchurResolvent(1/4−κ²)(modularLowCut(exp T)f))).

The graph lift includes a proved actual Laplacian-domain membership witness. The radius is independent of f. A genuine compact smooth cutoff and its finite observation-height cap are supplied internally by exists_modularInteriorCutoff; no cutoff assumption remains. The literal nondegenerate-rectangle corollary is exists_analytic_rectangleSchurEvaluation.

The continuation concerns local continuous outputs with source height restriction. The physical identity is confined to Reκ>0. It does not assert an unweighted global inverse at threshold, extension across fundamental-domain seams, or arbitrary spatial smoothness. Analyticity is stated at zero; the chosen physical radius is not claimed as a uniform analytic radius.

The new module builds without new warnings; only existing vendor warnings replay. All eight public declarations have checked types and axiom closures containing only propext, Classical.choice and Quot.sound. Exact source/object identities, targeted build output and audit output are retained in .lake/local-schur-evaluation/. Earlier nine owned sources are unchanged. Independent read-only review passed, including the distinction between the physical agreement radius and analyticity at zero. The root's integrated audit remains separate.
