import Lean
import Lean.Util.FoldConsts
import Lean.Replay

open Lean

def required (j : Json) (key : String) : IO String :=
  match j.getObjValAs? String key with
  | .ok s => pure s
  | .error e => throw <| IO.userError e

def namesIn (ci : ConstantInfo) (proofs : Bool) : Array Name := Id.run do
  let mut result := ci.type.getUsedConstants
  match ci with
  | .defnInfo v => result := result ++ v.value.getUsedConstants
  | .opaqueInfo v => result := result ++ v.value.getUsedConstants
  | .thmInfo v => if proofs then result := result ++ v.value.getUsedConstants
  | .inductInfo v => result := result ++ v.ctors.toArray
  | _ => pure ()
  return result

def closure (lookup : Name → Option ConstantInfo) (roots : Array Name) (proofs : Bool) : IO (Array Name × Array Name) := do
  let mut pending := roots
  let mut seen : NameSet := {}
  let mut axioms : NameSet := {}
  while !pending.isEmpty do
    let n := pending.back!
    pending := pending.pop
    if seen.contains n then continue
    seen := seen.insert n
    let some ci := lookup n | throw <| IO.userError s!"missing declaration in actual closure: {n}"
    if ci.isAxiom then axioms := axioms.insert n
    pending := pending ++ namesIn ci proofs
    if seen.size > 1000000 then throw <| IO.userError "audit closure bound exceeded"
  return (seen.toArray.qsort Name.lt, axioms.toArray.qsort Name.lt)

def sameFrozenConstant (a b : ConstantInfo) : Bool :=
  match a,b with
  | .thmInfo x, .thmInfo y => x.type == y.type && x.levelParams == y.levelParams
  | _,_ => a == b

structure ExprTable where
  seen : Std.HashMap Expr Nat := {}
  nodes : Array Json := #[]

abbrev EncodeM := StateRefT ExprTable IO

partial def encodeExpr (e : Expr) : EncodeM Nat := do
  if let some id := (← get).seen[e]? then return id
  if let .mdata _ body := e then return ← encodeExpr body
  let node ← match e with
    | .bvar n => pure <| toJson (#[toJson "bvar",toJson n])
    | .sort level => pure <| toJson (#[toJson "sort",toJson (reprStr level)])
    | .const name levels => pure <| toJson (#[toJson "const",toJson name.toString,toJson (levels.map reprStr)])
    | .app f a => do
      let f ← encodeExpr f; let a ← encodeExpr a
      pure <| toJson (#[toJson "app",toJson f,toJson a])
    | .lam name type body bi => do
      let t ← encodeExpr type; let b ← encodeExpr body
      pure <| toJson (#[toJson "lam",toJson name.toString,toJson (reprStr bi),toJson t,toJson b])
    | .forallE name type body bi => do
      let t ← encodeExpr type; let b ← encodeExpr body
      pure <| toJson (#[toJson "forall",toJson name.toString,toJson (reprStr bi),toJson t,toJson b])
    | .letE name type value body nonDep => do
      let t ← encodeExpr type; let v ← encodeExpr value; let b ← encodeExpr body
      pure <| toJson (#[toJson "let",toJson name.toString,toJson t,toJson v,toJson b,toJson nonDep])
    | .lit (.natVal n) => pure <| toJson (#[toJson "nat",toJson (toString n)])
    | .lit (.strVal s) => pure <| toJson (#[toJson "str",toJson s])
    | .proj name index value => do
      let v ← encodeExpr value
      pure <| toJson (#[toJson "proj",toJson name.toString,toJson index,toJson v])
    | .mdata _ _ => throw <| IO.userError "unreachable metadata case"
    | .fvar _ | .mvar _ => throw <| IO.userError "unclosed constant expression"
  let id := (← get).nodes.size
  if id >= 1000000 then throw <| IO.userError "expression graph bound exceeded"
  modify fun s => {s with seen := s.seen.insert e id, nodes := s.nodes.push node}
  return id


unsafe def main (args : List String) : IO UInt32 := do
  try
    let [requestFile,outputFile] := args | throw <| IO.userError "request/output required"
    let .ok request := Json.parse (← IO.FS.readFile requestFile) | throw <| IO.userError "invalid request"
    let baseFile ← required request "base_file"
    let statementsFile ← required request "statements_file"
    let goalName ← required request "goal_name"
    initSearchPath (← findSysroot)
    let mut constants : Std.HashMap Name ConstantInfo := {}
    let mut imports : Array Import := #[]
    for file in #[baseFile,statementsFile] do
      let path : System.FilePath := file
      let mut files := #[path]
      for level in #[OLeanLevel.server,OLeanLevel.private] do
        let part := level.adjustFileName path
        if ← part.pathExists then files := files.push part
      let parts ← readModuleDataParts files
      let some (data,_) := parts.back? | throw <| IO.userError "empty module"
      let some (first,_) := parts[0]? | throw <| IO.userError "missing module header"
      if file == baseFile then imports := first.imports
      for n in data.constNames, ci in data.constants do constants := constants.insert n ci
    for imp in imports do
      let name := imp.module.toString
      if !((name == "Init" || name.startsWith "Init." || name == "Lean" || name.startsWith "Lean." || name == "Std" || name.startsWith "Std." || name.startsWith "Mathlib.") &&
          name.toList.all (fun c => c.isAlphanum || c == '_' || c == '.')) then
        throw <| IO.userError s!"unapproved frozen import: {name}"
    let env ← importModules imports {} (loadExts := false)
    let mut additions : Std.HashMap Name ConstantInfo := {}
    for (n,ci) in constants.toList do
      if (env.toKernelEnv.find? n).isNone then additions := additions.insert n ci
    let _ ← env.toKernelEnv.replay additions
    let lookup := fun n => constants[n]?.orElse (fun _ => env.toKernelEnv.find? n)
    let some (.defnInfo target) := lookup goalName.toName | throw <| IO.userError "missing target definition"
    if target.type != mkSort Level.zero then throw <| IO.userError "target is not a proposition"
    let (dependencies,axioms) ← closure lookup #[goalName.toName] true
    for name in dependencies do
      if let some ci := lookup name then
        if ci.isUnsafe then throw <| IO.userError s!"unsafe goal dependency: {name}"
    for ax in axioms do
      if !(#[``Classical.choice,``Quot.sound,``propext]).contains ax then
        throw <| IO.userError s!"unapproved axiom in goal: {ax}"
    let (root,table) ← (encodeExpr target.value).run {}
    let mut table := table
    let mut definitions : Array Json := #[]
    for name in dependencies do
      if let some ci := constants[name]? then
        if !ci.isTheorem then
          if let some value := ci.value? true then
            let (valueRoot,next) ← (encodeExpr value).run table
            table := next
            definitions := definitions.push <| Json.mkObj [("name",toJson name.toString),("value_root",toJson valueRoot)]
    IO.FS.writeFile outputFile <| (Json.mkObj [("status",toJson "goal-kernel-checked"),
      ("goal",toJson goalName),("root",toJson root),("nodes",toJson table.nodes),
      ("owned_definitions",toJson definitions),("actual_axioms",toJson (axioms.map Name.toString))]).compress
    return 0
  catch e => IO.eprintln s!"goal inspection failed: {e}"; return 1
