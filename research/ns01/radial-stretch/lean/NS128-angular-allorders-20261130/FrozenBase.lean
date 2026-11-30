import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.ContDiff.Polynomial
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Distribution.SchwartzSpace.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
-- immutable workspace ws_5d4626be652c46eca27cede57c03d2a9
open Lean Elab Command
run_cmd do
  let raw : String := "let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet P : ℕ → Polynomial ℂ := Nat.rec 1 (fun _ A => A.derivative+Polynomial.C 2*Polynomial.X*A)\nlet D : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j s z => iteratedDeriv i (fun t : ℝ => iteratedDeriv j (q t) z) s\nlet A : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j r z =>\n (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^i*D i j (r*Real.cos θ) z)\nlet S : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j r z => iteratedDeriv i (fun t : ℝ => iteratedDeriv j (Y t) z) r\nlet R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\nlet YC : ℝ → ℝ → ℝ → ℝ := fun a b z => Y (R a b) z\nlet G : ℕ → ℕ → ℕ → ℝ → ℝ → ℝ → ℝ := fun p v j a b z =>\n (2/Real.pi)*(∫ t in (0:ℝ)..1, t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,\n  (Real.cos θ)^p*(Real.sin θ)^v*D (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z))\nlet H : ℕ → ℕ → ℕ → ℝ → ℝ → ℝ → ℝ := fun p v j a b z =>\n iteratedDeriv p (fun x : ℝ => iteratedDeriv v (fun y : ℝ => iteratedDeriv j (YC x y) z) b) a\nContDiff ℝ N (Function.uncurry Y) ∧\nContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => YC x.1.1 x.1.2 x.2) ∧\n(∀ i j : ℕ, ∀ r z : ℝ, S i j r z = A i j r z ∧\n iteratedDeriv j (fun t : ℝ => iteratedDeriv i (fun u : ℝ => Y u t) r) z = A i j r z) ∧\n(∀ i j k : ℕ, ∀ L : ℝ, 0 ≤ L → ∃ C : ℝ, 0 < C ∧\n (∀ s z : ℝ, |s| ≤ L → (1+|z|)^k*|D i j s z| ≤ C*Real.exp (-(z^2)/2)) ∧\n (∀ r z : ℝ, |r| ≤ L → (1+|z|)^k*|S i j r z| ≤ C*Real.exp (-(z^2)/2))) ∧\n(∀ p v j : ℕ, ∀ a b z : ℝ, H p v j a b z = G p v j a b z) ∧\n(∀ p v j k : ℕ, ∀ L : ℝ, 0 ≤ L → ∃ C : ℝ, 0 < C ∧\n (∀ s z : ℝ, |s| ≤ L → (1+|z|)^k*|D (p+v) j s z| ≤ C*Real.exp (-(z^2)/2)) ∧\n (∀ a b z : ℝ, R a b ≤ L → (1+|z|)^k*|H p v j a b z| ≤\n   (2/(((p+v:ℕ):ℝ)+2))*C*Real.exp (-(z^2)/2))) ∧\n(∀ i : ℕ, ∀ r : ℝ, ∃ f : SchwartzMap ℝ ℝ,\n ∀ z : ℝ, f z = iteratedDeriv i (fun t : ℝ => Y t z) r)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let P : ℕ → Polynomial ℂ := Nat.rec 1 (fun _ A => A.derivative+Polynomial.C 2*Polynomial.X*A)
let D : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j s z => iteratedDeriv i (fun t : ℝ => iteratedDeriv j (q t) z) s
let A : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j r z =>
 (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*(Real.cos θ)^i*D i j (r*Real.cos θ) z)
let S : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j r z => iteratedDeriv i (fun t : ℝ => iteratedDeriv j (Y t) z) r
let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
let YC : ℝ → ℝ → ℝ → ℝ := fun a b z => Y (R a b) z
let G : ℕ → ℕ → ℕ → ℝ → ℝ → ℝ → ℝ := fun p v j a b z =>
 (2/Real.pi)*(∫ t in (0:ℝ)..1, t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,
  (Real.cos θ)^p*(Real.sin θ)^v*D (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z))
let H : ℕ → ℕ → ℕ → ℝ → ℝ → ℝ → ℝ := fun p v j a b z =>
 iteratedDeriv p (fun x : ℝ => iteratedDeriv v (fun y : ℝ => iteratedDeriv j (YC x y) z) b) a
ContDiff ℝ N (Function.uncurry Y) ∧
ContDiff ℝ N (fun x : (ℝ×ℝ)×ℝ => YC x.1.1 x.1.2 x.2) ∧
(∀ i j : ℕ, ∀ r z : ℝ, S i j r z = A i j r z ∧
 iteratedDeriv j (fun t : ℝ => iteratedDeriv i (fun u : ℝ => Y u t) r) z = A i j r z) ∧
(∀ i j k : ℕ, ∀ L : ℝ, 0 ≤ L → ∃ C : ℝ, 0 < C ∧
 (∀ s z : ℝ, |s| ≤ L → (1+|z|)^k*|D i j s z| ≤ C*Real.exp (-(z^2)/2)) ∧
 (∀ r z : ℝ, |r| ≤ L → (1+|z|)^k*|S i j r z| ≤ C*Real.exp (-(z^2)/2))) ∧
(∀ p v j : ℕ, ∀ a b z : ℝ, H p v j a b z = G p v j a b z) ∧
(∀ p v j k : ℕ, ∀ L : ℝ, 0 ≤ L → ∃ C : ℝ, 0 < C ∧
 (∀ s z : ℝ, |s| ≤ L → (1+|z|)^k*|D (p+v) j s z| ≤ C*Real.exp (-(z^2)/2)) ∧
 (∀ a b z : ℝ, R a b ≤ L → (1+|z|)^k*|H p v j a b z| ≤
   (2/(((p+v:ℕ):ℝ)+2))*C*Real.exp (-(z^2)/2))) ∧
(∀ i : ℕ, ∀ r : ℝ, ∃ f : SchwartzMap ℝ ℝ,
 ∀ z : ℝ, f z = iteratedDeriv i (fun t : ℝ => Y t z) r)
)
end BRKWorkspace
