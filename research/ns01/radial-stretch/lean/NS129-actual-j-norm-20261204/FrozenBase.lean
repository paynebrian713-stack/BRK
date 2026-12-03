import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_ae6d0b3a34d3430ca53f27e71de04fde
open Lean Elab Command
run_cmd do
  let raw : String := "let a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\nlet H : ℝ → ℝ := fun z => (2-4*z^2)*Real.exp (-(z^2))\nlet I0 : ℝ := Real.sqrt (Real.pi/2)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →\n∀ gamma sigma : ℝ, sigma^2=1 →\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(ff chi d r*Al z+sigma*gg chi d r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet jr : (ℝ×ℝ) → ℝ := fun x => deriv (fun t : ℝ => J t x.2) x.1\nlet E2 : ℝ := Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2\nlet Bf : ℝ := 2*C0^2+(3/16:ℝ)*C1^2\nlet Cj : ℝ := Bf*I0+3*I0*E2\nMeasureTheory.MemLp jr 2 mu ∧\n |(MeasureTheory.eLpNorm jr 2 mu).toReal^2-gamma^2*(3*I0)*(-Real.log d)| ≤ gamma^2*Cj ∧\n (gamma ≠ 0 → max 1 (2*Cj/(3*I0)) ≤ -Real.log d → 0 < (MeasureTheory.eLpNorm jr 2 mu).toReal)\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let a : ℝ := 1/4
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
)
end BRKWorkspace
