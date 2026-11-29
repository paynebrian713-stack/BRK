import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
-- immutable workspace ws_351e7bcc531f4d86b42cfb9e5a299822
open Lean Elab Command
run_cmd do
  let raw : String := "(∀ n : ℕ, 4 * (∫ z : ℝ, z^(n+2) * Real.exp (-2*z^2)) = ((n+1 : ℕ) : ℝ) * (∫ z : ℝ, z^n * Real.exp (-2*z^2))) ∧\n(∫ z : ℝ, ((1/2 : ℝ) * Real.exp (1/4-z^2) * (12+48*(1/4+z^2)+16*(1/4+z^2)^2))^2) = 647 * Real.exp (1/2) * Real.sqrt (Real.pi/2)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := ((∀ n : ℕ, 4 * (∫ z : ℝ, z^(n+2) * Real.exp (-2*z^2)) = ((n+1 : ℕ) : ℝ) * (∫ z : ℝ, z^n * Real.exp (-2*z^2))) ∧
(∫ z : ℝ, ((1/2 : ℝ) * Real.exp (1/4-z^2) * (12+48*(1/4+z^2)+16*(1/4+z^2)^2))^2) = 647 * Real.exp (1/2) * Real.sqrt (Real.pi/2))
end BRKWorkspace
