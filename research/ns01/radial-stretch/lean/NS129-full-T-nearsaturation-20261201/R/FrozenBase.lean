import Lean
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
-- immutable workspace ws_6392368190f34ca78cdd2d18175744ed
open Lean Elab Command
run_cmd do
  let raw : String := "let a : ℝ := 1/4\nlet b : ℝ := 1/2\nlet Hyp : (ℝ → ℝ) → ℝ → ℝ → Prop := fun chi C0 C1 =>\n  ContDiff ℝ 1 chi ∧ (∀ r ∈ Set.Icc 0 a, chi r=1) ∧ (∀ r, b ≤ r → chi r=0) ∧\n  0 ≤ C0 ∧ 0 ≤ C1 ∧ (∀ r, 0 ≤ r → |chi r| ≤ C0) ∧ (∀ r, 0 ≤ r → |deriv chi r| ≤ C1)\nlet ff : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => chi r/(r^2+d^2)\nlet gg : (ℝ → ℝ) → ℝ → ℝ → ℝ := fun chi d r => -(chi r*Real.log (r^2+d^2))/2\nlet radial : MeasureTheory.Measure ℝ := (MeasureTheory.volume.restrict (Set.Ioi (0:ℝ))).withDensity (fun r => ENNReal.ofReal r)\nlet Lg (C0 : ℝ) : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)\n∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →\n (MeasureTheory.MemLp (ff chi d) 2 radial ∧\n (∫ r : ℝ, (ff chi d r)^2 ∂radial) ≤ C0^2/(2*d^2)) ∧\n (MeasureTheory.MemLp (gg chi d) 2 radial ∧\n (∫ r : ℝ, (gg chi d r)^2 ∂radial) ≤ Lg C0) ∧\n (∀ r : ℝ, 0 ≤ r → r^2*|ff chi d r| ≤ C0 ∧ r^2*|gg chi d r| ≤ C0)\n"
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
let Lg (C0 : ℝ) : ℝ := (C0^2*b^2/2)*((Real.log b)^2-Real.log b+1/2)
∀ chi : ℝ → ℝ, ∀ C0 C1 : ℝ, Hyp chi C0 C1 → ∀ d : ℝ, 0 < d → d ≤ a →
 (MeasureTheory.MemLp (ff chi d) 2 radial ∧
 (∫ r : ℝ, (ff chi d r)^2 ∂radial) ≤ C0^2/(2*d^2)) ∧
 (MeasureTheory.MemLp (gg chi d) 2 radial ∧
 (∫ r : ℝ, (gg chi d r)^2 ∂radial) ≤ Lg C0) ∧
 (∀ r : ℝ, 0 ≤ r → r^2*|ff chi d r| ≤ C0 ∧ r^2*|gg chi d r| ≤ C0)
)
end BRKWorkspace
