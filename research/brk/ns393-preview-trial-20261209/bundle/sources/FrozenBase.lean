import Lean
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Ring
-- immutable workspace ws_39a5734d86ea413a82c66fb698f8c4ba
open Lean Elab Command
run_cmd do
  let raw : String := "∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] (x o a b q c : E),\n  inner ℝ x c = 0 → inner ℝ o a = 0 →\n  ‖o + (a + b) + q + c‖ ^ 2 - ‖x + (o + (a + b) + q + c)‖ ^ 2 =\n    ‖o‖ ^ 2 + ‖a + b‖ ^ 2 + 2 * inner ℝ o b +\n      2 * inner ℝ (o + (a + b)) q + ‖q‖ ^ 2 - ‖x + (o + (a + b) + q)‖ ^ 2"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] (x o a b q c : E),
  inner ℝ x c = 0 → inner ℝ o a = 0 →
  ‖o + (a + b) + q + c‖ ^ 2 - ‖x + (o + (a + b) + q + c)‖ ^ 2 =
    ‖o‖ ^ 2 + ‖a + b‖ ^ 2 + 2 * inner ℝ o b +
      2 * inner ℝ (o + (a + b)) q + ‖q‖ ^ 2 - ‖x + (o + (a + b) + q)‖ ^ 2)
end BRKWorkspace
