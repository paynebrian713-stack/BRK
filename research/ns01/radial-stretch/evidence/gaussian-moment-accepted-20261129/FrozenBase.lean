import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
-- immutable workspace ws_e35786f807c446a49af261908051724f
open Lean Elab Command
run_cmd do
  let raw : String := "(∫ z : ℝ, ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2))) ^ 2) = 3 * Real.sqrt (Real.pi / 2) ∧ 0 < (∫ z : ℝ, ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2))) ^ 2)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := ((∫ z : ℝ, ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2))) ^ 2) = 3 * Real.sqrt (Real.pi / 2) ∧ 0 < (∫ z : ℝ, ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2))) ^ 2))
end BRKWorkspace
