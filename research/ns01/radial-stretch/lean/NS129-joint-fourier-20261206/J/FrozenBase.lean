import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Tactic
-- immutable workspace ws_cd8dce42feab4a46a68682f5fc7eb690
open Lean Elab Command
run_cmd do
  let raw : String := "∀ U : SchwartzMap (ℝ×ℝ) ℂ,\nlet R1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (1,0)\nlet R2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ R1 x (1,0)\n∃ (rows q : ℝ → SchwartzMap ℝ ℂ),\n(∀ r z : ℝ,rows r z=U (r,z)) ∧\n(∀ r xi : ℝ,q xi r=SchwartzMap.fourierTransformCLM ℂ (rows r) xi) ∧\n(∀ xi r : ℝ,deriv (q xi) r=∫ z : ℝ,Real.fourierChar (-inner ℝ z xi) • R1 (r,z)) ∧\n(∀ xi r : ℝ,deriv (deriv (q xi)) r=∫ z : ℝ,Real.fourierChar (-inner ℝ z xi) • R2 (r,z)) ∧\n((∀ z : ℝ,R1 (0,z)=0) → ∀ xi : ℝ,deriv (q xi) 0=0)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ U : SchwartzMap (ℝ×ℝ) ℂ,
let R1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (1,0)
let R2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ R1 x (1,0)
∃ (rows q : ℝ → SchwartzMap ℝ ℂ),
(∀ r z : ℝ,rows r z=U (r,z)) ∧
(∀ r xi : ℝ,q xi r=SchwartzMap.fourierTransformCLM ℂ (rows r) xi) ∧
(∀ xi r : ℝ,deriv (q xi) r=∫ z : ℝ,Real.fourierChar (-inner ℝ z xi) • R1 (r,z)) ∧
(∀ xi r : ℝ,deriv (deriv (q xi)) r=∫ z : ℝ,Real.fourierChar (-inner ℝ z xi) • R2 (r,z)) ∧
((∀ z : ℝ,R1 (0,z)=0) → ∀ xi : ℝ,deriv (q xi) 0=0)
)
end BRKWorkspace
