import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
-- immutable workspace ws_edabf32e78d1414e884d6170a8514e01
open Lean Elab Command
run_cmd do
  let raw : String := "let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r\nlet q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r\nlet pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z\nlet qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r\nlet qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z\n∃ C : ℝ, 1≤C ∧\nlet W : ℝ → ℝ := fun z => 2048*C*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))\n(∀ z : ℝ, 0≤W z) ∧ MeasureTheory.MemLp W 2 MeasureTheory.volume ∧\n(∀ r ∈ Set.Icc (0:ℝ) 2, ∀ z : ℝ,\n |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧\n |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let qker : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*qker (r*Real.cos θ) z)
∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let p : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => U s z) r
let q : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let pr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => p s z) r
let pz : ℝ → ℝ → ℝ := fun r z => deriv (p r) z
let qr : ℝ → ℝ → ℝ := fun r z => deriv (fun s : ℝ => q s z) r
let qz : ℝ → ℝ → ℝ := fun r z => deriv (q r) z
∃ C : ℝ, 1≤C ∧
let W : ℝ → ℝ := fun z => 2048*C*Real.exp 4*(1+z^2)^3*Real.exp (-(z^2))
(∀ z : ℝ, 0≤W z) ∧ MeasureTheory.MemLp W 2 MeasureTheory.volume ∧
(∀ r ∈ Set.Icc (0:ℝ) 2, ∀ z : ℝ,
 |p r z|≤W z ∧ |q r z|≤W z ∧ |pr r z|≤W z ∧
 |pz r z|≤W z ∧ |qr r z|≤W z ∧ |qz r z|≤W z)
)
end BRKWorkspace
