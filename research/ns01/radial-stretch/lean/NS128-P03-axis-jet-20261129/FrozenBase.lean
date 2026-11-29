import Lean
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
-- immutable workspace ws_fd0cb153786348df9a04ae5b944baf5b
open Lean Elab Command
run_cmd do
  let raw : String := "let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nContDiff ℝ N (Function.uncurry Y) ∧\n(∀ r z : ℝ, Y (-r) z = Y r z ∧ Y r (-z) = Y r z) ∧\n(∀ z : ℝ, Y 0 z = Real.exp (-(z^2)) ∧\n HasDerivAt (fun r : ℝ => Y r z) 0 0 ∧\n HasDerivAt (fun r : ℝ => deriv (fun t : ℝ => Y t z) r) (H z/4) 0) ∧\n(∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →\n (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →\n (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →\n let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z\n ContDiff ℝ N (Function.uncurry y) ∧\n (∀ r z : ℝ, y (-r) z = y r z ∧ y r (-z) = y r z) ∧\n (∀ r z : ℝ, 2 ≤ |r| → y r z = 0) ∧\n (∀ z : ℝ,\n  y 0 z = Real.exp (-(z^2)) ∧\n  deriv (y 0) z = -2*z*Real.exp (-(z^2)) ∧\n  iteratedDeriv 2 (y 0) z = -H z ∧\n  deriv (fun r : ℝ => y r z) 0 = 0 ∧\n  HasDerivAt (fun r : ℝ => deriv (fun t : ℝ => y t z) r) (H z/4) 0 ∧\n  Filter.Tendsto (fun r : ℝ => deriv (fun t : ℝ => y t z) r / r)\n   (nhdsWithin 0 ({0}ᶜ : Set ℝ)) (nhds (H z/4)) ∧\n  iteratedDeriv 2 (y 0) z + 4*deriv (fun r : ℝ => deriv (fun t : ℝ => y t z) r) 0 = 0) ∧\n deriv (y 0) 1 ≠ 0)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
ContDiff ℝ N (Function.uncurry Y) ∧
(∀ r z : ℝ, Y (-r) z = Y r z ∧ Y r (-z) = Y r z) ∧
(∀ z : ℝ, Y 0 z = Real.exp (-(z^2)) ∧
 HasDerivAt (fun r : ℝ => Y r z) 0 0 ∧
 HasDerivAt (fun r : ℝ => deriv (fun t : ℝ => Y t z) r) (H z/4) 0) ∧
(∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
 (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
 (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
 let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
 ContDiff ℝ N (Function.uncurry y) ∧
 (∀ r z : ℝ, y (-r) z = y r z ∧ y r (-z) = y r z) ∧
 (∀ r z : ℝ, 2 ≤ |r| → y r z = 0) ∧
 (∀ z : ℝ,
  y 0 z = Real.exp (-(z^2)) ∧
  deriv (y 0) z = -2*z*Real.exp (-(z^2)) ∧
  iteratedDeriv 2 (y 0) z = -H z ∧
  deriv (fun r : ℝ => y r z) 0 = 0 ∧
  HasDerivAt (fun r : ℝ => deriv (fun t : ℝ => y t z) r) (H z/4) 0 ∧
  Filter.Tendsto (fun r : ℝ => deriv (fun t : ℝ => y t z) r / r)
   (nhdsWithin 0 ({0}ᶜ : Set ℝ)) (nhds (H z/4)) ∧
  iteratedDeriv 2 (y 0) z + 4*deriv (fun r : ℝ => deriv (fun t : ℝ => y t z) r) 0 = 0) ∧
 deriv (y 0) 1 ≠ 0))
end BRKWorkspace
