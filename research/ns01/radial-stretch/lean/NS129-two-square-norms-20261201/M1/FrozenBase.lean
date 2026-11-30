import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
-- immutable workspace ws_a165756f120d4eda9b04594e7abe2539
open Lean Elab Command
run_cmd do
  let raw : String := "let D : ℝ → ℝ := fun z => (1/2 : ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\nlet V : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet W : ℝ → ℝ := fun z => (2+4*z^2)*Real.exp (-(z^2))\n(∀ z : ℝ, 0 ≤ D z ∧ |H z| ≤ W z) ∧\n(MeasureTheory.Integrable (fun z : ℝ => D z*V z) ∧\n (∫ z : ℝ, D z*V z) = 104*Real.exp (1/2)*Real.sqrt (Real.pi/2)) ∧\n(MeasureTheory.Integrable (fun z : ℝ => D z*W z) ∧\n (∫ z : ℝ, D z*W z) = 83*Real.exp (1/4)*Real.sqrt (Real.pi/2)) ∧\n(MeasureTheory.Integrable (fun z : ℝ => D z*|H z|) ∧\n (∫ z : ℝ, D z*|H z|) ≤ 83*Real.exp (1/4)*Real.sqrt (Real.pi/2)) ∧\n(MeasureTheory.Integrable (fun z : ℝ => D z*(V z+|H z|)) ∧\n (∫ z : ℝ, D z*(V z+|H z|)) ≤\n (104*Real.exp (1/2)+83*Real.exp (1/4))*Real.sqrt (Real.pi/2))"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let D : ℝ → ℝ := fun z => (1/2 : ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
let V : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
let W : ℝ → ℝ := fun z => (2+4*z^2)*Real.exp (-(z^2))
(∀ z : ℝ, 0 ≤ D z ∧ |H z| ≤ W z) ∧
(MeasureTheory.Integrable (fun z : ℝ => D z*V z) ∧
 (∫ z : ℝ, D z*V z) = 104*Real.exp (1/2)*Real.sqrt (Real.pi/2)) ∧
(MeasureTheory.Integrable (fun z : ℝ => D z*W z) ∧
 (∫ z : ℝ, D z*W z) = 83*Real.exp (1/4)*Real.sqrt (Real.pi/2)) ∧
(MeasureTheory.Integrable (fun z : ℝ => D z*|H z|) ∧
 (∫ z : ℝ, D z*|H z|) ≤ 83*Real.exp (1/4)*Real.sqrt (Real.pi/2)) ∧
(MeasureTheory.Integrable (fun z : ℝ => D z*(V z+|H z|)) ∧
 (∫ z : ℝ, D z*(V z+|H z|)) ≤
 (104*Real.exp (1/2)+83*Real.exp (1/4))*Real.sqrt (Real.pi/2)))
end BRKWorkspace
