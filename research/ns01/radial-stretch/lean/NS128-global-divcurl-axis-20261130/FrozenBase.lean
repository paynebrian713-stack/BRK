import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
-- immutable workspace ws_7efa34d0f2644e46bf0aba1b68f4213c
open Lean Elab Command
run_cmd do
  let raw : String := "let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r +\n (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z\nlet R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\n∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →\n(∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →\n(∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →\nlet y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z\nlet Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z\nlet Ωc : (ℝ × ℝ) × ℝ → ℝ := fun p =>\n if 0 < R p.1.1 p.1.2 then Ω (R p.1.1 p.1.2) p.2 else 0\nlet b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z\nlet b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z\nlet b3 : ℝ → ℝ → ℝ → ℝ := fun a b z =>\n 2*y (R a b) z+(R a b)*deriv (fun t : ℝ => y t z) (R a b)\nContDiff ℝ N (fun p : (ℝ × ℝ) × ℝ =>\n ((b1 p.1.1 p.1.2 p.2,b2 p.1.1 p.1.2 p.2),b3 p.1.1 p.1.2 p.2)) ∧\nContDiff ℝ N Ωc ∧\n(∀ a b z : ℝ,\n deriv (fun t : ℝ => b1 t b z) a+deriv (fun t : ℝ => b2 a t z) b+deriv (b3 a b) z = 0 ∧\n deriv (fun t : ℝ => b3 a t z) b-deriv (b2 a b) z = -b*Ωc ((a,b),z) ∧\n deriv (b1 a b) z-deriv (fun t : ℝ => b3 t b z) a = a*Ωc ((a,b),z) ∧\n deriv (fun t : ℝ => b2 t b z) a-deriv (fun t : ℝ => b1 a t z) b = 0) ∧\n(∀ p : (ℝ × ℝ) × ℝ, R p.1.1 p.1.2 < 1 ∨ 2 < R p.1.1 p.1.2 → Ωc p = 0) ∧\n(∀ a b z : ℝ, 0 < R a b → Ωc ((a,b),z) = Ω (R a b) z) ∧\n(∀ z : ℝ, Ωc ((0,0),z) = 0)\n"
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
let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
(∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
(∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
let Ωc : (ℝ × ℝ) × ℝ → ℝ := fun p =>
 if 0 < R p.1.1 p.1.2 then Ω (R p.1.1 p.1.2) p.2 else 0
let b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z
let b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z
let b3 : ℝ → ℝ → ℝ → ℝ := fun a b z =>
 2*y (R a b) z+(R a b)*deriv (fun t : ℝ => y t z) (R a b)
ContDiff ℝ N (fun p : (ℝ × ℝ) × ℝ =>
 ((b1 p.1.1 p.1.2 p.2,b2 p.1.1 p.1.2 p.2),b3 p.1.1 p.1.2 p.2)) ∧
ContDiff ℝ N Ωc ∧
(∀ a b z : ℝ,
 deriv (fun t : ℝ => b1 t b z) a+deriv (fun t : ℝ => b2 a t z) b+deriv (b3 a b) z = 0 ∧
 deriv (fun t : ℝ => b3 a t z) b-deriv (b2 a b) z = -b*Ωc ((a,b),z) ∧
 deriv (b1 a b) z-deriv (fun t : ℝ => b3 t b z) a = a*Ωc ((a,b),z) ∧
 deriv (fun t : ℝ => b2 t b z) a-deriv (fun t : ℝ => b1 a t z) b = 0) ∧
(∀ p : (ℝ × ℝ) × ℝ, R p.1.1 p.1.2 < 1 ∨ 2 < R p.1.1 p.1.2 → Ωc p = 0) ∧
(∀ a b z : ℝ, 0 < R a b → Ωc ((a,b),z) = Ω (R a b) z) ∧
(∀ z : ℝ, Ωc ((0,0),z) = 0)
)
end BRKWorkspace
