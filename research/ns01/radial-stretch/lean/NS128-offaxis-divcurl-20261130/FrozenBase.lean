import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.SpecialFunctions.Sqrt
-- immutable workspace ws_be3ad260e6254d63b13131251a43f112
open Lean Elab Command
run_cmd do
  let raw : String := "let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r +\n (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z\n∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →\n(∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →\n(∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →\nlet y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z\nlet Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z\nlet ur : ℝ → ℝ → ℝ := fun r z => -r*deriv (y r) z\nlet uz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r\nContDiff ℝ 2 (Function.uncurry y) ∧\n(∀ r z : ℝ, 0 < r →\n deriv (fun t : ℝ => ur t z) r+ur r z/r+deriv (uz r) z = 0 ∧\n deriv (ur r) z-deriv (fun t : ℝ => uz t z) r = r*Ω r z ∧\n ur r z/r = -deriv (y r) z ∧\n deriv (fun w : ℝ => ur r w/r) z = -iteratedDeriv 2 (y r) z) ∧\n(let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\n let b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z\n let b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z\n let b3 : ℝ → ℝ → ℝ → ℝ := fun a b z =>\n  2*y (R a b) z+(R a b)*deriv (fun t : ℝ => y t z) (R a b)\n ∀ a b z : ℝ, 0 < R a b →\n deriv (fun t : ℝ => b1 t b z) a+deriv (fun t : ℝ => b2 a t z) b+deriv (b3 a b) z = 0 ∧\n deriv (fun t : ℝ => b3 a t z) b-deriv (b2 a b) z = -b*Ω (R a b) z ∧\n deriv (b1 a b) z-deriv (fun t : ℝ => b3 t b z) a = a*Ω (R a b) z ∧\n deriv (fun t : ℝ => b2 t b z) a-deriv (fun t : ℝ => b1 a t z) b = 0)"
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
let ur : ℝ → ℝ → ℝ := fun r z => -r*deriv (y r) z
let uz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r
ContDiff ℝ 2 (Function.uncurry y) ∧
(∀ r z : ℝ, 0 < r →
 deriv (fun t : ℝ => ur t z) r+ur r z/r+deriv (uz r) z = 0 ∧
 deriv (ur r) z-deriv (fun t : ℝ => uz t z) r = r*Ω r z ∧
 ur r z/r = -deriv (y r) z ∧
 deriv (fun w : ℝ => ur r w/r) z = -iteratedDeriv 2 (y r) z) ∧
(let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
 let b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z
 let b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z
 let b3 : ℝ → ℝ → ℝ → ℝ := fun a b z =>
  2*y (R a b) z+(R a b)*deriv (fun t : ℝ => y t z) (R a b)
 ∀ a b z : ℝ, 0 < R a b →
 deriv (fun t : ℝ => b1 t b z) a+deriv (fun t : ℝ => b2 a t z) b+deriv (b3 a b) z = 0 ∧
 deriv (fun t : ℝ => b3 a t z) b-deriv (b2 a b) z = -b*Ω (R a b) z ∧
 deriv (b1 a b) z-deriv (fun t : ℝ => b3 t b z) a = a*Ω (R a b) z ∧
 deriv (fun t : ℝ => b2 t b z) a-deriv (fun t : ℝ => b1 a t z) b = 0))
end BRKWorkspace
