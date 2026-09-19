import ConjectureD.Analytic.Eta
import ConjectureD.Analytic.ScalarNormalization
import ConjectureD.Analytic.CosRoot
import Mathlib.Analysis.InnerProductSpace.LaxMilgram
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.MeasureTheory.Function.ContinuousMapDense
import Mathlib.Topology.ContinuousMap.StoneWeierstrass

/- Re-run with `lake env lean work/analytic-inspection.lean`. -/
set_option pp.universes true
set_option pp.fullNames true

#check @ModularForm.eta_ne_zero
#check @ModularForm.eta_comp_eq_csqrt_I_inv
#check @IsCoercive.continuousLinearEquivOfBilin
#check @IsUnit.one_sub_of_norm_lt_one
#check @hasSum_geom_series_inverse
#check @Complex.betaIntegral_eq_Gamma_mul_div
#check @ContinuousMap.toLp_denseRange
#check @polynomialFunctions.topologicalClosure
#check @Real.integral_rpow_mul_exp_neg_mul_Ioi
#check @integrableOn_rpow_mul_exp_neg_mul_rpow
#check @Real.Gamma_one_half_eq

#check @ConjectureD.Analytic.eta_add_one
#check @ConjectureD.Analytic.eta_neg_inv
#check @ConjectureD.Analytic.eta_ne_zero
#check @ConjectureD.Analytic.eta_norm_sq_pos
#check @ConjectureD.Analytic.eta_norm_sq_S
#check @ConjectureD.Analytic.eta_norm_sq_T
#print ConjectureD.Analytic.etaInvariantDenominator
#check @ConjectureD.Analytic.etaInvariantDenominator_pos
#check @ConjectureD.Analytic.etaInvariantDenominator_S
#check @ConjectureD.Analytic.etaInvariantDenominator_T
#check @ConjectureD.Analytic.scalar_rank_one_integrable
#check @ConjectureD.Analytic.scalar_rank_one_integral
#check @ConjectureD.Analytic.scalar_rank_one_normalization
#check @ConjectureD.Analytic.scalar_origin_atom_transform
#print ConjectureD.Analytic.cosRootCoeff
#print ConjectureD.Analytic.cosRoot
#check @ConjectureD.Analytic.summable_cosRoot
#check @ConjectureD.Analytic.norm_cosRoot_le_exp
#check @ConjectureD.Analytic.norm_cosRoot_sub_one_le
#check @ConjectureD.Analytic.norm_cosRoot_mul_sub_one_le
#check @ConjectureD.Analytic.norm_cosRoot_mul_sub_one_div_le
#check @ConjectureD.Analytic.summable_cosRoot_mul_sub_one
#check @ConjectureD.Analytic.summable_weighted_cosRoot_mul_sub_one
#print ConjectureD.Analytic.cosRootSeries
#check @ConjectureD.Analytic.cosRootSeries_radius
#check @ConjectureD.Analytic.cosRoot_hasFPowerSeriesOnBall
#check @ConjectureD.Analytic.cosRoot_analyticAt
#check @ConjectureD.Analytic.cosRoot_continuous
#check @ConjectureD.Analytic.cosRoot_sq
#check @ConjectureD.Analytic.cosRoot_ofReal_nonneg
#check @ConjectureD.Analytic.norm_cosRoot_ofReal_le_one
#check @ConjectureD.Analytic.cosRoot_zero

#print axioms ModularForm.eta_ne_zero
#print axioms ModularForm.eta_comp_eq_csqrt_I_inv
#print axioms IsCoercive.continuousLinearEquivOfBilin
#print axioms ConjectureD.Analytic.eta_add_one
#print axioms ConjectureD.Analytic.eta_neg_inv
#print axioms ConjectureD.Analytic.eta_ne_zero
#print axioms ConjectureD.Analytic.eta_norm_sq_pos
#print axioms ConjectureD.Analytic.eta_norm_sq_S
#print axioms ConjectureD.Analytic.eta_norm_sq_T
#print axioms ConjectureD.Analytic.etaInvariantDenominator_pos
#print axioms ConjectureD.Analytic.etaInvariantDenominator_S
#print axioms ConjectureD.Analytic.etaInvariantDenominator_T
#print axioms ConjectureD.Analytic.scalar_rank_one_integrable
#print axioms ConjectureD.Analytic.scalar_rank_one_integral
#print axioms ConjectureD.Analytic.scalar_rank_one_normalization
#print axioms ConjectureD.Analytic.scalar_origin_atom_transform
#print axioms ConjectureD.Analytic.summable_cosRoot
#print axioms ConjectureD.Analytic.norm_cosRoot_le_exp
#print axioms ConjectureD.Analytic.norm_cosRoot_sub_one_le
#print axioms ConjectureD.Analytic.norm_cosRoot_mul_sub_one_le
#print axioms ConjectureD.Analytic.norm_cosRoot_mul_sub_one_div_le
#print axioms ConjectureD.Analytic.summable_cosRoot_mul_sub_one
#print axioms ConjectureD.Analytic.summable_weighted_cosRoot_mul_sub_one
#print axioms ConjectureD.Analytic.cosRootSeries_radius
#print axioms ConjectureD.Analytic.cosRoot_hasFPowerSeriesOnBall
#print axioms ConjectureD.Analytic.cosRoot_analyticAt
#print axioms ConjectureD.Analytic.cosRoot_continuous
#print axioms ConjectureD.Analytic.cosRoot_sq
#print axioms ConjectureD.Analytic.cosRoot_ofReal_nonneg
#print axioms ConjectureD.Analytic.norm_cosRoot_ofReal_le_one
#print axioms ConjectureD.Analytic.cosRoot_zero
