import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_e443fb5f466443809ae9a8391a64b95b
open Lean Elab Command
run_cmd do
  let raw : String := "(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z =>\n iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun v => (MeasureTheory.eLpNorm v 2 mu).toReal\nlet O : ℝ := n2 Oz\n∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →\n(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →\n∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →\n(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet m : ℝ := 3*I0\nlet Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2\nlet KD : ℝ := 647*Real.exp (1/2)*I0\nlet KZ : ℝ := (57/16:ℝ)*I0\nlet KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)\nlet CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)\nlet E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2\nlet Cj : ℝ := Bf*I0+m*E2\nlet E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2\nlet Z : ℝ := (7/4:ℝ)*I0\nlet KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0\nlet Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB\nlet Lg : ℝ := (C0^2*(1/2:ℝ)^2/2)*((Real.log (1/2:ℝ))^2-Real.log (1/2:ℝ)+1/2)\nlet CJz : ℝ := Real.sqrt (C0^2*m/2+15*I0*Lg)\nlet CT : ℝ := 2*C0*CJz*O/Real.sqrt 8\nlet S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))\n∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma : ℝ, 0<gamma →\n∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet e : ℝ → ℝ := fun r => deriv g r+r*f r\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet j : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => J t x.2) x.1\nlet h : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*V x.1 x.2\nlet R : (ℝ×ℝ) → ℝ := fun x => j x+sigma*h x\nlet S : ℝ := -Real.log d\nlet Jz : (ℝ×ℝ) → ℝ := fun x => deriv (J x.1) x.2\nlet Ur : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => U t x.2) x.1\nlet Tfun : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*(Jz x*Ur x-j x*V x.1 x.2)\nlet T : ℝ := ∫ x : ℝ×ℝ, Tfun x ∂mu\nlet cross : ℝ := ∫ x : ℝ×ℝ, j x*h x ∂mu\nS0≤S →\nMeasureTheory.Integrable Tfun mu ∧\n|sigma*T-gamma^2*m*S|≤gamma^2*((Cj+Ch+CR)/2+CT) ∧\ngamma^2*m*S/2≤n2 j^2 ∧ gamma^2*m*S/2≤n2 h^2 ∧\n0<n2 j ∧ 0<n2 h ∧ 0<n2 j*n2 h ∧\ngamma^2*m*S/2≤sigma*T ∧ m*S/2≤sigma*T/gamma^2 ∧\n(1-CR/(m*S)≤|cross|/(n2 j*n2 h) ∧ |cross|/(n2 j*n2 h)≤1) ∧\n(∀ eta : ℝ, 0<eta → CR/(m*eta)≤S → 1-eta≤|cross|/(n2 j*n2 h))\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z =>\n iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun v => (MeasureTheory.eLpNorm v 2 mu).toReal\nlet O : ℝ := n2 Oz\n∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →\n(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →\n∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →\n(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet m : ℝ := 3*I0\nlet Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2\nlet KD : ℝ := 647*Real.exp (1/2)*I0\nlet KZ : ℝ := (57/16:ℝ)*I0\nlet KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)\nlet CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)\nlet E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2\nlet Cj : ℝ := Bf*I0+m*E2\nlet E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2\nlet Z : ℝ := (7/4:ℝ)*I0\nlet KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0\nlet Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB\nlet Lg : ℝ := (C0^2*(1/2:ℝ)^2/2)*((Real.log (1/2:ℝ))^2-Real.log (1/2:ℝ)+1/2)\nlet CJz : ℝ := Real.sqrt (C0^2*m/2+15*I0*Lg)\nlet CT : ℝ := 2*C0*CJz*O/Real.sqrt 8\nlet S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))\nlet CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)\nlet CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)\nlet CL : ℝ := Real.sqrt (CF*CJ)\nlet c0 : ℝ := (2*C0)⁻¹\nlet Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))\nlet K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))\nlet csharp : ℝ := c0*m/(2*Real.sqrt 3*O*(Real.sqrt (m+Cj)+CJz))\nlet ell : ℝ → ℝ := fun d => (d^4)⁻¹\nlet ff : ℝ → ℝ → ℝ := fun d r => chi r/(r^2+d^2)\nlet gg : ℝ → ℝ → ℝ := fun d r => -(chi r*Real.log (r^2+d^2))/2\nlet FF : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff d r*A (z/ell d)+sigma*gg d r*B z)\nlet JJ : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (FF d gamma sigma r) z\nlet JR : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => deriv (fun r : ℝ => JJ d gamma sigma r x.2) x.1\nlet JZ : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => deriv (JJ d gamma sigma x.1) x.2\nlet GGam : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) => (x.1 : ℝ)^(2:ℕ)*FF d gamma sigma x.1 x.2\nlet MM : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => (MeasureTheory.eLpNorm (GGam d gamma sigma) ⊤ mu).toReal\nlet LL : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => Real.sqrt (n2 (fun x : ℝ×ℝ => FF d gamma sigma x.1 x.2)*n2 (fun x : ℝ×ℝ => JJ d gamma sigma x.1 x.2))\nlet TF : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma (x : ℝ×ℝ) =>\n (x.1*FF d gamma sigma x.1 x.2)*(JZ d gamma sigma x*deriv (fun r : ℝ => U r x.2) x.1-JR d gamma sigma x*V x.1 x.2)\nlet TT : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => ∫ x : ℝ×ℝ,TF d gamma sigma x ∂mu\n∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma : ℝ, 0<gamma → ∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) → S0≤ -Real.log d →\n MeasureTheory.Integrable (TF d gamma sigma) mu ∧ 0<n2 (JR d gamma sigma) ∧ gamma^2*m*(-Real.log d)/2≤sigma*TT d gamma sigma\n)"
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
∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma : ℝ, 0<gamma →
∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →
let ell : ℝ := (d^4)⁻¹
let Al : ℝ → ℝ := fun z => A (z/ell)
let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
let e : ℝ → ℝ := fun r => deriv g r+r*f r
let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)
let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
let j : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => J t x.2) x.1
let h : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*V x.1 x.2
let R : (ℝ×ℝ) → ℝ := fun x => j x+sigma*h x
let S : ℝ := -Real.log d
let Jz : (ℝ×ℝ) → ℝ := fun x => deriv (J x.1) x.2
let Ur : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => U t x.2) x.1
let Tfun : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*(Jz x*Ur x-j x*V x.1 x.2)
let T : ℝ := ∫ x : ℝ×ℝ, Tfun x ∂mu
let cross : ℝ := ∫ x : ℝ×ℝ, j x*h x ∂mu
S0≤S →
MeasureTheory.Integrable Tfun mu ∧
|sigma*T-gamma^2*m*S|≤gamma^2*((Cj+Ch+CR)/2+CT) ∧
gamma^2*m*S/2≤n2 j^2 ∧ gamma^2*m*S/2≤n2 h^2 ∧
0<n2 j ∧ 0<n2 h ∧ 0<n2 j*n2 h ∧
gamma^2*m*S/2≤sigma*T ∧ m*S/2≤sigma*T/gamma^2 ∧
(1-CR/(m*S)≤|cross|/(n2 j*n2 h) ∧ |cross|/(n2 j*n2 h)≤1) ∧
(∀ eta : ℝ, 0<eta → CR/(m*eta)≤S → 1-eta≤|cross|/(n2 j*n2 h))
) →
(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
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
∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma : ℝ, 0<gamma → ∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) → S0≤ -Real.log d →
 MeasureTheory.Integrable (TF d gamma sigma) mu ∧ 0<n2 (JR d gamma sigma) ∧ gamma^2*m*(-Real.log d)/2≤sigma*TT d gamma sigma
))
end BRKWorkspace
