import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
-- immutable workspace ws_787ecfe3beed4c94acf84d2a46cb6ca9
open Lean Elab Command
run_cmd do
  let raw : String := "∀ n : ℕ, MeasureTheory.MemLp (fun z : ℝ => z ^ n * Real.exp (-(z ^ 2))) 2 MeasureTheory.volume"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ n : ℕ, MeasureTheory.MemLp (fun z : ℝ => z ^ n * Real.exp (-(z ^ 2))) 2 MeasureTheory.volume)
end BRKWorkspace
