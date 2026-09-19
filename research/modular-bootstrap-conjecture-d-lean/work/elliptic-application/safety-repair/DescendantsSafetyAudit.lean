import Homogenization.Geometry.TriadicPartition
import Lean

open Lean Elab Command

set_option pp.all true
#print Homogenization.descendantsAtDepth
#print axioms Homogenization.descendantsAtDepth
#check @Homogenization.descendantsAtDepth_zero
#check @Homogenization.descendantsAtDepth_succ
#print axioms Homogenization.descendantsAtDepth_zero
#print axioms Homogenization.descendantsAtDepth_succ

example {d : ℕ} (Q : Homogenization.TriadicCube d) :
    Homogenization.descendantsAtDepth Q 0 = {Q} := rfl
example {d : ℕ} (Q : Homogenization.TriadicCube d) (n : ℕ) :
    Homogenization.descendantsAtDepth Q (n+1) =
      (Homogenization.descendantsAtDepth Q n).biUnion Homogenization.childCubes := rfl

run_cmd do
  let env ← getEnv
  let mut names : Array Name := #[]
  for (name, _) in env.constants.toList do
    if let some index := env.getModuleIdxFor? name then
      if env.allImportedModuleNames[index.toNat]? == some `Homogenization.Geometry.TriadicCube then
        names := names.push name
  for name in names.qsort Name.lt do
    let some info := env.find? name | throwError "Missing inspected declaration"
    let record := Json.mkObj [("name",toJson name.toString),("unsafe",toJson info.isUnsafe),
      ("partial",toJson info.isPartial)]
    IO.println ("SAFETY\t" ++ record.compress)
    if info.isUnsafe || info.isPartial then throwError "Forbidden safety declaration: {name}"
  if (env.find? `Homogenization.descendantsAtDepth._unsafe_rec).isSome then
    throwError "Old partial implementation remains"
  IO.println ("SAFETY_COUNT\t" ++ toString names.size)
