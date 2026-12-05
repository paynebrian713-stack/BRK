import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_85632b0047754cdd814fc27411b1fec7
open Lean Elab Command
run_cmd do
  let raw : String := "(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun p => (MeasureTheory.eLpNorm p 2 mu).toReal\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →\nlet Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)\nlet CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)\nlet CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)\nlet CL : ℝ := Real.sqrt (CF*CJ)\nlet ell : ℝ → ℝ := fun d => (d^4)⁻¹\nlet F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff chi d r*A (z/ell d)+sigma*gg chi d r*B z)\nlet J : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (F d gamma sigma r) z\nlet NF : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => F d gamma sigma x.1 x.2)\nlet NJ : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => J d gamma sigma x.1 x.2)\nlet Lam : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => Real.sqrt (NF d gamma sigma*NJ d gamma sigma)\nlet Gam : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma x => x.1^2*F d gamma sigma x.1 x.2\nlet M : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => (MeasureTheory.eLpNorm (Gam d gamma sigma) ⊤ mu).toReal\n(∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ, sigma^2=1 →\n MeasureTheory.MemLp (fun x : ℝ×ℝ => F d gamma sigma x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => J d gamma sigma x.1 x.2) 2 mu ∧\n (∫ r : ℝ, (ff chi d r)^2 ∂radial)≤C0^2/(2*d^2) ∧\n (∫ r : ℝ, (gg chi d r)^2 ∂radial)≤Lg ∧\n NF d gamma sigma^2=gamma^2*((I0/d^4)*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧\n NJ d gamma sigma^2=gamma^2*((d^4*I0)*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+3*I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧\n NF d gamma sigma≤|gamma| *CF/d^3 ∧ NJ d gamma sigma≤|gamma| *CJ ∧\n Lam d gamma sigma≤|gamma| *CL*Real.sqrt (1/d^3) ∧\n (∀ r : ℝ, 0≤r → ∀ z : ℝ, |r^2*F d gamma sigma r z|≤2*C0*|gamma|) ∧\n MeasureTheory.MemLp (Gam d gamma sigma) ⊤ mu ∧ M d gamma sigma≤2*C0*|gamma| ∧\n (∀ eps : ℝ, 0<eps → eps≤1 → gamma=eps/(2*C0) → M d gamma sigma≤eps)) ∧\n(∀ S0 : ℝ, max 1 (Real.log 4)≤S0 →\n let c0 : ℝ := (2*C0)⁻¹\n let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))\n let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))\n 1<K0 ∧ ∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K → ∀ sigma : ℝ, sigma^2=1 →\n let S : ℝ := (2/3)*Real.log K-Cs\n let d : ℝ := Real.exp (-S)\n let gamma : ℝ := c0*eps\n 0<d ∧ d≤a ∧ S0≤S ∧ (Real.log K)/3≤S ∧\n M d gamma sigma≤eps ∧ Lam d gamma sigma≤eps*K)\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r| ≤ 1 → rho r=1) → (∀ r : ℝ, 2 ≤ |r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2\nlet O : ℝ := (MeasureTheory.eLpNorm Oz 2 mu).toReal\nMeasureTheory.MemLp Oz 2 mu ∧ 0<O ∧\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0<d → d≤a →\n∀ gamma sigma : ℝ, sigma^2=1 →\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(ff chi d r*Al z+sigma*gg chi d r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet jr : (ℝ×ℝ) → ℝ := fun x => deriv (fun r : ℝ => J r x.2) x.1\nlet jz : (ℝ×ℝ) → ℝ := fun x => deriv (J x.1) x.2\nlet D : ℝ → ℝ := fun eps => eps*((MeasureTheory.eLpNorm jr 2 mu).toReal+(MeasureTheory.eLpNorm jz 2 mu).toReal)*O\nMeasureTheory.MemLp jr 2 mu ∧ MeasureTheory.MemLp jz 2 mu ∧\njz ((1/8:ℝ),0)=2*gamma*d^8/((1/8:ℝ)^2+d^2) ∧\n(gamma ≠ 0 → 0<(MeasureTheory.eLpNorm jz 2 mu).toReal) ∧\n(∀ eps : ℝ, 0<eps → eps≤1 → gamma ≠ 0 → 0<D eps) ∧\n(∀ eps : ℝ, 0<eps → eps≤1 → gamma=eps/(2*C0) → 0<D eps)\n) →\n(let a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →\n∀ gamma sigma : ℝ, sigma^2=1 →\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(ff chi d r*Al z+sigma*gg chi d r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet jr : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => J t x.2) x.1\nlet E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2\nlet Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2\nlet Cj : ℝ := Bf*I0+3*I0*E2\nMeasureTheory.MemLp jr 2 mu ∧\n |(MeasureTheory.eLpNorm jr 2 mu).toReal^2-gamma^2*(3*I0)*(-Real.log d)| ≤ gamma^2*Cj ∧\n (gamma ≠ 0 → max 1 (2*Cj/(3*I0)) ≤ -Real.log d → 0 < (MeasureTheory.eLpNorm jr 2 mu).toReal)\n) →\n(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun p => (MeasureTheory.eLpNorm p 2 mu).toReal\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet C : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →\nlet Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)\nlet CJz : ℝ := Real.sqrt (C0^2*(3*I0)/2+15*I0*Lg)\nlet ell : ℝ → ℝ := fun d => (d^4)⁻¹\nlet F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff chi d r*A (z/ell d)+sigma*gg chi d r*B z)\nlet J : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (F d gamma sigma r) z\nlet Jz : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => deriv (J d gamma sigma r) z\nlet NZ : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => Jz d gamma sigma x.1 x.2)\n∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ, sigma^2=1 →\n(∀ r z : ℝ, Jz d gamma sigma r z=gamma*(ff chi d r*d^8*H (d^4*z)-sigma*gg chi d r*C z)) ∧\nMeasureTheory.MemLp (fun x : ℝ×ℝ => Jz d gamma sigma x.1 x.2) 2 mu ∧\n(∫ r : ℝ, (ff chi d r)^2 ∂radial)≤C0^2/(2*d^2) ∧\n(∫ r : ℝ, (gg chi d r)^2 ∂radial)≤Lg ∧\nNZ d gamma sigma^2=gamma^2*((d^12*(3*I0))*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+15*I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧\nNZ d gamma sigma^2≤gamma^2*((C0^2*(3*I0)/2)*d^10+15*I0*Lg) ∧\nNZ d gamma sigma≤|gamma| *CJz\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z =>\n iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun v => (MeasureTheory.eLpNorm v 2 mu).toReal\nlet O : ℝ := n2 Oz\n∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →\n(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →\n∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →\n(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet m : ℝ := 3*I0\nlet Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2\nlet KD : ℝ := 647*Real.exp (1/2)*I0\nlet KZ : ℝ := (57/16:ℝ)*I0\nlet KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)\nlet CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)\nlet E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2\nlet Cj : ℝ := Bf*I0+m*E2\nlet E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2\nlet Z : ℝ := (7/4:ℝ)*I0\nlet KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0\nlet Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB\nlet Lg : ℝ := (C0^2*(1/2:ℝ)^2/2)*((Real.log (1/2:ℝ))^2-Real.log (1/2:ℝ)+1/2)\nlet CJz : ℝ := Real.sqrt (C0^2*m/2+15*I0*Lg)\nlet CT : ℝ := 2*C0*CJz*O/Real.sqrt 8\nlet S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))\n∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma : ℝ, 0<gamma →\n∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet e : ℝ → ℝ := fun r => deriv g r+r*f r\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet j : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => J t x.2) x.1\nlet h : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*V x.1 x.2\nlet R : (ℝ×ℝ) → ℝ := fun x => j x+sigma*h x\nlet S : ℝ := -Real.log d\nlet Jz : (ℝ×ℝ) → ℝ := fun x => deriv (J x.1) x.2\nlet Ur : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => U t x.2) x.1\nlet Tfun : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*(Jz x*Ur x-j x*V x.1 x.2)\nlet T : ℝ := ∫ x : ℝ×ℝ, Tfun x ∂mu\nlet cross : ℝ := ∫ x : ℝ×ℝ, j x*h x ∂mu\nS0≤S →\nMeasureTheory.Integrable Tfun mu ∧\n|sigma*T-gamma^2*m*S|≤gamma^2*((Cj+Ch+CR)/2+CT) ∧\ngamma^2*m*S/2≤n2 j^2 ∧ gamma^2*m*S/2≤n2 h^2 ∧\n0<n2 j ∧ 0<n2 h ∧ 0<n2 j*n2 h ∧\ngamma^2*m*S/2≤sigma*T ∧ m*S/2≤sigma*T/gamma^2 ∧\n(1-CR/(m*S)≤|cross|/(n2 j*n2 h) ∧ |cross|/(n2 j*n2 h)≤1) ∧\n(∀ eta : ℝ, 0<eta → CR/(m*eta)≤S → 1-eta≤|cross|/(n2 j*n2 h))\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun v r z =>\n iteratedDeriv 2 (fun t : ℝ => v t z) r+(3/r)*deriv (fun t : ℝ => v t z) r+iteratedDeriv 2 (v r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun v => (MeasureTheory.eLpNorm v 2 mu).toReal\nlet O : ℝ := n2 Oz\n∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →\n(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →\n∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →\n(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet m : ℝ := 3*I0\nlet Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2\nlet KD : ℝ := 647*Real.exp (1/2)*I0\nlet KZ : ℝ := (57/16:ℝ)*I0\nlet KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)\nlet CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)\nlet E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2\nlet Cj : ℝ := Bf*I0+m*E2\nlet E3 : ℝ := Real.log 4+3/2+C0^2*Real.log 2\nlet Z : ℝ := (7/4:ℝ)*I0\nlet KDV : ℝ := (104*Real.exp (1/2)+83*Real.exp (1/4))*I0\nlet Ch : ℝ := m*E3+(C0^2/8)*KDV+(C0^2/32)*Z+(C0^2/8)*KB\nlet Lg : ℝ := (C0^2*(1/2:ℝ)^2/2)*((Real.log (1/2:ℝ))^2-Real.log (1/2:ℝ)+1/2)\nlet CJz : ℝ := Real.sqrt (C0^2*m/2+15*I0*Lg)\nlet CT : ℝ := 2*C0*CJz*O/Real.sqrt 8\nlet S0 : ℝ := max (max 1 (Real.log 4)) (max (2*max Cj Ch/m) ((Cj+Ch+CR+2*CT)/m))\nlet CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)\nlet CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)\nlet CL : ℝ := Real.sqrt (CF*CJ)\nlet c0 : ℝ := (2*C0)⁻¹\nlet Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))\nlet K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))\nlet csharp : ℝ := c0*m/(2*Real.sqrt 3*O*(Real.sqrt (m+Cj)+CJz))\n0<O ∧ 0<csharp ∧ 1<K0 ∧\n∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K →\n∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →\nlet S : ℝ := (2/3)*Real.log K-Cs\nlet d : ℝ := Real.exp (-S)\nlet gamma : ℝ := c0*eps\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet j : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => J t x.2) x.1\nlet Jz : (ℝ×ℝ) → ℝ := fun x => deriv (J x.1) x.2\nlet Ur : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => U t x.2) x.1\nlet Gam : (ℝ×ℝ) → ℝ := fun (x : ℝ×ℝ) => (x.1 : ℝ)^(2:ℕ)*F x.1 x.2\nlet M : ℝ := (MeasureTheory.eLpNorm Gam ⊤ mu).toReal\nlet Lam : ℝ := Real.sqrt (n2 (fun x : ℝ×ℝ => F x.1 x.2)*n2 (fun x : ℝ×ℝ => J x.1 x.2))\nlet Tfun : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*(Jz x*Ur x-j x*V x.1 x.2)\nlet T : ℝ := ∫ x : ℝ×ℝ, Tfun x ∂mu\nlet D : ℝ := eps*(n2 j+n2 Jz)*O\nlet Ceps : ℝ := T/D\nMeasureTheory.MemLp Oz 2 mu ∧ MeasureTheory.MemLp j 2 mu ∧ MeasureTheory.MemLp Jz 2 mu ∧\nMeasureTheory.Integrable Tfun mu ∧\n0<gamma ∧ gamma=eps/(2*C0) ∧ 0<d ∧ d≤(1/4:ℝ) ∧\nS0≤S ∧ (Real.log K)/3≤S ∧\nM≤eps ∧ Lam≤eps*K ∧ 0<D ∧\nD≤eps*gamma*O*(Real.sqrt (m+Cj)+CJz)*Real.sqrt S ∧\n(c0*m/(2*O*(Real.sqrt (m+Cj)+CJz)))*Real.sqrt S≤sigma*Ceps ∧\ncsharp*Real.sqrt (Real.log K)≤sigma*Ceps ∧\ncsharp*Real.sqrt (Real.log K)≤|Ceps|\n)"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := ((let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun p => (MeasureTheory.eLpNorm p 2 mu).toReal
let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let I0 : ℝ := Real.sqrt (Real.pi/2)
∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →
let Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
let CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)
let CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)
let CL : ℝ := Real.sqrt (CF*CJ)
let ell : ℝ → ℝ := fun d => (d^4)⁻¹
let F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff chi d r*A (z/ell d)+sigma*gg chi d r*B z)
let J : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (F d gamma sigma r) z
let NF : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => F d gamma sigma x.1 x.2)
let NJ : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => J d gamma sigma x.1 x.2)
let Lam : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => Real.sqrt (NF d gamma sigma*NJ d gamma sigma)
let Gam : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma x => x.1^2*F d gamma sigma x.1 x.2
let M : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => (MeasureTheory.eLpNorm (Gam d gamma sigma) ⊤ mu).toReal
(∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ, sigma^2=1 →
 MeasureTheory.MemLp (fun x : ℝ×ℝ => F d gamma sigma x.1 x.2) 2 mu ∧
 MeasureTheory.MemLp (fun x : ℝ×ℝ => J d gamma sigma x.1 x.2) 2 mu ∧
 (∫ r : ℝ, (ff chi d r)^2 ∂radial)≤C0^2/(2*d^2) ∧
 (∫ r : ℝ, (gg chi d r)^2 ∂radial)≤Lg ∧
 NF d gamma sigma^2=gamma^2*((I0/d^4)*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧
 NJ d gamma sigma^2=gamma^2*((d^4*I0)*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+3*I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧
 NF d gamma sigma≤|gamma| *CF/d^3 ∧ NJ d gamma sigma≤|gamma| *CJ ∧
 Lam d gamma sigma≤|gamma| *CL*Real.sqrt (1/d^3) ∧
 (∀ r : ℝ, 0≤r → ∀ z : ℝ, |r^2*F d gamma sigma r z|≤2*C0*|gamma|) ∧
 MeasureTheory.MemLp (Gam d gamma sigma) ⊤ mu ∧ M d gamma sigma≤2*C0*|gamma| ∧
 (∀ eps : ℝ, 0<eps → eps≤1 → gamma=eps/(2*C0) → M d gamma sigma≤eps)) ∧
(∀ S0 : ℝ, max 1 (Real.log 4)≤S0 →
 let c0 : ℝ := (2*C0)⁻¹
 let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))
 let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))
 1<K0 ∧ ∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K → ∀ sigma : ℝ, sigma^2=1 →
 let S : ℝ := (2/3)*Real.log K-Cs
 let d : ℝ := Real.exp (-S)
 let gamma : ℝ := c0*eps
 0<d ∧ d≤a ∧ S0≤S ∧ (Real.log K)/3≤S ∧
 M d gamma sigma≤eps ∧ Lam d gamma sigma≤eps*K)
) →
(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)
let L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>
 iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z
∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →
(∀ r : ℝ, |r| ≤ 1 → rho r=1) → (∀ r : ℝ, 2 ≤ |r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z
let Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2
let O : ℝ := (MeasureTheory.eLpNorm Oz 2 mu).toReal
MeasureTheory.MemLp Oz 2 mu ∧ 0<O ∧
let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0<d → d≤a →
∀ gamma sigma : ℝ, sigma^2=1 →
let ell : ℝ := (d^4)⁻¹
let Al : ℝ → ℝ := fun z => A (z/ell)
let F : ℝ → ℝ → ℝ := fun r z => gamma*(ff chi d r*Al z+sigma*gg chi d r*B z)
let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
let jr : (ℝ×ℝ) → ℝ := fun x => deriv (fun r : ℝ => J r x.2) x.1
let jz : (ℝ×ℝ) → ℝ := fun x => deriv (J x.1) x.2
let D : ℝ → ℝ := fun eps => eps*((MeasureTheory.eLpNorm jr 2 mu).toReal+(MeasureTheory.eLpNorm jz 2 mu).toReal)*O
MeasureTheory.MemLp jr 2 mu ∧ MeasureTheory.MemLp jz 2 mu ∧
jz ((1/8:ℝ),0)=2*gamma*d^8/((1/8:ℝ)^2+d^2) ∧
(gamma ≠ 0 → 0<(MeasureTheory.eLpNorm jz 2 mu).toReal) ∧
(∀ eps : ℝ, 0<eps → eps≤1 → gamma ≠ 0 → 0<D eps) ∧
(∀ eps : ℝ, 0<eps → eps≤1 → gamma=eps/(2*C0) → 0<D eps)
) →
(let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
let I0 : ℝ := Real.sqrt (Real.pi/2)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
∀ gamma sigma : ℝ, sigma^2=1 →
let ell : ℝ := (d^4)⁻¹
let Al : ℝ → ℝ := fun z => A (z/ell)
let F : ℝ → ℝ → ℝ := fun r z => gamma*(ff chi d r*Al z+sigma*gg chi d r*B z)
let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
let jr : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => J t x.2) x.1
let E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2
let Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2
let Cj : ℝ := Bf*I0+3*I0*E2
MeasureTheory.MemLp jr 2 mu ∧
 |(MeasureTheory.eLpNorm jr 2 mu).toReal^2-gamma^2*(3*I0)*(-Real.log d)| ≤ gamma^2*Cj ∧
 (gamma ≠ 0 → max 1 (2*Cj/(3*I0)) ≤ -Real.log d → 0 < (MeasureTheory.eLpNorm jr 2 mu).toReal)
) →
(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun p => (MeasureTheory.eLpNorm p 2 mu).toReal
let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let I0 : ℝ := Real.sqrt (Real.pi/2)
let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
let C : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))
∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →
let Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
let CJz : ℝ := Real.sqrt (C0^2*(3*I0)/2+15*I0*Lg)
let ell : ℝ → ℝ := fun d => (d^4)⁻¹
let F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff chi d r*A (z/ell d)+sigma*gg chi d r*B z)
let J : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (F d gamma sigma r) z
let Jz : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => deriv (J d gamma sigma r) z
let NZ : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => Jz d gamma sigma x.1 x.2)
∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ, sigma^2=1 →
(∀ r z : ℝ, Jz d gamma sigma r z=gamma*(ff chi d r*d^8*H (d^4*z)-sigma*gg chi d r*C z)) ∧
MeasureTheory.MemLp (fun x : ℝ×ℝ => Jz d gamma sigma x.1 x.2) 2 mu ∧
(∫ r : ℝ, (ff chi d r)^2 ∂radial)≤C0^2/(2*d^2) ∧
(∫ r : ℝ, (gg chi d r)^2 ∂radial)≤Lg ∧
NZ d gamma sigma^2=gamma^2*((d^12*(3*I0))*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+15*I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧
NZ d gamma sigma^2≤gamma^2*((C0^2*(3*I0)/2)*d^10+15*I0*Lg) ∧
NZ d gamma sigma≤|gamma| *CJz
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
0<O ∧ 0<csharp ∧ 1<K0 ∧
∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K →
∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →
let S : ℝ := (2/3)*Real.log K-Cs
let d : ℝ := Real.exp (-S)
let gamma : ℝ := c0*eps
let ell : ℝ := (d^4)⁻¹
let Al : ℝ → ℝ := fun z => A (z/ell)
let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)
let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
let j : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => J t x.2) x.1
let Jz : (ℝ×ℝ) → ℝ := fun x => deriv (J x.1) x.2
let Ur : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => U t x.2) x.1
let Gam : (ℝ×ℝ) → ℝ := fun (x : ℝ×ℝ) => (x.1 : ℝ)^(2:ℕ)*F x.1 x.2
let M : ℝ := (MeasureTheory.eLpNorm Gam ⊤ mu).toReal
let Lam : ℝ := Real.sqrt (n2 (fun x : ℝ×ℝ => F x.1 x.2)*n2 (fun x : ℝ×ℝ => J x.1 x.2))
let Tfun : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*(Jz x*Ur x-j x*V x.1 x.2)
let T : ℝ := ∫ x : ℝ×ℝ, Tfun x ∂mu
let D : ℝ := eps*(n2 j+n2 Jz)*O
let Ceps : ℝ := T/D
MeasureTheory.MemLp Oz 2 mu ∧ MeasureTheory.MemLp j 2 mu ∧ MeasureTheory.MemLp Jz 2 mu ∧
MeasureTheory.Integrable Tfun mu ∧
0<gamma ∧ gamma=eps/(2*C0) ∧ 0<d ∧ d≤(1/4:ℝ) ∧
S0≤S ∧ (Real.log K)/3≤S ∧
M≤eps ∧ Lam≤eps*K ∧ 0<D ∧
D≤eps*gamma*O*(Real.sqrt (m+Cj)+CJz)*Real.sqrt S ∧
(c0*m/(2*O*(Real.sqrt (m+Cj)+CJz)))*Real.sqrt S≤sigma*Ceps ∧
csharp*Real.sqrt (Real.log K)≤sigma*Ceps ∧
csharp*Real.sqrt (Real.log K)≤|Ceps|
))
end BRKWorkspace
