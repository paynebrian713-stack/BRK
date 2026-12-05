import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Distribution.SchwartzSpace.Deriv
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Analysis.SpecialFunctions.Log.Basic
-- immutable workspace ws_c5bfe41a4b63482a9790def1cd56eee3
open Lean Elab Command
run_cmd do
  let raw : String := "(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z =>\n iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun v => (MeasureTheory.eLpNorm v 2 mu).toReal\nlet O : ℝ := n2 Oz\n∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →\n(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →\n∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →\n(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet m : ℝ := 3*I0\nlet Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2\nlet KD : ℝ := 647*Real.exp (1/2)*I0\nlet KZ : ℝ := (57/16:ℝ)*I0\nlet KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)\nlet CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)\nlet E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2\nlet Cj : ℝ := Bf*I0+m*E2\nlet E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2\nlet Z : ℝ := (7/4:ℝ)*I0\nlet KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0\nlet Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB\nlet Lg : ℝ := (C0^2*(1/2:ℝ)^2/2)*((Real.log (1/2:ℝ))^2-Real.log (1/2:ℝ)+1/2)\nlet CJz : ℝ := Real.sqrt (C0^2*m/2+15*I0*Lg)\nlet CT : ℝ := 2*C0*CJz*O/Real.sqrt 8\nlet S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))\nlet CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)\nlet CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)\nlet CL : ℝ := Real.sqrt (CF*CJ)\nlet c0 : ℝ := (2*C0)⁻¹\nlet Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))\nlet K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))\nlet csharp : ℝ := c0*m/(2*Real.sqrt 3*O*(Real.sqrt (m+Cj)+CJz))\nlet ell : ℝ → ℝ := fun d => (d^4)⁻¹\nlet ff : ℝ → ℝ → ℝ := fun d r => chi r/(r^2+d^2)\nlet gg : ℝ → ℝ → ℝ := fun d r => -(chi r*Real.log (r^2+d^2))/2\nlet FF : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff d r*A (z/ell d)+sigma*gg d r*B z)\nlet JJ : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (FF d gamma sigma r) z\nlet JR : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => deriv (fun r : ℝ => JJ d gamma sigma r x.2) x.1\nlet JZ : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => deriv (JJ d gamma sigma x.1) x.2\nlet GGam : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => (x.1 : ℝ)^(2:ℕ)*FF d gamma sigma x.1 x.2\nlet MM : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => (MeasureTheory.eLpNorm (GGam d gamma sigma) ⊤ mu).toReal\nlet LL : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => Real.sqrt (n2 (fun x : ℝ×ℝ => FF d gamma sigma x.1 x.2)*n2 (fun x : ℝ×ℝ => JJ d gamma sigma x.1 x.2))\nlet TF : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) =>\n (x.1*FF d gamma sigma x.1 x.2)*(JZ d gamma sigma x*deriv (fun r : ℝ => U r x.2) x.1-JR d gamma sigma x*V x.1 x.2)\nlet TT : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => ∫ x : ℝ×ℝ,TF d gamma sigma x ∂mu\n(0<O ∧ 0<csharp ∧ 1<K0 ∧\n∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K → ∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →\nlet S : ℝ := (2/3)*Real.log K-Cs\nlet d : ℝ := Real.exp (-S)\nlet gamma : ℝ := c0*eps\nlet D : ℝ := eps*(n2 (JR d gamma sigma)+n2 (JZ d gamma sigma))*O\nlet Ceps : ℝ := TT d gamma sigma/D\nMeasureTheory.MemLp Oz 2 mu ∧ MeasureTheory.MemLp (JR d gamma sigma) 2 mu ∧ MeasureTheory.MemLp (JZ d gamma sigma) 2 mu ∧\nMeasureTheory.Integrable (TF d gamma sigma) mu ∧\n0<gamma ∧ gamma=eps/(2*C0) ∧ 0<d ∧ d≤(1/4:ℝ) ∧ S0≤S ∧ (Real.log K)/3≤S ∧\nMM d gamma sigma≤eps ∧ LL d gamma sigma≤eps*K ∧ 0<D ∧\nD≤eps*gamma*O*(Real.sqrt (m+Cj)+CJz)*Real.sqrt S ∧\n(c0*m/(2*O*(Real.sqrt (m+Cj)+CJz)))*Real.sqrt S≤sigma*Ceps ∧\ncsharp*Real.sqrt (Real.log K)≤sigma*Ceps ∧ csharp*Real.sqrt (Real.log K)≤|Ceps|\n)\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ theta in (0:ℝ)..Real.pi,(Real.sin theta)^2*q (r*Real.cos theta) z)\nlet R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z => iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet yc : (ℝ×ℝ)×ℝ → ℝ := fun x => y (R x.1.1 x.1.2) x.2\nlet bc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x =>\n ((-x.1.1*deriv (y (R x.1.1 x.1.2)) x.2,-x.1.2*deriv (y (R x.1.1 x.1.2)) x.2),\n  2*y (R x.1.1 x.1.2) x.2+R x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (R x.1.1 x.1.2))\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oc : (ℝ×ℝ)×ℝ → ℝ := fun x => Omega (R x.1.1 x.1.2) x.2\n∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →\n(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →\n∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma sigma : ℝ,\nlet ell : ℝ := (d^4)⁻¹\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*A (z/ell)+sigma*g r*B z)\nlet Fc : (ℝ×ℝ)×ℝ → ℝ := fun x => F (R x.1.1 x.1.2) x.2\nlet wc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => ((-x.1.2*Fc x,x.1.1*Fc x),0)\nlet uc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => bc x+wc x\n∃ sf : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,\n∃ sw su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ),\n∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ,\n(∀ x : (ℝ×ℝ)×ℝ, sf x=Fc x) ∧\n(∀ x : (ℝ×ℝ)×ℝ, sw x=wc x) ∧\n(∀ x : (ℝ×ℝ)×ℝ, su x=uc x) ∧\n(∀ x : (ℝ×ℝ)×ℝ, so x=Oc x) ∧\nContDiff ℝ N Fc ∧ ContDiff ℝ N wc ∧ ContDiff ℝ N uc ∧\n(∀ x : (ℝ×ℝ)×ℝ, (1/2:ℝ)≤R x.1.1 x.1.2 → Fc x=0 ∧ wc x=0) ∧\n(∀ n : ℕ, ∀ x : (ℝ×ℝ)×ℝ, (1/2:ℝ)<R x.1.1 x.1.2 → iteratedFDeriv ℝ n Fc x=0) ∧\n(∀ z : ℝ, wc ((0,0),z)=0 ∧ uc ((0,0),z)=((0,0),2*Real.exp (-(z^2))))\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ theta in (0:ℝ)..Real.pi,(Real.sin theta)^2*q (r*Real.cos theta) z)\nlet R : ℝ → ℝ → ℝ := fun a b => Real.sqrt (a^2+b^2)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z => iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet yc : (ℝ×ℝ)×ℝ → ℝ := fun x => y (R x.1.1 x.1.2) x.2\nlet bc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x =>\n ((-x.1.1*deriv (y (R x.1.1 x.1.2)) x.2,-x.1.2*deriv (y (R x.1.1 x.1.2)) x.2),\n  2*y (R x.1.1 x.1.2) x.2+R x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (R x.1.1 x.1.2))\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oc : (ℝ×ℝ)×ℝ → ℝ := fun x => Omega (R x.1.1 x.1.2) x.2\n∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →\n(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →\n∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma sigma : ℝ,\nlet ell : ℝ := (d^4)⁻¹\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*A (z/ell)+sigma*g r*B z)\nlet Fc : (ℝ×ℝ)×ℝ → ℝ := fun x => F (R x.1.1 x.1.2) x.2\nlet wc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => ((-x.1.2*Fc x,x.1.1*Fc x),0)\nlet uc : (ℝ×ℝ)×ℝ → (ℝ×ℝ)×ℝ := fun x => bc x+wc x\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet u1 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).1.1\nlet u2 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).1.2\nlet u3 : ℝ → ℝ → ℝ → ℝ := fun a b z => (uc ((a,b),z)).2\nlet curl1 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (fun t : ℝ => u3 a t z) b-deriv (u2 a b) z\nlet curl2 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (u1 a b) z-deriv (fun t : ℝ => u3 t b z) a\nlet curl3 : ℝ → ℝ → ℝ → ℝ := fun a b z => deriv (fun t : ℝ => u2 t b z) a-deriv (fun t : ℝ => u1 a t z) b\nContDiff ℝ N uc ∧\n(∀ a b z : ℝ,\n deriv (fun t : ℝ => u1 t b z) a+deriv (fun t : ℝ => u2 a t z) b+deriv (u3 a b) z=0 ∧\n curl1 a b z= -b*Oc ((a,b),z)+a*J (R a b) z ∧\n curl2 a b z= a*Oc ((a,b),z)+b*J (R a b) z ∧\n curl3 a b z=2*F (R a b) z+R a b*deriv (fun r : ℝ => F r z) (R a b)) ∧\n(∀ a b z : ℝ, 0<R a b → (a*curl2 a b z-b*curl1 a b z)/(R a b)^2=Oc ((a,b),z)) ∧\n(tsupport Fc ⊆ {x : (ℝ×ℝ)×ℝ | R x.1.1 x.1.2≤(1/2:ℝ)}) ∧\n(tsupport Oc ⊆ {x : (ℝ×ℝ)×ℝ | 1≤R x.1.1 x.1.2 ∧ R x.1.1 x.1.2≤2}) ∧\n(∀ z : ℝ, Oc ((0,0),z)=0 ∧ curl1 0 0 z=0 ∧ curl2 0 0 z=0 ∧ curl3 0 0 z=2*F 0 z) ∧\n(∀ a b z theta : ℝ,\n uc ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=\n (((uc ((a,b),z)).1.1*Real.cos theta-(uc ((a,b),z)).1.2*Real.sin theta,\n   (uc ((a,b),z)).1.1*Real.sin theta+(uc ((a,b),z)).1.2*Real.cos theta),(uc ((a,b),z)).2))\n) →\n(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z\nlet jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r\nlet jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z\nlet R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)\nlet Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)\nlet n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal\nlet FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>\n (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))\nlet W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))\nlet M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal\nlet lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))\nlet Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>\n MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧\n (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)\n∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r\nlet br : ℝ → ℝ → ℝ := fun r z => r*U r z\nlet bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else\n -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+\n   (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)\nlet Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z\nlet velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]\nlet energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu\nlet M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)\nlet M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3\nlet N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>\n ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]\nlet Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×\n ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)\nlet Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>\n (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)\nlet T : (ℝ → ℝ → ℝ) → ℝ := fun F =>\n ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu\nlet Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>\n ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu\nlet RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)\nlet PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)\nlet D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz\nlet C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F\nlet Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>\n (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧\n (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧\n M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\n∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →\n(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →\n∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →\n(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →\n∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ,\nlet ell : ℝ := (d^4)⁻¹\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet FS : ℝ → ℝ → ℝ → ℝ := fun s r z => gamma*(f r*Al z+s*g r*B z)\nlet Fp : ℝ → ℝ → ℝ := FS sigma\nlet Fm : ℝ → ℝ → ℝ := FS (-sigma)\nlet Legit : (ℝ → ℝ → ℝ) → Prop := fun G =>\n MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jz G x.1 x.2*P x.1 x.2) mu ∧\n MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jr G x.1 x.2*V x.1 x.2) mu ∧\n MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*(jz G x.1 x.2*P x.1 x.2-jr G x.1 x.2*V x.1 x.2)) mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*V x.1 x.2) 2 mu ∧\n (∀ radius : ℝ, 0<radius → MeasureTheory.Integrable (fun x : ℝ×ℝ => if x.1<radius then ((x.1*G x.1 x.2)*V x.1 x.2)^2 else 0) mu)\nR Fp=Fm ∧ Valid Fp ∧\n(∀ r : ℝ, 0≤r → BddAbove (Set.range (fun z : ℝ => |r^2*Fp r z|))) ∧\n(∀ r : ℝ, 0≤r → BddAbove (Set.range (fun z : ℝ => |r^2*Fm r z|))) ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity Fp x.1 x.2 i)^2) mu ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity Fm x.1 x.2 i)^2) mu ∧\nLegit Fp ∧ Legit Fm ∧\n(Valid Fm ∧ energy Fm=energy Fp ∧ N Fm=N Fp ∧\nPi Fm=Pi Fp ∧ PiQ Fm=PiQ Fp ∧ T Fm= -T Fp ∧\n(∀ eps K : ℝ, D eps Fm=D eps Fp ∧ C eps Fm= -C eps Fp ∧\n (Budget eps K Fm ↔ Budget eps K Fp)) ∧\n(∀ eps : ℝ, ∀ G : Rec → ℝ,\n |C eps Fp| ≤ max (|C eps Fp-G (Pi Fp)|) (|C eps Fm-G (Pi Fm)|)) ∧\n(∀ eps : ℝ, ∀ G : RecQ → ℝ,\n |C eps Fp| ≤ max (|C eps Fp-G (PiQ Fp)|) (|C eps Fm-G (PiQ Fm)|))) ∧\n(∀ L : ℝ, Valid (Tau L Fp) ∧\nMeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3, (velocity (Tau L Fp) x.1 x.2 i)^2) mu ∧\nenergy (Tau L Fp)=energy Fp ∧ N (Tau L Fp)=N Fp ∧ Pi (Tau L Fp)=Pi Fp ∧\n(∀ eps K : ℝ, D eps (Tau L Fp)=D eps Fp ∧ (Budget eps K (Tau L Fp) ↔ Budget eps K Fp)) ∧\nT (Tau L Fp)=(∫ x : ℝ×ℝ, (x.1*Fp x.1 x.2)*(jz Fp x.1 x.2*P x.1 (x.2+L)-jr Fp x.1 x.2*V x.1 (x.2+L)) ∂mu) ∧\n(∀ radius : ℝ, Q radius (Tau L Fp)=(∫ x : ℝ×ℝ, if x.1<radius then ((x.1*Fp x.1 x.2)*V x.1 (x.2+L))^2 else 0 ∂mu)))\n) →\n(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z\nlet jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r\nlet jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z\nlet R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)\nlet Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)\nlet n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal\nlet FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>\n (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))\nlet W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))\nlet M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal\nlet lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))\nlet Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>\n MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧\n (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)\n∀ rho : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r\nlet br : ℝ → ℝ → ℝ := fun r z => r*U r z\nlet bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else\n -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+\n   (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)\nlet Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z\nlet velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]\nlet energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu\nlet M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)\nlet M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3\nlet N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>\n ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]\nlet Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×\n ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)\nlet Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>\n (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)\nlet T : (ℝ → ℝ → ℝ) → ℝ := fun F =>\n ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu\nlet Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>\n ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu\nlet RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)\nlet PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)\nlet D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz\nlet C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F\nlet Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>\n (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧\n (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧\n M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\n∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →\n(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →\n∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →\n(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →\nlet O : ℝ := n2 Oz\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet m : ℝ := 3*I0\nlet Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2\nlet KD : ℝ := 647*Real.exp (1/2)*I0\nlet KZ : ℝ := (57/16:ℝ)*I0\nlet KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)\nlet CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)\nlet E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2\nlet Cj : ℝ := Bf*I0+m*E2\nlet E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2\nlet Z : ℝ := (7/4:ℝ)*I0\nlet KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0\nlet Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB\nlet Lg : ℝ := (C0^2*(1/2:ℝ)^2/2)*((Real.log (1/2:ℝ))^2-Real.log (1/2:ℝ)+1/2)\nlet CJz : ℝ := Real.sqrt (C0^2*m/2+15*I0*Lg)\nlet CT : ℝ := 2*C0*CJz*O/Real.sqrt 8\nlet S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))\nlet CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)\nlet CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)\nlet CL : ℝ := Real.sqrt (CF*CJ)\nlet c0 : ℝ := (2*C0)⁻¹\nlet Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))\nlet K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))\nlet csharp : ℝ := c0*m/(2*Real.sqrt 3*O*(Real.sqrt (m+Cj)+CJz))\nlet Rad : ℝ → ℝ → ℝ := fun x y => Real.sqrt (x^2+y^2)\nlet Fc : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ℝ := fun F x => F (Rad x.1.1 x.1.2) x.2\nlet Oc : ((ℝ×ℝ)×ℝ) → ℝ := fun x => Omega (Rad x.1.1 x.1.2) x.2\nlet Cart : (ℝ → ℝ → ℝ) → ((ℝ×ℝ)×ℝ) → ((ℝ×ℝ)×ℝ) := fun F x =>\n ((-x.1.1*deriv (y (Rad x.1.1 x.1.2)) x.2-x.1.2*Fc F x,\n   -x.1.2*deriv (y (Rad x.1.1 x.1.2)) x.2+x.1.1*Fc F x),\n  2*y (Rad x.1.1 x.1.2) x.2+Rad x.1.1 x.1.2*deriv (fun r : ℝ => y r x.2) (Rad x.1.1 x.1.2))\nlet u1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.1\nlet u2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).1.2\nlet u3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => (Cart F ((a,b),z)).2\nlet curl1 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u3 F a t z) b-deriv (u2 F a b) z\nlet curl2 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (u1 F a b) z-deriv (fun t : ℝ => u3 F t b z) a\nlet curl3 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ → ℝ := fun F a b z => deriv (fun t : ℝ => u2 F t b z) a-deriv (fun t : ℝ => u1 F a t z) b\nlet Geo : (ℝ → ℝ → ℝ) → Prop := fun F =>\n (∃ su : SchwartzMap ((ℝ×ℝ)×ℝ) ((ℝ×ℝ)×ℝ), ∀ x, su x=Cart F x) ∧\n (∃ so : SchwartzMap ((ℝ×ℝ)×ℝ) ℝ, ∀ x, so x=Oc x) ∧\n (∀ a b z : ℝ,deriv (fun t : ℝ => u1 F t b z) a+deriv (fun t : ℝ => u2 F a t z) b+deriv (u3 F a b) z=0) ∧\n (∀ a b z : ℝ,0<Rad a b → (a*curl2 F a b z-b*curl1 F a b z)/(Rad a b)^2=Oc ((a,b),z)) ∧\n (tsupport (Fc F) ⊆ {x | Rad x.1.1 x.1.2≤(1/2:ℝ)}) ∧\n (tsupport Oc ⊆ {x | 1≤Rad x.1.1 x.1.2 ∧ Rad x.1.1 x.1.2≤2}) ∧\n (∀ z : ℝ,Oc ((0,0),z)=0 ∧ curl1 F 0 0 z=0 ∧ curl2 F 0 0 z=0 ∧ curl3 F 0 0 z=2*F 0 z) ∧\n (∀ a b z theta : ℝ,Cart F ((a*Real.cos theta-b*Real.sin theta,a*Real.sin theta+b*Real.cos theta),z)=\n  (((Cart F ((a,b),z)).1.1*Real.cos theta-(Cart F ((a,b),z)).1.2*Real.sin theta,\n    (Cart F ((a,b),z)).1.1*Real.sin theta+(Cart F ((a,b),z)).1.2*Real.cos theta),(Cart F ((a,b),z)).2)) ∧\n (∀ r z : ℝ,0≤r → Cart F ((r,0),z)=((br r z,r*F r z),bz r z))\nlet XC : ℝ → ℝ → Type := fun eps K => {F : ℝ → ℝ → ℝ // Valid F ∧ Geo F ∧ Budget eps K F}\nlet PX : (eps K : ℝ) → XC eps K → Rec := fun eps K u => Pi u.val\nlet PQX : (eps K : ℝ) → XC eps K → RecQ := fun eps K u => PiQ u.val\nlet IX : ℝ → ℝ → Type := fun eps K => {rec : Rec // rec ∈ Set.range (PX eps K)}\nlet IQX : ℝ → ℝ → Type := fun eps K => {rec : RecQ // rec ∈ Set.range (PQX eps K)}\nlet ReadX : (eps K : ℝ) → XC eps K → IX eps K := fun eps K u => ⟨PX eps K u,Set.mem_range_self u⟩\nlet ReadQX : (eps K : ℝ) → XC eps K → IQX eps K := fun eps K u => ⟨PQX eps K u,Set.mem_range_self u⟩\nlet FS : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma s r z =>\n gamma*(chi r/(r^2+d^2)*Real.exp (-((z/((d^4)⁻¹))^2))+s*(-(chi r*Real.log (r^2+d^2))/2)*(-2*z*Real.exp (-(z^2))))\n0<csharp ∧ 1<K0 ∧\n∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →\nlet S : ℝ := (2/3)*Real.log K-Cs\nlet d : ℝ := Real.exp (-S)\nlet gamma : ℝ := c0*eps\nlet Fp : ℝ → ℝ → ℝ := FS d gamma 1\nlet Fm : ℝ → ℝ → ℝ := FS d gamma (-1)\n(∀ s : ℝ,(s=1 ∨ s=-1) → Valid (FS d gamma s) ∧ Geo (FS d gamma s) ∧ Budget eps K (FS d gamma s) ∧\n csharp*Real.sqrt (Real.log K)≤s*C eps (FS d gamma s)) ∧\n∃ xp xm : XC eps K,\n xp.val=Fp ∧ xm.val=Fm ∧\n ReadX eps K xp=ReadX eps K xm ∧ ReadQX eps K xp=ReadQX eps K xm ∧\n C eps xm.val= -C eps xp.val ∧ 0<C eps xp.val ∧\n (∀ G : IX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤\n  max (|C eps xp.val-G (ReadX eps K xp)|) (|C eps xm.val-G (ReadX eps K xm)|)) ∧\n (∀ G : IQX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤\n  max (|C eps xp.val-G (ReadQX eps K xp)|) (|C eps xm.val-G (ReadQX eps K xm)|))\n)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := ((let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
let Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
let Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z =>
 iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z
∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
let Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2
let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun v => (MeasureTheory.eLpNorm v 2 mu).toReal
let O : ℝ := n2 Oz
∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →
(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →
∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →
(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →
let I0 : ℝ := Real.sqrt (Real.pi/2)
let m : ℝ := 3*I0
let Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2
let KD : ℝ := 647*Real.exp (1/2)*I0
let KZ : ℝ := (57/16:ℝ)*I0
let KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)
let CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)
let E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2
let Cj : ℝ := Bf*I0+m*E2
let E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2
let Z : ℝ := (7/4:ℝ)*I0
let KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0
let Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB
let Lg : ℝ := (C0^2*(1/2:ℝ)^2/2)*((Real.log (1/2:ℝ))^2-Real.log (1/2:ℝ)+1/2)
let CJz : ℝ := Real.sqrt (C0^2*m/2+15*I0*Lg)
let CT : ℝ := 2*C0*CJz*O/Real.sqrt 8
let S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))
let CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)
let CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)
let CL : ℝ := Real.sqrt (CF*CJ)
let c0 : ℝ := (2*C0)⁻¹
let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))
let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))
let csharp : ℝ := c0*m/(2*Real.sqrt 3*O*(Real.sqrt (m+Cj)+CJz))
let ell : ℝ → ℝ := fun d => (d^4)⁻¹
let ff : ℝ → ℝ → ℝ := fun d r => chi r/(r^2+d^2)
let gg : ℝ → ℝ → ℝ := fun d r => -(chi r*Real.log (r^2+d^2))/2
let FF : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff d r*A (z/ell d)+sigma*gg d r*B z)
let JJ : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (FF d gamma sigma r) z
let JR : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => deriv (fun r : ℝ => JJ d gamma sigma r x.2) x.1
let JZ : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => deriv (JJ d gamma sigma x.1) x.2
let GGam : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => (x.1 : ℝ)^(2:ℕ)*FF d gamma sigma x.1 x.2
let MM : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => (MeasureTheory.eLpNorm (GGam d gamma sigma) ⊤ mu).toReal
let LL : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => Real.sqrt (n2 (fun x : ℝ×ℝ => FF d gamma sigma x.1 x.2)*n2 (fun x : ℝ×ℝ => JJ d gamma sigma x.1 x.2))
let TF : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) =>
 (x.1*FF d gamma sigma x.1 x.2)*(JZ d gamma sigma x*deriv (fun r : ℝ => U r x.2) x.1-JR d gamma sigma x*V x.1 x.2)
let TT : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => ∫ x : ℝ×ℝ,TF d gamma sigma x ∂mu
(0<O ∧ 0<csharp ∧ 1<K0 ∧
∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K → ∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →
let S : ℝ := (2/3)*Real.log K-Cs
let d : ℝ := Real.exp (-S)
let gamma : ℝ := c0*eps
let D : ℝ := eps*(n2 (JR d gamma sigma)+n2 (JZ d gamma sigma))*O
let Ceps : ℝ := TT d gamma sigma/D
MeasureTheory.MemLp Oz 2 mu ∧ MeasureTheory.MemLp (JR d gamma sigma) 2 mu ∧ MeasureTheory.MemLp (JZ d gamma sigma) 2 mu ∧
MeasureTheory.Integrable (TF d gamma sigma) mu ∧
0<gamma ∧ gamma=eps/(2*C0) ∧ 0<d ∧ d≤(1/4:ℝ) ∧ S0≤S ∧ (Real.log K)/3≤S ∧
MM d gamma sigma≤eps ∧ LL d gamma sigma≤eps*K ∧ 0<D ∧
D≤eps*gamma*O*(Real.sqrt (m+Cj)+CJz)*Real.sqrt S ∧
(c0*m/(2*O*(Real.sqrt (m+Cj)+CJz)))*Real.sqrt S≤sigma*Ceps ∧
csharp*Real.sqrt (Real.log K)≤sigma*Ceps ∧ csharp*Real.sqrt (Real.log K)≤|Ceps|
)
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
(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
let R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)
let Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)
let n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal
let FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>
 (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))
let W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))
let M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal
let lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))
let Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>
 MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧
 (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)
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
let velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]
let energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu
let M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)
let M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3
let N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>
 ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]
let Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×
 ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)
let Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>
 (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)
let T : (ℝ → ℝ → ℝ) → ℝ := fun F =>
 ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu
let Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>
 ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu
let RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)
let PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)
let D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz
let C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F
let Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>
 (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧
 (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧
 M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F
let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →
(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →
∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →
(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →
∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ,
let ell : ℝ := (d^4)⁻¹
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let Al : ℝ → ℝ := fun z => A (z/ell)
let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
let FS : ℝ → ℝ → ℝ → ℝ := fun s r z => gamma*(f r*Al z+s*g r*B z)
let Fp : ℝ → ℝ → ℝ := FS sigma
let Fm : ℝ → ℝ → ℝ := FS (-sigma)
let Legit : (ℝ → ℝ → ℝ) → Prop := fun G =>
 MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jz G x.1 x.2*P x.1 x.2) mu ∧
 MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*jr G x.1 x.2*V x.1 x.2) mu ∧
 MeasureTheory.Integrable (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*(jz G x.1 x.2*P x.1 x.2-jr G x.1 x.2*V x.1 x.2)) mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => (x.1*G x.1 x.2)*V x.1 x.2) 2 mu ∧
 (∀ radius : ℝ, 0<radius → MeasureTheory.Integrable (fun x : ℝ×ℝ => if x.1<radius then ((x.1*G x.1 x.2)*V x.1 x.2)^2 else 0) mu)
R Fp=Fm ∧ Valid Fp ∧
(∀ r : ℝ, 0≤r → BddAbove (Set.range (fun z : ℝ => |r^2*Fp r z|))) ∧
(∀ r : ℝ, 0≤r → BddAbove (Set.range (fun z : ℝ => |r^2*Fm r z|))) ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity Fp x.1 x.2 i)^2) mu ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3,(velocity Fm x.1 x.2 i)^2) mu ∧
Legit Fp ∧ Legit Fm ∧
(Valid Fm ∧ energy Fm=energy Fp ∧ N Fm=N Fp ∧
Pi Fm=Pi Fp ∧ PiQ Fm=PiQ Fp ∧ T Fm= -T Fp ∧
(∀ eps K : ℝ, D eps Fm=D eps Fp ∧ C eps Fm= -C eps Fp ∧
 (Budget eps K Fm ↔ Budget eps K Fp)) ∧
(∀ eps : ℝ, ∀ G : Rec → ℝ,
 |C eps Fp| ≤ max (|C eps Fp-G (Pi Fp)|) (|C eps Fm-G (Pi Fm)|)) ∧
(∀ eps : ℝ, ∀ G : RecQ → ℝ,
 |C eps Fp| ≤ max (|C eps Fp-G (PiQ Fp)|) (|C eps Fm-G (PiQ Fm)|))) ∧
(∀ L : ℝ, Valid (Tau L Fp) ∧
MeasureTheory.Integrable (fun x : ℝ×ℝ => ∑ i : Fin 3, (velocity (Tau L Fp) x.1 x.2 i)^2) mu ∧
energy (Tau L Fp)=energy Fp ∧ N (Tau L Fp)=N Fp ∧ Pi (Tau L Fp)=Pi Fp ∧
(∀ eps K : ℝ, D eps (Tau L Fp)=D eps Fp ∧ (Budget eps K (Tau L Fp) ↔ Budget eps K Fp)) ∧
T (Tau L Fp)=(∫ x : ℝ×ℝ, (x.1*Fp x.1 x.2)*(jz Fp x.1 x.2*P x.1 (x.2+L)-jr Fp x.1 x.2*V x.1 (x.2+L)) ∂mu) ∧
(∀ radius : ℝ, Q radius (Tau L Fp)=(∫ x : ℝ×ℝ, if x.1<radius then ((x.1*Fp x.1 x.2)*V x.1 (x.2+L))^2 else 0 ∂mu)))
) →
(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
let R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)
let Tau : ℝ → (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun L F r z => F r (z-L)
let n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal
let FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>
 (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))
let W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))
let M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal
let lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))
let Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>
 MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧
 (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)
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
let velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]
let energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu
let M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)
let M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3
let N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>
 ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]
let Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×
 ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)
let Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>
 (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)
let T : (ℝ → ℝ → ℝ) → ℝ := fun F =>
 ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu
let Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>
 ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu
let RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)
let PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)
let D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz
let C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F
let Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>
 (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧
 (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧
 M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F
let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
∀ chi : ℝ → ℝ, ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) chi → Function.Even chi →
(∀ r : ℝ, |r|≤a → chi r=1) → (∀ r : ℝ, b≤|r| → chi r=0) →
∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →
(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →
let O : ℝ := n2 Oz
let I0 : ℝ := Real.sqrt (Real.pi/2)
let m : ℝ := 3*I0
let Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2
let KD : ℝ := 647*Real.exp (1/2)*I0
let KZ : ℝ := (57/16:ℝ)*I0
let KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)
let CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)
let E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2
let Cj : ℝ := Bf*I0+m*E2
let E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2
let Z : ℝ := (7/4:ℝ)*I0
let KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0
let Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB
let Lg : ℝ := (C0^2*(1/2:ℝ)^2/2)*((Real.log (1/2:ℝ))^2-Real.log (1/2:ℝ)+1/2)
let CJz : ℝ := Real.sqrt (C0^2*m/2+15*I0*Lg)
let CT : ℝ := 2*C0*CJz*O/Real.sqrt 8
let S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))
let CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)
let CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)
let CL : ℝ := Real.sqrt (CF*CJ)
let c0 : ℝ := (2*C0)⁻¹
let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))
let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))
let csharp : ℝ := c0*m/(2*Real.sqrt 3*O*(Real.sqrt (m+Cj)+CJz))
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
let XC : ℝ → ℝ → Type := fun eps K => {F : ℝ → ℝ → ℝ // Valid F ∧ Geo F ∧ Budget eps K F}
let PX : (eps K : ℝ) → XC eps K → Rec := fun eps K u => Pi u.val
let PQX : (eps K : ℝ) → XC eps K → RecQ := fun eps K u => PiQ u.val
let IX : ℝ → ℝ → Type := fun eps K => {rec : Rec // rec ∈ Set.range (PX eps K)}
let IQX : ℝ → ℝ → Type := fun eps K => {rec : RecQ // rec ∈ Set.range (PQX eps K)}
let ReadX : (eps K : ℝ) → XC eps K → IX eps K := fun eps K u => ⟨PX eps K u,Set.mem_range_self u⟩
let ReadQX : (eps K : ℝ) → XC eps K → IQX eps K := fun eps K u => ⟨PQX eps K u,Set.mem_range_self u⟩
let FS : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma s r z =>
 gamma*(chi r/(r^2+d^2)*Real.exp (-((z/((d^4)⁻¹))^2))+s*(-(chi r*Real.log (r^2+d^2))/2)*(-2*z*Real.exp (-(z^2))))
0<csharp ∧ 1<K0 ∧
∀ eps : ℝ,0<eps → eps≤1 → ∀ K : ℝ,K0≤K →
let S : ℝ := (2/3)*Real.log K-Cs
let d : ℝ := Real.exp (-S)
let gamma : ℝ := c0*eps
let Fp : ℝ → ℝ → ℝ := FS d gamma 1
let Fm : ℝ → ℝ → ℝ := FS d gamma (-1)
(∀ s : ℝ,(s=1 ∨ s=-1) → Valid (FS d gamma s) ∧ Geo (FS d gamma s) ∧ Budget eps K (FS d gamma s) ∧
 csharp*Real.sqrt (Real.log K)≤s*C eps (FS d gamma s)) ∧
∃ xp xm : XC eps K,
 xp.val=Fp ∧ xm.val=Fm ∧
 ReadX eps K xp=ReadX eps K xm ∧ ReadQX eps K xp=ReadQX eps K xm ∧
 C eps xm.val= -C eps xp.val ∧ 0<C eps xp.val ∧
 (∀ G : IX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
  max (|C eps xp.val-G (ReadX eps K xp)|) (|C eps xm.val-G (ReadX eps K xm)|)) ∧
 (∀ G : IQX eps K → ℝ,csharp*Real.sqrt (Real.log K)≤
  max (|C eps xp.val-G (ReadQX eps K xp)|) (|C eps xm.val-G (ReadQX eps K xm)|))
))
end BRKWorkspace
