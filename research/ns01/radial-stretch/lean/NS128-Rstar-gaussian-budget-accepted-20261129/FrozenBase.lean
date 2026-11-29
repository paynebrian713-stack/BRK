import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
-- immutable workspace ws_b2fec798e23a49ce8b5d0da81d6cc4e1
open Lean Elab Command
run_cmd do
  let raw : String := "let R : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(12*(1+z^2)+8*(1+z^2)^3)\n(∀ z : ℝ, 0 < R z) ∧\nMeasureTheory.MemLp R 2 MeasureTheory.volume ∧\nMeasureTheory.Integrable (fun z : ℝ => (R z)^2) ∧\n(∫ z : ℝ, (R z)^2) = (169747/64 : ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/2) ∧\n0 < (∫ z : ℝ, (R z)^2)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let R : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(12*(1+z^2)+8*(1+z^2)^3)
(∀ z : ℝ, 0 < R z) ∧
MeasureTheory.MemLp R 2 MeasureTheory.volume ∧
MeasureTheory.Integrable (fun z : ℝ => (R z)^2) ∧
(∫ z : ℝ, (R z)^2) = (169747/64 : ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/2) ∧
0 < (∫ z : ℝ, (R z)^2))
end BRKWorkspace
