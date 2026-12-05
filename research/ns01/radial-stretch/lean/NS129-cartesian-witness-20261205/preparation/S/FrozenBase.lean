import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.ContDiff.Polynomial
import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
-- immutable workspace ws_8cca9065b27e44bfbd876c5dbfe0a3b2
open Lean Elab Command
run_cmd do
  let raw : String := "(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet P : ℕ → Polynomial ℂ := Nat.rec 1 (fun _ A => A.derivative+Polynomial.C 2*Polynomial.X*A)\nlet D : ℕ → ℕ → ℝ → ℝ → ℝ := fun i j s z => iteratedDeriv i (fun t : ℝ => iteratedDeriv j (q t) z) s\nlet R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\nlet YC : ℝ → ℝ → ℝ → ℝ := fun a b z => Y (R a b) z\nlet G : ℕ → ℕ → ℕ → ℝ → ℝ → ℝ → ℝ := fun p v j a b z =>\n (2/Real.pi)*(∫ t in (0:ℝ)..1, t^(p+v+1)*(∫ θ in (0:ℝ)..Real.pi,\n  (Real.cos θ)^p*(Real.sin θ)^v*D (p+v) j (t*(a*Real.cos θ+b*Real.sin θ)) z))\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r +\n (3/r)*deriv (fun t : ℝ => f t z) r + iteratedDeriv 2 (f r) z\n∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →\n(∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →\n(∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →\nlet y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z\nlet yc : (ℝ×ℝ)×ℝ → ℝ := fun p => y (R p.1.1 p.1.2) p.2\nlet Ω : ℝ → ℝ → ℝ := fun r z => -L5 y r z\nlet Ωc : (ℝ×ℝ)×ℝ → ℝ := fun p =>\n if 0 < R p.1.1 p.1.2 then Ω (R p.1.1 p.1.2) p.2 else 0\nlet b1 : ℝ → ℝ → ℝ → ℝ := fun a b z => -a*deriv (y (R a b)) z\nlet b2 : ℝ → ℝ → ℝ → ℝ := fun a b z => -b*deriv (y (R a b)) z\nlet b3 : ℝ → ℝ → ℝ → ℝ := fun a b z =>\n 2*y (R a b) z+(R a b)*deriv (fun t : ℝ => y t z) (R a b)\n∃ f : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,\n∃ B : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ),\n∃ W : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,\n (∀ p : (ℝ×ℝ)×ℝ, f p = yc p) ∧\n (∀ p : (ℝ×ℝ)×ℝ,\n   B p = ((b1 p.1.1 p.1.2 p.2,b2 p.1.1 p.1.2 p.2),b3 p.1.1 p.1.2 p.2)) ∧\n (∀ p : (ℝ×ℝ)×ℝ, W p = Ωc p)\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s : ℂ)+(z : ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\nlet Yc : (ℝ × ℝ) × ℝ → ℝ := fun p => Y (R p.1.1 p.1.2) p.2\n(∀ a b z : ℝ, Y (R a b) z =\n (2/Real.pi)*(∫ t in (0:ℝ)..1, t*(∫ θ in (0:ℝ)..Real.pi,\n q (t*(a*Real.cos θ+b*Real.sin θ)) z))) ∧\nContDiff ℝ N Yc ∧\n(∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →\n (∀ r : ℝ, |r| ≤ 1 → ρ r = 1) →\n (∀ r : ℝ, 2 ≤ |r| → ρ r = 0) →\n let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z\n let yc : (ℝ × ℝ) × ℝ → ℝ := fun p => y (R p.1.1 p.1.2) p.2\n let b1 : (ℝ × ℝ) × ℝ → ℝ := fun p =>\n  -p.1.1*deriv (fun z : ℝ => yc (p.1,z)) p.2\n let b2 : (ℝ × ℝ) × ℝ → ℝ := fun p =>\n  -p.1.2*deriv (fun z : ℝ => yc (p.1,z)) p.2\n let b3 : (ℝ × ℝ) × ℝ → ℝ := fun p =>\n  2*yc p+p.1.1*deriv (fun a : ℝ => yc ((a,p.1.2),p.2)) p.1.1+\n  p.1.2*deriv (fun b : ℝ => yc ((p.1.1,b),p.2)) p.1.2\n ContDiff ℝ N yc ∧\n ContDiff ℝ N (fun p => ((b1 p,b2 p),b3 p)) ∧\n (∀ a b z : ℝ, 0 < R a b →\n  b1 ((a,b),z) = -a*deriv (y (R a b)) z ∧\n  b2 ((a,b),z) = -b*deriv (y (R a b)) z ∧\n  b3 ((a,b),z) = 2*y (R a b) z+\n   (R a b)*deriv (fun r : ℝ => y r z) (R a b)) ∧\n (∀ z : ℝ, yc ((0,0),z) = Real.exp (-(z^2)) ∧\n  b1 ((0,0),z) = 0 ∧ b2 ((0,0),z) = 0 ∧\n  b3 ((0,0),z) = 2*Real.exp (-(z^2))))) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ theta in (0:ℝ)..Real.pi,(Real.sin theta)^2*q (r*Real.cos theta) z)\nlet R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z => iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet yc : (ℝ×ℝ)×ℝ → ℝ := fun x => y (R x.1.1 x.1.2) x.2\nlet bc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x =>\n ((-x.1.1*deriv (y (R x.1.1 x.1.2)) x.2,-x.1.2*deriv (y (R x.1.1 x.1.2)) x.2),\n  2*y (R x.1.1 x.1.2) x.2+R x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (R x.1.1 x.1.2))\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oc : (ℝ×ℝ)×ℝ → ℝ := fun x => Omega (R x.1.1 x.1.2) x.2\n∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →\n(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →\n∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma sigma : ℝ,\nlet ell : ℝ := (d^4)⁻¹\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*A (z/ell)+sigma*g r*B z)\nlet Fc : (ℝ×ℝ)×ℝ → ℝ := fun x => F (R x.1.1 x.1.2) x.2\nlet wc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => ((-x.1.2*Fc x,x.1.1*Fc x),0)\nlet uc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => bc x+wc x\n∃ sf : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,\n∃ sw su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ),\n∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,\n(∀ x : (ℝ×ℝ)×ℝ, sf x=Fc x) ∧\n(∀ x : (ℝ×ℝ)×ℝ, sw x=wc x) ∧\n(∀ x : (ℝ×ℝ)×ℝ, su x=uc x) ∧\n(∀ x : (ℝ×ℝ)×ℝ, so x=Oc x) ∧\nContDiff ℝ N Fc ∧ ContDiff ℝ N wc ∧ ContDiff ℝ N uc ∧\n(∀ x : (ℝ×ℝ)×ℝ, (1/2:ℝ)≤R x.1.1 x.1.2 → Fc x=0 ∧ wc x=0) ∧\n(∀ n : ℕ, ∀ x : (ℝ×ℝ)×ℝ, (1/2:ℝ)<R x.1.1 x.1.2 → iteratedFDeriv ℝ n Fc x=0) ∧\n(∀ z : ℝ, wc ((0,0),z)=0 ∧ uc ((0,0),z)=((0,0),2*Real.exp (-(z^2))))\n)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := ((let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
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
) →
(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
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
  b3 ((0,0),z) = 2*Real.exp (-(z^2))))) →
(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ theta in (0:ℝ)..Real.pi,(Real.sin theta)^2*q (r*Real.cos theta) z)
let R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)
let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z => iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z
∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let yc : (ℝ×ℝ)×ℝ → ℝ := fun x => y (R x.1.1 x.1.2) x.2
let bc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x =>
 ((-x.1.1*deriv (y (R x.1.1 x.1.2)) x.2,-x.1.2*deriv (y (R x.1.1 x.1.2)) x.2),
  2*y (R x.1.1 x.1.2) x.2+R x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (R x.1.1 x.1.2))
let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
let Oc : (ℝ×ℝ)×ℝ → ℝ := fun x => Omega (R x.1.1 x.1.2) x.2
∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →
(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →
∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma sigma : ℝ,
let ell : ℝ := (d^4)⁻¹
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*A (z/ell)+sigma*g r*B z)
let Fc : (ℝ×ℝ)×ℝ → ℝ := fun x => F (R x.1.1 x.1.2) x.2
let wc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => ((-x.1.2*Fc x,x.1.1*Fc x),0)
let uc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => bc x+wc x
∃ sf : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,
∃ sw su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ),
∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,
(∀ x : (ℝ×ℝ)×ℝ, sf x=Fc x) ∧
(∀ x : (ℝ×ℝ)×ℝ, sw x=wc x) ∧
(∀ x : (ℝ×ℝ)×ℝ, su x=uc x) ∧
(∀ x : (ℝ×ℝ)×ℝ, so x=Oc x) ∧
ContDiff ℝ N Fc ∧ ContDiff ℝ N wc ∧ ContDiff ℝ N uc ∧
(∀ x : (ℝ×ℝ)×ℝ, (1/2:ℝ)≤R x.1.1 x.1.2 → Fc x=0 ∧ wc x=0) ∧
(∀ n : ℕ, ∀ x : (ℝ×ℝ)×ℝ, (1/2:ℝ)<R x.1.1 x.1.2 → iteratedFDeriv ℝ n Fc x=0) ∧
(∀ z : ℝ, wc ((0,0),z)=0 ∧ uc ((0,0),z)=((0,0),2*Real.exp (-(z^2))))
))
end BRKWorkspace
