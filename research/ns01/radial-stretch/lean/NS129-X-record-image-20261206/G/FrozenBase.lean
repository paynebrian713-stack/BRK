import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Analysis.SpecialFunctions.Log.Basic
-- immutable workspace ws_216d2d37134b4239aef0f21d09c0cd1e
open Lean Elab Command
run_cmd do
  let raw : String := "(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ theta in (0:ℝ)..Real.pi,(Real.sin theta)^2*q (r*Real.cos theta) z)\nlet R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z => iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet yc : (ℝ×ℝ)×ℝ → ℝ := fun x => y (R x.1.1 x.1.2) x.2\nlet bc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x =>\n ((-x.1.1*deriv (y (R x.1.1 x.1.2)) x.2,-x.1.2*deriv (y (R x.1.1 x.1.2)) x.2),\n  2*y (R x.1.1 x.1.2) x.2+R x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (R x.1.1 x.1.2))\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oc : (ℝ×ℝ)×ℝ → ℝ := fun x => Omega (R x.1.1 x.1.2) x.2\n∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →\n(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →\n∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma sigma : ℝ,\nlet ell : ℝ := (d^4)⁻¹\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*A (z/ell)+sigma*g r*B z)\nlet Fc : (ℝ×ℝ)×ℝ → ℝ := fun x => F (R x.1.1 x.1.2) x.2\nlet wc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => ((-x.1.2*Fc x,x.1.1*Fc x),0)\nlet uc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => bc x+wc x\n∃ sf : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,\n∃ sw su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ),\n∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,\n(∀ x : (ℝ×ℝ)×ℝ, sf x=Fc x) ∧\n(∀ x : (ℝ×ℝ)×ℝ, sw x=wc x) ∧\n(∀ x : (ℝ×ℝ)×ℝ, su x=uc x) ∧\n(∀ x : (ℝ×ℝ)×ℝ, so x=Oc x) ∧\nContDiff ℝ N Fc ∧ ContDiff ℝ N wc ∧ ContDiff ℝ N uc ∧\n(∀ x : (ℝ×ℝ)×ℝ, (1/2:ℝ)≤R x.1.1 x.1.2 → Fc x=0 ∧ wc x=0) ∧\n(∀ n : ℕ, ∀ x : (ℝ×ℝ)×ℝ, (1/2:ℝ)<R x.1.1 x.1.2 → iteratedFDeriv ℝ n Fc x=0) ∧\n(∀ z : ℝ, wc ((0,0),z)=0 ∧ uc ((0,0),z)=((0,0),2*Real.exp (-(z^2))))\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ theta in (0:ℝ)..Real.pi,(Real.sin theta)^2*q (r*Real.cos theta) z)\nlet R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z => iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet yc : (ℝ×ℝ)×ℝ → ℝ := fun x => y (R x.1.1 x.1.2) x.2\nlet bc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x =>\n ((-x.1.1*deriv (y (R x.1.1 x.1.2)) x.2,-x.1.2*deriv (y (R x.1.1 x.1.2)) x.2),\n  2*y (R x.1.1 x.1.2) x.2+R x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (R x.1.1 x.1.2))\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oc : (ℝ×ℝ)×ℝ → ℝ := fun x => Omega (R x.1.1 x.1.2) x.2\n∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →\n(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →\n∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma sigma : ℝ,\nlet ell : ℝ := (d^4)⁻¹\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*A (z/ell)+sigma*g r*B z)\nlet Fc : (ℝ×ℝ)×ℝ → ℝ := fun x => F (R x.1.1 x.1.2) x.2\nlet wc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => ((-x.1.2*Fc x,x.1.1*Fc x),0)\nlet uc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => bc x+wc x\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet u1 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).1.1\nlet u2 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).1.2\nlet u3 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).2\nlet curl1 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (fun t : ℝ => u3 a t z) b-deriv (u2 a b) z\nlet curl2 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (u1 a b) z-deriv (fun t : ℝ => u3 t b z) a\nlet curl3 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (fun t : ℝ => u2 t b z) a-deriv (fun t : ℝ => u1 a t z) b\nContDiff ℝ N uc ∧\n(∀ a b z : ℝ,\n deriv (fun t : ℝ => u1 t b z) a+deriv (fun t : ℝ => u2 a t z) b+deriv (u3 a b) z=0 ∧\n curl1 a b z= -b*Oc ((a,b),z)+a*J (R a b) z ∧\n curl2 a b z= a*Oc ((a,b),z)+b*J (R a b) z ∧\n curl3 a b z=2*F (R a b) z+R a b*deriv (fun r : ℝ => F r z) (R a b)) ∧\n(∀ a b z : ℝ, 0<R a b → (a*curl2 a b z-b*curl1 a b z)/(R a b)^2=Oc ((a,b),z)) ∧\n(tsupport Fc ⊆ {x : (ℝ×ℝ)×ℝ | R x.1.1 x.1.2≤(1/2:ℝ)}) ∧\n(tsupport Oc ⊆ {x : (ℝ×ℝ)×ℝ | 1≤R x.1.1 x.1.2 ∧ R x.1.1 x.1.2≤2}) ∧\n(∀ z : ℝ, Oc ((0,0),z)=0 ∧ curl1 0 0 z=0 ∧ curl2 0 0 z=0 ∧ curl3 0 0 z=2*F 0 z) ∧\n(∀ a b z theta : ℝ,\n uc ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=\n (((uc ((a,b),z)).1.1*Real.cos theta-(uc ((a,b),z)).1.2*Real.sin theta,\n   (uc ((a,b),z)).1.1*Real.sin theta+(uc ((a,b),z)).1.2*Real.cos theta),(uc ((a,b),z)).2))\n) →\n(let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\n∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r\nlet br : ℝ → ℝ → ℝ := fun r z => r*U r z\nlet bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else\n -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+\n   (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)\nlet Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\n∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →\n(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →\nlet Rad : ℝ → ℝ → ℝ := fun x y => Real.sqrt (x^2+y^2)\nlet Fc : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ℝ := fun F x => F (Rad x.1.1 x.1.2) x.2\nlet Oc : ((ℝ×ℝ)×ℝ) → ℝ := fun x => Omega (Rad x.1.1 x.1.2) x.2\nlet Cart : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ((ℝ×ℝ)×ℝ) := fun F x =>\n ((-x.1.1*deriv (y (Rad x.1.1 x.1.2)) x.2-x.1.2*Fc F x,\n   -x.1.2*deriv (y (Rad x.1.1 x.1.2)) x.2+x.1.1*Fc F x),\n  2*y (Rad x.1.1 x.1.2) x.2+Rad x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (Rad x.1.1 x.1.2))\nlet u1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.1\nlet u2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.2\nlet u3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).2\nlet curl1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u3 F a t z) b-deriv (u2 F a b) z\nlet curl2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (u1 F a b) z-deriv (fun t : ℝ => u3 F t b z) a\nlet curl3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u2 F t b z) a-deriv (fun t : ℝ => u1 F a t z) b\nlet Geo : (ℝ → ℝ → ℝ) → Prop := fun F =>\n (∃ su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ), ∀ x, su x=Cart F x) ∧\n (∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ, ∀ x, so x=Oc x) ∧\n (∀ a b z : ℝ,deriv (fun t : ℝ => u1 F t b z) a+deriv (fun t : ℝ => u2 F a t z) b+deriv (u3 F a b) z=0) ∧\n (∀ a b z : ℝ,0<Rad a b → (a*curl2 F a b z-b*curl1 F a b z)/(Rad a b)^2=Oc ((a,b),z)) ∧\n (tsupport (Fc F) ⊆ {x | Rad x.1.1 x.1.2≤(1/2:ℝ)}) ∧\n (tsupport Oc ⊆ {x | 1≤Rad x.1.1 x.1.2 ∧ Rad x.1.1 x.1.2≤2}) ∧\n (∀ z : ℝ,Oc ((0,0),z)=0 ∧ curl1 F 0 0 z=0 ∧ curl2 F 0 0 z=0 ∧ curl3 F 0 0 z=2*F 0 z) ∧\n (∀ a b z theta : ℝ,Cart F ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=\n  (((Cart F ((a,b),z)).1.1*Real.cos theta-(Cart F ((a,b),z)).1.2*Real.sin theta,\n    (Cart F ((a,b),z)).1.1*Real.sin theta+(Cart F ((a,b),z)).1.2*Real.cos theta),(Cart F ((a,b),z)).2)) ∧\n (∀ r z : ℝ,0≤r → Cart F ((r,0),z)=((br r z,r*F r z),bz r z))\nlet FS : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma s r z =>\n gamma*(chi r/(r^2+d^2)*Real.exp (-((z/((d^4)⁻¹))^2))+s*(-(chi r*Real.log (r^2+d^2))/2)*(-2*z*Real.exp (-(z^2))))\n∀ d : ℝ,0<d → d≤(1/4:ℝ) → ∀ gamma s : ℝ,\nGeo (FS d gamma s) ∧ (∀ r z : ℝ,0≤r → (r<1 ∨ 2<r) → Omega r z=0)\n)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := ((let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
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
) →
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
let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
let u1 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).1.1
let u2 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).1.2
let u3 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).2
let curl1 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (fun t : ℝ => u3 a t z) b-deriv (u2 a b) z
let curl2 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (u1 a b) z-deriv (fun t : ℝ => u3 t b z) a
let curl3 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (fun t : ℝ => u2 t b z) a-deriv (fun t : ℝ => u1 a t z) b
ContDiff ℝ N uc ∧
(∀ a b z : ℝ,
 deriv (fun t : ℝ => u1 t b z) a+deriv (fun t : ℝ => u2 a t z) b+deriv (u3 a b) z=0 ∧
 curl1 a b z= -b*Oc ((a,b),z)+a*J (R a b) z ∧
 curl2 a b z= a*Oc ((a,b),z)+b*J (R a b) z ∧
 curl3 a b z=2*F (R a b) z+R a b*deriv (fun r : ℝ => F r z) (R a b)) ∧
(∀ a b z : ℝ, 0<R a b → (a*curl2 a b z-b*curl1 a b z)/(R a b)^2=Oc ((a,b),z)) ∧
(tsupport Fc ⊆ {x : (ℝ×ℝ)×ℝ | R x.1.1 x.1.2≤(1/2:ℝ)}) ∧
(tsupport Oc ⊆ {x : (ℝ×ℝ)×ℝ | 1≤R x.1.1 x.1.2 ∧ R x.1.1 x.1.2≤2}) ∧
(∀ z : ℝ, Oc ((0,0),z)=0 ∧ curl1 0 0 z=0 ∧ curl2 0 0 z=0 ∧ curl3 0 0 z=2*F 0 z) ∧
(∀ a b z theta : ℝ,
 uc ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
 (((uc ((a,b),z)).1.1*Real.cos theta-(uc ((a,b),z)).1.2*Real.sin theta,
   (uc ((a,b),z)).1.1*Real.sin theta+(uc ((a,b),z)).1.2*Real.cos theta),(uc ((a,b),z)).2))
) →
(let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r
let br : ℝ → ℝ → ℝ := fun r z => r*U r z
let bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r
let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else
 -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+
   (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)
let Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z
let a : ℝ := 1/4
let b : ℝ := 1/2
∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →
(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →
let Rad : ℝ → ℝ → ℝ := fun x y => Real.sqrt (x^2+y^2)
let Fc : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ℝ := fun F x => F (Rad x.1.1 x.1.2) x.2
let Oc : ((ℝ×ℝ)×ℝ) → ℝ := fun x => Omega (Rad x.1.1 x.1.2) x.2
let Cart : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ((ℝ×ℝ)×ℝ) := fun F x =>
 ((-x.1.1*deriv (y (Rad x.1.1 x.1.2)) x.2-x.1.2*Fc F x,
   -x.1.2*deriv (y (Rad x.1.1 x.1.2)) x.2+x.1.1*Fc F x),
  2*y (Rad x.1.1 x.1.2) x.2+Rad x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (Rad x.1.1 x.1.2))
let u1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.1
let u2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.2
let u3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).2
let curl1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u3 F a t z) b-deriv (u2 F a b) z
let curl2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (u1 F a b) z-deriv (fun t : ℝ => u3 F t b z) a
let curl3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u2 F t b z) a-deriv (fun t : ℝ => u1 F a t z) b
let Geo : (ℝ → ℝ → ℝ) → Prop := fun F =>
 (∃ su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ), ∀ x, su x=Cart F x) ∧
 (∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ, ∀ x, so x=Oc x) ∧
 (∀ a b z : ℝ,deriv (fun t : ℝ => u1 F t b z) a+deriv (fun t : ℝ => u2 F a t z) b+deriv (u3 F a b) z=0) ∧
 (∀ a b z : ℝ,0<Rad a b → (a*curl2 F a b z-b*curl1 F a b z)/(Rad a b)^2=Oc ((a,b),z)) ∧
 (tsupport (Fc F) ⊆ {x | Rad x.1.1 x.1.2≤(1/2:ℝ)}) ∧
 (tsupport Oc ⊆ {x | 1≤Rad x.1.1 x.1.2 ∧ Rad x.1.1 x.1.2≤2}) ∧
 (∀ z : ℝ,Oc ((0,0),z)=0 ∧ curl1 F 0 0 z=0 ∧ curl2 F 0 0 z=0 ∧ curl3 F 0 0 z=2*F 0 z) ∧
 (∀ a b z theta : ℝ,Cart F ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=
  (((Cart F ((a,b),z)).1.1*Real.cos theta-(Cart F ((a,b),z)).1.2*Real.sin theta,
    (Cart F ((a,b),z)).1.1*Real.sin theta+(Cart F ((a,b),z)).1.2*Real.cos theta),(Cart F ((a,b),z)).2)) ∧
 (∀ r z : ℝ,0≤r → Cart F ((r,0),z)=((br r z,r*F r z),bz r z))
let FS : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma s r z =>
 gamma*(chi r/(r^2+d^2)*Real.exp (-((z/((d^4)⁻¹))^2))+s*(-(chi r*Real.log (r^2+d^2))/2)*(-2*z*Real.exp (-(z^2))))
∀ d : ℝ,0<d → d≤(1/4:ℝ) → ∀ gamma s : ℝ,
Geo (FS d gamma s) ∧ (∀ r z : ℝ,0≤r → (r<1 ∨ 2<r) → Omega r z=0)
))
end BRKWorkspace
