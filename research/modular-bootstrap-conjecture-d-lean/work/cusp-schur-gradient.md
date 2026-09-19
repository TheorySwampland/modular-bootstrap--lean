# Actual Schur gradient

`CuspSchurGradientExpansion` proves literal full, horizontal, and vertical closed-gradient expansions of the actual FormDomain-valued Schur candidate. The three endpoints are `CuspSchurLocal.actualSchurSolution_gradient_expansion`, `actualSchurSolution_gradient_fst_expansion`, and `actualSchurSolution_gradient_snd_expansion`.

Their only arguments are the complex parameter z and ambient source f. The coefficient remains the literal `schurNumerator z (cuspScalarPencilSolution z) f / actualSchurDenominator z`. Complex linearity preserves both this coefficient and z without conjugation. The genuine constant-form gradient vanishes. The completed scalar cusp space has zero horizontal gradient, so the horizontal formula contains only the constrained channel; the vertical formula retains both channels.

These are identities of totalized defined maps. They do not assert an inverse, weak solution, or threshold form-valued continuation at a singular parameter. Later physical identification with the clipped analytic gradient families must use the actual physical Green and constant-gradient response identities.

The target build passed without warnings (3,418 jobs). Focused checks printed all three complete types and only `propext`, `Classical.choice` and `Quot.sound`. Independent review passed coefficient ordering, actual constant-gradient zero, completed-W horizontal vanishing, component order, and scope. Source is frozen; no old proof source was changed.

# Physical identification

`CuspLocalSchurGradientPhysical` now identifies both continued gradient families with the actual clipped original Schur gradient. The apply-level endpoints are `continuedLocalSchurGradientX_apply_eq_physical` and `continuedLocalSchurGradientY_apply_eq_physical`; the corresponding `_eq_physical` endpoints are equalities of bounded source-to-output maps.

The horizontal identity takes `(L : ℝ)`, T ≥ 0, Re κ > 0 and f. The vertical identity takes L ≥ 0, T ≥ 0, Re κ > 0 and f. Each applies the output low-height cut to the gradient component of `actualSchurSolution (parameter κ) (modularLowCut (exp T) f)`. The sharp output cutoff is never differentiated. The source low-height cut supplies the actual support premise for the scalar Green frame-gradient identity.

The denominator equality is used as literal algebra, without cancellation or a nonzero-denominator premise. These physical-half-plane identities continue to describe totalized candidates at singular parameters; they do not assert a physical inverse there or a global form-valued threshold response.

The physical target build passed without warnings (3,533 jobs), including the root continued-gradient definition and analyticity module. Focused checks passed all four complete public types without omitted fragments and with only the standard three axioms. Independent review passed the coefficient, support, height conditions, component ordering, and cutoff scope. The final wrapper-only extensionality adjustment confines equality to continuous linear maps. Both new owned sources are frozen and all owned compiler processes terminated. Physical evidence is in `.lake/cusp-schur-gradient/physical-evidence.json`.
