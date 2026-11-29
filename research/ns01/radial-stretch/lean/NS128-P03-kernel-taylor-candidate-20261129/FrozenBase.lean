import Lean
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Complex.Trigonometric
-- immutable workspace ws_92c809db801f4771bde7086356f8d5ec
open Lean Elab Command
run_cmd do
  let raw : String := "let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet F : ℝ → ℝ → ℝ := fun s z => iteratedDeriv 2 (q s) z\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet V : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet D : ℝ → ℝ := fun z => (1/2 : ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\n(∀ z : ℝ, F 0 z = -H z ∧ deriv (fun s : ℝ => F s z) 0 = 0) ∧\n(∀ s z : ℝ, |s| ≤ (1/2 : ℝ) →\n |F s z| ≤ V z ∧\n |iteratedDeriv 2 (fun t : ℝ => F t z) s| ≤ 2*D z ∧\n |F s z-F 0 z| ≤ s^2*D z)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
let F : ℝ → ℝ → ℝ := fun s z => iteratedDeriv 2 (q s) z
let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
let V : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
let D : ℝ → ℝ := fun z => (1/2 : ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
(∀ z : ℝ, F 0 z = -H z ∧ deriv (fun s : ℝ => F s z) 0 = 0) ∧
(∀ s z : ℝ, |s| ≤ (1/2 : ℝ) →
 |F s z| ≤ V z ∧
 |iteratedDeriv 2 (fun t : ℝ => F t z) s| ≤ 2*D z ∧
 |F s z-F 0 z| ≤ s^2*D z))
end BRKWorkspace
