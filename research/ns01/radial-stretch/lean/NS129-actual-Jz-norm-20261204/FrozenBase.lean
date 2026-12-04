import Lean
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_c51f5eb6225c412cbce1c00f5f9982a4
open Lean Elab Command
run_cmd do
  let raw : String := "let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet n2 : ((ℝ×ℝ) → ℝ) → ℝ := fun p => (MeasureTheory.eLpNorm p 2 mu).toReal\nlet a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet C : ℝ → ℝ := fun z => (12*z-8*z^3)*Real.exp (-(z^2))\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →\nlet Lg : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)\nlet CJz : ℝ := Real.sqrt (C0^2*(3*I0)/2+15*I0*Lg)\nlet ell : ℝ → ℝ := fun d => (d^4)⁻¹\nlet F : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => gamma*(ff chi d r*A (z/ell d)+sigma*gg chi d r*B z)\nlet J : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => -deriv (F d gamma sigma r) z\nlet Jz : ℝ → ℝ → ℝ → ℝ → ℝ → ℝ := fun d gamma sigma r z => deriv (J d gamma sigma r) z\nlet NZ : ℝ → ℝ → ℝ → ℝ := fun d gamma sigma => n2 (fun x => Jz d gamma sigma x.1 x.2)\n∀ d : ℝ, 0<d → d≤a → ∀ gamma sigma : ℝ, sigma^2=1 →\n(∀ r z : ℝ, Jz d gamma sigma r z=gamma*(ff chi d r*d^8*H (d^4*z)-sigma*gg chi d r*C z)) ∧\nMeasureTheory.MemLp (fun x : ℝ×ℝ => Jz d gamma sigma x.1 x.2) 2 mu ∧\n(∫ r : ℝ, (ff chi d r)^2 ∂radial)≤C0^2/(2*d^2) ∧\n(∫ r : ℝ, (gg chi d r)^2 ∂radial)≤Lg ∧\nNZ d gamma sigma^2=gamma^2*((d^12*(3*I0))*(∫ r : ℝ, (ff chi d r)^2 ∂radial)+15*I0*(∫ r : ℝ, (gg chi d r)^2 ∂radial)) ∧\nNZ d gamma sigma^2≤gamma^2*((C0^2*(3*I0)/2)*d^10+15*I0*Lg) ∧\nNZ d gamma sigma≤|gamma| *CJz\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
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
)
end BRKWorkspace
