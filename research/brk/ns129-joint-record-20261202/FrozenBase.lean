import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.MeasureTheory.Group.Integral
-- immutable workspace ws_c843ede28f7248dbaafaa1b7134aab82
open Lean Elab Command
run_cmd do
  let raw : String := "let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z\nlet jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r\nlet jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z\nlet R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)\nlet n2 : (ℝ → ℝ → ℝ) → ℝ := fun G => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => G x.1 x.2) 2 mu).toReal\nlet FT : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℂ := fun F r k =>\n (((Real.sqrt (2*Real.pi))⁻¹:ℝ):ℂ)*(∫ z : ℝ, Complex.exp (((-k*z:ℝ):ℂ)*Complex.I)*(F r z:ℂ))\nlet W : (ℝ → ℝ → ℝ) → ℝ → ℝ := fun F r => sSup (Set.range (fun z : ℝ => |r^2*F r z|))\nlet M : (ℝ → ℝ → ℝ) → ℝ := fun F => (MeasureTheory.eLpNorm (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu).toReal\nlet lam : (ℝ → ℝ → ℝ) → ℝ := fun F => Real.sqrt (n2 F*n2 (J F))\nlet Valid : (ℝ → ℝ → ℝ) → Prop := fun F =>\n MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => J F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jr F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => jz F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧\n MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧\n (∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume)\n∀ rho : ℝ → ℝ,\nContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →\n(∀ r : ℝ, |r| ≤ 1 → rho r=1) → (∀ r : ℝ, 2 ≤ |r| → rho r=0) →\nlet y : ℝ → ℝ → ℝ := fun r z => rho r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet P : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => U t z) r\nlet br : ℝ → ℝ → ℝ := fun r z => r*U r z\nlet bz : ℝ → ℝ → ℝ := fun r z => 2*y r z+r*deriv (fun t : ℝ => y t z) r\nlet Omega : ℝ → ℝ → ℝ := fun r z => if r=0 then 0 else\n -(deriv (fun t : ℝ => deriv (fun s : ℝ => y s z) t) r+\n   (3/r)*deriv (fun t : ℝ => y t z) r+deriv (deriv (y r)) z)\nlet Oz : ℝ → ℝ → ℝ := fun r z => deriv (Omega r) z\nlet velocity : (ℝ → ℝ → ℝ) → ℝ → ℝ → Fin 3 → ℝ := fun F r z => ![br r z,r*F r z,bz r z]\nlet energy : (ℝ → ℝ → ℝ) → ℝ := fun F => ∫ x : ℝ×ℝ, ∑ i : Fin 3, (velocity F x.1 x.2 i)^2 ∂mu\nlet M1 : (ℝ → ℝ → ℝ) → ℝ := fun F => (1+M F)*Real.sqrt (energy F)\nlet M0 : (ℝ → ℝ → ℝ) → ℝ := fun F => (n2 (J F)+n2 Omega)*(M1 F)^3\nlet N : (ℝ → ℝ → ℝ) → Fin 8 → ℝ := fun F =>\n ![energy F,M F,M0 F,M1 F,lam F,n2 (jr F),n2 (jz F),n2 Oz]\nlet Rec : Type := ({r : ℝ // 0 ≤ r} → ℝ) ×\n ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × ({r : ℝ // 0 ≤ r} → ℝ → ℝ) × (Fin 8 → ℝ)\nlet Pi : (ℝ → ℝ → ℝ) → Rec := fun F =>\n (fun r => W F r.val, fun r z => Omega r.val z, fun r k => ‖FT F r.val k‖, N F)\nlet T : (ℝ → ℝ → ℝ) → ℝ := fun F =>\n ∫ x : ℝ×ℝ, (x.1*F x.1 x.2)*(jz F x.1 x.2*P x.1 x.2-jr F x.1 x.2*V x.1 x.2) ∂mu\nlet Q : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun radius F =>\n ∫ x : ℝ×ℝ, (if x.1<radius then ((x.1*F x.1 x.2)*V x.1 x.2)^2 else 0) ∂mu\nlet RecQ : Type := Rec × ({radius : ℝ // 0 < radius} → ℝ)\nlet PiQ : (ℝ → ℝ → ℝ) → RecQ := fun F => (Pi F,fun radius => Q radius.val F)\nlet D : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => eps*(n2 (jr F)+n2 (jz F))*n2 Oz\nlet C : ℝ → (ℝ → ℝ → ℝ) → ℝ := fun eps F => T F/D eps F\nlet Budget : ℝ → ℝ → (ℝ → ℝ → ℝ) → Prop := fun eps K F =>\n (∀ r z : ℝ, (1/2:ℝ)<r → F r z=0) ∧\n (∀ r z : ℝ, 0 ≤ r → (r<1 ∨ 2<r) → Omega r z=0) ∧\n M F ≤ eps ∧ lam F ≤ eps*K ∧ 0 < D eps F\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →\n∀ d : ℝ, 0 < d → d ≤ a → ∀ gamma sigma : ℝ,\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)\nValid (R F) ∧ energy (R F)=energy F ∧ N (R F)=N F ∧\nPi (R F)=Pi F ∧ PiQ (R F)=PiQ F ∧ T (R F)= -T F ∧\n(∀ eps K : ℝ, D eps (R F)=D eps F ∧ C eps (R F)= -C eps F ∧\n (Budget eps K (R F) ↔ Budget eps K F)) ∧\n(∀ eps : ℝ, ∀ G : Rec → ℝ,\n |C eps F| ≤ max (|C eps F-G (Pi F)|) (|C eps (R F)-G (Pi (R F))|)) ∧\n(∀ eps : ℝ, ∀ G : RecQ → ℝ,\n |C eps F| ≤ max (|C eps F-G (PiQ F)|) (|C eps (R F)-G (PiQ (R F))|))\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re
let Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)
let J : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => -deriv (F r) z
let jr : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (fun t : ℝ => J F t z) r
let jz : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => deriv (J F r) z
let R : (ℝ → ℝ → ℝ) → ℝ → ℝ → ℝ := fun F r z => F r (-z)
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
∀ rho : ℝ → ℝ,
ContDiff ℝ (↑(⊤ : ℕ∞) : WithTop ℕ∞) rho → Function.Even rho →
(∀ r : ℝ, |r| ≤ 1 → rho r=1) → (∀ r : ℝ, 2 ≤ |r| → rho r=0) →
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
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →
∀ d : ℝ, 0 < d → d ≤ a → ∀ gamma sigma : ℝ,
let ell : ℝ := (d^4)⁻¹
let Al : ℝ → ℝ := fun z => A (z/ell)
let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)
Valid (R F) ∧ energy (R F)=energy F ∧ N (R F)=N F ∧
Pi (R F)=Pi F ∧ PiQ (R F)=PiQ F ∧ T (R F)= -T F ∧
(∀ eps K : ℝ, D eps (R F)=D eps F ∧ C eps (R F)= -C eps F ∧
 (Budget eps K (R F) ↔ Budget eps K F)) ∧
(∀ eps : ℝ, ∀ G : Rec → ℝ,
 |C eps F| ≤ max (|C eps F-G (Pi F)|) (|C eps (R F)-G (Pi (R F))|)) ∧
(∀ eps : ℝ, ∀ G : RecQ → ℝ,
 |C eps F| ≤ max (|C eps F-G (PiQ F)|) (|C eps (R F)-G (PiQ (R F))|))
)
end BRKWorkspace
