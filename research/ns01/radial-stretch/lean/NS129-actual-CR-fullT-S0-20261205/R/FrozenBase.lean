import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_a545addfbf3a4c35b614863f73e2aa71
open Lean Elab Command
run_cmd do
  let raw : String := "(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\n∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →\n(∀ r : ℝ, |r| ≤ 1 → ρ r=1) → (∀ r : ℝ, 2 ≤ |r| → ρ r=0) →\n∀ χ : ℝ → ℝ, ContDiff ℝ N χ → Function.Even χ →\n(∀ r : ℝ, |r| ≤ (1/4:ℝ) → χ r=1) → (∀ r : ℝ, (1/2:ℝ) ≤ |r| → χ r=0) →\n∀ C0 C1 : ℝ, 0 ≤ C0 → 0 ≤ C1 →\n(∀ r : ℝ, 0 ≤ r → |χ r| ≤ C0) → (∀ r : ℝ, 0 ≤ r → |deriv χ r| ≤ C1) →\n∀ d : ℝ, 0 < d → d ≤ (1/4:ℝ) → ∀ gamma : ℝ, 0 < gamma →\n∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →\nlet l : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/l)\nlet f : ℝ → ℝ := fun r => χ r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(χ r*Real.log (r^2+d^2))/2\nlet e : ℝ → ℝ := fun r => deriv g r+r*f r\nlet y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet j : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => J t z) r\nlet h : ℝ → ℝ → ℝ := fun r z => (r*F r z)*V r z\nlet G : ℝ×ℝ → ℝ := fun x => (j x.1 x.2+sigma*h x.1 x.2)/gamma\nlet p : Fin 5 → ℝ → ℝ := ![fun r => d^2*|deriv f r|,fun r => |e r|,\n  fun r => |r|^3*|f r|,fun r => d^8*|r| *|f r|,fun r => |r| *|g r|]\nlet v : Fin 5 → ℝ → ℝ := ![fun z => (d^2)⁻¹*|deriv Al z|,fun z => |H z|,\n  Ds,fun z => z^2*|H z|,fun z => |B z| *Vs z]\nlet C : ℝ := 5*((2*C0^2+3*C1^2/16)*(∫ z : ℝ, (deriv A z)^2)+\n  (3*C1^2/8)*(∫ z : ℝ, (H z)^2)+(C0^2/64)*(∫ z : ℝ, (Ds z)^2)+\n  (C0^2/64)*(∫ z : ℝ, (z^2*H z)^2)+(C0^2/8)*(∫ z : ℝ, (B z*Vs z)^2))\n(∀ r z : ℝ, G (r,z) = -deriv f r*deriv Al z+sigma*e r*H z+\n  sigma*r*f r*Al z*(V r z-H z)+sigma*r*f r*(Al z-1)*H z+r*g r*B z*V r z) ∧\n(∀ r z : ℝ, (1/2:ℝ) ≤ r → G (r,z)=0) ∧\n(∀ r z : ℝ, 0 < r → |G (r,z)| ≤ ∑ i : Fin 5, p i r*v i z) ∧\n(∀ i : Fin 5, (∀ r : ℝ, 0 ≤ p i r) ∧ (∀ z : ℝ, 0 ≤ v i z)) ∧\nMeasureTheory.AEStronglyMeasurable G mu\n) →\n(let A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\n∀ d : ℝ, 0 < d → d ≤ (1/4:ℝ) →\nlet l : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/l)\nlet v : Fin 5 → ℝ → ℝ := ![fun z => (d^2)⁻¹*|deriv Al z|,fun z => |H z|,\n  Ds,fun z => z^2*|H z|,fun z => |B z| *Vs z]\nlet beta : Fin 5 → ℝ := ![(∫ z : ℝ, (deriv A z)^2),(∫ z : ℝ, (H z)^2),\n  (∫ z : ℝ, (Ds z)^2),(∫ z : ℝ, (z^2*H z)^2),(∫ z : ℝ, (B z*Vs z)^2)]\n∀ i : Fin 5, (∀ z : ℝ, 0 ≤ v i z) ∧\n  MeasureTheory.MemLp (v i) 2 MeasureTheory.volume ∧\n  (∫ z : ℝ, (v i z)^2)=beta i ∧ 0 ≤ beta i\n) →\n(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\n∀ p v : Fin 5 → ℝ → ℝ, ∀ G : ℝ×ℝ → ℝ, ∀ alpha beta : Fin 5 → ℝ,\n(∀ i, MeasureTheory.MemLp (p i) 2 radial) →\n(∀ i, MeasureTheory.MemLp (v i) 2 MeasureTheory.volume) →\n(∀ i r, 0 ≤ p i r) → (∀ i z, 0 ≤ v i z) →\nMeasureTheory.AEStronglyMeasurable G mu →\n(∀ᵐ x ∂mu, |G x| ≤ ∑ i : Fin 5, p i x.1*v i x.2) →\n(∀ i, (∫ r : ℝ, (p i r)^2 ∂radial) ≤ alpha i) →\n(∀ i, (∫ z : ℝ, (v i z)^2)=beta i) → (∀ i, 0 ≤ beta i) →\n∀ gamma : ℝ, ∀ R : ℝ×ℝ → ℝ, (∀ x, R x=gamma*G x) →\nlet C : ℝ := 5*∑ i : Fin 5, alpha i*beta i\n∃ mG : MeasureTheory.MemLp G 2 mu, ∃ mR : MeasureTheory.MemLp R 2 mu,\n  (∫ x : ℝ×ℝ, (G x)^2 ∂mu) ≤ C ∧ ‖mG.toLp G‖^2 ≤ C ∧ ‖mR.toLp R‖^2 ≤ gamma^2*C\n) →\n(let a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n  ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n  0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet ee : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => deriv (gg chi d) r+r*ff chi d r\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet r3f (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r^3 * ff chi d r\nlet rf (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * ff chi d r\nlet rg (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * gg chi d r\n\nlet DFGoal (chi : ℝ → ℝ) (C0 C1 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (deriv (ff chi d)) 2 radial,\n    d^4 * (∫ r : ℝ, ((deriv (ff chi d)) r)^2 ∂radial) ≤ 2*C0^2 + (3/16:ℝ)*C1^2\nlet EGoal (chi : ℝ → ℝ) (C1 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (ee chi d) 2 radial,\n    (∫ r : ℝ, ((ee chi d) r)^2 ∂radial) ≤ (3/8:ℝ)*C1^2\nlet R3FGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (r3f chi d) 2 radial,\n    (∫ r : ℝ, ((r3f chi d) r)^2 ∂radial) ≤ C0^2/64\nlet RFGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (rf chi d) 2 radial,\n    d^16 * (∫ r : ℝ, ((rf chi d) r)^2 ∂radial) ≤ C0^2/64\nlet RGGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (rg chi d) 2 radial,\n    (∫ r : ℝ, ((rg chi d) r)^2 ∂radial) ≤ C0^2/8\n\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →\nDFGoal chi C0 C1 d\n) →\n(let a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n  ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n  0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet ee : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => deriv (gg chi d) r+r*ff chi d r\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet r3f (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r^3 * ff chi d r\nlet rf (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * ff chi d r\nlet rg (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * gg chi d r\n\nlet DFGoal (chi : ℝ → ℝ) (C0 C1 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (deriv (ff chi d)) 2 radial,\n    d^4 * (∫ r : ℝ, ((deriv (ff chi d)) r)^2 ∂radial) ≤ 2*C0^2 + (3/16:ℝ)*C1^2\nlet EGoal (chi : ℝ → ℝ) (C1 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (ee chi d) 2 radial,\n    (∫ r : ℝ, ((ee chi d) r)^2 ∂radial) ≤ (3/8:ℝ)*C1^2\nlet R3FGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (r3f chi d) 2 radial,\n    (∫ r : ℝ, ((r3f chi d) r)^2 ∂radial) ≤ C0^2/64\nlet RFGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (rf chi d) 2 radial,\n    d^16 * (∫ r : ℝ, ((rf chi d) r)^2 ∂radial) ≤ C0^2/64\nlet RGGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=\n  ∃ hp : MeasureTheory.MemLp (rg chi d) 2 radial,\n    (∫ r : ℝ, ((rg chi d) r)^2 ∂radial) ≤ C0^2/8\n\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →\nEGoal chi C1 d ∧ R3FGoal chi C0 d ∧ RFGoal chi C0 d ∧ RGGoal chi C0 d\n) →\n(let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\n∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →\n(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\n∀ chi : ℝ → ℝ, ContDiff ℝ N chi → Function.Even chi →\n(∀ r : ℝ, |r|≤(1/4:ℝ) → chi r=1) → (∀ r : ℝ, (1/2:ℝ)≤|r| → chi r=0) →\n∀ C0 C1 : ℝ, 0≤C0 → 0≤C1 →\n(∀ r : ℝ, 0≤r → |chi r|≤C0) → (∀ r : ℝ, 0≤r → |deriv chi r|≤C1) →\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet m : ℝ := 3*I0\nlet Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2\nlet KD : ℝ := 647*Real.exp (1/2)*I0\nlet KZ : ℝ := (57/16:ℝ)*I0\nlet KB : ℝ := (87/8:ℝ)*Real.exp (1/2)*Real.sqrt (Real.pi/4)\nlet CR : ℝ := 5*(Bf*I0+(3/8:ℝ)*C1^2*m+(C0^2/64)*KD+(C0^2/64)*KZ+(C0^2/8)*KB)\n∀ d : ℝ, 0<d → d≤(1/4:ℝ) → ∀ gamma : ℝ, 0<gamma →\n∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet e : ℝ → ℝ := fun r => deriv g r+r*f r\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet j : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => J t x.2) x.1\nlet h : (ℝ×ℝ) → ℝ := fun x => (x.1*F x.1 x.2)*V x.1 x.2\nlet R : (ℝ×ℝ) → ℝ := fun x => j x+sigma*h x\n0≤CR ∧ MeasureTheory.MemLp R 2 mu ∧\n(MeasureTheory.eLpNorm R 2 mu).toReal^2≤gamma^2*CR\n)"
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
∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →
(∀ r : ℝ, |r| ≤ 1 → ρ r=1) → (∀ r : ℝ, 2 ≤ |r| → ρ r=0) →
∀ χ : ℝ → ℝ, ContDiff ℝ N χ → Function.Even χ →
(∀ r : ℝ, |r| ≤ (1/4:ℝ) → χ r=1) → (∀ r : ℝ, (1/2:ℝ) ≤ |r| → χ r=0) →
∀ C0 C1 : ℝ, 0 ≤ C0 → 0 ≤ C1 →
(∀ r : ℝ, 0 ≤ r → |χ r| ≤ C0) → (∀ r : ℝ, 0 ≤ r → |deriv χ r| ≤ C1) →
∀ d : ℝ, 0 < d → d ≤ (1/4:ℝ) → ∀ gamma : ℝ, 0 < gamma →
∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →
let l : ℝ := (d^4)⁻¹
let Al : ℝ → ℝ := fun z => A (z/l)
let f : ℝ → ℝ := fun r => χ r/(r^2+d^2)
let g : ℝ → ℝ := fun r => -(χ r*Real.log (r^2+d^2))/2
let e : ℝ → ℝ := fun r => deriv g r+r*f r
let y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)
let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
let j : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => J t z) r
let h : ℝ → ℝ → ℝ := fun r z => (r*F r z)*V r z
let G : ℝ×ℝ → ℝ := fun x => (j x.1 x.2+sigma*h x.1 x.2)/gamma
let p : Fin 5 → ℝ → ℝ := ![fun r => d^2*|deriv f r|,fun r => |e r|,
  fun r => |r|^3*|f r|,fun r => d^8*|r| *|f r|,fun r => |r| *|g r|]
let v : Fin 5 → ℝ → ℝ := ![fun z => (d^2)⁻¹*|deriv Al z|,fun z => |H z|,
  Ds,fun z => z^2*|H z|,fun z => |B z| *Vs z]
let C : ℝ := 5*((2*C0^2+3*C1^2/16)*(∫ z : ℝ, (deriv A z)^2)+
  (3*C1^2/8)*(∫ z : ℝ, (H z)^2)+(C0^2/64)*(∫ z : ℝ, (Ds z)^2)+
  (C0^2/64)*(∫ z : ℝ, (z^2*H z)^2)+(C0^2/8)*(∫ z : ℝ, (B z*Vs z)^2))
(∀ r z : ℝ, G (r,z) = -deriv f r*deriv Al z+sigma*e r*H z+
  sigma*r*f r*Al z*(V r z-H z)+sigma*r*f r*(Al z-1)*H z+r*g r*B z*V r z) ∧
(∀ r z : ℝ, (1/2:ℝ) ≤ r → G (r,z)=0) ∧
(∀ r z : ℝ, 0 < r → |G (r,z)| ≤ ∑ i : Fin 5, p i r*v i z) ∧
(∀ i : Fin 5, (∀ r : ℝ, 0 ≤ p i r) ∧ (∀ z : ℝ, 0 ≤ v i z)) ∧
MeasureTheory.AEStronglyMeasurable G mu
) →
(let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
let H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))
let Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))
let Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)
∀ d : ℝ, 0 < d → d ≤ (1/4:ℝ) →
let l : ℝ := (d^4)⁻¹
let Al : ℝ → ℝ := fun z => A (z/l)
let v : Fin 5 → ℝ → ℝ := ![fun z => (d^2)⁻¹*|deriv Al z|,fun z => |H z|,
  Ds,fun z => z^2*|H z|,fun z => |B z| *Vs z]
let beta : Fin 5 → ℝ := ![(∫ z : ℝ, (deriv A z)^2),(∫ z : ℝ, (H z)^2),
  (∫ z : ℝ, (Ds z)^2),(∫ z : ℝ, (z^2*H z)^2),(∫ z : ℝ, (B z*Vs z)^2)]
∀ i : Fin 5, (∀ z : ℝ, 0 ≤ v i z) ∧
  MeasureTheory.MemLp (v i) 2 MeasureTheory.volume ∧
  (∫ z : ℝ, (v i z)^2)=beta i ∧ 0 ≤ beta i
) →
(let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
∀ p v : Fin 5 → ℝ → ℝ, ∀ G : ℝ×ℝ → ℝ, ∀ alpha beta : Fin 5 → ℝ,
(∀ i, MeasureTheory.MemLp (p i) 2 radial) →
(∀ i, MeasureTheory.MemLp (v i) 2 MeasureTheory.volume) →
(∀ i r, 0 ≤ p i r) → (∀ i z, 0 ≤ v i z) →
MeasureTheory.AEStronglyMeasurable G mu →
(∀ᵐ x ∂mu, |G x| ≤ ∑ i : Fin 5, p i x.1*v i x.2) →
(∀ i, (∫ r : ℝ, (p i r)^2 ∂radial) ≤ alpha i) →
(∀ i, (∫ z : ℝ, (v i z)^2)=beta i) → (∀ i, 0 ≤ beta i) →
∀ gamma : ℝ, ∀ R : ℝ×ℝ → ℝ, (∀ x, R x=gamma*G x) →
let C : ℝ := 5*∑ i : Fin 5, alpha i*beta i
∃ mG : MeasureTheory.MemLp G 2 mu, ∃ mR : MeasureTheory.MemLp R 2 mu,
  (∫ x : ℝ×ℝ, (G x)^2 ∂mu) ≤ C ∧ ‖mG.toLp G‖^2 ≤ C ∧ ‖mR.toLp R‖^2 ≤ gamma^2*C
) →
(let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
  ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
  0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
let ee : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => deriv (gg chi d) r+r*ff chi d r
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let r3f (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r^3 * ff chi d r
let rf (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * ff chi d r
let rg (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * gg chi d r

let DFGoal (chi : ℝ → ℝ) (C0 C1 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (deriv (ff chi d)) 2 radial,
    d^4 * (∫ r : ℝ, ((deriv (ff chi d)) r)^2 ∂radial) ≤ 2*C0^2 + (3/16:ℝ)*C1^2
let EGoal (chi : ℝ → ℝ) (C1 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (ee chi d) 2 radial,
    (∫ r : ℝ, ((ee chi d) r)^2 ∂radial) ≤ (3/8:ℝ)*C1^2
let R3FGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (r3f chi d) 2 radial,
    (∫ r : ℝ, ((r3f chi d) r)^2 ∂radial) ≤ C0^2/64
let RFGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (rf chi d) 2 radial,
    d^16 * (∫ r : ℝ, ((rf chi d) r)^2 ∂radial) ≤ C0^2/64
let RGGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (rg chi d) 2 radial,
    (∫ r : ℝ, ((rg chi d) r)^2 ∂radial) ≤ C0^2/8

∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
DFGoal chi C0 C1 d
) →
(let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
  ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
  0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
let ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)
let gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2
let ee : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => deriv (gg chi d) r+r*ff chi d r
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let r3f (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r^3 * ff chi d r
let rf (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * ff chi d r
let rg (chi : ℝ → ℝ) (d r : ℝ) : ℝ := r * gg chi d r

let DFGoal (chi : ℝ → ℝ) (C0 C1 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (deriv (ff chi d)) 2 radial,
    d^4 * (∫ r : ℝ, ((deriv (ff chi d)) r)^2 ∂radial) ≤ 2*C0^2 + (3/16:ℝ)*C1^2
let EGoal (chi : ℝ → ℝ) (C1 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (ee chi d) 2 radial,
    (∫ r : ℝ, ((ee chi d) r)^2 ∂radial) ≤ (3/8:ℝ)*C1^2
let R3FGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (r3f chi d) 2 radial,
    (∫ r : ℝ, ((r3f chi d) r)^2 ∂radial) ≤ C0^2/64
let RFGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (rf chi d) 2 radial,
    d^16 * (∫ r : ℝ, ((rf chi d) r)^2 ∂radial) ≤ C0^2/64
let RGGoal (chi : ℝ → ℝ) (C0 d : ℝ) : Prop :=
  ∃ hp : MeasureTheory.MemLp (rg chi d) 2 radial,
    (∫ r : ℝ, ((rg chi d) r)^2 ∂radial) ≤ C0^2/8

∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
EGoal chi C1 d ∧ R3FGoal chi C0 d ∧ RFGoal chi C0 d ∧ RGGoal chi C0 d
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
∀ rho : ℝ → ℝ, ContDiff ℝ N rho → Function.Even rho →
(∀ r : ℝ, |r|≤1 → rho r=1) → (∀ r : ℝ, 2≤|r| → rho r=0) →
let y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z
let U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z
let V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z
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
0≤CR ∧ MeasureTheory.MemLp R 2 mu ∧
(MeasureTheory.eLpNorm R 2 mu).toReal^2≤gamma^2*CR
))
end BRKWorkspace
