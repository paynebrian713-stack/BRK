import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
-- immutable workspace ws_18580a69830a4e418c1cd9daa4413025
open Lean Elab Command
run_cmd do
  let raw : String := "let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)\nlet q : ℝ → ℝ → ℝ := fun s z => (Complex.exp (((s:ℂ)+(z:ℂ)*Complex.I)^2)).re\nlet Y : ℝ → ℝ → ℝ := fun r z => (2/Real.pi)*(∫ θ in (0:ℝ)..Real.pi, (Real.sin θ)^2*q (r*Real.cos θ) z)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet Vs : ℝ → ℝ := fun z => Real.exp (1/4-z^2)*(2+4*(1/4+z^2))\nlet Ds : ℝ → ℝ := fun z => (1/2:ℝ)*Real.exp (1/4-z^2)*(12+48*(1/4+z^2)+16*(1/4+z^2)^2)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\n∀ ρ : ℝ → ℝ, ContDiff ℝ N ρ → Function.Even ρ →\n(∀ r : ℝ, |r| ≤ 1 → ρ r=1) → (∀ r : ℝ, 2 ≤ |r| → ρ r=0) →\n∀ χ : ℝ → ℝ, ContDiff ℝ N χ → Function.Even χ →\n(∀ r : ℝ, |r| ≤ (1/4:ℝ) → χ r=1) → (∀ r : ℝ, (1/2:ℝ) ≤ |r| → χ r=0) →\n∀ C0 C1 : ℝ, 0 ≤ C0 → 0 ≤ C1 →\n(∀ r : ℝ, 0 ≤ r → |χ r| ≤ C0) → (∀ r : ℝ, 0 ≤ r → |deriv χ r| ≤ C1) →\n∀ d : ℝ, 0 < d → d ≤ (1/4:ℝ) → ∀ gamma : ℝ, 0 < gamma →\n∀ sigma : ℝ, (sigma=1 ∨ sigma=-1) →\nlet l : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/l)\nlet f : ℝ → ℝ := fun r => χ r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(χ r*Real.log (r^2+d^2))/2\nlet e : ℝ → ℝ := fun r => deriv g r+r*f r\nlet y : ℝ → ℝ → ℝ := fun r z => ρ r*Y r z\nlet U : ℝ → ℝ → ℝ := fun r z => -deriv (y r) z\nlet V : ℝ → ℝ → ℝ := fun r z => deriv (U r) z\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet j : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => J t z) r\nlet h : ℝ → ℝ → ℝ := fun r z => (r*F r z)*V r z\nlet G : ℝ×ℝ → ℝ := fun x => (j x.1 x.2+sigma*h x.1 x.2)/gamma\nlet p : Fin 5 → ℝ → ℝ := ![fun r => d^2*|deriv f r|,fun r => |e r|,\n  fun r => |r|^3*|f r|,fun r => d^8*|r| *|f r|,fun r => |r| *|g r|]\nlet v : Fin 5 → ℝ → ℝ := ![fun z => (d^2)⁻¹*|deriv Al z|,fun z => |H z|,\n  Ds,fun z => z^2*|H z|,fun z => |B z| *Vs z]\nlet C : ℝ := 5*((2*C0^2+3*C1^2/16)*(∫ z : ℝ, (deriv A z)^2)+\n  (3*C1^2/8)*(∫ z : ℝ, (H z)^2)+(C0^2/64)*(∫ z : ℝ, (Ds z)^2)+\n  (C0^2/64)*(∫ z : ℝ, (z^2*H z)^2)+(C0^2/8)*(∫ z : ℝ, (B z*Vs z)^2))\n(∀ r z : ℝ, G (r,z) = -deriv f r*deriv Al z+sigma*e r*H z+\n  sigma*r*f r*Al z*(V r z-H z)+sigma*r*f r*(Al z-1)*H z+r*g r*B z*V r z) ∧\n(∀ r z : ℝ, (1/2:ℝ) ≤ r → G (r,z)=0) ∧\n(∀ r z : ℝ, 0 < r → |G (r,z)| ≤ ∑ i : Fin 5, p i r*v i z) ∧\n(∀ i : Fin 5, (∀ r : ℝ, 0 ≤ p i r) ∧ (∀ z : ℝ, 0 ≤ v i z)) ∧\nMeasureTheory.AEStronglyMeasurable G mu\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let N : WithTop ℕ∞ := ↑(⊤ : ℕ∞)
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
)
end BRKWorkspace
