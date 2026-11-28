import Lean
-- immutable workspace ws_59df3fb8e9cc4485b703ec0d639371be
open Lean Elab Command
run_cmd do
  let raw : String := "∀ n : Nat, n+0=n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ n : Nat, n+0=n)
end BRKWorkspace
