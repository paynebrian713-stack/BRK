import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
-- immutable workspace ws_8241eb6068b840ab9025e55de7222ef5
open Lean Elab Command
run_cmd do
  let raw : String := "let A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\n∀ d : ℝ, 0 < d → d ≤ (1/4:ℝ) →\nlet l : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/l)\nlet v : Fin 5 → ℝ → ℝ := ![fun z => (d^2)⁻¹*|deriv Al z|,fun z => |H z|,\n  Ds,fun z => z^2*|H z|,fun z => |B z| *Vs z]\nlet beta : Fin 5 → ℝ := ![(∫ z : ℝ, (deriv A z)^2),(∫ z : ℝ, (H z)^2),\n  (∫ z : ℝ, (Ds z)^2),(∫ z : ℝ, (z^2*H z)^2),(∫ z : ℝ, (B z*Vs z)^2)]\n∀ i : Fin 5, (∀ z : ℝ, 0 ≤ v i z) ∧\n  MeasureTheory.MemLp (v i) 2 MeasureTheory.volume ∧\n  (∫ z : ℝ, (v i z)^2)=beta i ∧ 0 ≤ beta i\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
let Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
let Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
∀ d : ℝ, 0 < d → d ≤ (1/4:ℝ) →
let l : ℝ := (d^4)⁻¹
let Al : ℝ → ℝ := fun z => A (z/l)
let v : Fin 5 → ℝ → ℝ := ![fun z => (d^2)⁻¹*|deriv Al z|,fun z => |H z|,
  Ds,fun z => z^2*|H z|,fun z => |B z| *Vs z]
let beta : Fin 5 → ℝ := ![(∫ z : ℝ, (deriv A z)^2),(∫ z : ℝ, (H z)^2),
  (∫ z : ℝ, (Ds z)^2),(∫ z : ℝ, (z^2*H z)^2),(∫ z : ℝ, (B z*Vs z)^2)]
∀ i : Fin 5, (∀ z : ℝ, 0 ≤ v i z) ∧
  MeasureTheory.MemLp (v i) 2 MeasureTheory.volume ∧
  (∫ z : ℝ, (v i z)^2)=beta i ∧ 0 ≤ beta i
)
end BRKWorkspace
