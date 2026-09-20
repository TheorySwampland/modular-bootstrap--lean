import ConjectureD
import Lean

/- Readable endpoint and semantic review. No internal proof/instance expansion. -/
set_option pp.all false
set_option pp.explicit false
set_option pp.proofs false
set_option pp.fullNames true
set_option pp.funBinderTypes true
set_option pp.piBinderTypes true

#check @ConjectureD.markerFamily_refutes_uniform
#check @ConjectureD.Analytic.PoincareEnergyContinuation.generalThresholdSeed_smul
#check @ConjectureD.Analytic.PoincareEnergyContinuation.contDiffOn_generalThresholdSeed
#check @ConjectureD.Analytic.PoincareEnergyContinuation.analyticAt_generalThresholdSeed_energy
#check @ConjectureD.Analytic.PoincareEnergyContinuation.finiteContinuationOn_zero
#check @ConjectureD.Analytic.PoincareEnergyContinuation.finiteContinuationOn_eq_original
#check @ConjectureD.Analytic.PoincareEnergyContinuation.analyticOnNhd_finiteContinuationOn
#check @ConjectureD.Analytic.PoincareFourierContinuation.continuedFourierCoefficient_zero
#check @ConjectureD.Analytic.PoincareFourierContinuation.continuedFourierCoefficient_eq_series
#check @ConjectureD.Analytic.PoincareCentralZeta.exists_radius_centralZeta_analytic
#check @ConjectureD.Analytic.PoincareCentralZeta.centralQuotient_eq_dirichlet_common
#check @ConjectureD.Analytic.PoincareCentralZeta.thresholdFourierCoefficient_eq_centralZeta
#check @ConjectureD.Analytic.PoincareCentralZeta.exists_centralZeta_zero_joint_bound
#check @ConjectureD.Analytic.SpatialPoint.pointKernel_laplacian_recurrence
#check @ConjectureD.Analytic.SpatialPoint.integral_pointKernel
#check @ConjectureD.Analytic.SpatialPoint.summable_norm_spatialOrbit
#check @ConjectureD.Analytic.SpatialPoint.exists_pointKernel_orbit_joint_majorant
#check @ConjectureD.Analytic.SpatialPoint.continuous_spatialOrbitKernel
#check @ConjectureD.Analytic.SpatialPoint.integral_norm_spatialOrbitKernel
#check @ConjectureD.Analytic.SpatialPoint.integral_norm_spatialOrbitKernel_column
#check @ConjectureD.Analytic.CuspConstrainedThreshold.exists_spinOneConstrained_unitBand_mass_bound

#print ConjectureD.Analytic.PoincareEnergyContinuation.generalThresholdSeed
#print ConjectureD.Analytic.PoincareCentralZeta.centralZeta
#print ConjectureD.Analytic.SpatialPoint.pointKernel
#print ConjectureD.Analytic.SpatialPoint.spatialOrbitKernel

open Lean Meta Elab Command

run_cmd liftTermElabM do
  let env ← getEnv
  if env.contains `ConjectureD.Analytic.EllipticSobolev.weakSobolev._unsafe_rec then
    throwError "Generated partial companion remains after recursor repair"
  let owned := fun moduleName =>
    (`ConjectureD).isPrefixOf moduleName || (`FixedPointTheorems).isPrefixOf moduleName ||
      (`Homogenization).isPrefixOf moduleName
  let names := env.constants.fold (init := #[]) fun names name _ =>
    match env.getModuleIdxFor? name with
    | some index =>
      match env.allImportedModuleNames[index.toNat]? with
      | some moduleName => if owned moduleName then names.push name else names
      | none => names
    | none => names
  let mut allAxioms : NameSet := {}
  let mut unsafeNames : Array String := #[]
  for name in names do
    let info ← getConstInfo name
    if info.isUnsafe || info.isPartial then unsafeNames := unsafeNames.push name.toString
    for axiomName in (← collectAxioms name) do
      allAxioms := allAxioms.insert axiomName
  let allowed := #[`propext, `Classical.choice, `Quot.sound]
  let forbidden := allAxioms.toArray.filter fun name => !allowed.contains name
  let localModules := env.allImportedModuleNames.filter owned
  IO.println ("TRUST_SUMMARY\t" ++ (Json.mkObj [
    ("declaration_count", toJson names.size),
    ("local_module_count", toJson localModules.size),
    ("axioms", toJson (allAxioms.toArray.map Name.toString)),
    ("forbidden_axioms", toJson (forbidden.map Name.toString)),
    ("unsafe_or_partial", toJson unsafeNames)]).compress)
  IO.println ("LOCAL_MODULES\t" ++ (toJson (localModules.map Name.toString)).compress)
  unless forbidden.isEmpty && unsafeNames.isEmpty do
    throwError "Unexpected trust input or unsafe/partial local declaration"
