import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_66635fd048cb4ba98b93b9d4754a7988
open Lean Elab Command
run_cmd do
  let raw : String := "let a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume\nlet A : ℝ → ℝ := fun z => Real.exp (-(z^2))\nlet B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →\n∀ d : ℝ, 0 < d → d ≤ a → ∀ gamma sigma : ℝ,\nlet ell : ℝ := (d^4)⁻¹\nlet Al : ℝ → ℝ := fun z => A (z/ell)\nlet f : ℝ → ℝ := fun r => chi r/(r^2+d^2)\nlet g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2\nlet F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)\nlet J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z\nlet jr : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => J t z) r\nlet jz : ℝ → ℝ → ℝ := fun r z => deriv (J r) z\nMeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧\nMeasureTheory.MemLp (fun x : ℝ×ℝ => J x.1 x.2) 2 mu ∧\nMeasureTheory.MemLp (fun x : ℝ×ℝ => jr x.1 x.2) 2 mu ∧\nMeasureTheory.MemLp (fun x : ℝ×ℝ => jz x.1 x.2) 2 mu ∧\nMeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧\nMeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧\n(∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume) ∧\n(∀ r z : ℝ, 0 ≤ r → |r^2*F r z| ≤ (abs gamma)*C0*(1+(abs sigma)))\n"
  match Parser.runParserCategory (← getEnv) `term raw with
  | .ok _ => pure ()
  | .error message => throwError message
namespace BRKWorkspace
noncomputable def target : Prop := (let a : ℝ := 1/4
let b : ℝ := 1/2
let Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>
 ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧
 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)
let radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)
let mu : MeasureTheory.Measure (ℝ×ℝ) := radial.prod MeasureTheory.volume
let A : ℝ → ℝ := fun z => Real.exp (-(z^2))
let B : ℝ → ℝ := fun z => -2*z*Real.exp (-(z^2))
∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 →
∀ d : ℝ, 0 < d → d ≤ a → ∀ gamma sigma : ℝ,
let ell : ℝ := (d^4)⁻¹
let Al : ℝ → ℝ := fun z => A (z/ell)
let f : ℝ → ℝ := fun r => chi r/(r^2+d^2)
let g : ℝ → ℝ := fun r => -(chi r*Real.log (r^2+d^2))/2
let F : ℝ → ℝ → ℝ := fun r z => gamma*(f r*Al z+sigma*g r*B z)
let J : ℝ → ℝ → ℝ := fun r z => -deriv (F r) z
let jr : ℝ → ℝ → ℝ := fun r z => deriv (fun t : ℝ => J t z) r
let jz : ℝ → ℝ → ℝ := fun r z => deriv (J r) z
MeasureTheory.MemLp (fun x : ℝ×ℝ => F x.1 x.2) 2 mu ∧
MeasureTheory.MemLp (fun x : ℝ×ℝ => J x.1 x.2) 2 mu ∧
MeasureTheory.MemLp (fun x : ℝ×ℝ => jr x.1 x.2) 2 mu ∧
MeasureTheory.MemLp (fun x : ℝ×ℝ => jz x.1 x.2) 2 mu ∧
MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1*F x.1 x.2) 2 mu ∧
MeasureTheory.MemLp (fun x : ℝ×ℝ => x.1^2*F x.1 x.2) ⊤ mu ∧
(∀ r : ℝ, MeasureTheory.Integrable (F r) MeasureTheory.volume) ∧
(∀ r z : ℝ, 0 ≤ r → |r^2*F r z| ≤ (abs gamma)*C0*(1+(abs sigma)))
)
end BRKWorkspace
