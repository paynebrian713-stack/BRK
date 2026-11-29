import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.Prod
-- immutable workspace ws_5e46a4b6c63b457696010a459f15afed
open Lean Elab Command
run_cmd do
  let raw : String := "let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r +\n (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z\n∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →\n(∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →\n(∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →\nlet y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z\nlet Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z\nlet D : ℝ × ℝ → ℝ := fun p => deriv (Ω p.1) p.2\nlet W : ℝ × ℝ → ℝ := fun p => if 0 < p.1 then p.1*(D p)^2 else 0\nContinuousOn D {p : ℝ × ℝ | 0 < p.1} ∧\n(∀ r z : ℝ, 0 < r → (r < 1 ∨ 2 < r) → D (r,z) = 0) ∧\n(∃ C : ℝ, 0 ≤ C ∧ ∀ r z : ℝ, 1 ≤ r → r ≤ 2 →\n |D (r,z)| ≤ C*(1+z^2)*Real.exp (4-z^2)) ∧\nMeasureTheory.Integrable W (MeasureTheory.volume.prod MeasureTheory.volume) ∧\n0 < ∫ p : ℝ × ℝ, W p ∂(MeasureTheory.volume.prod MeasureTheory.volume)"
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
∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
(∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
(∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
let D : ℝ × ℝ → ℝ := fun p => deriv (Ω p.1) p.2
let W : ℝ × ℝ → ℝ := fun p => if 0 < p.1 then p.1*(D p)^2 else 0
ContinuousOn D {p : ℝ × ℝ | 0 < p.1} ∧
(∀ r z : ℝ, 0 < r → (r < 1 ∨ 2 < r) → D (r,z) = 0) ∧
(∃ C : ℝ, 0 ≤ C ∧ ∀ r z : ℝ, 1 ≤ r → r ≤ 2 →
 |D (r,z)| ≤ C*(1+z^2)*Real.exp (4-z^2)) ∧
MeasureTheory.Integrable W (MeasureTheory.volume.prod MeasureTheory.volume) ∧
0 < ∫ p : ℝ × ℝ, W p ∂(MeasureTheory.volume.prod MeasureTheory.volume))
end BRKWorkspace
