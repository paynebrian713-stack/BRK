import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.ContDiff.Polynomial
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
-- immutable workspace ws_7b7452128aeb4d669f40898c2a650ec8
open Lean Elab Command
run_cmd do
  let raw : String := "let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet P : ℕ → Polynomial ℂ := Nat.rec 1 (fun _ A => A.derivative+Polynomial.C 2*Polynomial.X*A)\nlet D : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j s z => iteratedDeriv i (fun t : ℝ => iteratedDeriv j (q t) z) s\nlet R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\nlet YC : ℝ → ℝ → ℝ → ℝ := fun a b z => Y (R a b) z\nlet G : ℕ → ℕ → ℕ → ℝ → ℝ → ℝ → ℝ := fun p v j a b z =>\n (2/Real.pi)*(∫ t in (0:ℝ)..1, t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,\n  (Real.cos θ)^p*(Real.sin θ)^v*D (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z))\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r +\n (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z\n∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →\n(∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →\n(∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →\nlet y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z\nlet yc : (ℝ×ℝ)×ℝ → ℝ := fun p => y (R p.1.1 p.1.2) p.2\nlet Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z\nlet Ωc : (ℝ×ℝ)×ℝ → ℝ := fun p =>\n if 0 < R p.1.1 p.1.2 then Ω (R p.1.1 p.1.2) p.2 else 0\nlet b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z\nlet b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z\nlet b3 : ℝ → ℝ → ℝ → ℝ := fun a b z =>\n 2*y (R a b) z+(R a b)*deriv (fun t : ℝ => y t z) (R a b)\n∃ f : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,\n∃ B : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ),\n∃ W : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,\n (∀ p : (ℝ×ℝ)×ℝ, f p = yc p) ∧\n (∀ p : (ℝ×ℝ)×ℝ,\n   B p = ((b1 p.1.1 p.1.2 p.2,b2 p.1.1 p.1.2 p.2),b3 p.1.1 p.1.2 p.2)) ∧\n (∀ p : (ℝ×ℝ)×ℝ, W p = Ωc p)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let P : ℕ → Polynomial ℂ := Nat.rec 1 (fun _ A => A.derivative+Polynomial.C 2*Polynomial.X*A)
let D : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j s z => iteratedDeriv i (fun t : ℝ => iteratedDeriv j (q t) z) s
let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
let YC : ℝ → ℝ → ℝ → ℝ := fun a b z => Y (R a b) z
let G : ℕ → ℕ → ℕ → ℝ → ℝ → ℝ → ℝ := fun p v j a b z =>
 (2/Real.pi)*(∫ t in (0:ℝ)..1, t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,
  (Real.cos θ)^p*(Real.sin θ)^v*D (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z))
let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
 iteratedDeriv 2 (fun t : ℝ => f t z) r +
 (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z
∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
(∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →
(∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →
let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
let yc : (ℝ×ℝ)×ℝ → ℝ := fun p => y (R p.1.1 p.1.2) p.2
let Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z
let Ωc : (ℝ×ℝ)×ℝ → ℝ := fun p =>
 if 0 < R p.1.1 p.1.2 then Ω (R p.1.1 p.1.2) p.2 else 0
let b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z
let b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z
let b3 : ℝ → ℝ → ℝ → ℝ := fun a b z =>
 2*y (R a b) z+(R a b)*deriv (fun t : ℝ => y t z) (R a b)
∃ f : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,
∃ B : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ),
∃ W : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,
 (∀ p : (ℝ×ℝ)×ℝ, f p = yc p) ∧
 (∀ p : (ℝ×ℝ)×ℝ,
   B p = ((b1 p.1.1 p.1.2 p.2,b2 p.1.1 p.1.2 p.2),b3 p.1.1 p.1.2 p.2)) ∧
 (∀ p : (ℝ×ℝ)×ℝ, W p = Ωc p)
)
end BRKWorkspace
