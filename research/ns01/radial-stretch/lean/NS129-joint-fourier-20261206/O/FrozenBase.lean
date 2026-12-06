import Lean
import Mathlib.Analysis.Distribution.SchwartzSpace.Fourier
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Tactic
-- immutable workspace ws_5cc1f47bd63f4fc9886c16ec1bf88f18
open Lean Elab Command
run_cmd do
  let raw : String := "∀ U : SchwartzMap (ℝ×ℝ) ℂ,\nlet R1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (1,0)\nlet R2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ R1 x (1,0)\n∃ (rows q H : ℝ → SchwartzMap ℝ ℂ),\n(∀ r z : ℝ,rows r z=U (r,z)) ∧\n(∀ r xi : ℝ,q xi r=SchwartzMap.fourierTransformCLM ℂ (rows r) xi) ∧\n(∀ r z : ℝ,H r z=R2 (r,z)+(3/(r:ℂ))*R1 (r,z)+deriv (deriv (rows r)) z) ∧\n(∀ r : ℝ,0<r → ∀ xi : ℝ,\n SchwartzMap.fourierTransformCLM ℂ (H r) xi=\n deriv (deriv (q xi)) r+3*(deriv (q xi) r/(r:ℂ))-(((2*Real.pi*xi)^2:ℝ):ℂ)*q xi r) ∧\n((∀ z : ℝ,R1 (0,z)=0) → ∀ xi : ℝ,deriv (q xi) 0=0)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (∀ U : SchwartzMap (ℝ×ℝ) ℂ,
let R1 : ℝ×ℝ → ℂ := fun x => fderiv ℝ U x (1,0)
let R2 : ℝ×ℝ → ℂ := fun x => fderiv ℝ R1 x (1,0)
∃ (rows q H : ℝ → SchwartzMap ℝ ℂ),
(∀ r z : ℝ,rows r z=U (r,z)) ∧
(∀ r xi : ℝ,q xi r=SchwartzMap.fourierTransformCLM ℂ (rows r) xi) ∧
(∀ r z : ℝ,H r z=R2 (r,z)+(3/(r:ℂ))*R1 (r,z)+deriv (deriv (rows r)) z) ∧
(∀ r : ℝ,0<r → ∀ xi : ℝ,
 SchwartzMap.fourierTransformCLM ℂ (H r) xi=
 deriv (deriv (q xi)) r+3*(deriv (q xi) r/(r:ℂ))-(((2*Real.pi*xi)^2:ℝ):ℂ)*q xi r) ∧
((∀ z : ℝ,R1 (0,z)=0) → ∀ xi : ℝ,deriv (q xi) 0=0)
)
end BRKWorkspace
