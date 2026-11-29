import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
-- immutable workspace ws_c378c70a75e143fdb3848ad972146716
open Lean Elab Command
run_cmd do
  let raw : String := "(∀ b : ℝ, 0 < b → ∀ n : ℕ,\n MeasureTheory.Integrable (fun z : ℝ => z^n * Real.exp (-b*z^2)) ∧\n 2*b * (∫ z : ℝ, z^(n+2) * Real.exp (-b*z^2)) =\n ((n+1 : ℕ) : ℝ) * (∫ z : ℝ, z^n * Real.exp (-b*z^2))) ∧\n(let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\n let Q : ℝ → ℝ := fun z => (-2*z*Real.exp (-(z^2))) *\n   (Real.exp (1/4-z^2)*(2+4*(1/4+z^2)))\n (MeasureTheory.Integrable (fun z : ℝ => (z^2*H z)^2) ∧\n  (∫ z : ℝ, (z^2*H z)^2) = (57/16 : ℝ)*Real.sqrt (Real.pi/2)) ∧\n (MeasureTheory.Integrable (fun z : ℝ => z^2*(H z)^2) ∧\n  (∫ z : ℝ, z^2*(H z)^2) = (7/4 : ℝ)*Real.sqrt (Real.pi/2)) ∧\n (MeasureTheory.Integrable (fun z : ℝ => (Q z)^2) ∧\n  (∫ z : ℝ, (Q z)^2) = (87/8 : ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)))"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := ((∀ b : ℝ, 0 < b → ∀ n : ℕ,
 MeasureTheory.Integrable (fun z : ℝ => z^n * Real.exp (-b*z^2)) ∧
 2*b * (∫ z : ℝ, z^(n+2) * Real.exp (-b*z^2)) =
 ((n+1 : ℕ) : ℝ) * (∫ z : ℝ, z^n * Real.exp (-b*z^2))) ∧
(let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
 let Q : ℝ → ℝ := fun z => (-2*z*Real.exp (-(z^2))) *
   (Real.exp (1/4-z^2)*(2+4*(1/4+z^2)))
 (MeasureTheory.Integrable (fun z : ℝ => (z^2*H z)^2) ∧
  (∫ z : ℝ, (z^2*H z)^2) = (57/16 : ℝ)*Real.sqrt (Real.pi/2)) ∧
 (MeasureTheory.Integrable (fun z : ℝ => z^2*(H z)^2) ∧
  (∫ z : ℝ, z^2*(H z)^2) = (7/4 : ℝ)*Real.sqrt (Real.pi/2)) ∧
 (MeasureTheory.Integrable (fun z : ℝ => (Q z)^2) ∧
  (∫ z : ℝ, (Q z)^2) = (87/8 : ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4))))
end BRKWorkspace
