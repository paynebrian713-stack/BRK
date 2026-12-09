import Lean
-- immutable workspace ws_b1945df0e56d4c28834cef6e9cf81d2c
open Lean Elab Command
run_cmd do
  let raw : String := "∀ n : Nat, n + 0 = n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ n : Nat, n + 0 = n)
end BRKWorkspace
