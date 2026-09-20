import ConjectureD
import Lean

/-!
This file is appended after the project imports by `script/verify.py`.
It inspects the actual imported environment; it does not introduce assumptions.
The transitive axiom collector is the implementation used by `#print axioms`.
-/

open Lean Meta Elab Command

set_option pp.all true
set_option pp.universes true
set_option pp.explicit true
set_option pp.fullNames true
set_option pp.funBinderTypes true
set_option pp.piBinderTypes true
set_option pp.coercions false
set_option pp.notation false
set_option pp.deepTerms true
set_option pp.instances true
set_option pp.proofs true
set_option pp.maxSteps 100000000
set_option maxRecDepth 10000
set_option maxHeartbeats 0

run_cmd liftTermElabM do
  let env ← getEnv
  -- Review fields retain notation while sharing the no-truncation/proof settings.
  let reviewOptions := fun (options : Options) =>
    options.setBool `pp.all false |>.setBool `pp.explicit false
      |>.setBool `pp.notation true |>.setBool `pp.coercions true
      |>.setBool `pp.fieldNotation true |>.setBool `pp.structureInstances true
      |>.setBool `pp.match true |>.setBool `pp.tagAppFns false
      |>.setBool `pp.privateNames false |>.setBool `pp.letVarTypes false
      |>.setBool `pp.piBinderNames false |>.setBool `pp.structureInstanceTypes false
  let moduleOf := fun name => do
    let index ← env.getModuleIdxFor? name
    env.allImportedModuleNames[index.toNat]?
  let names := env.constants.fold (init := #[]) fun names name _ =>
    match moduleOf name with
    | some moduleName =>
      if (`ConjectureD).isPrefixOf moduleName || (`FixedPointTheorems).isPrefixOf moduleName ||
          (`Homogenization).isPrefixOf moduleName then
        names.push name
      else names
    | none => names
  let names := names.qsort Name.lt
  let mut allAxioms : NameSet := {}
  for name in names do
    let info ← getConstInfo name
    let typeText := (← ppExpr info.type).pretty 100
    let reviewType ← withOptions reviewOptions do
      return (← ppExpr info.type).pretty 100
    let valueText ← match info.value? with
      | some value => pure <| Json.str ((← ppExpr value).pretty 100)
      | none => pure Json.null
    let reviewValue ← withOptions reviewOptions do
      match info.value? with
      | some value => pure <| Json.str ((← ppExpr value).pretty 100)
      | none => pure Json.null
    let kind := match info with
      | .axiomInfo _ => "axiom"
      | .defnInfo _ => "definition"
      | .thmInfo _ => "theorem"
      | .opaqueInfo _ => "opaque"
      | .quotInfo _ => "quotient"
      | .inductInfo _ => "inductive"
      | .ctorInfo _ => "constructor"
      | .recInfo _ => "recursor"
    let axioms ← collectAxioms name
    for axiomName in axioms do
      allAxioms := allAxioms.insert axiomName
    let range ← findDeclarationRanges? name
    let sourceLine := match range with
      | some range => toJson range.range.pos.line
      | none => Json.null
    let typeDependencies := info.type.getUsedConstants.qsort Name.lt
    let valueDependencies := match info.value? (allowOpaque := true) with
      | some value => value.getUsedConstants.qsort Name.lt
      | none => #[]
    let record := Json.mkObj [
      ("name", toJson name.toString),
      ("module", toJson ((moduleOf name).map Name.toString)),
      ("kind", toJson kind),
      ("universe_parameters", toJson (info.levelParams.map Name.toString)),
      ("complete_type", toJson typeText),
      ("review_type", toJson reviewType),
      ("definition", valueText),
      ("review_definition", reviewValue),
      ("source_line", sourceLine),
      ("unsafe", toJson info.isUnsafe),
      ("partial", toJson info.isPartial),
      ("axioms", toJson (axioms.map Name.toString)),
      ("type_dependencies", toJson (typeDependencies.map Name.toString)),
      ("value_dependencies", toJson (valueDependencies.map Name.toString))]
    IO.println ("DECLARATION\t" ++ record.compress)
  for name in allAxioms.toArray.qsort Name.lt do
    let info ← getConstInfo name
    let record := Json.mkObj [
      ("name", toJson name.toString),
      ("module", toJson ((moduleOf name).map Name.toString)),
      ("complete_type", toJson ((← ppExpr info.type).pretty 100))]
    IO.println ("AXIOM\t" ++ record.compress)
  IO.println ("MODULES\t" ++
    (toJson (env.allImportedModuleNames.map Name.toString)).compress)
  let sourceSearchPath ← Lean.getSrcSearchPath
  for moduleName in env.allImportedModuleNames do
    let olean ← IO.FS.realPath (← Lean.findOLean moduleName)
    let source ← IO.FS.realPath (← Lean.findLean sourceSearchPath moduleName)
    IO.println ("MODULE_SOURCE\t" ++ (Json.mkObj [
      ("module", toJson moduleName.toString),
      ("olean", toJson olean.toString),
      ("source", toJson source.toString)]).compress)
