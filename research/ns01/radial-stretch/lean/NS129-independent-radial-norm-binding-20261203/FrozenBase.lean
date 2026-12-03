import Lean
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
-- immutable workspace ws_822db6c7c11740999f015cc7dd918991
open Lean Elab Command
run_cmd do
  let raw : String := "let a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n 0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →\n (MeasureTheory.MemLp (deriv (gg chi d)) 2 radial ∧\n |(∫ r : ℝ, (deriv (gg chi d) r)^2 ∂radial)-(-Real.log d)| ≤\n  Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2) ∧\n (MeasureTheory.MemLp (fun r : ℝ => r*ff chi d r) 2 radial ∧\n |(∫ r : ℝ, (r*ff chi d r)^2 ∂radial)-(-Real.log d)| ≤\n  Real.log 4+3/2+C0^2*Real.log 2)\n"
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
∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
 (MeasureTheory.MemLp (deriv (gg chi d)) 2 radial ∧
 |(∫ r : ℝ, (deriv (gg chi d) r)^2 ∂radial)-(-Real.log d)| ≤
  Real.log 4+3/2+(3/32:ℝ)*(C1*Real.log 4+4*C0)^2) ∧
 (MeasureTheory.MemLp (fun r : ℝ => r*ff chi d r) 2 radial ∧
 |(∫ r : ℝ, (r*ff chi d r)^2 ∂radial)-(-Real.log d)| ≤
  Real.log 4+3/2+C0^2*Real.log 2)
)
end BRKWorkspace
