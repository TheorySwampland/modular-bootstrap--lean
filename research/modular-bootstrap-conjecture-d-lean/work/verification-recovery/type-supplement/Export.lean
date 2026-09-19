import ConjectureD
import Lean

open Lean Meta Elab Command

set_option pp.all true
set_option pp.universes true
set_option pp.explicit true
set_option pp.fullNames true
set_option pp.funBinderTypes true
set_option pp.piBinderTypes true
set_option pp.coercions false
set_option pp.proofs true
set_option pp.deepTerms true
set_option pp.maxSteps 100000000
set_option maxRecDepth 10000
set_option maxHeartbeats 0

run_cmd liftTermElabM do
  let env ← getEnv
  let sourceSearchPath ← Lean.getSrcSearchPath
  let names : Array Name := #[
    `ConjectureD.Analytic.LocalPoisson.jetOperator_apply,
    `ConjectureD.Analytic.LocalPoisson.jetOperator_subtype_of_mem,
    `ConjectureD.Analytic.LocalPoisson.jetOperator_analyticAt,
    `ConjectureD.Analytic.LocalPoisson.jetOperator_analyticOnNhd]
  for name in names do
    let info ← getConstInfo name
    let some index := env.getModuleIdxFor? name
      | throwError "Missing declaration module for {name}"
    let some moduleName := env.allImportedModuleNames[index.toNat]?
      | throwError "Invalid declaration module index for {name}"
    unless moduleName == `ConjectureD.Analytic.LocalPoissonProjection do
      throwError "Unexpected module for {name}: {moduleName}"
    let range ← findDeclarationRanges? name
    let sourceLine := match range with
      | some range => toJson range.range.pos.line
      | none => Json.null
    let record := Json.mkObj [
      ("name", toJson name.toString),
      ("module", toJson moduleName.toString),
      ("universe_parameters", toJson (info.levelParams.map Name.toString)),
      ("source_line", sourceLine),
      ("complete_type", toJson ((← ppExpr info.type).pretty 100))]
    IO.println ("TYPE_SUPPLEMENT\t" ++ record.compress)
  for moduleName in #[`ConjectureD, `ConjectureD.Analytic.LocalPoissonProjection] do
    unless env.allImportedModuleNames.contains moduleName do
      throwError "Current canonical module was not imported: {moduleName}"
    let object ← IO.FS.realPath (← Lean.findOLean moduleName)
    let source ← IO.FS.realPath (← Lean.findLean sourceSearchPath moduleName)
    IO.println ("TYPE_SUPPLEMENT_MODULE\t" ++ (Json.mkObj [
      ("module", toJson moduleName.toString),
      ("source", toJson source.toString),
      ("olean", toJson object.toString)]).compress)
  IO.println ("TYPE_SUPPLEMENT_COUNT\t" ++ toString names.size)
