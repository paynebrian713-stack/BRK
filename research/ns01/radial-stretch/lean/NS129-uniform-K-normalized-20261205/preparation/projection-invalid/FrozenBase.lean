import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_ec469a2c757d4b44a988d2e3eedb7244
open Lean Elab Command
run_cmd do
  let raw : String := "(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun p => (MeasureTheory.eLpNorm p 2 mu).toReal\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →\nlet Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)\nlet CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)\nlet CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)\nlet CL : ℝ := Real.sqrt (CF*CJ)\nlet ell : ℝ → ℝ := fun d => (d^4)⁻¹\nlet F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff chi d r*A (z/ell d)+sigma*gg chi d r*B z)\nlet J : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (F d gamma sigma r) z\nlet NF : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => F d gamma sigma x.1 x.2)\nlet NJ : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => J d gamma sigma x.1 x.2)\nlet Lam : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => Real.sqrt (NF d gamma sigma*NJ d gamma sigma)\nlet Gam : ℝ → ℝ → ℝ → (ℝ×ℝ) → ℝ := fun d gamma sigma x => x.1^2*F d gamma sigma x.1 x.2\nlet M : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => (MeasureTheory.eLpNorm (Gam d gamma sigma) ⊤ mu).toReal\n(∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ, sigma^2=1 →\n MeasureTheory.MemLp (fun x : ℝ×ℝ => F d gamma sigma x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => J d gamma sigma x.1 x.2) 2 mu ∧\n (∫ r : ℝ, (ff chi d r)^2 ∂radial)≤C0^2/(2*d^2) ∧\n (∫ r : ℝ, (gg chi d r)^2 ∂radial)≤Lg ∧\n NF d gamma sigma^2=gamma^2*((I0/d^4)*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧\n NJ d gamma sigma^2=gamma^2*((d^4*I0)*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+3*I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧\n NF d gamma sigma≤|gamma| *CF/d^3 ∧ NJ d gamma sigma≤|gamma| *CJ ∧\n Lam d gamma sigma≤|gamma| *CL*Real.sqrt (1/d^3) ∧\n (∀ r : ℝ, 0≤r → ∀ z : ℝ, |r^2*F d gamma sigma r z|≤2*C0*|gamma|) ∧\n MeasureTheory.MemLp (Gam d gamma sigma) ⊤ mu ∧ M d gamma sigma≤2*C0*|gamma| ∧\n (∀ eps : ℝ, 0<eps → eps≤1 → gamma=eps/(2*C0) → M d gamma sigma≤eps)) ∧\n(∀ S0 : ℝ, max 1 (Real.log 4)≤S0 →\n let c0 : ℝ := (2*C0)⁻¹\n let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))\n let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))\n 1<K0 ∧ ∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K → ∀ sigma : ℝ, sigma^2=1 →\n let S : ℝ := (2/3)*Real.log K-Cs\n let d : ℝ := Real.exp (-S)\n let gamma : ℝ := c0*eps\n 0<d ∧ d≤a ∧ S0≤S ∧ (Real.log K)/3≤S ∧\n M d gamma sigma≤eps ∧ Lam d gamma sigma≤eps*K)\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r| ≤ 1 → rho r=1) → (∀ r : ℝ, 2 ≤ |r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2\nlet O : ℝ := (MeasureTheory.eLpNorm Oz 2 mu).toReal\nMeasureTheory.MemLp Oz 2 mu ∧ 0<O ∧\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0<d → d≤a →\n∀ gamma sigma : ℝ, sigma^2=1 →\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(ff chi d r*Al z+sigma*gg chi d r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet jr : (ℝ×ℝ) → ℝ := fun x => deriv (fun r : ℝ => J r x.2) x.1\nlet jz : (ℝ×ℝ) → ℝ := fun x => deriv (J x.1) x.2\nlet D : ℝ → ℝ := fun eps => eps*((MeasureTheory.eLpNorm jr 2 mu).toReal+(MeasureTheory.eLpNorm jz 2 mu).toReal)*O\nMeasureTheory.MemLp jr 2 mu ∧ MeasureTheory.MemLp jz 2 mu ∧\njz ((1/8:ℝ),0)=2*gamma*d^8/((1/8:ℝ)^2+d^2) ∧\n(gamma ≠ 0 → 0<(MeasureTheory.eLpNorm jz 2 mu).toReal) ∧\n(∀ eps : ℝ, 0<eps → eps≤1 → gamma ≠ 0 → 0<D eps) ∧\n(∀ eps : ℝ, 0<eps → eps≤1 → gamma=eps/(2*C0) → 0<D eps)\n) →\n(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun p => (MeasureTheory.eLpNorm p 2 mu).toReal\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →\nlet Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)\nlet CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)\nlet CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)\nlet CL : ℝ := Real.sqrt (CF*CJ)\n∀ S0 : ℝ, max 1 (Real.log 4)≤S0 →\n let c0 : ℝ := (2*C0)⁻¹\n let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))\n let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))\n 1<K0 ∧ ∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K → ∀ sigma : ℝ, sigma^2=1 →\n let S : ℝ := (2/3)*Real.log K-Cs\n let d : ℝ := Real.exp (-S)\n let gamma : ℝ := c0*eps\n 0<d ∧ d≤a ∧ S0≤S ∧ (Real.log K)/3≤S ∧\n M d gamma sigma≤eps ∧ Lam d gamma sigma≤eps*K\n) ∧ (let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi,(Real.sin θ)^2*q (r*Real.cos θ) z)\nlet L5 : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun f r z =>\n iteratedDeriv 2 (fun t : ℝ => f t z) r+(3/r)*deriv (fun t : ℝ => f t z) r+iteratedDeriv 2 (f r) z\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r| ≤ 1 → rho r=1) → (∀ r : ℝ, 2 ≤ |r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else -L5 y r z\nlet Oz : (ℝ×ℝ) → ℝ := fun x => deriv (Omega x.1) x.2\nlet O : ℝ := (MeasureTheory.eLpNorm Oz 2 mu).toReal\nMeasureTheory.MemLp Oz 2 mu ∧ 0<O\n)"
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
∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →
let Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
let CF : ℝ := Real.sqrt (C0^2*I0/2+I0*Lg)
let CJ : ℝ := Real.sqrt (C0^2*I0/2+3*I0*Lg)
let CL : ℝ := Real.sqrt (CF*CJ)
∀ S0 : ℝ, max 1 (Real.log 4)≤S0 →
 let c0 : ℝ := (2*C0)⁻¹
 let Cs : ℝ := max 0 ((2/3)*Real.log (c0*CL))
 let K0 : ℝ := Real.exp (max ((3/2)*(S0+Cs)) (3*Cs))
 1<K0 ∧ ∀ eps : ℝ, 0<eps → eps≤1 → ∀ K : ℝ, K0≤K → ∀ sigma : ℝ, sigma^2=1 →
 let S : ℝ := (2/3)*Real.log K-Cs
 let d : ℝ := Real.exp (-S)
 let gamma : ℝ := c0*eps
 0<d ∧ d≤a ∧ S0≤S ∧ (Real.log K)/3≤S ∧
 M d gamma sigma≤eps ∧ Lam d gamma sigma≤eps*K
) ∧ (let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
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
MeasureTheory.MemLp Oz 2 mu ∧ 0<O
))
end BRKWorkspace
