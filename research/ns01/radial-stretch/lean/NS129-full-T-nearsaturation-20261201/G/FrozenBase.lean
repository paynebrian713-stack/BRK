import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
-- immutable workspace ws_39c2cf6bb9d142c8aa25e5e52c498fe8
open Lean Elab Command
run_cmd do
  let raw : String := "let A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet D3 : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\n(∀ z : ℝ, deriv A z=B z ∧ deriv B z= -H z ∧ deriv (deriv B) z=D3 z ∧ |B z| ≤ 1) ∧\n(MeasureTheory.MemLp A 2 MeasureTheory.volume ∧ (∫ z : ℝ, (A z)^2)=I0) ∧\n(MeasureTheory.MemLp B 2 MeasureTheory.volume ∧ (∫ z : ℝ, (B z)^2)=I0) ∧\n(MeasureTheory.MemLp H 2 MeasureTheory.volume ∧ (∫ z : ℝ, (H z)^2)=3*I0) ∧\n(MeasureTheory.MemLp (deriv (deriv B)) 2 MeasureTheory.volume ∧\n (∫ z : ℝ, (deriv (deriv B) z)^2)=15*I0) ∧\n(∀ ell : ℝ, 0 < ell → let Al : ℝ → ℝ := fun z => A (z/ell)\n (MeasureTheory.MemLp Al 2 MeasureTheory.volume ∧ (∫ z : ℝ, (Al z)^2)=ell*I0) ∧\n (MeasureTheory.MemLp (deriv Al) 2 MeasureTheory.volume ∧ (∫ z : ℝ, (deriv Al z)^2)=ell⁻¹*I0) ∧\n (MeasureTheory.MemLp (deriv (deriv Al)) 2 MeasureTheory.volume ∧\n  (∫ z : ℝ, (deriv (deriv Al) z)^2)=ell⁻¹^3*(3*I0)))\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
let D3 : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))
let I0 : ℝ := Real.sqrt (Real.pi/2)
(∀ z : ℝ, deriv A z=B z ∧ deriv B z= -H z ∧ deriv (deriv B) z=D3 z ∧ |B z| ≤ 1) ∧
(MeasureTheory.MemLp A 2 MeasureTheory.volume ∧ (∫ z : ℝ, (A z)^2)=I0) ∧
(MeasureTheory.MemLp B 2 MeasureTheory.volume ∧ (∫ z : ℝ, (B z)^2)=I0) ∧
(MeasureTheory.MemLp H 2 MeasureTheory.volume ∧ (∫ z : ℝ, (H z)^2)=3*I0) ∧
(MeasureTheory.MemLp (deriv (deriv B)) 2 MeasureTheory.volume ∧
 (∫ z : ℝ, (deriv (deriv B) z)^2)=15*I0) ∧
(∀ ell : ℝ, 0 < ell → let Al : ℝ → ℝ := fun z => A (z/ell)
 (MeasureTheory.MemLp Al 2 MeasureTheory.volume ∧ (∫ z : ℝ, (Al z)^2)=ell*I0) ∧
 (MeasureTheory.MemLp (deriv Al) 2 MeasureTheory.volume ∧ (∫ z : ℝ, (deriv Al z)^2)=ell⁻¹*I0) ∧
 (MeasureTheory.MemLp (deriv (deriv Al)) 2 MeasureTheory.volume ∧
  (∫ z : ℝ, (deriv (deriv Al) z)^2)=ell⁻¹^3*(3*I0)))
)
end BRKWorkspace
