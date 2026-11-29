import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.ContDiff.Deriv
-- immutable workspace ws_73eaf7726da943c7827950533c6b3c36
open Lean Elab Command
run_cmd do
  let raw : String := "let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\nlet Yc : (ℝ × ℝ) × ℝ → ℝ := fun p => Y (R p.1.1 p.1.2) p.2\n(∀ a b z : ℝ, Y (R a b) z =\n (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,\n q (t*(a*Real.cos θ+b*Real.sin θ)) z))) ∧\nContDiff ℝ N Yc ∧\n(∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →\n (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →\n (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →\n let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z\n let yc : (ℝ × ℝ) × ℝ → ℝ := fun p => y (R p.1.1 p.1.2) p.2\n let b1 : (ℝ × ℝ) × ℝ → ℝ := fun p =>\n  -p.1.1*deriv (fun z : ℝ => yc (p.1,z)) p.2\n let b2 : (ℝ × ℝ) × ℝ → ℝ := fun p =>\n  -p.1.2*deriv (fun z : ℝ => yc (p.1,z)) p.2\n let b3 : (ℝ × ℝ) × ℝ → ℝ := fun p =>\n  2*yc p+p.1.1*deriv (fun a : ℝ => yc ((a,p.1.2),p.2)) p.1.1+\n  p.1.2*deriv (fun b : ℝ => yc ((p.1.1,b),p.2)) p.1.2\n ContDiff ℝ N yc ∧\n ContDiff ℝ N (fun p => ((b1 p,b2 p),b3 p)) ∧\n (∀ a b z : ℝ, 0 < R a b →\n  b1 ((a,b),z) = -a*deriv (y (R a b)) z ∧\n  b2 ((a,b),z) = -b*deriv (y (R a b)) z ∧\n  b3 ((a,b),z) = 2*y (R a b) z+\n   (R a b)*deriv (fun r : ℝ => y r z) (R a b)) ∧\n (∀ z : ℝ, yc ((0,0),z) = Real.exp (-(z^2)) ∧\n  b1 ((0,0),z) = 0 ∧ b2 ((0,0),z) = 0 ∧\n  b3 ((0,0),z) = 2*Real.exp (-(z^2))))"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
let Yc : (ℝ × ℝ) × ℝ → ℝ := fun p => Y (R p.1.1 p.1.2) p.2
(∀ a b z : ℝ, Y (R a b) z =
 (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,
 q (t*(a*Real.cos θ+b*Real.sin θ)) z))) ∧
ContDiff ℝ N Yc ∧
(∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
 (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
 (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
 let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
 let yc : (ℝ × ℝ) × ℝ → ℝ := fun p => y (R p.1.1 p.1.2) p.2
 let b1 : (ℝ × ℝ) × ℝ → ℝ := fun p =>
  -p.1.1*deriv (fun z : ℝ => yc (p.1,z)) p.2
 let b2 : (ℝ × ℝ) × ℝ → ℝ := fun p =>
  -p.1.2*deriv (fun z : ℝ => yc (p.1,z)) p.2
 let b3 : (ℝ × ℝ) × ℝ → ℝ := fun p =>
  2*yc p+p.1.1*deriv (fun a : ℝ => yc ((a,p.1.2),p.2)) p.1.1+
  p.1.2*deriv (fun b : ℝ => yc ((p.1.1,b),p.2)) p.1.2
 ContDiff ℝ N yc ∧
 ContDiff ℝ N (fun p => ((b1 p,b2 p),b3 p)) ∧
 (∀ a b z : ℝ, 0 < R a b →
  b1 ((a,b),z) = -a*deriv (y (R a b)) z ∧
  b2 ((a,b),z) = -b*deriv (y (R a b)) z ∧
  b3 ((a,b),z) = 2*y (R a b) z+
   (R a b)*deriv (fun r : ℝ => y r z) (R a b)) ∧
 (∀ z : ℝ, yc ((0,0),z) = Real.exp (-(z^2)) ∧
  b1 ((0,0),z) = 0 ∧ b2 ((0,0),z) = 0 ∧
  b3 ((0,0),z) = 2*Real.exp (-(z^2)))))
end BRKWorkspace
