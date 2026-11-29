import Lean
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.LocalExtr.Basic
-- immutable workspace ws_36736f889236469f995948017070e25c
open Lean Elab Command
run_cmd do
  let raw : String := "let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r +\n (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z\n(∀ r : ℝ,\n Filter.Tendsto (Y r) Filter.atTop (nhds (0 : ℝ)) ∧\n Filter.Tendsto (fun z : ℝ => deriv (fun t : ℝ => Y t z) r) Filter.atTop (nhds (0 : ℝ))) ∧\n(∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →\n (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →\n (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →\n let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z\n let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z\n (∀ r : ℝ, 0 < r →\n  Filter.Tendsto (Ω r) Filter.atTop (nhds (0 : ℝ)) ∧ Differentiable ℝ (Ω r)) ∧\n ∃ r : ℝ, 1 ≤ r ∧ r ≤ 2 ∧ deriv ρ r < 0 ∧\n r*deriv (deriv ρ) r+3*deriv ρ r = 0 ∧\n -r*deriv ρ r ≤ Ω r 0 ∧ 0 < Ω r 0 ∧\n ∃ Z : ℝ, 0 < Z ∧ Ω r Z < Ω r 0/2 ∧\n ∃ z : ℝ, 0 < z ∧ z < Z ∧\n deriv (Ω r) z = (Ω r Z-Ω r 0)/Z ∧\n deriv (Ω r) z < -Ω r 0/(2*Z) ∧ deriv (Ω r) z < 0)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
 iteratedDeriv 2 (fun t : ℝ => f t z) r +
 (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z
(∀ r : ℝ,
 Filter.Tendsto (Y r) Filter.atTop (nhds (0 : ℝ)) ∧
 Filter.Tendsto (fun z : ℝ => deriv (fun t : ℝ => Y t z) r) Filter.atTop (nhds (0 : ℝ))) ∧
(∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
 (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
 (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
 let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
 let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
 (∀ r : ℝ, 0 < r →
  Filter.Tendsto (Ω r) Filter.atTop (nhds (0 : ℝ)) ∧ Differentiable ℝ (Ω r)) ∧
 ∃ r : ℝ, 1 ≤ r ∧ r ≤ 2 ∧ deriv ρ r < 0 ∧
 r*deriv (deriv ρ) r+3*deriv ρ r = 0 ∧
 -r*deriv ρ r ≤ Ω r 0 ∧ 0 < Ω r 0 ∧
 ∃ Z : ℝ, 0 < Z ∧ Ω r Z < Ω r 0/2 ∧
 ∃ z : ℝ, 0 < z ∧ z < Z ∧
 deriv (Ω r) z = (Ω r Z-Ω r 0)/Z ∧
 deriv (Ω r) z < -Ω r 0/(2*Z) ∧ deriv (Ω r) z < 0))
end BRKWorkspace
