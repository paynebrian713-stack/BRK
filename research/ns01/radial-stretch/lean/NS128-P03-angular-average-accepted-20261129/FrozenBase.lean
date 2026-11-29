import Lean
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_55fc666d58094dadab4ea7db543a1e8d
open Lean Elab Command
run_cmd do
  let raw : String := "let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet F : ℝ → ℝ → ℝ := fun s z => iteratedDeriv 2 (q s) z\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet D : ℝ → ℝ := fun z => (1/2 : ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet V : ℝ → ℝ → ℝ := fun r z => -iteratedDeriv 2 (Y r) z\n(∀ θ : ℝ, 0 ≤ (2/Real.pi)*(Real.sin θ)^2) ∧\n(∫ θ in (0:ℝ)..Real.pi, (2/Real.pi)*(Real.sin θ)^2) = 1 ∧\n(∀ r z : ℝ, iteratedDeriv 2 (Y r) z = (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*F (r*Real.cos θ) z)) ∧\n(∀ r z : ℝ, 0 ≤ r → r ≤ (1/2:ℝ) →\n |V r z-H z| ≤ r^2*D z ∧ |V r z| ≤ Vs z)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
let F : ℝ → ℝ → ℝ := fun s z => iteratedDeriv 2 (q s) z
let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
let Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
let D : ℝ → ℝ := fun z => (1/2 : ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let V : ℝ → ℝ → ℝ := fun r z => -iteratedDeriv 2 (Y r) z
(∀ θ : ℝ, 0 ≤ (2/Real.pi)*(Real.sin θ)^2) ∧
(∫ θ in (0:ℝ)..Real.pi, (2/Real.pi)*(Real.sin θ)^2) = 1 ∧
(∀ r z : ℝ, iteratedDeriv 2 (Y r) z = (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*F (r*Real.cos θ) z)) ∧
(∀ r z : ℝ, 0 ≤ r → r ≤ (1/2:ℝ) →
 |V r z-H z| ≤ r^2*D z ∧ |V r z| ≤ Vs z))
end BRKWorkspace
