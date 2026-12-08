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

namespace ProofData
open Lean

-- These values are references to already kernel-checked declarations, never
-- declarations reconstructed from untrusted data. Repr includes every field,
-- including constructor arities and recursor reduction rules.
deriving instance Repr for ConstantVal
deriving instance Repr for InductiveVal
deriving instance Repr for ConstructorVal
deriving instance Repr for RecursorRule
deriving instance Repr for RecursorVal

def frozenReferenceIdentity (ci : ConstantInfo) : Option String :=
  match ci with
  | .inductInfo v => some ("inductive:" ++ reprStr v)
  | .ctorInfo v => some ("constructor:" ++ reprStr v)
  | .recInfo v => some ("recursor:" ++ reprStr v)
  | _ => none

partial def nameParts : Name → Array Json
  | .anonymous => #[]
  | .str p s => (nameParts p).push (toJson (#[toJson "s",toJson s]))
  | .num p n => (nameParts p).push (toJson (#[toJson "n",toJson n]))
def nameJson (name : Name) : Json := toJson (nameParts name)

partial def levelJson : Level → Json
  | .zero => toJson (#[toJson "z"])
  | .succ p => toJson (#[toJson "s",levelJson p])
  | .max a b => toJson (#[toJson "m",levelJson a,levelJson b])
  | .imax a b => toJson (#[toJson "i",levelJson a,levelJson b])
  | .param n => toJson (#[toJson "p",nameJson n])
  | .mvar _ => Json.null

structure Table where
  seen : Std.HashMap Expr Nat := {}
  nodes : Array Json := #[]
abbrev Encode := StateRefT Table IO
def binderJson : BinderInfo → String
  | .default => "d"
  | .implicit => "i"
  | .strictImplicit => "s"
  | .instImplicit => "c"

partial def encode (e : Expr) : Encode Nat := do
  if let some n := (← get).seen[e]? then return n
  if let .mdata _ body := e then return ← encode body
  let node ← match e with
  | .bvar n => pure <| toJson (#[toJson "b",toJson n])
  | .sort l => pure <| toJson (#[toJson "s",levelJson l])
  | .const n ls => pure <| toJson (#[toJson "c",nameJson n,toJson (ls.map levelJson)])
  | .app f a => do
    let f ← encode f; let a ← encode a
    pure <| toJson (#[toJson "a",toJson f,toJson a])
  | .lam n t b bi => do
    let t ← encode t; let b ← encode b
    pure <| toJson (#[toJson "l",nameJson n,toJson t,toJson b,toJson (binderJson bi)])
  | .forallE n t b bi => do
    let t ← encode t; let b ← encode b
    pure <| toJson (#[toJson "f",nameJson n,toJson t,toJson b,toJson (binderJson bi)])
  | .letE n t v b nd => do
    let t ← encode t; let v ← encode v; let b ← encode b
    pure <| toJson (#[toJson "e",nameJson n,toJson t,toJson v,toJson b,toJson nd])
  | .lit (.natVal n) => pure <| toJson (#[toJson "n",toJson (toString n)])
  | .lit (.strVal s) => pure <| toJson (#[toJson "t",toJson s])
  | .proj n i v => do
    let v ← encode v
    pure <| toJson (#[toJson "p",nameJson n,toJson i,toJson v])
  | _ => throw <| IO.userError "nonclosed expression"
  let id := (← get).nodes.size
  if id > 1000000 then throw <| IO.userError "proof graph too large"
  modify fun s => {s with nodes := s.nodes.push node,seen := s.seen.insert e id}
  return id

def field (j : Json) (n : String) : IO Json :=
  match j.getObjVal? n with
  | .ok v => pure v
  | .error e => throw <| IO.userError e
def array (j : Json) : IO (Array Json) :=
  match j.getArr? with
  | .ok v => pure v
  | .error e => throw <| IO.userError e
def string (j : Json) : IO String :=
  match j.getStr? with
  | .ok v => pure v
  | .error e => throw <| IO.userError e
def natural (j : Json) : IO Nat :=
  match j.getNat? with
  | .ok v => pure v
  | .error e => throw <| IO.userError e
def boolean (j : Json) : IO Bool :=
  match j.getBool? with
  | .ok v => pure v
  | .error e => throw <| IO.userError e

def decodeName (j : Json) : IO Name := do
  let parts ← array j
  if parts.size > 128 then throw <| IO.userError "name too deep"
  let mut name := Name.anonymous
  for part in parts do
    let pair ← array part
    if pair.size != 2 then throw <| IO.userError "bad name component"
    match ← string pair[0]! with
    | "s" =>
      let s ← string pair[1]!
      if s.utf8ByteSize > 4096 then throw <| IO.userError "name component too long"
      name := .str name s
    | "n" => name := .num name (← natural pair[1]!)
    | _ => throw <| IO.userError "bad name tag"
  return name

partial def decodeLevel (j : Json) (depth : Nat := 0) : IO Level := do
  if depth>128 then throw <| IO.userError "universe too deep"
  let v ← array j
  if v.isEmpty then throw <| IO.userError "empty universe"
  match ← string v[0]! with
  | "z" => if v.size==1 then pure .zero else throw <| IO.userError "bad zero level"
  | "s" => if v.size==2 then return .succ (← decodeLevel v[1]! (depth+1)) else throw <| IO.userError "bad successor level"
  | "m" => if v.size==3 then return .max (← decodeLevel v[1]! (depth+1)) (← decodeLevel v[2]! (depth+1)) else throw <| IO.userError "bad max level"
  | "i" => if v.size==3 then return .imax (← decodeLevel v[1]! (depth+1)) (← decodeLevel v[2]! (depth+1)) else throw <| IO.userError "bad imax level"
  | "p" => if v.size==2 then return .param (← decodeName v[1]!) else throw <| IO.userError "bad param level"
  | _ => throw <| IO.userError "bad universe tag"

def decodeBinder (j : Json) : IO BinderInfo := do
  match ← string j with
  | "d" => pure .default
  | "i" => pure .implicit
  | "s" => pure .strictImplicit
  | "c" => pure .instImplicit
  | _ => throw <| IO.userError "bad binder"

def decodeNode (v : Array Json) (nodes : Array Expr) : IO Expr := do
  if v.isEmpty then throw <| IO.userError "empty expression node"
  let size := fun n => if v.size==n then pure () else throw <| IO.userError "bad node arity"
  let child := fun j => do
    let n ← natural j
    let some e := nodes[n]? | throw <| IO.userError "forward or cyclic expression reference"
    return e
  match ← string v[0]! with
  | "b" => do size 2; return Expr.bvar (← natural v[1]!)
  | "s" => do size 2; return Expr.sort (← decodeLevel v[1]!)
  | "c" => do
    size 3
    let levels ← (← array v[2]!).toList.mapM (fun j => decodeLevel j)
    return Expr.const (← decodeName v[1]!) levels
  | "a" => do size 3; return Expr.app (← child v[1]!) (← child v[2]!)
  | "l" => do size 5; return Expr.lam (← decodeName v[1]!) (← child v[2]!) (← child v[3]!) (← decodeBinder v[4]!)
  | "f" => do size 5; return Expr.forallE (← decodeName v[1]!) (← child v[2]!) (← child v[3]!) (← decodeBinder v[4]!)
  | "e" => do size 6; return Expr.letE (← decodeName v[1]!) (← child v[2]!) (← child v[3]!) (← child v[4]!) (← boolean v[5]!)
  | "n" => do
    size 2
    let s ← string v[1]!
    if s.length>4096 then throw <| IO.userError "literal too large"
    let some n := s.toNat? | throw <| IO.userError "bad natural literal"
    return Expr.lit (.natVal n)
  | "t" => do size 2; return Expr.lit (.strVal (← string v[1]!))
  | "p" => do size 4; return Expr.proj (← decodeName v[1]!) (← natural v[2]!) (← child v[3]!)
  | _ => throw <| IO.userError "unapproved expression tag"

def decodeNodes (j : Json) : IO (Array Expr) := do
  let input ← array j
  if input.size>1000000 then throw <| IO.userError "too many expression nodes"
  let mut nodes : Array Expr := #[]
  for item in input do
    nodes := nodes.push (← decodeNode (← array item) nodes)
  return nodes

def decodeConstants (payload : Json) : IO (Std.HashMap Name ConstantInfo) := do
  let nodes ← decodeNodes (← field payload "nodes")
  let decls ← array (← field payload "declarations")
  if decls.size>4096 then throw <| IO.userError "too many root declarations"
  let mut constants : Std.HashMap Name ConstantInfo := {}
  for d in decls do
    let name ← decodeName (← field d "name")
    if constants.contains name then throw <| IO.userError "duplicate declaration"
    let levels ← ((← array (← field d "levels")).toList.mapM decodeName)
    let all ← ((← array (← field d "all")).toList.mapM decodeName)
    if levels.length>64 || all.length>4096 then throw <| IO.userError "declaration parameter limit"
    let some type := nodes[← natural (← field d "type")]? | throw <| IO.userError "type root missing"
    let some value := nodes[← natural (← field d "value")]? | throw <| IO.userError "value root missing"
    let ci ← match ← string (← field d "kind") with
    | "theorem" => pure <| ConstantInfo.thmInfo {name,levelParams:=levels,type,value,all}
    | "definition" => do
      let hint ← string (← field d "hint")
      let hints ← match hint with
        | "a" => pure ReducibilityHints.abbrev
        | "o" => pure ReducibilityHints.opaque
        | "r" => do
          let height ← natural (← field d "height")
          if height>4294967295 then throw <| IO.userError "height overflow"
          pure <| ReducibilityHints.regular height.toUInt32
        | _ => throw <| IO.userError "invalid reduction hint"
      pure <| ConstantInfo.defnInfo {name,levelParams:=levels,type,value,hints,safety:=.safe,all}
    | "opaque" => pure <| ConstantInfo.opaqueInfo {name,levelParams:=levels,type,value,isUnsafe:=false,all}
    | _ => throw <| IO.userError "only definitions/theorems/opaque values supported; no new axioms or inductives"
    constants := constants.insert name ci
  return constants
end ProofData


unsafe def main (args : List String) : IO UInt32 := do
  try
    let [requestFile,outputFile] := args | throw <| IO.userError "request/output required"
    let .ok request := Json.parse (← IO.FS.readFile requestFile) | throw <| IO.userError "request JSON"
    let file ← required request "module_file"
    let .ok roots := request.getObjValAs? (Array String) "roots" | throw <| IO.userError "roots missing"
    let path : System.FilePath := file
    let mut files := #[path]
    for level in #[OLeanLevel.server,OLeanLevel.private] do
      let part := level.adjustFileName path
      if ← part.pathExists then files := files.push part
    let parts ← readModuleDataParts files
    let some (data,_) := parts.back? | throw <| IO.userError "empty module"
    let some (first,_) := parts[0]? | throw <| IO.userError "missing module header"
    let mut raw : Std.HashMap Name ConstantInfo := {}
    for n in data.constNames, ci in data.constants do raw := raw.insert n ci
    let mut pending := roots.map String.toName
    let mut seen : NameSet := {}
    let mut selected : Array ConstantInfo := #[]
    while !pending.isEmpty do
      let n := pending.back!; pending := pending.pop
      if seen.contains n then continue
      seen := seen.insert n
      if let some ci := raw[n]? then
        selected := selected.push ci; pending := pending ++ namesIn ci true
      if seen.size>100000 then throw <| IO.userError "extraction closure bound"
    let mut table : ProofData.Table := {}
    let mut declarations : Array Json := #[]
    let mut frozenReferences : Array Json := #[]
    for ci in selected do
      if let some identity := ProofData.frozenReferenceIdentity ci then
        if roots.contains ci.name.toString then
          throw <| IO.userError s!"export cannot be a frozen reference: {ci.name}"
        frozenReferences := frozenReferences.push <| Json.mkObj [
          ("name",ProofData.nameJson ci.name),("identity",toJson identity)]
        continue
      let kind ← match ci with
        | .thmInfo _ => pure "theorem"
        | .defnInfo _ => pure "definition"
        | .opaqueInfo _ => pure "opaque"
        | _ => throw <| IO.userError s!"new root declaration kind unsupported: {ci.name}"
      let some value := ci.value? true | throw <| IO.userError "missing proof/definition value"
      let (typeRoot,t) ← (ProofData.encode ci.type).run table; table := t
      let (valueRoot,t) ← (ProofData.encode value).run table; table := t
      let (hint,height) := match ci with
        | .defnInfo v => match v.hints with
          | .abbrev => ("a",(0:Nat))
          | .opaque => ("o",(0:Nat))
          | .regular h => ("r",h.toNat)
        | _ => ("o",(0:Nat))
      declarations := declarations.push <| Json.mkObj [("kind",toJson kind),("name",ProofData.nameJson ci.name),
        ("levels",toJson (ci.levelParams.map ProofData.nameJson)),("all",toJson (ci.all.map ProofData.nameJson)),
        ("type",toJson typeRoot),("value",toJson valueRoot),("hint",toJson hint),("height",toJson height)]
    IO.FS.writeFile outputFile <| (Json.mkObj [("schema",toJson (1:Nat)),("producer_authority",toJson "UNTRUSTED EXTRACTION ONLY"),
      ("imports",toJson (first.imports.map fun i => i.module.toString)),
      ("frozen_references",toJson frozenReferences),
      ("nodes",toJson table.nodes),("declarations",toJson declarations)]).compress
    return 0
  catch e => IO.eprintln s!"raw extraction failed: {e}"; return 1
